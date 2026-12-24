# nvarray full benchmark (arm64, windows)

**Run started** 2026-12-23 20:33 Mountain Standard Time on **fred**

Transcendental math: **scalar default**

**10087 benchmark measurements** · **5042 NumPy comparisons**

nvarray faster than NumPy: **4526/5042**
Output reuse at or above 2.0× NumPy: **807/1372**
Median nvarray vs NumPy: **2.57× faster** · Average nvarray vs NumPy: **3.75× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: logical or: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 7,880.0 | 265,312.0 | 33.67× slower |
| Output reuse: logical or: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 7,894.0 | 265,646.0 | 33.65× slower |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 7,934.0 | 264,684.0 | 33.36× slower |
| Output reuse: logical or: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 7,994.0 | 265,820.0 | 33.25× slower |
| Output reuse: logical or: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 7,978.0 | 264,818.0 | 33.19× slower |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 8,044.0 | 264,644.0 | 32.90× slower |
| Output reuse: logical or: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 9,268.0 | 265,810.0 | 28.68× slower |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 9,340.0 | 264,916.0 | 28.36× slower |
| Output reuse: logical or: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 9,384.0 | 265,782.0 | 28.32× slower |
| logical or: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 9,582.0 | 264,844.0 | 27.64× slower |
| logical or: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 9,704.0 | 265,480.0 | 27.36× slower |
| logical or: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 9,732.0 | 264,918.0 | 27.22× slower |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 9,370.0 | 231,122.0 | 24.67× slower |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 9,380.0 | 231,288.0 | 24.66× slower |
| Output reuse: logical xor: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 9,388.0 | 231,354.0 | 24.64× slower |
| Output reuse: logical xor: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 9,352.0 | 229,610.0 | 24.55× slower |
| Output reuse: logical xor: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 9,362.0 | 229,854.0 | 24.55× slower |
| Output reuse: logical xor: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 9,372.0 | 229,852.0 | 24.53× slower |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 9,492.0 | 231,942.0 | 24.44× slower |
| Output reuse: logical xor: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 9,450.0 | 229,706.0 | 24.31× slower |
| Output reuse: logical and: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 7,846.0 | 189,726.0 | 24.18× slower |
| Output reuse: logical and: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 7,852.0 | 188,122.0 | 23.96× slower |
| Output reuse: logical xor: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 9,538.0 | 227,934.0 | 23.90× slower |
| Output reuse: logical and: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 7,934.0 | 189,158.0 | 23.84× slower |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 7,944.0 | 189,008.0 | 23.79× slower |
| Output reuse: logical and: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 7,940.0 | 188,808.0 | 23.78× slower |
| logical xor: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 9,820.0 | 233,034.0 | 23.73× slower |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 7,986.0 | 189,188.0 | 23.69× slower |
| logical xor: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 9,874.0 | 232,900.0 | 23.59× slower |
| logical xor: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 9,844.0 | 230,648.0 | 23.43× slower |
| Output reuse: logical and: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 9,256.0 | 190,636.0 | 20.60× slower |
| Output reuse: logical and: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 9,298.0 | 190,262.0 | 20.46× slower |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 9,282.0 | 189,278.0 | 20.39× slower |
| bitwise xor: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 9,834.0 | 178,220.0 | 18.12× slower |
| bitwise xor: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 9,870.0 | 178,144.0 | 18.05× slower |
| bitwise xor: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 9,914.0 | 177,304.0 | 17.88× slower |
| bitwise and: rank 1, same shape, in-place **NumPy wins** | 300,000, bool | 7,818.0 | 123,628.0 | 15.81× slower |
| bitwise or: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, bool | 7,808.0 | 123,322.0 | 15.79× slower |
| bitwise and: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, bool | 7,916.0 | 124,806.0 | 15.77× slower |
| bitwise or: rank 1, same shape, in-place **NumPy wins** | 300,000, bool | 7,838.0 | 123,320.0 | 15.73× slower |
| bitwise or: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, bool | 7,854.0 | 123,490.0 | 15.72× slower |
| bitwise and: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, bool | 7,868.0 | 123,700.0 | 15.72× slower |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 382.0 | 5,542.0 | 14.51× slower |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 384.0 | 5,540.0 | 14.43× slower |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 388.0 | 5,530.0 | 14.25× slower |
| bitwise xor: rank 1, same shape, in-place **NumPy wins** | 300,000, bool | 9,334.0 | 125,146.0 | 13.41× slower |
| bitwise xor: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, bool | 9,352.0 | 124,108.0 | 13.27× slower |
| bitwise xor: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, bool | 9,338.0 | 123,462.0 | 13.22× slower |
| bitwise and: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 9,552.0 | 124,288.0 | 13.01× slower |
| bitwise and: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 9,562.0 | 124,226.0 | 12.99× slower |
| bitwise or: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 9,650.0 | 124,842.0 | 12.94× slower |
| bitwise or: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 9,568.0 | 123,488.0 | 12.91× slower |
| bitwise or: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 9,650.0 | 124,410.0 | 12.89× slower |
| logical or: rank 2, same shape, allocate **NumPy wins** | 2,048 × 3, bool | 430.0 | 5,534.0 | 12.87× slower |
| bitwise and: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 9,778.0 | 123,922.0 | 12.67× slower |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 384.0 | 3,958.0 | 10.31× slower |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 384.0 | 3,950.0 | 10.29× slower |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 474.0 | 4,840.0 | 10.21× slower |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 388.0 | 3,958.0 | 10.20× slower |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 474.0 | 4,830.0 | 10.19× slower |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 478.0 | 4,816.0 | 10.08× slower |
| Contour: same column **NumPy wins** | 10,000 × 2, float64 | 175.0 | 1,695.0 | 9.69× slower |
| logical xor: rank 2, same shape, allocate **NumPy wins** | 2,048 × 3, bool | 534.0 | 4,800.0 | 8.99× slower |
| bitwise and: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, bool | 364.0 | 2,610.0 | 7.17× slower |
| bitwise or: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, bool | 364.0 | 2,576.0 | 7.08× slower |
| bitwise xor: rank 2, same shape, allocate **NumPy wins** | 2,048 × 3, bool | 548.0 | 3,722.0 | 6.79× slower |
| bitwise and: rank 2, same shape, allocate **NumPy wins** | 2,048 × 3, bool | 454.0 | 2,642.0 | 5.82× slower |
| bitwise or: rank 2, same shape, allocate **NumPy wins** | 2,048 × 3, bool | 456.0 | 2,620.0 | 5.75× slower |
| bitwise xor: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, bool | 462.0 | 2,582.0 | 5.59× slower |
| Arguments: sort axis **NumPy wins** | 512 × 3, float64 | 16,575.0 | 51,510.0 | 3.11× slower |
| 2D reflected true division **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 3,099.9 | 8,350.0 | 2.69× slower |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,198.3 | 3,203.8 | 2.67× slower |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,202.8 | 3,191.3 | 2.65× slower |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,210.5 | 3,201.3 | 2.64× slower |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,204.2 | 3,183.5 | 2.64× slower |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,217.7 | 3,212.2 | 2.64× slower |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,217.2 | 3,196.7 | 2.63× slower |
| Arguments: argsort axis **NumPy wins** | 512 × 3, float64 | 20,030.0 | 51,670.0 | 2.58× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,780.0 | 32,080.0 | 2.51× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,520.0 | 31,760.0 | 2.35× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,540.0 | 31,780.0 | 2.35× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,400.0 | 31,400.0 | 2.34× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,720.0 | 31,900.0 | 2.17× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,180.0 | 26,300.0 | 2.16× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,240.0 | 26,340.0 | 2.15× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,760.0 | 31,660.0 | 2.14× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,820.0 | 31,720.0 | 2.14× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,940.0 | 31,520.0 | 2.11× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,680.0 | 31,740.0 | 2.02× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,780.0 | 31,880.0 | 2.02× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,760.0 | 31,600.0 | 2.01× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 13,099.5 | 25,256.0 | 1.93× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,920.0 | 32,600.0 | 1.93× slower |
| argmin: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 4,097 × 128 | 641,266.7 | 1,221,166.6 | 1.90× slower |
| argmax: axis=0, width 128, float64, packed, periodic **NumPy wins** | 4,097 × 128 | 883,100.0 | 1,680,000.1 | 1.90× slower |
| argmax: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 4,097 × 128 | 640,100.0 | 1,207,400.0 | 1.89× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,740.0 | 27,800.0 | 1.89× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 17,740.0 | 33,320.0 | 1.88× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,780.0 | 27,760.0 | 1.88× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,760.0 | 27,640.0 | 1.87× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,780.0 | 27,660.0 | 1.87× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,120.0 | 26,400.0 | 1.87× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,160.0 | 26,360.0 | 1.86× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,220.0 | 26,440.0 | 1.86× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,180.0 | 26,360.0 | 1.86× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,180.0 | 31,800.0 | 1.85× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,160.0 | 31,680.0 | 1.85× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,240.0 | 31,760.0 | 1.84× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,240.0 | 31,720.0 | 1.84× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,080.0 | 27,720.0 | 1.84× slower |
| argmax: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 4,097 × 64 | 653,033.4 | 1,199,000.0 | 1.84× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,160.0 | 27,720.0 | 1.83× slower |
| Arguments: repeat counts **NumPy wins** | 512 × 3, float64 | 3,670.0 | 6,690.0 | 1.82× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 24,960.0 | 44,400.0 | 1.78× slower |
| Output reuse: divide: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, float64 | 59,650.0 | 104,264.0 | 1.75× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 23,966.7 | 41,766.6 | 1.74× slower |
| stack: rank 3, bool, contiguous, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 24,100.0 | 41,733.3 | 1.73× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 309.5 | 532.7 | 1.72× slower |
| Contour: same column **NumPy wins** | 1,000 × 2, float64 | 161.0 | 276.0 | 1.71× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,420.0 | 27,820.0 | 1.69× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,380.0 | 27,660.0 | 1.69× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 320.0 | 540.0 | 1.69× slower |
| argmin: axis=0, width 128, float64, packed, irregular **NumPy wins** | 4,097 × 128 | 651,466.7 | 1,089,966.6 | 1.67× slower |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, float64 | 60,960.0 | 100,758.0 | 1.65× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,260.0 | 26,780.0 | 1.65× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,220.0 | 26,580.0 | 1.64× slower |
| stack: rank 1, bool, column, axis=0 **NumPy wins** | 4,097 elements | 1,741.7 | 2,833.3 | 1.63× slower |
| stack: rank 1, bool, contiguous, axis=0 **NumPy wins** | 4,097 elements | 1,754.2 | 2,837.5 | 1.62× slower |
| Output reuse: divide: rank 1, same shape, left **Below 2.0×** | 300,000, float64 | 61,678.0 | 97,876.0 | 1.59× slower |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 1,770.8 | 2,795.8 | 1.58× slower |
| divide: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 60,056.0 | 94,744.0 | 1.58× slower |
| divide: rank 1, same shape, in-place **NumPy wins** | 300,000, float64 | 59,838.0 | 94,214.0 | 1.57× slower |
| Output reuse: stack: rank 1, bool, column, axis=0 **Below 2.0×** | 4,097 elements | 1,770.8 | 2,783.3 | 1.57× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 16,740.0 | 26,060.0 | 1.56× slower |
| argmin: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 512 × 128 | 76,600.0 | 118,533.3 | 1.55× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 53.0 | 81.3 | 1.53× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 53.1 | 81.2 | 1.53× slower |
| argmax: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 512 × 128 | 77,133.3 | 116,933.4 | 1.52× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 410.5 | 618.5 | 1.51× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 410.5 | 618.5 | 1.51× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 411.5 | 619.5 | 1.51× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 411.5 | 619.0 | 1.50× slower |
| argmax: axis=0, width 128, float64, packed, irregular **NumPy wins** | 512 × 128 | 76,866.7 | 114,933.4 | 1.50× slower |
| argmax: axis=0, width 128, float64, reversed, periodic **NumPy wins** | 512 × 128 | 77,400.0 | 115,433.3 | 1.49× slower |
| argmin: axis=0, width 128, float64, reversed, periodic **NumPy wins** | 512 × 128 | 76,866.6 | 114,533.4 | 1.49× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 417.0 | 620.5 | 1.49× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 417.0 | 620.0 | 1.49× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 416.0 | 618.0 | 1.49× slower |
| argmin: axis=0, width 128, float64, packed, periodic **NumPy wins** | 512 × 128 | 77,266.7 | 114,500.0 | 1.48× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 419.5 | 618.5 | 1.47× slower |
| Contour: column slice add **NumPy wins** | 10,000 × 2, float64 | 2,800.0 | 4,100.0 | 1.46× slower |
| argmin: axis=0, width 128, float64, packed, irregular **NumPy wins** | 512 × 128 | 79,900.0 | 116,700.0 | 1.46× slower |
| argmax: axis=0, width 128, float64, packed, periodic **NumPy wins** | 512 × 128 | 76,833.3 | 111,900.0 | 1.46× slower |
| argmin: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 8,854.5 | 12,854.5 | 1.45× slower |
| argmin: axis=0, width 17, float64, packed, irregular **NumPy wins** | 512 × 17 | 8,863.6 | 12,809.1 | 1.45× slower |
| argmin: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 512 × 64 | 39,333.3 | 56,333.4 | 1.43× slower |
| argmin: axis=0, width 128, float64, stepped, periodic **NumPy wins** | 512 × 128 | 78,700.0 | 111,633.3 | 1.42× slower |
| argmin: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 9,100.0 | 12,890.9 | 1.42× slower |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro **NumPy wins** | 35,937 × 3 × 3 | 302,320.0 | 426,900.0 | 1.41× slower |
| argmin: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 512 × 17 | 8,881.8 | 12,500.0 | 1.41× slower |
| argmin: axis=0, width 17, float64, packed, periodic **NumPy wins** | 512 × 17 | 8,900.0 | 12,500.0 | 1.40× slower |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 6,590.7 | 9,248.0 | 1.40× slower |
| argmin: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 512 × 64 | 39,366.7 | 55,233.3 | 1.40× slower |
| argmin: axis=0, width 2, float64, reversed, periodic **NumPy wins** | 4,097 × 2 | 8,066.7 | 11,300.0 | 1.40× slower |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 6,629.3 | 9,247.5 | 1.39× slower |
| argmax: axis=0, width 128, float64, stepped, irregular **NumPy wins** | 512 × 128 | 82,800.0 | 115,433.3 | 1.39× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 444.5 | 618.5 | 1.39× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 444.5 | 618.5 | 1.39× slower |
| logical and: int64 / float scalar first **NumPy wins** | 10,000 elements | 6,635.2 | 9,231.7 | 1.39× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 445.5 | 619.5 | 1.39× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 446.0 | 619.0 | 1.39× slower |
| argmax: axis=0, width 17, float64, packed, irregular **NumPy wins** | 512 × 17 | 8,890.9 | 12,318.2 | 1.39× slower |
| argmax: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 8,845.5 | 12,236.4 | 1.38× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 448.5 | 619.0 | 1.38× slower |
| argmin: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 9,118.2 | 12,572.7 | 1.38× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 448.0 | 617.5 | 1.38× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 449.0 | 618.5 | 1.38× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 449.5 | 619.0 | 1.38× slower |
| argmin: axis=0, width 128, float64, stepped, irregular **NumPy wins** | 512 × 128 | 82,866.7 | 114,033.4 | 1.38× slower |
| argmax: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 512 × 64 | 39,333.3 | 54,100.0 | 1.38× slower |
| divide: rank 2, column divisor, in-place **NumPy wins** | 35,937 × 9, float64 | 197,934.0 | 272,240.0 | 1.38× slower |
| argmin: axis=0, width 2, float64, reversed, irregular **NumPy wins** | 4,097 × 2 | 8,216.7 | 11,283.3 | 1.37× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 413.5 | 565.0 | 1.37× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 414.0 | 564.5 | 1.36× slower |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, float64 | 1,412.0 | 1,924.0 | 1.36× slower |
| logical and: int64 / float scalar **NumPy wins** | 10,000 elements | 6,812.5 | 9,278.7 | 1.36× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 415.0 | 565.0 | 1.36× slower |
| argmax: axis=0, width 128, float64, packed, irregular **NumPy wins** | 4,097 × 128 | 1,725,866.7 | 2,348,966.7 | 1.36× slower |
| argmax: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 9,136.4 | 12,427.3 | 1.36× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 415.5 | 565.0 | 1.36× slower |
| argmax: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 512 × 17 | 8,872.7 | 11,927.3 | 1.34× slower |
| argmax: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 512 × 64 | 39,433.4 | 52,833.4 | 1.34× slower |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, float64 | 1,430.0 | 1,912.0 | 1.34× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 4,827.3 | 6,445.5 | 1.34× slower |
| argmax: axis=0, width 17, float64, packed, periodic **NumPy wins** | 512 × 17 | 8,945.5 | 11,936.4 | 1.33× slower |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,300.0 | 19,060.0 | 1.33× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 1,476.3 | 1,964.5 | 1.33× slower |
| argmax: axis=0, width 128, float64, stepped, periodic **NumPy wins** | 512 × 128 | 79,233.4 | 105,433.4 | 1.33× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 23,800.0 | 31,640.0 | 1.33× slower |
| Output reuse: divide: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, float64 | 76,868.0 | 101,426.0 | 1.32× slower |
| argmax: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 9,118.2 | 12,000.0 | 1.32× slower |
| minimum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 14,540.0 | 19,040.0 | 1.31× slower |
| argmin: axis=0, width 2, float64, packed, periodic **NumPy wins** | 4,097 × 2 | 8,025.0 | 10,508.3 | 1.31× slower |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 8,785.0 | 11,496.0 | 1.31× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 14,560.0 | 19,020.0 | 1.31× slower |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, float64 | 79,046.0 | 103,244.0 | 1.31× slower |
| argmin: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 12,037.5 | 15,687.5 | 1.30× slower |
| maximum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 14,560.0 | 18,920.0 | 1.30× slower |
| fmax: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 14,580.0 | 18,920.0 | 1.30× slower |
| stack: rank 3, bool, contiguous, axis=1 **NumPy wins** | 576 × 3 × 5 | 5,018.2 | 6,500.0 | 1.30× slower |
| argmin: axis=0, width 2, float64, packed, irregular **NumPy wins** | 4,097 × 2 | 8,100.0 | 10,491.7 | 1.30× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,640.0 | 18,960.0 | 1.30× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,720.0 | 19,060.0 | 1.29× slower |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,720.0 | 19,000.0 | 1.29× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 653.1 | 838.7 | 1.28× slower |
| argmax: axis=0, width 2, float64, reversed, periodic **NumPy wins** | 4,097 × 2 | 8,083.3 | 10,350.0 | 1.28× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,200.0 | 20,640.0 | 1.27× slower |
| argmax: axis=0, width 2, float64, reversed, irregular **NumPy wins** | 4,097 × 2 | 8,158.3 | 10,358.3 | 1.27× slower |
| argmin: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 12,012.5 | 15,150.0 | 1.26× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 656.6 | 820.3 | 1.25× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 23,420.0 | 29,200.0 | 1.25× slower |
| argmin: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 4,097 × 17 | 80,266.7 | 99,466.6 | 1.24× slower |
| argmin: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 12,025.0 | 14,900.0 | 1.24× slower |
| argmin: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 12,012.5 | 14,862.5 | 1.24× slower |
| divide: rank 2, column divisor, in-place **NumPy wins** | 35,937 × 5, float64 | 125,304.0 | 154,902.0 | 1.24× slower |
| argmin: axis=0, width 2, float64, stepped, periodic **NumPy wins** | 4,097 × 2 | 8,583.3 | 10,600.0 | 1.23× slower |
| divide: rank 2, column divisor, in-place **NumPy wins** | 35,937 × 8, float64 | 159,508.0 | 196,466.0 | 1.23× slower |
| argmin: axis=0, width 2, float64, stepped, irregular **NumPy wins** | 4,097 × 2 | 8,583.3 | 10,566.7 | 1.23× slower |
| Output reuse: divide: rank 1, same shape, right **Below 2.0×** | 300,000, float64 | 92,406.0 | 113,674.0 | 1.23× slower |
| argmin: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 4,097 × 17 | 80,633.4 | 98,833.3 | 1.23× slower |
| divide: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,414.0 | 1,718.0 | 1.21× slower |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,316.0 | 8,884.5 | 1.21× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 450.0 | 545.0 | 1.21× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 449.0 | 543.5 | 1.21× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 449.5 | 543.5 | 1.21× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 450.0 | 543.5 | 1.21× slower |
| argmax: axis=0, width 2, float64, stepped, periodic **NumPy wins** | 4,097 × 2 | 8,633.3 | 10,425.0 | 1.21× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 43,880.0 | 52,960.0 | 1.21× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,580.0 | 16,380.0 | 1.21× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,700.0 | 16,500.0 | 1.20× slower |
| divide: rank 2, column divisor, in-place **NumPy wins** | 35,937 × 7, float64 | 178,784.0 | 215,268.0 | 1.20× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,880.0 | 19,080.0 | 1.20× slower |
| argmin: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 15,866.7 | 19,016.7 | 1.20× slower |
| argmin: axis=0, width 17, float64, packed, irregular **NumPy wins** | 4,097 × 17 | 83,400.0 | 99,700.0 | 1.20× slower |
| argmin: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 15,883.4 | 18,983.3 | 1.20× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,900.0 | 19,000.0 | 1.19× slower |
| argmin: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 4,097 × 4 | 15,900.0 | 18,983.3 | 1.19× slower |
| argmax: axis=0, width 2, float64, stepped, irregular **NumPy wins** | 4,097 × 2 | 8,725.0 | 10,408.3 | 1.19× slower |
| argmin: axis=0, width 4, float64, packed, irregular **NumPy wins** | 4,097 × 4 | 15,916.7 | 18,983.3 | 1.19× slower |
| argmin: axis=0, width 3, float64, stepped, periodic **NumPy wins** | 4,097 × 3 | 13,162.5 | 15,675.0 | 1.19× slower |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 38,795.5 | 46,158.5 | 1.19× slower |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,940.0 | 18,960.0 | 1.19× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 16,080.0 | 19,120.0 | 1.19× slower |
| argmax: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 12,000.0 | 14,262.5 | 1.19× slower |
| argmin: axis=0, width 17, float64, packed, periodic **NumPy wins** | 4,097 × 17 | 83,300.1 | 98,899.9 | 1.19× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 16,480.0 | 19,560.0 | 1.19× slower |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,100.0 | 19,100.0 | 1.19× slower |
| argmin: axis=0, width 32, float64, stepped, periodic **NumPy wins** | 4,097 × 32 | 182,633.3 | 216,533.4 | 1.19× slower |
| hstack: rank 4, bool, reversed, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 498,160.0 | 590,440.0 | 1.19× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 16,420.0 | 19,400.0 | 1.18× slower |
| fmax: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 16,040.0 | 18,940.0 | 1.18× slower |
| argmax: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 4,097 × 17 | 80,633.3 | 95,200.0 | 1.18× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 16,500.0 | 19,480.0 | 1.18× slower |
| minimum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 16,060.0 | 18,940.0 | 1.18× slower |
| argmax: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 4,097 × 17 | 80,766.7 | 95,200.0 | 1.18× slower |
| maximum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 16,120.0 | 18,980.0 | 1.18× slower |
| argmin: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 512 × 32 | 19,583.3 | 23,016.7 | 1.18× slower |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro **NumPy wins** | 576 × 2 × 3 × 3 | 11,993.0 | 14,009.5 | 1.17× slower |
| 2D reflected addition **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,400.0 | 1.17× slower |
| 2D reflected subtraction **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,400.0 | 1.17× slower |
| argmin: axis=0, width 32, float64, packed, irregular **NumPy wins** | 512 × 32 | 19,766.7 | 23,050.0 | 1.17× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 46,940.0 | 54,660.0 | 1.16× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 18,640.0 | 21,700.0 | 1.16× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 20,280.0 | 23,520.0 | 1.16× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 17,780.0 | 20,600.0 | 1.16× slower |
| Contour: read-only buffer **NumPy wins** | 36 × 2, float64 | 350.0 | 405.5 | 1.16× slower |
| argmax: axis=0, width 17, float64, packed, irregular **NumPy wins** | 4,097 × 17 | 82,700.0 | 95,733.4 | 1.16× slower |
| Contour: read-only buffer **NumPy wins** | 100 × 2, float64 | 351.0 | 406.0 | 1.16× slower |
| argmax: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 15,866.7 | 18,350.0 | 1.16× slower |
| argmin: axis=0, width 32, float64, reversed, periodic **NumPy wins** | 512 × 32 | 19,433.3 | 22,466.7 | 1.16× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,600.0 | 35,360.0 | 1.16× slower |
| argmax: axis=0, width 4, float64, packed, irregular **NumPy wins** | 4,097 × 4 | 15,950.0 | 18,383.3 | 1.15× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 40,160.0 | 46,240.0 | 1.15× slower |
| argmin: axis=0, width 64, float64, reversed, irregular **NumPy wins** | 512 × 64 | 40,000.0 | 46,000.0 | 1.15× slower |
| argmax: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 15,933.3 | 18,316.7 | 1.15× slower |
| Contour: read-only buffer **NumPy wins** | 1,000 × 2, float64 | 354.0 | 406.0 | 1.15× slower |
| argmin: axis=0, width 32, float64, packed, periodic **NumPy wins** | 512 × 32 | 19,583.3 | 22,450.0 | 1.15× slower |
| divide: rank 2, column divisor, in-place **NumPy wins** | 35,937 × 4, float64 | 109,348.0 | 125,216.0 | 1.15× slower |
| Contour: read-only buffer **NumPy wins** | 12 × 2, float64 | 355.5 | 407.0 | 1.14× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,877.3 | 10,159.0 | 1.14× slower |
| argmax: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 4,097 × 4 | 16,033.3 | 18,316.7 | 1.14× slower |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,657.5 | 3,022.5 | 1.14× slower |
| argmax: axis=0, width 17, float64, packed, periodic **NumPy wins** | 4,097 × 17 | 88,600.0 | 100,700.0 | 1.14× slower |
| divide: rank 2, column divisor, in-place **NumPy wins** | 35,937 × 6, float64 | 132,768.0 | 150,308.0 | 1.13× slower |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 38,499.9 | 43,500.1 | 1.13× slower |
| argmin: axis=0, width 3, float64, stepped, irregular **NumPy wins** | 4,097 × 3 | 13,162.5 | 14,862.5 | 1.13× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 36,880.0 | 41,580.0 | 1.13× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 22,980.0 | 25,760.0 | 1.12× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 36,780.0 | 41,220.0 | 1.12× slower |
| argmax: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 512 × 32 | 19,633.3 | 22,000.0 | 1.12× slower |
| argmax: axis=0, width 32, float64, packed, irregular **NumPy wins** | 512 × 32 | 19,766.7 | 22,133.3 | 1.12× slower |
| argmin: axis=0, width 64, float64, reversed, periodic **NumPy wins** | 512 × 64 | 40,066.7 | 44,800.0 | 1.12× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,233.4 | 101,700.0 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,066.7 | 101,400.0 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 91,133.3 | 101,466.7 | 1.11× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 17,360.0 | 19,320.0 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,200.0 | 101,433.3 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 91,233.4 | 101,433.4 | 1.11× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 49,500.0 | 54,960.0 | 1.11× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 92,633.4 | 102,833.3 | 1.11× slower |
| argmax: axis=0, width 32, float64, reversed, periodic **NumPy wins** | 512 × 32 | 19,483.3 | 21,616.7 | 1.11× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 38,466.6 | 42,666.7 | 1.11× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,666.7 | 101,633.3 | 1.11× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,566.7 | 101,500.0 | 1.11× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 46,540.0 | 51,540.0 | 1.11× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,966.7 | 101,833.3 | 1.11× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,733.3 | 101,566.7 | 1.11× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 91,700.0 | 101,500.0 | 1.11× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,933.3 | 101,733.3 | 1.11× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,833.3 | 101,566.7 | 1.11× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 91,833.4 | 101,533.3 | 1.11× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,640.0 | 15,080.0 | 1.11× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,900.0 | 101,600.0 | 1.11× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,660.0 | 15,100.0 | 1.11× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,800.0 | 101,433.4 | 1.10× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 91,933.3 | 101,466.7 | 1.10× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 91,966.6 | 101,500.0 | 1.10× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 92,433.3 | 102,000.0 | 1.10× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 92,033.4 | 101,500.0 | 1.10× slower |
| argmax: axis=0, width 32, float64, stepped, irregular **NumPy wins** | 4,097 × 32 | 187,100.0 | 206,300.1 | 1.10× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 38,280.0 | 42,160.0 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first **NumPy wins** | 4,097 × 9 | 31,100.0 | 34,233.3 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 31,133.3 | 34,266.7 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 31,133.3 | 34,266.6 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 31,100.0 | 34,200.0 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 4,097 × 9 | 31,100.0 | 34,199.9 | 1.10× slower |
| Output reuse: bitwise or **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,378.9 | 9,212.3 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 31,133.3 | 34,200.0 | 1.10× slower |
| argmin: axis=0, width 32, float64, stepped, irregular **NumPy wins** | 4,097 × 32 | 183,700.0 | 201,766.6 | 1.10× slower |
| argmax: axis=0, width 32, float64, packed, periodic **NumPy wins** | 512 × 32 | 19,566.7 | 21,483.4 | 1.10× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 92,566.7 | 101,600.0 | 1.10× slower |
| argmax: axis=0, width 64, float64, reversed, irregular **NumPy wins** | 512 × 64 | 39,966.7 | 43,866.7 | 1.10× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 31,333.3 | 34,333.3 | 1.10× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 92,800.0 | 101,666.7 | 1.10× slower |
| argmin: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 4,097 × 32 | 163,200.0 | 178,766.7 | 1.10× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 12,000.0 | 13,142.9 | 1.10× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,000.0 | 13,142.9 | 1.10× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 93,200.0 | 102,066.7 | 1.10× slower |
| argmin: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 4,097 × 17 | 91,033.3 | 99,600.1 | 1.09× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 12,014.3 | 13,142.9 | 1.09× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 12,028.6 | 13,157.1 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first **NumPy wins** | 4,097 × 9 | 31,333.3 | 34,266.7 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first **NumPy wins** | 4,097 × 9 | 31,366.6 | 34,300.1 | 1.09× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 31,366.7 | 34,300.0 | 1.09× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 12,028.6 | 13,142.9 | 1.09× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,042.9 | 13,157.2 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 31,366.7 | 34,266.7 | 1.09× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 93,466.7 | 102,100.0 | 1.09× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 27,160.0 | 29,660.0 | 1.09× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first **NumPy wins** | 4,097 × 9 | 31,400.0 | 34,266.7 | 1.09× slower |
| argmin: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 4,097 × 17 | 90,833.4 | 99,100.0 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 31,500.0 | 34,333.3 | 1.09× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 31,466.7 | 34,266.7 | 1.09× slower |
| argmax: axis=0, width 3, float64, stepped, irregular **NumPy wins** | 4,097 × 3 | 13,162.5 | 14,312.5 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first **NumPy wins** | 4,097 × 9 | 31,533.3 | 34,266.7 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first **NumPy wins** | 4,097 × 9 | 31,566.6 | 34,300.0 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 31,566.6 | 34,300.0 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 31,566.6 | 34,300.0 | 1.09× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 31,566.7 | 34,300.1 | 1.09× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first **NumPy wins** | 4,097 × 9 | 31,566.7 | 34,300.0 | 1.09× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 94,366.7 | 102,466.7 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 31,533.3 | 34,233.3 | 1.09× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 31,600.0 | 34,300.0 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 31,633.4 | 34,300.0 | 1.08× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 13,900.0 | 15,060.0 | 1.08× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 31,633.3 | 34,266.7 | 1.08× slower |
| Output reuse: floor **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,571.6 | 6,034.1 | 1.08× slower |
| argmax: axis=0, width 3, float64, stepped, periodic **NumPy wins** | 4,097 × 3 | 13,187.5 | 14,275.0 | 1.08× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first **NumPy wins** | 4,097 × 9 | 31,666.7 | 34,266.7 | 1.08× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 13,900.0 | 15,040.0 | 1.08× slower |
| argmin: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 4,097 × 8 | 35,200.0 | 38,066.6 | 1.08× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 94,500.0 | 102,166.7 | 1.08× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 31,700.0 | 34,266.7 | 1.08× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 31,733.3 | 34,300.0 | 1.08× slower |
| norm: rank 2, int64, reversed, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 87,940.0 | 95,040.0 | 1.08× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 31,766.6 | 34,266.7 | 1.08× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,040.0 | 19,440.0 | 1.08× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first **NumPy wins** | 4,097 × 9 | 31,800.0 | 34,266.7 | 1.08× slower |
| divide: rank 2, column divisor, in-place **NumPy wins** | 35,937 × 3, float64 | 97,462.0 | 104,992.0 | 1.08× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 39,433.4 | 42,466.7 | 1.08× slower |
| stack: rank 3, bool, reversed, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 39,533.3 | 42,566.6 | 1.08× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 25,820.0 | 27,800.0 | 1.08× slower |
| argmax: axis=0, width 64, float64, reversed, periodic **NumPy wins** | 512 × 64 | 39,933.3 | 42,966.6 | 1.08× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 31,866.6 | 34,266.7 | 1.08× slower |
| 2D reflected power **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 5,400.0 | 5,800.0 | 1.07× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 26,180.0 | 28,100.0 | 1.07× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 95,733.3 | 102,733.3 | 1.07× slower |
| argmin: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 4,097 × 8 | 35,233.3 | 37,800.0 | 1.07× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 39,833.4 | 42,700.0 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 76.5 | 82.0 | 1.07× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,747.3 | 4,016.3 | 1.07× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 96,700.0 | 103,599.9 | 1.07× slower |
| argmax: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 4,097 × 17 | 90,233.4 | 96,666.7 | 1.07× slower |
| argmin: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 512 × 9 | 5,152.4 | 5,514.3 | 1.07× slower |
| argmax: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 4,097 × 17 | 89,433.3 | 95,700.0 | 1.07× slower |
| argmin: axis=0, width 8, float64, packed, periodic **NumPy wins** | 4,097 × 8 | 35,200.0 | 37,633.3 | 1.07× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,840.0 | 13,720.0 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 76.7 | 82.0 | 1.07× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,900.0 | 13,780.0 | 1.07× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,428.6 | 13,257.1 | 1.07× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 12,442.8 | 13,271.4 | 1.07× slower |
| argmin: axis=0, width 8, float64, packed, irregular **NumPy wins** | 4,097 × 8 | 35,200.0 | 37,533.3 | 1.07× slower |
| norm: rank 2, int64, contiguous, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 89,460.0 | 95,380.0 | 1.07× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,428.6 | 13,242.9 | 1.07× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,428.6 | 13,242.8 | 1.07× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 12,457.1 | 13,271.4 | 1.07× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 12,457.1 | 13,271.4 | 1.07× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,880.0 | 13,720.0 | 1.07× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 25,540.0 | 27,200.0 | 1.06× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 12,442.9 | 13,242.9 | 1.06× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 12,457.1 | 13,257.1 | 1.06× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 96,600.0 | 102,766.6 | 1.06× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 512 × 9 | 4,423.8 | 4,704.8 | 1.06× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 512 × 9 | 4,428.6 | 4,704.8 | 1.06× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 512 × 9 | 4,433.3 | 4,709.5 | 1.06× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first **NumPy wins** | 512 × 9 | 4,438.1 | 4,714.3 | 1.06× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,920.0 | 13,720.0 | 1.06× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 512 × 9 | 4,433.3 | 4,704.8 | 1.06× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 512 × 9 | 4,433.3 | 4,700.0 | 1.06× slower |
| 2D reflected power **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 4,999.8 | 5,299.9 | 1.06× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,500.0 | 13,242.8 | 1.06× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 12,528.6 | 13,257.1 | 1.06× slower |
| stack: rank 3, bool, contiguous, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 40,266.7 | 42,566.6 | 1.06× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 12,542.9 | 13,257.1 | 1.06× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 12,542.9 | 13,242.9 | 1.06× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 22,740.0 | 24,000.0 | 1.06× slower |
| argmin: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 512 × 9 | 5,238.1 | 5,519.0 | 1.05× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 12,585.7 | 13,257.1 | 1.05× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 12,600.0 | 13,257.1 | 1.05× slower |
| concatenate: rank 4, float64, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 9,671.5 | 10,169.0 | 1.05× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,585.7 | 13,228.6 | 1.05× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 12,614.3 | 13,257.1 | 1.05× slower |
| concatenate: rank 4, int64, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 9,678.5 | 10,169.5 | 1.05× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,600.0 | 13,228.6 | 1.05× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 12,614.3 | 13,242.9 | 1.05× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 40,700.0 | 42,566.6 | 1.05× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 12,642.9 | 13,214.3 | 1.05× slower |
| argmin: axis=0, width 9, float64, packed, periodic **NumPy wins** | 512 × 9 | 5,176.2 | 5,409.5 | 1.05× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,671.4 | 13,214.3 | 1.04× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,685.7 | 13,214.3 | 1.04× slower |
| argmin: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 512 × 8 | 4,704.2 | 4,895.8 | 1.04× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 22,800.0 | 23,720.0 | 1.04× slower |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 6,806.0 | 7,076.7 | 1.04× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 13,160.0 | 13,680.0 | 1.04× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 12,742.9 | 13,242.8 | 1.04× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 12,742.9 | 13,242.8 | 1.04× slower |
| argmin: axis=0, width 4, float64, stepped, periodic **NumPy wins** | 4,097 × 4 | 18,283.3 | 19,000.0 | 1.04× slower |
| argmin: axis=0, width 9, float64, packed, periodic **NumPy wins** | 4,097 × 9 | 40,400.0 | 41,966.7 | 1.04× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 20,160.0 | 20,940.0 | 1.04× slower |
| norm: rank 1, int64, reversed, axis=None, ord=2 **NumPy wins** | 35,937 elements | 30,680.0 | 31,860.0 | 1.04× slower |
| argmin: axis=0, width 4, float64, stepped, irregular **NumPy wins** | 4,097 × 4 | 18,283.3 | 18,983.3 | 1.04× slower |
| argmax: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 4,097 × 32 | 164,700.0 | 171,000.0 | 1.04× slower |
| argmin: axis=0, width 9, float64, packed, irregular **NumPy wins** | 4,097 × 9 | 40,466.7 | 42,000.0 | 1.04× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 12,757.1 | 13,228.6 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.8 | 79.5 | 1.04× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 9,066.0 | 9,388.7 | 1.04× slower |
| argmin: axis=0, width 64, float64, packed, irregular **NumPy wins** | 512 × 64 | 44,466.6 | 45,966.7 | 1.03× slower |
| argmin: axis=0, width 9, float64, packed, irregular **NumPy wins** | 512 × 9 | 5,223.8 | 5,400.0 | 1.03× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 13,240.0 | 13,680.0 | 1.03× slower |
| hstack: rank 4, bool, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 9,378.0 | 9,685.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 76.7 | 79.2 | 1.03× slower |
| argmin: axis=0, width 8, float64, packed, periodic **NumPy wins** | 512 × 8 | 4,708.3 | 4,858.3 | 1.03× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 25,500.0 | 26,300.0 | 1.03× slower |
| argmin: axis=0, width 32, float64, packed, periodic **NumPy wins** | 4,097 × 32 | 172,833.4 | 178,033.3 | 1.03× slower |
| argmax: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 4,097 × 8 | 35,166.7 | 36,200.0 | 1.03× slower |
| argmax: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 4,097 × 8 | 35,233.3 | 36,233.3 | 1.03× slower |
| argmin: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 512 × 8 | 4,783.3 | 4,916.7 | 1.03× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 41,266.7 | 42,400.0 | 1.03× slower |
| argmin: axis=0, width 32, float64, packed, irregular **NumPy wins** | 4,097 × 32 | 174,433.4 | 179,100.0 | 1.03× slower |
| add: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 60,094.0 | 61,660.0 | 1.03× slower |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 9,783.0 | 10,037.7 | 1.03× slower |
| argmin: axis=0, width 8, float64, packed, irregular **NumPy wins** | 512 × 8 | 4,720.8 | 4,841.7 | 1.03× slower |
| argmin: axis=0, width 9, float64, stepped, irregular **NumPy wins** | 512 × 9 | 5,300.0 | 5,409.5 | 1.02× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,800.0 | 15,100.0 | 1.02× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,820.0 | 15,120.0 | 1.02× slower |
| arcsinh **NumPy wins** | 1,024 elements | 6,721.8 | 6,851.3 | 1.02× slower |
| multiply: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 61,628.0 | 62,758.0 | 1.02× slower |
| concatenate: rank 3, int64, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 | 2,971.0 | 3,017.5 | 1.02× slower |
| arccos **NumPy wins** | 1,024 elements | 4,287.2 | 4,349.5 | 1.01× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first **NumPy wins** | 512 × 9 | 4,757.1 | 4,823.8 | 1.01× slower |
| log10 **NumPy wins** | 1,024 elements | 4,796.3 | 4,861.5 | 1.01× slower |
| Temporary arrays: add **NumPy wins** | 35,937 × 3, float64, matrix/matrix | 48,107.0 | 48,754.0 | 1.01× slower |
| argmin: axis=0, width 9, float64, stepped, periodic **NumPy wins** | 512 × 9 | 5,338.1 | 5,409.5 | 1.01× slower |
| norm: rank 1, int64, contiguous, axis=None, ord=2 **NumPy wins** | 35,937 elements | 31,420.0 | 31,840.0 | 1.01× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first **NumPy wins** | 512 × 9 | 4,752.4 | 4,814.3 | 1.01× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first **NumPy wins** | 512 × 9 | 4,671.4 | 4,728.6 | 1.01× slower |
| divide: rank 3, column divisor, in-place **NumPy wins** | 1,000 × 100 × 3, float64 | 271,006.0 | 274,112.0 | 1.01× slower |
| Arguments: rollaxis start **NumPy wins** | 8 × 1 × 3, float64 | 572.7 | 579.0 | 1.01× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first **NumPy wins** | 512 × 9 | 4,685.7 | 4,733.3 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 6,880.5 | 6,947.6 | 1.01× slower |
| argmax: axis=0, width 4, float64, stepped, periodic **NumPy wins** | 4,097 × 4 | 18,233.4 | 18,400.0 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 6,886.0 | 6,943.8 | 1.01× slower |
| argmax: axis=0, width 4, float64, stepped, irregular **NumPy wins** | 4,097 × 4 | 18,266.7 | 18,416.7 | 1.01× slower |
| argmin: axis=0, width 32, float64, stepped, irregular **NumPy wins** | 512 × 32 | 22,950.0 | 23,066.6 | 1.01× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,100.0 | 15,160.0 | 1.00× slower |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 403.2 | 404.8 | 1.00× slower |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 407.0 | 408.5 | 1.00× slower |
| Output reuse: invert **Below 2.0×** | 99 × 331, int64, column-major input and output | 5,543.3 | 5,562.2 | 1.00× slower |
| argmin: axis=0, width 64, float64, packed, periodic **NumPy wins** | 512 × 64 | 44,533.4 | 44,666.7 | 1.00× slower |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 7,124.7 | 7,133.7 | 1.00× slower |
| argmax: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 512 × 9 | 5,209.5 | 5,214.3 | 1.00× slower |
| argmax: axis=0, width 9, float64, packed, periodic **NumPy wins** | 4,097 × 9 | 40,400.0 | 40,433.4 | 1.00× slower |
| Arguments: rollaxis start | 512 × 1 × 3, float64 | 590.0 | 590.0 | same speed |
| fmax: paired column views, reversed, allocate | 35,937 rows, parent width 3, float64 | 15,140.0 | 15,140.0 | same speed |
| argmax: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 40,533.3 | 40,533.3 | same speed |
| argmax: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 40,466.7 | 40,466.7 | same speed |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 498,891.5 | 498,741.7 | 1.00× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.1 | 499.9 | 1.00× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 40,500.0 | 40,466.7 | 1.00× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,219.0 | 5,214.3 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 51.1 | 51.0 | 1.00× faster |
| fmin: paired column views, reversed, allocate | 35,937 rows, parent width 3, float64 | 15,140.0 | 15,100.0 | 1.00× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 4,691.7 | 4,679.2 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 51.1 | 50.9 | 1.00× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 4,814.3 | 4,795.2 | 1.00× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 4,809.5 | 4,790.5 | 1.00× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,218.0 | 7,184.5 | 1.00× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 35,266.7 | 35,100.0 | 1.00× faster |
| Output reuse: bitwise and **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,344.9 | 8,302.3 | 1.01× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,252.4 | 5,219.0 | 1.01× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,104.2 | 10,038.7 | 1.01× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 4,752.4 | 4,719.0 | 1.01× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,238.0 | 7,185.5 | 1.01× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 504,748.0 | 500,903.3 | 1.01× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 4,766.7 | 4,728.6 | 1.01× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,478.2 | 4,442.2 | 1.01× faster |
| sinh | 1,024 elements | 4,937.0 | 4,896.7 | 1.01× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,154.7 | 5,106.0 | 1.01× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,138.3 | 6,075.2 | 1.01× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 84,950.0 | 84,078.0 | 1.01× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 7,041.3 | 6,967.2 | 1.01× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 4,861.9 | 4,809.5 | 1.01× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,460.3 | 4,409.7 | 1.01× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 4,916.7 | 4,850.0 | 1.01× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 35,333.4 | 34,833.3 | 1.01× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,499.9 | 6,400.0 | 1.02× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 7,153.0 | 7,033.5 | 1.02× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 4,800.0 | 4,719.0 | 1.02× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 4,871.4 | 4,785.7 | 1.02× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 4,933.3 | 4,845.8 | 1.02× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,314.3 | 5,219.0 | 1.02× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 408.5 | 401.0 | 1.02× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 3,195.0 | 3,136.0 | 1.02× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 4,814.3 | 4,723.8 | 1.02× faster |
| log1p | 1,024 elements | 4,861.0 | 4,769.0 | 1.02× faster |
| divide: rank 2, column divisor, in-place | 100,000 × 3, float64 | 279,950.0 | 274,248.0 | 1.02× faster |
| arctan2 | 1,024 elements | 8,685.8 | 8,494.9 | 1.02× faster |
| arcsin | 1,024 elements | 4,253.0 | 4,149.7 | 1.02× faster |
| stack: rank 3, bool, inner step, axis=3 | 4,097 × 3 × 5 | 43,666.7 | 42,566.6 | 1.03× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 44,900.0 | 43,766.7 | 1.03× faster |
| log2 | 1,024 elements | 3,137.5 | 3,058.3 | 1.03× faster |
| 2D reflected remainder | 48 × 64 int64, contiguous, scalar 17 | 3,900.1 | 3,800.0 | 1.03× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,162.5 | 8,925.0 | 1.03× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 28,320.0 | 27,580.0 | 1.03× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 4,379.2 | 4,261.5 | 1.03× faster |
| minimum | 35,937 × 1, float64 | 9,301.5 | 9,049.2 | 1.03× faster |
| log | 1,024 elements | 3,172.0 | 3,081.2 | 1.03× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 23,116.7 | 22,450.0 | 1.03× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 11,342.7 | 10,995.8 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 200.7 | 194.5 | 1.03× faster |
| divide: rank 3, same shape, allocate | 1,000 × 100 × 3, float64 | 86,656.0 | 83,946.0 | 1.03× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 363,433.3 | 352,000.0 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 5,464.7 | 5,292.7 | 1.03× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 176,166.6 | 170,433.4 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.1 | 8,900.0 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 8,800.1 | 1.03× faster |
| divide: rank 3, same shape, in-place | 1,000 × 100 × 3, float64 | 99,944.0 | 96,610.0 | 1.03× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 4,131.5 | 3,992.5 | 1.03× faster |
| expm1 | 1,024 elements | 2,983.5 | 2,882.0 | 1.04× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 158,720.0 | 153,240.0 | 1.04× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 413.5 | 399.0 | 1.04× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,428.6 | 5,238.1 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 10,900.1 | 1.04× faster |
| Output reuse: sum Boolean rows **Below 2.0×** | 512 × 64, bool | 10,998.0 | 10,605.8 | 1.04× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 4,536.5 | 4,373.0 | 1.04× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 17,000.0 | 16,380.0 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,199.9 | 7,900.2 | 1.04× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,891.7 | 4,712.5 | 1.04× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 500,486.3 | 481,621.2 | 1.04× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 4,110.0 | 3,950.0 | 1.04× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 179,400.0 | 172,333.4 | 1.04× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 4,497.8 | 4,320.3 | 1.04× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 374,800.0 | 360,000.0 | 1.04× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 9,387.5 | 9,012.5 | 1.04× faster |
| arctan | 1,024 elements | 3,684.8 | 3,533.0 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,550.0 | 11,050.0 | 1.05× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 397.7 | 380.3 | 1.05× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 5,004.8 | 4,781.0 | 1.05× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 5,000.0 | 4,776.2 | 1.05× faster |
| exp | 1,024 elements | 2,321.7 | 2,217.7 | 1.05× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 23,250.0 | 22,200.0 | 1.05× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 398.7 | 380.5 | 1.05× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 186,466.6 | 177,700.0 | 1.05× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 24,000.0 | 22,866.7 | 1.05× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 4,720.8 | 4,495.8 | 1.05× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 38,900.0 | 37,033.3 | 1.05× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 4,947.6 | 4,709.5 | 1.05× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 4,947.6 | 4,709.5 | 1.05× faster |
| Output reuse: clip **Below 2.0×** | 512 × 3, float64 | 2,244.8 | 2,134.0 | 1.05× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 44,800.0 | 42,566.6 | 1.05× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 4,097 × 9 | 20,633.3 | 19,600.0 | 1.05× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 4,097 × 9 | 20,633.4 | 19,600.0 | 1.05× faster |
| Output reuse: sqrt **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,655.3 | 10,106.8 | 1.05× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,800.1 | 6,450.0 | 1.05× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 83,900.0 | 79,568.0 | 1.05× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 40,400.0 | 38,300.0 | 1.05× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 505,581.5 | 478,733.8 | 1.06× faster |
| logical and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,574.0 | 9,064.0 | 1.06× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 9,562.5 | 9,050.0 | 1.06× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 9,300.0 | 8,800.0 | 1.06× faster |
| cos | 1,024 elements | 2,848.7 | 2,694.2 | 1.06× faster |
| logical and: rank 1, same shape, allocate | 300,000, bool | 9,500.0 | 8,984.0 | 1.06× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 9,400.0 | 8,887.5 | 1.06× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 4,097 × 9 | 20,733.3 | 19,600.0 | 1.06× faster |
| sin | 1,024 elements | 4,132.7 | 3,897.7 | 1.06× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 9,375.0 | 8,837.5 | 1.06× faster |
| logical and: rank 2, same shape, allocate | 100,000 × 3, bool | 9,582.0 | 9,032.0 | 1.06× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 3,195.0 | 3,011.5 | 1.06× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 7,415.3 | 6,982.5 | 1.06× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 9,144.5 | 8,601.0 | 1.06× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 4,097 × 9 | 20,466.7 | 19,233.4 | 1.06× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 4,097 × 9 | 20,900.0 | 19,633.3 | 1.06× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 85,158.0 | 79,918.0 | 1.07× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 4,804.2 | 4,500.0 | 1.07× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 14,651.7 | 13,716.9 | 1.07× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,399.8 | 8,800.1 | 1.07× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 4,097 × 9 | 20,566.7 | 19,233.4 | 1.07× faster |
| Array method: tolist | 3 elements | 104.4 | 97.6 | 1.07× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,450.0 | 7,900.1 | 1.07× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 7,472.5 | 6,985.0 | 1.07× faster |
| sin out **Below 2.0×** | 512 elements | 2,740.0 | 2,560.0 | 1.07× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,489.0 | 3,259.8 | 1.07× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, int64 | 85,100.0 | 79,492.0 | 1.07× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,860.0 | 13,880.0 | 1.07× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 7,575.5 | 7,074.5 | 1.07× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 4,097 × 9 | 20,600.0 | 19,233.4 | 1.07× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,680.0 | 13,700.0 | 1.07× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 708.2 | 659.8 | 1.07× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 40,466.7 | 37,666.7 | 1.07× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 7,498.7 | 6,974.2 | 1.08× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 6,221.0 | 5,781.0 | 1.08× faster |
| 2D reflected remainder | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 3,900.1 | 1.08× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,666.7 | 5,261.9 | 1.08× faster |
| tan | 1,024 elements | 3,770.9 | 3,501.2 | 1.08× faster |
| stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 9,762.5 | 9,062.5 | 1.08× faster |
| stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 9,762.5 | 9,062.5 | 1.08× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 9,000.1 | 1.08× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,244.0 | 3,005.3 | 1.08× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 4,097 × 9 | 20,733.3 | 19,200.0 | 1.08× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 45,400.0 | 42,033.4 | 1.08× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 45,333.3 | 41,966.7 | 1.08× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 23,966.7 | 22,166.6 | 1.08× faster |
| stack: rank 3, bool, inner step, axis=0 | 4,097 × 3 × 5 | 39,866.7 | 36,866.7 | 1.08× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, float64 | 88,208.0 | 81,388.0 | 1.08× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 27,100.0 | 24,980.0 | 1.08× faster |
| minimum: paired column views, reversed, allocate | 35,937 rows, parent width 3, float64 | 15,060.0 | 13,860.0 | 1.09× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 15,260.0 | 14,040.0 | 1.09× faster |
| Contour: bound column add | 10,000 × 2, float64 | 2,435.0 | 2,240.0 | 1.09× faster |
| Arguments: asarray copy | 8 × 3, float64 | 92.0 | 84.5 | 1.09× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 23,250.0 | 21,333.3 | 1.09× faster |
| maximum: paired column views, reversed, allocate | 35,937 rows, parent width 3, float64 | 14,980.0 | 13,740.0 | 1.09× faster |
| Array method: tobytes | 3 elements | 84.4 | 77.4 | 1.09× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,945.5 | 6,363.6 | 1.09× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 417.0 | 382.0 | 1.09× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, int64 | 87,862.0 | 80,384.0 | 1.09× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 1,005.7 | 919.5 | 1.09× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,379.5 | 9,488.5 | 1.09× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 4,933.3 | 4,500.0 | 1.10× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 6,388.5 | 5,826.0 | 1.10× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 473.5 | 431.8 | 1.10× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 419.5 | 382.0 | 1.10× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 32,760.0 | 29,800.0 | 1.10× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,343.5 | 9,400.5 | 1.10× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 415.5 | 377.5 | 1.10× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,831.5 | 93,400.3 | 1.10× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 4,958.3 | 4,500.0 | 1.10× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 421.0 | 382.0 | 1.10× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 415.0 | 376.5 | 1.10× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 415.0 | 376.5 | 1.10× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 7,227.3 | 6,554.6 | 1.10× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 415.5 | 376.5 | 1.10× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,239.5 | 45,497.0 | 1.10× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 3,903.5 | 3,534.5 | 1.10× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 422.0 | 382.0 | 1.10× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 3,897.0 | 3,527.0 | 1.10× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,332.3 | 2,109.2 | 1.11× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 422.5 | 382.0 | 1.11× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 422.0 | 381.5 | 1.11× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 26,880.0 | 24,300.0 | 1.11× faster |
| Arguments: ravel multi index modes | 512 elements | 2,290.0 | 2,070.0 | 1.11× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,209.0 | 93,252.3 | 1.11× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 423.0 | 382.0 | 1.11× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 7,118.2 | 6,427.3 | 1.11× faster |
| divide: rank 2, column divisor, in-place | 2,048 × 3, float64 | 6,154.0 | 5,544.0 | 1.11× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 24,780.0 | 22,320.0 | 1.11× faster |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 15,400.0 | 13,840.0 | 1.11× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,963.6 | 6,245.4 | 1.11× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,349.2 | 2,104.6 | 1.12× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 45,833.3 | 40,966.7 | 1.12× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 40,266.7 | 35,966.7 | 1.12× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, int64 | 89,794.0 | 80,204.0 | 1.12× faster |
| stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 25,766.7 | 23,000.0 | 1.12× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 24,720.0 | 22,000.0 | 1.12× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,373.8 | 2,109.2 | 1.13× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,181.8 | 6,372.7 | 1.13× faster |
| Arguments: array copy | 8 × 3, float64 | 94.5 | 83.7 | 1.13× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 7,336.4 | 6,500.0 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,279.7 | 48,801.0 | 1.13× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, float64 | 1,824.0 | 1,610.0 | 1.13× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,162.5 | 8,087.5 | 1.13× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 7,400.0 | 6,527.3 | 1.13× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, int64 | 90,900.0 | 80,160.0 | 1.13× faster |
| stack: rank 2, bool, inner step, axis=0 | 4,097 × 3 | 9,312.5 | 8,200.0 | 1.14× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 7,172.7 | 6,309.1 | 1.14× faster |
| Column-major output: square | 128 × 256, float64, transposed | 5,842.0 | 5,136.2 | 1.14× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,872.9 | 2,525.0 | 1.14× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,870.8 | 2,522.9 | 1.14× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,872.9 | 2,520.8 | 1.14× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,879.2 | 2,525.0 | 1.14× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 43,933.4 | 38,466.6 | 1.14× faster |
| divide: rank 1, same shape, allocate | 300,000, float64 | 92,894.0 | 81,262.0 | 1.14× faster |
| Output reuse: negative **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,583.1 | 4,881.7 | 1.14× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,326.2 | 2,033.8 | 1.14× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 24,820.0 | 21,700.0 | 1.14× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 40,333.3 | 35,233.3 | 1.14× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 46,466.7 | 40,533.3 | 1.15× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,739.0 | 3,261.0 | 1.15× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 438.0 | 382.0 | 1.15× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 272,434.5 | 237,373.5 | 1.15× faster |
| Output reuse: square **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,535.1 | 4,819.7 | 1.15× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 7,381.8 | 6,427.3 | 1.15× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,036.0 | 3,512.0 | 1.15× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,080.0 | 15,720.0 | 1.15× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 46,000.0 | 39,966.6 | 1.15× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 24,900.0 | 21,600.0 | 1.15× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 196,260.0 | 169,520.0 | 1.16× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,347.7 | 2,027.7 | 1.16× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 95.0 | 1.16× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,074.5 | 3,518.0 | 1.16× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,100.0 | 15,620.0 | 1.16× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 195,780.0 | 168,820.0 | 1.16× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,834.0 | 2,439.5 | 1.16× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,931.3 | 2,522.9 | 1.16× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,935.4 | 2,525.0 | 1.16× faster |
| Output reuse: divide: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, float64 | 90,412.0 | 77,704.0 | 1.16× faster |
| Array method: reshape | 1,024 elements | 151.1 | 129.9 | 1.16× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 917,833.4 | 788,466.7 | 1.16× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,890.9 | 5,918.2 | 1.16× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,862.5 | 2,454.2 | 1.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 699.9 | 600.0 | 1.17× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, int64 | 94,122.0 | 80,682.0 | 1.17× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.1 | 600.0 | 1.17× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,299.9 | 7,099.9 | 1.17× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 27,100.0 | 23,166.6 | 1.17× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 46,100.0 | 39,400.0 | 1.17× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,384.6 | 2,036.9 | 1.17× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 439,595.8 | 374,628.2 | 1.17× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,858.3 | 2,435.4 | 1.17× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 192.5 | 163.8 | 1.18× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,881.3 | 2,450.0 | 1.18× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 849.9 | 1.18× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,848.5 | 1,570.1 | 1.18× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 240,762.5 | 204,426.7 | 1.18× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 444,202.8 | 376,967.7 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 161.0 | 136.5 | 1.18× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 241,422.3 | 204,636.0 | 1.18× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,499.9 | 7,200.1 | 1.18× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 449.5 | 380.5 | 1.18× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 452.0 | 382.5 | 1.18× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,856.7 | 1,570.1 | 1.18× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 450.0 | 380.5 | 1.18× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 441,813.3 | 373,457.7 | 1.18× faster |
| Array protocol: reversed | 3 int64 elements | 215.4 | 182.1 | 1.18× faster |
| stack: rank 3, bool, inner step, axis=0 | 576 × 3 × 5 | 7,100.0 | 6,000.0 | 1.18× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 450.5 | 380.5 | 1.18× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 450.0 | 380.0 | 1.18× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 451.0 | 380.5 | 1.19× faster |
| Array method: tolist | 1,024 elements | 11,700.5 | 9,869.1 | 1.19× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 450.0 | 379.5 | 1.19× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 449.5 | 379.0 | 1.19× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,891.7 | 2,433.3 | 1.19× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,951.0 | 1,641.7 | 1.19× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 448.5 | 377.0 | 1.19× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,462.5 | 7,950.0 | 1.19× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 449.0 | 377.0 | 1.19× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 449.0 | 377.0 | 1.19× faster |
| arange: integer step | 10,000 elements | 2,019.0 | 1,694.7 | 1.19× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 449.5 | 377.0 | 1.19× faster |
| Array method: transpose | 1,024 elements | 177.0 | 148.3 | 1.19× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 16,620.0 | 13,920.0 | 1.19× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,597.8 | 3,010.0 | 1.20× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 2,690.0 | 2,250.0 | 1.20× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 455.0 | 380.5 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 120.3 | 100.5 | 1.20× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,933.3 | 2,450.0 | 1.20× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 457.5 | 381.5 | 1.20× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.1 | 1.20× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.1 | 1.20× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 360.0 | 300.0 | 1.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 499.9 | 1.20× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,537.5 | 7,937.5 | 1.20× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,341.5 | 1,943.1 | 1.21× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 413.0 | 342.5 | 1.21× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,958.3 | 2,452.1 | 1.21× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 414.5 | 343.5 | 1.21× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,338.5 | 1,935.4 | 1.21× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,983.8 | 1,639.2 | 1.21× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 17,120.0 | 14,140.0 | 1.21× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,349.2 | 1,935.4 | 1.21× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,360.0 | 1,943.1 | 1.21× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 48,800.0 | 40,166.7 | 1.21× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 23,520.0 | 19,320.0 | 1.22× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 50,833.3 | 41,666.7 | 1.22× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,369.2 | 1,941.5 | 1.22× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 50,900.0 | 41,700.0 | 1.22× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 27,400.0 | 22,433.3 | 1.22× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 51,066.7 | 41,766.7 | 1.22× faster |
| Column-major output: greater equal | 99 × 331, float64, transposed | 8,579.2 | 7,010.4 | 1.22× faster |
| Arguments: identity dtype | 512 × 512, int64 | 19,900.0 | 16,255.0 | 1.22× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,370.8 | 1,935.4 | 1.22× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 51,133.3 | 41,733.3 | 1.23× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,360.0 | 14,980.0 | 1.23× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 272,793.8 | 222,352.2 | 1.23× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 9,812.5 | 7,987.5 | 1.23× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 468.0 | 380.0 | 1.23× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 3,956,300.1 | 3,209,366.6 | 1.23× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,300.0 | 14,820.0 | 1.23× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 291,252.2 | 235,664.8 | 1.24× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 35,440.0 | 28,600.0 | 1.24× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, int64 | 100,084.0 | 80,566.0 | 1.24× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 9,937.5 | 7,987.5 | 1.24× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,227.3 | 5,809.1 | 1.24× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,308.0 | 8,279.0 | 1.25× faster |
| Contour: fill rows | 40 × 2, float64 | 456.5 | 366.5 | 1.25× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 477.5 | 382.5 | 1.25× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,187.3 | 4,151.6 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 499.9 | 400.0 | 1.25× faster |
| Output reuse: bitwise xor **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,346.3 | 6,678.0 | 1.25× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.1 | 400.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.1 | 400.0 | 1.25× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 212,240.0 | 169,720.0 | 1.25× faster |
| divide: rank 2, same shape, allocate | 2,048 × 3, float64 | 2,056.0 | 1,644.0 | 1.25× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 23,200.0 | 18,540.0 | 1.25× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 7,223.0 | 5,771.5 | 1.25× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 7,222.2 | 5,759.7 | 1.25× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,014.0 | 1,604.0 | 1.26× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 2,054.5 | 1,635.5 | 1.26× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 249,943.8 | 198,859.2 | 1.26× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,847.4 | 1,469.1 | 1.26× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,852.6 | 1,470.1 | 1.26× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 214,820.0 | 170,400.0 | 1.26× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 7,336.3 | 5,818.2 | 1.26× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 23,080.0 | 18,300.0 | 1.26× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,504.7 | 2,776.3 | 1.26× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 480.5 | 380.5 | 1.26× faster |
| Column-major output: invert | 99 × 331, int64, transposed | 5,832.1 | 4,613.4 | 1.26× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 4,429.0 | 3,502.0 | 1.26× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 361.8 | 286.0 | 1.26× faster |
| Array method: ravel | 1,024 elements | 100.6 | 79.4 | 1.27× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,838.0 | 6,970.8 | 1.27× faster |
| Array method: ravel | 3 elements | 100.4 | 79.2 | 1.27× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 251,740.0 | 198,220.0 | 1.27× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,866.0 | 1,469.1 | 1.27× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 5,335.0 | 4,200.0 | 1.27× faster |
| Array method: transpose | 3 elements | 187.5 | 147.5 | 1.27× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 7,303.3 | 5,743.7 | 1.27× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 413.5 | 325.0 | 1.27× faster |
| minimum | 512 × 1, float64 | 462.0 | 362.8 | 1.27× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 414.0 | 325.0 | 1.27× faster |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 413.5 | 324.5 | 1.27× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 487.5 | 382.5 | 1.27× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 414.5 | 325.0 | 1.28× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,853.6 | 1,451.5 | 1.28× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,849.5 | 1,447.4 | 1.28× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,852.6 | 1,449.5 | 1.28× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 414.5 | 324.0 | 1.28× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 414.5 | 324.0 | 1.28× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,883.5 | 1,472.2 | 1.28× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,854.6 | 1,449.5 | 1.28× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 27,540.0 | 21,520.0 | 1.28× faster |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 415.5 | 324.5 | 1.28× faster |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 415.5 | 324.5 | 1.28× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 7,536.4 | 5,881.8 | 1.28× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,858.8 | 1,450.5 | 1.28× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,020.0 | 1,576.0 | 1.28× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 415.5 | 324.0 | 1.28× faster |
| Contour: column slice add | 1,000 × 2, float64 | 807.5 | 629.5 | 1.28× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 415.0 | 323.5 | 1.28× faster |
| isclose | 128 × 128, strided float64, broadcast column | 50,942.5 | 39,678.0 | 1.28× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 416.0 | 324.0 | 1.28× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 415.5 | 323.5 | 1.28× faster |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 417.5 | 325.0 | 1.28× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,022.0 | 1,574.0 | 1.28× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 23,600.0 | 18,360.0 | 1.29× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,472.7 | 5,809.1 | 1.29× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 7,572.7 | 5,881.8 | 1.29× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,864.9 | 1,448.5 | 1.29× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 417.5 | 323.5 | 1.29× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 492.5 | 380.5 | 1.29× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,970.0 | 8,469.5 | 1.30× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 11,000.0 | 8,480.5 | 1.30× faster |
| Output reuse: maximum **Below 2.0×** | 512 × 3, float64 | 873.2 | 672.3 | 1.30× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 4,803.0 | 3,695.0 | 1.30× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 4,798.0 | 3,689.5 | 1.30× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,688.6 | 2,066.5 | 1.30× faster |
| allclose | 128 × 128, strided float64, broadcast column | 51,734.0 | 39,718.5 | 1.30× faster |
| Arguments: unravel index order | 512 coordinates, F order | 1,645.0 | 1,260.0 | 1.31× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 260,463.7 | 199,298.2 | 1.31× faster |
| Arguments: astype copy | 8 × 3, float64 | 104.0 | 79.5 | 1.31× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 6,799.9 | 1.31× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 499.0 | 380.5 | 1.31× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 61,066.7 | 46,533.4 | 1.31× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 2,310.5 | 1,759.0 | 1.31× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 316.5 | 240.7 | 1.31× faster |
| Array method: reshape | 3 elements | 150.7 | 114.6 | 1.31× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 697,780.0 | 530,600.0 | 1.32× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 317.7 | 241.5 | 1.32× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,359.2 | 19,264.5 | 1.32× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,310.0 | 38,958.8 | 1.32× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 28,320.0 | 21,480.0 | 1.32× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 457.5 | 347.0 | 1.32× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,834.7 | 35,487.2 | 1.32× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 55,200.0 | 41,799.9 | 1.32× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 463.5 | 350.5 | 1.32× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 6,950.0 | 1.32× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,997.2 | 4,527.0 | 1.32× faster |
| Output reuse: minimum **Below 2.0×** | 512 × 3, float64 | 890.8 | 671.5 | 1.33× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 55,466.7 | 41,800.0 | 1.33× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 55,500.0 | 41,800.0 | 1.33× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 6,700.1 | 1.33× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 1,909.3 | 1,436.7 | 1.33× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,350.4 | 1,015.4 | 1.33× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 289.0 | 217.3 | 1.33× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 4,470.5 | 3,359.5 | 1.33× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 462.5 | 347.5 | 1.33× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 1,922.2 | 1,443.7 | 1.33× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 467.5 | 351.0 | 1.33× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 1,277,633.3 | 959,166.7 | 1.33× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 60,300.0 | 45,266.6 | 1.33× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,181.2 | 19,620.3 | 1.33× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 60,733.3 | 45,500.0 | 1.33× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 465.5 | 348.5 | 1.34× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 297,022.0 | 222,324.3 | 1.34× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 466.0 | 348.5 | 1.34× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 6,800.1 | 1.34× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 265,812.7 | 198,583.5 | 1.34× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 468.5 | 350.0 | 1.34× faster |
| Column-major output: greater | 99 × 331, float64, transposed | 8,590.8 | 6,406.6 | 1.34× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 6,175.0 | 4,600.0 | 1.34× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,654.5 | 6,445.5 | 1.34× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,663.6 | 6,445.5 | 1.34× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 710,720.0 | 528,200.0 | 1.35× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 471.0 | 350.0 | 1.35× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,416.3 | 1,051.3 | 1.35× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 731.2 | 542.8 | 1.35× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 6,200.0 | 4,600.0 | 1.35× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 472.5 | 350.5 | 1.35× faster |
| arange: integer step float dtype | 10,000 elements | 3,411.5 | 2,530.3 | 1.35× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 310.8 | 230.3 | 1.35× faster |
| subtract: rank 2, same shape, in-place | 100,000 × 3, float64 | 97,506.0 | 72,148.0 | 1.35× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 4,410.5 | 3,263.3 | 1.35× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 474.0 | 350.5 | 1.35× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 442.3 | 327.0 | 1.35× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,486.8 | 2,576.5 | 1.35× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 474.5 | 350.5 | 1.35× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 229,247.5 | 169,315.0 | 1.35× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 474.0 | 350.0 | 1.35× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 4,548.5 | 3,358.3 | 1.35× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 8,836.3 | 6,518.2 | 1.36× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 4,515,433.3 | 3,329,966.7 | 1.36× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 294.2 | 216.8 | 1.36× faster |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 295.3 | 217.0 | 1.36× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 4,097 × 3 × 9 | 138,633.3 | 101,866.7 | 1.36× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 8,863.6 | 6,509.1 | 1.36× faster |
| Output reuse: divide: rank 1, same shape, separate **Below 2.0×** | 300,000, float64 | 110,164.0 | 80,834.0 | 1.36× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 3,537.5 | 2,595.0 | 1.36× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,197.8 | 6,004.9 | 1.37× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 355.0 | 260.0 | 1.37× faster |
| stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 6,437.5 | 4,712.5 | 1.37× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 4,604.0 | 3,367.0 | 1.37× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 6,375.0 | 4,650.0 | 1.37× faster |
| Contour: same column | 40 × 2, float64 | 162.0 | 118.0 | 1.37× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 495.5 | 360.5 | 1.37× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 435,480.0 | 316,720.0 | 1.37× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 489.5 | 356.0 | 1.37× faster |
| stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 6,487.5 | 4,712.5 | 1.38× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 6,412.5 | 4,650.0 | 1.38× faster |
| float64 | scalar 3 | 109.0 | 79.0 | 1.38× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 321.2 | 232.8 | 1.38× faster |
| float64 | scalar 1,024 | 108.7 | 78.7 | 1.38× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 492.5 | 356.5 | 1.38× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 453.2 | 328.0 | 1.38× faster |
| Arguments: ravel multi index modes | 8 elements | 658.8 | 476.5 | 1.38× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 495.0 | 357.5 | 1.38× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 495.0 | 357.5 | 1.38× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 234,300.0 | 168,940.0 | 1.39× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 495.5 | 357.0 | 1.39× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 204,839.3 | 147,568.0 | 1.39× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 4,766.7 | 3,433.3 | 1.39× faster |
| Output reuse: divide **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,174.8 | 5,883.6 | 1.39× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 17,112.8 | 12,311.0 | 1.39× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 497.5 | 357.5 | 1.39× faster |
| multiply: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,400.0 | 1,006.0 | 1.39× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 249,900.0 | 179,500.0 | 1.39× faster |
| arange: descending float | 10,000 elements | 3,494.0 | 2,498.3 | 1.40× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 498.5 | 356.0 | 1.40× faster |
| arange: fractional step | 10,000 elements | 3,497.5 | 2,496.3 | 1.40× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 500.0 | 356.5 | 1.40× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 24,860.0 | 17,711.5 | 1.40× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 500.5 | 356.5 | 1.40× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 238,865.7 | 169,771.8 | 1.41× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 503.0 | 357.0 | 1.41× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 4,646.7 | 3,290.8 | 1.41× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 504.5 | 357.0 | 1.41× faster |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,200.8 | 5,800.6 | 1.41× faster |
| add: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,422.0 | 1,004.0 | 1.42× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 227,420.0 | 160,400.0 | 1.42× faster |
| subtract: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,402.0 | 988.0 | 1.42× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 4,045.8 | 2,850.0 | 1.42× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 269.8 | 190.0 | 1.42× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 3,880.0 | 2,730.0 | 1.42× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 242,021.8 | 169,792.3 | 1.43× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 4,062.5 | 2,841.7 | 1.43× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 286.8 | 200.5 | 1.43× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,363.6 | 6,545.4 | 1.43× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,363.6 | 6,545.4 | 1.43× faster |
| negative | 1,024 elements | 441.4 | 307.8 | 1.43× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,150.1 | 800.0 | 1.44× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,050.0 | 2,816.7 | 1.44× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, float64, column-major input and output | 326.8 | 227.0 | 1.44× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 9,536.4 | 6,618.2 | 1.44× faster |
| Contour: minimum identical | 10,000 elements | 2,510.0 | 1,740.0 | 1.44× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 60,500.0 | 41,900.0 | 1.44× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 9,545.5 | 6,609.1 | 1.44× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 24,892.5 | 17,216.0 | 1.45× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 2,110.3 | 1,459.3 | 1.45× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 4,966.7 | 3,433.3 | 1.45× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 74,233.3 | 51,233.3 | 1.45× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 74,233.4 | 51,200.0 | 1.45× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 74,433.4 | 51,333.3 | 1.45× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 74,500.1 | 51,300.0 | 1.45× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 4,748.5 | 3,269.7 | 1.45× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 21,270.0 | 14,645.0 | 1.45× faster |
| Column-major output: sqrt | 99 × 331, float64, transposed | 10,948.2 | 7,533.3 | 1.45× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 74,633.3 | 51,300.0 | 1.45× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 271.8 | 186.5 | 1.46× faster |
| Contour: isfinite all | 16,384 elements | 2,975.0 | 2,041.7 | 1.46× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 326.0 | 223.3 | 1.46× faster |
| Arguments: ones dtype | 512 × 3, int64 | 920.0 | 630.0 | 1.46× faster |
| iterable | 1,024 elements | 110.7 | 75.7 | 1.46× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 74,933.4 | 51,233.3 | 1.46× faster |
| zeros | 1,024 elements | 245.5 | 167.6 | 1.46× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,095.8 | 2,791.7 | 1.47× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 249,717.8 | 170,141.3 | 1.47× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,598,460.0 | 1,088,920.0 | 1.47× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,424.0 | 1,650.5 | 1.47× faster |
| Contour: minimum identical | 16,384 elements | 4,066.7 | 2,766.7 | 1.47× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 44,166.7 | 30,000.0 | 1.47× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 44,366.7 | 30,133.3 | 1.47× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,199.9 | 7,600.1 | 1.47× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 447.5 | 303.5 | 1.47× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 449.0 | 304.5 | 1.47× faster |
| iterable | 3 elements | 111.0 | 75.2 | 1.48× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 448.5 | 304.0 | 1.48× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 448.5 | 304.0 | 1.48× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 448.0 | 303.5 | 1.48× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 233,680.0 | 158,240.0 | 1.48× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 449.0 | 304.0 | 1.48× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 448.5 | 303.5 | 1.48× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 233,580.0 | 158,060.0 | 1.48× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 448.5 | 303.0 | 1.48× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 450.0 | 304.0 | 1.48× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 448.0 | 302.5 | 1.48× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,554.4 | 5,773.7 | 1.48× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 449.0 | 303.0 | 1.48× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 450.0 | 303.5 | 1.48× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 450.0 | 303.5 | 1.48× faster |
| Output reuse: multiply **Below 2.0×** | 15 × 9, float64, column-major input and output | 330.5 | 222.7 | 1.48× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 193.0 | 130.0 | 1.48× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 462.5 | 311.5 | 1.48× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 450.0 | 303.0 | 1.49× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 449.5 | 302.5 | 1.49× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 450.5 | 303.0 | 1.49× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 139,467.5 | 93,738.8 | 1.49× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 808,460.0 | 543,380.0 | 1.49× faster |
| Arguments: empty dtype | 8 × 3, int64 | 190.5 | 128.0 | 1.49× faster |
| Contour: add tuple in-place | 36 × 2, float64 | 791.0 | 531.0 | 1.49× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 7,699.9 | 1.49× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 2,987.7 | 2,000.0 | 1.49× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,618.7 | 69,342.5 | 1.49× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 626,580.0 | 419,300.0 | 1.49× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 2,970.8 | 1,987.7 | 1.49× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 255.7 | 171.0 | 1.50× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 76,733.3 | 51,300.0 | 1.50× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 139,654.0 | 93,304.8 | 1.50× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 76,800.0 | 51,300.0 | 1.50× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 29,120.0 | 19,420.0 | 1.50× faster |
| stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 4,900.0 | 3,266.7 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 400.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.1 | 600.0 | 1.50× faster |
| Contour: add tuple in-place | 40 × 2, float64 | 799.5 | 532.5 | 1.50× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 4,654.6 | 3,100.0 | 1.50× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 3,001.5 | 1,998.5 | 1.50× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 2,986.2 | 1,987.7 | 1.50× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 2,981.5 | 1,984.6 | 1.50× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 468.0 | 311.5 | 1.50× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 451.5 | 300.5 | 1.50× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 4,700.0 | 3,127.3 | 1.50× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 2,987.7 | 1,987.7 | 1.50× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 2,987.7 | 1,987.7 | 1.50× faster |
| Output reuse: assign int to bool **Below 2.0×** | 576 elements | 351.8 | 234.0 | 1.50× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 2,986.2 | 1,984.6 | 1.50× faster |
| Arguments: allclose atol | 512 × 3, float64 | 13,140.0 | 8,730.0 | 1.51× faster |
| divide: rank 2, same shape, allocate | 100,000 × 3, float64 | 122,748.0 | 81,540.0 | 1.51× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 77,333.3 | 51,333.3 | 1.51× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 2,990.8 | 1,983.1 | 1.51× faster |
| stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 4,909.1 | 3,254.5 | 1.51× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 352.3 | 233.0 | 1.51× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 332.0 | 219.5 | 1.51× faster |
| arange: integer step float dtype | 576 elements | 505.3 | 334.0 | 1.51× faster |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,481.5 | 3,622.9 | 1.51× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 7,604.8 | 5,023.8 | 1.51× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 7,604.8 | 5,023.8 | 1.51× faster |
| stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 4,927.3 | 3,254.5 | 1.51× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 2,998.5 | 1,980.0 | 1.51× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 7,633.3 | 5,033.3 | 1.52× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 7,614.3 | 5,019.0 | 1.52× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 7,623.8 | 5,023.8 | 1.52× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 214.7 | 141.5 | 1.52× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 3,007.7 | 1,981.5 | 1.52× faster |
| Column-major output: divide | 99 × 331, float64, transposed | 8,595.1 | 5,657.9 | 1.52× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 7,633.3 | 5,023.8 | 1.52× faster |
| Contour: add tuple in-place | 47 × 2, float64 | 815.5 | 536.5 | 1.52× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,000.0 | 6,563.6 | 1.52× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 78,333.3 | 51,400.0 | 1.52× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,009.1 | 6,563.6 | 1.52× faster |
| nvarray | 1,024 elements | 245.3 | 160.8 | 1.53× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 547.0 | 358.5 | 1.53× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 19,125.0 | 12,525.0 | 1.53× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 19,137.5 | 12,512.5 | 1.53× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 11,945.5 | 7,800.0 | 1.53× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 19,162.5 | 12,512.5 | 1.53× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 7,899.9 | 1.53× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 1,992.0 | 1,300.5 | 1.53× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 1,440.0 | 940.0 | 1.53× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 19,187.5 | 12,525.0 | 1.53× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,725.0 | 7,000.0 | 1.53× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,766.7 | 37,033.3 | 1.53× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 19,200.0 | 12,525.0 | 1.53× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 2,299.9 | 1,500.1 | 1.53× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 57,033.3 | 37,200.1 | 1.53× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 11,945.5 | 7,790.9 | 1.53× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 19,187.5 | 12,512.5 | 1.53× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 4,881.8 | 3,181.8 | 1.53× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 12,109.1 | 7,890.9 | 1.53× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,725.0 | 6,987.5 | 1.53× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,589.8 | 5,594.6 | 1.54× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 10,190.9 | 6,636.4 | 1.54× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,595.1 | 1,038.5 | 1.54× faster |
| Contour: add tuple in-place | 48 × 2, float64 | 816.5 | 531.5 | 1.54× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 56,333.3 | 36,666.7 | 1.54× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,233.3 | 36,600.0 | 1.54× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 10,200.0 | 6,636.4 | 1.54× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 12,000.0 | 7,800.0 | 1.54× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 649.9 | 1.54× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 56,333.4 | 36,600.0 | 1.54× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 56,333.4 | 36,600.0 | 1.54× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 2, float64 | 90,418.0 | 58,736.0 | 1.54× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 10,950.0 | 7,112.5 | 1.54× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 56,566.7 | 36,733.4 | 1.54× faster |
| Contour: add tuple in-place | 31 × 3, float64 | 800.0 | 519.5 | 1.54× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 56,466.6 | 36,666.7 | 1.54× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 4,872.7 | 3,163.6 | 1.54× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 56,433.3 | 36,633.3 | 1.54× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 13,264.5 | 8,604.5 | 1.54× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 56,600.0 | 36,700.0 | 1.54× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 12,145.5 | 7,872.7 | 1.54× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 56,633.3 | 36,700.0 | 1.54× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,633.3 | 36,699.9 | 1.54× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 19,562.5 | 12,675.0 | 1.54× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 56,766.7 | 36,766.6 | 1.54× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 7,919.0 | 5,128.6 | 1.54× faster |
| Contour: add tuple in-place | 32 × 3, float64 | 799.5 | 517.5 | 1.54× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 56,700.0 | 36,700.0 | 1.54× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 56,700.0 | 36,700.0 | 1.54× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,666.7 | 36,666.7 | 1.55× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 56,733.4 | 36,700.0 | 1.55× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 56,800.0 | 36,733.3 | 1.55× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 10,962.5 | 7,087.5 | 1.55× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 19,587.5 | 12,662.5 | 1.55× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 12,209.1 | 7,890.9 | 1.55× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 3,067.7 | 1,981.5 | 1.55× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 56,966.7 | 36,766.7 | 1.55× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 56,933.3 | 36,733.4 | 1.55× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 56,933.3 | 36,733.3 | 1.55× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 19,587.5 | 12,637.5 | 1.55× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 3,069.2 | 1,980.0 | 1.55× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,900.0 | 36,700.0 | 1.55× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 56,866.6 | 36,666.7 | 1.55× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 3,093.8 | 1,993.8 | 1.55× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 213,160.0 | 137,340.0 | 1.55× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 56,966.7 | 36,700.0 | 1.55× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 56,966.7 | 36,699.9 | 1.55× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 213,340.0 | 137,420.0 | 1.55× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 19,625.0 | 12,637.5 | 1.55× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 57,000.0 | 36,700.0 | 1.55× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 3,080.0 | 1,983.1 | 1.55× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,395.8 | 2,829.2 | 1.55× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,383.3 | 2,820.8 | 1.55× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 3,084.6 | 1,984.6 | 1.55× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 3,080.0 | 1,981.5 | 1.55× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 3,076.9 | 1,978.5 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 57,133.3 | 36,733.4 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 57,133.3 | 36,733.4 | 1.56× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 19,637.5 | 12,625.0 | 1.56× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 19,662.5 | 12,637.5 | 1.56× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 2,689.5 | 1,728.1 | 1.56× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 19,650.0 | 12,625.0 | 1.56× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 394,000.0 | 253,100.0 | 1.56× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 7,899.9 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 19,700.0 | 12,650.0 | 1.56× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 19,662.5 | 12,625.0 | 1.56× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 19,687.5 | 12,637.5 | 1.56× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 19,687.5 | 12,637.5 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 19,675.0 | 12,625.0 | 1.56× faster |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,301.6 | 5,323.3 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 19,712.5 | 12,637.5 | 1.56× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 4,331.5 | 2,775.5 | 1.56× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 303.2 | 194.3 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 3,113.8 | 1,993.8 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 19,700.0 | 12,612.5 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 19,725.0 | 12,625.0 | 1.56× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,203.7 | 5,250.3 | 1.56× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 543,966.7 | 347,500.0 | 1.57× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 19,750.0 | 12,612.5 | 1.57× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,111.5 | 1,348.3 | 1.57× faster |
| integer add | 1,024 elements, int64 | 497.8 | 317.6 | 1.57× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 13,512.0 | 8,617.0 | 1.57× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 8,014.3 | 5,109.5 | 1.57× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 19,862.5 | 12,625.0 | 1.57× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 15,949.7 | 10,136.5 | 1.57× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 459.5 | 292.0 | 1.57× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 19,850.0 | 12,612.5 | 1.57× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 69,680.0 | 44,260.0 | 1.57× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 2,648.5 | 1,681.5 | 1.58× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 460.0 | 292.0 | 1.58× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 461.0 | 292.5 | 1.58× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 554.0 | 351.5 | 1.58× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 4,429.0 | 2,808.0 | 1.58× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 461.5 | 292.5 | 1.58× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 19,887.5 | 12,600.0 | 1.58× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 461.0 | 292.0 | 1.58× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 19,912.5 | 12,612.5 | 1.58× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 8,052.4 | 5,100.0 | 1.58× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 463.0 | 293.0 | 1.58× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 19,912.5 | 12,600.0 | 1.58× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 1,507.7 | 953.8 | 1.58× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 3,109.2 | 1,966.2 | 1.58× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 3,107.7 | 1,964.6 | 1.58× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 19,937.5 | 12,600.0 | 1.58× faster |
| Contour: minimum identical | 4,096 elements | 1,177.1 | 743.8 | 1.58× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 13,120.0 | 8,290.0 | 1.58× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 570.0 | 359.5 | 1.59× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 12,527.3 | 7,900.0 | 1.59× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 464.0 | 292.5 | 1.59× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 3,121.5 | 1,967.7 | 1.59× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 12,709.1 | 8,009.1 | 1.59× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 309,120.0 | 194,720.0 | 1.59× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 464.5 | 292.5 | 1.59× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 12,545.5 | 7,900.0 | 1.59× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 4,566.7 | 2,875.0 | 1.59× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 4,575.0 | 2,879.2 | 1.59× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 2,215.0 | 1,393.7 | 1.59× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 12,727.3 | 8,000.0 | 1.59× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 47,633.3 | 29,933.3 | 1.59× faster |
| interp.periodic | 1,024 elements | 25,861.7 | 16,233.2 | 1.59× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 575.0 | 360.0 | 1.60× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 467.5 | 292.5 | 1.60× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 468.5 | 293.0 | 1.60× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 240.0 | 150.0 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 499.9 | 1.60× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 800.0 | 499.9 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 499.9 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 499.9 | 1.60× faster |
| nvarray | 3 elements | 134.9 | 84.3 | 1.60× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 8,214.3 | 5,128.6 | 1.60× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 468.5 | 292.5 | 1.60× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 564.0 | 351.5 | 1.60× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 2,700.5 | 1,682.5 | 1.61× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 86,566.7 | 53,933.4 | 1.61× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 86,600.0 | 53,900.0 | 1.61× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 470.0 | 292.5 | 1.61× faster |
| sqrt | 1,024 elements | 626.2 | 389.6 | 1.61× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 111,590.5 | 69,324.5 | 1.61× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 579.0 | 359.5 | 1.61× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 871,633.3 | 540,733.3 | 1.61× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 10,237.5 | 6,350.0 | 1.61× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 10,200.0 | 6,325.0 | 1.61× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 473.0 | 293.0 | 1.61× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 473.0 | 293.0 | 1.61× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 3,190.8 | 1,975.4 | 1.62× faster |
| abs | 1,024 elements | 429.9 | 265.6 | 1.62× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,520.0 | 5,264.0 | 1.62× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 310.5 | 191.8 | 1.62× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,310.5 | 809.0 | 1.62× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 3,187.7 | 1,967.7 | 1.62× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,521.5 | 5,256.5 | 1.62× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 3,204.6 | 1,975.4 | 1.62× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,172.7 | 5,036.4 | 1.62× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 3,190.8 | 1,966.2 | 1.62× faster |
| Output reuse: subtract **Below 2.0×** | 15 × 9, float64, column-major input and output | 328.2 | 202.3 | 1.62× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,163.6 | 5,027.3 | 1.62× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 16,918.5 | 10,415.0 | 1.62× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 10,137.5 | 6,237.5 | 1.63× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 6,765.5 | 4,160.0 | 1.63× faster |
| Column-major output: square | 99 × 331, float64, transposed | 5,824.6 | 3,579.7 | 1.63× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 3,195.4 | 1,963.1 | 1.63× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,588.7 | 1,589.5 | 1.63× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 28,847.5 | 17,694.0 | 1.63× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,959.8 | 1,200.0 | 1.63× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 281.7 | 172.5 | 1.63× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,195.3 | 1,342.3 | 1.64× faster |
| absolute | 1,024 elements | 434.5 | 265.6 | 1.64× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 899.9 | 549.9 | 1.64× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 577.0 | 352.5 | 1.64× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 258,880.0 | 158,100.0 | 1.64× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 10,237.5 | 6,250.0 | 1.64× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 3,218.5 | 1,963.1 | 1.64× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 8,363.6 | 5,100.0 | 1.64× faster |
| zeros | 3 elements | 134.6 | 82.1 | 1.64× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 259,820.0 | 158,400.0 | 1.64× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,954.3 | 1,191.4 | 1.64× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,952.3 | 1,189.8 | 1.64× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,955.1 | 1,190.6 | 1.64× faster |
| Arguments: empty dtype | 512 × 3, int64 | 230.0 | 140.0 | 1.64× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 50,933.3 | 31,000.0 | 1.64× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,684.2 | 1,633.3 | 1.64× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,390.9 | 4,490.9 | 1.65× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 330.0 | 200.5 | 1.65× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,962.5 | 1,192.2 | 1.65× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 2,268.3 | 1,377.5 | 1.65× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 2,120.8 | 1,287.0 | 1.65× faster |
| frombuffer.writable | 1,024 elements | 172.0 | 104.2 | 1.65× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,481.2 | 3,321.8 | 1.65× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 7,159.5 | 4,338.5 | 1.65× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 2,856.0 | 1,730.2 | 1.65× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 3, float64/float64 | 113,431.3 | 68,718.7 | 1.65× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 304.2 | 184.3 | 1.65× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 7,536.4 | 4,563.6 | 1.65× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 8,454.5 | 5,118.2 | 1.65× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 67,660.0 | 40,940.0 | 1.65× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 13,227.3 | 8,000.0 | 1.65× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,427.3 | 4,490.9 | 1.65× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,072.7 | 7,900.0 | 1.65× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 7,165.5 | 4,330.0 | 1.65× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,346.1 | 1,417.2 | 1.66× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,063.6 | 7,890.9 | 1.66× faster |
| empty | 3 elements | 136.0 | 82.1 | 1.66× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 2,527.2 | 1,526.2 | 1.66× faster |
| arange: bool | 1 elements | 217.0 | 131.0 | 1.66× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 1,513.8 | 913.8 | 1.66× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 13,272.7 | 7,990.9 | 1.66× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, int64, column-major input and output | 319.7 | 192.5 | 1.66× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 4,651.0 | 2,800.0 | 1.66× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 288.8 | 173.5 | 1.66× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 46,660.0 | 28,020.0 | 1.67× faster |
| integer operator.add | 1,024 elements, int64 | 505.2 | 303.3 | 1.67× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,984.8 | 1,191.4 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.1 | 300.1 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 14,884.5 | 8,929.8 | 1.67× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 1,998.7 | 1,197.0 | 1.67× faster |
| frombuffer.writable | 3 elements | 172.7 | 103.3 | 1.67× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 589.0 | 352.0 | 1.67× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 576 elements | 348.8 | 208.0 | 1.68× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 1,593.8 | 949.2 | 1.68× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 2,745.6 | 1,635.1 | 1.68× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 4,696.5 | 2,795.5 | 1.68× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 4,822.7 | 2,865.5 | 1.68× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,343.7 | 1,389.8 | 1.69× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 320.0 | 189.7 | 1.69× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,350.8 | 1,393.7 | 1.69× faster |
| Contour: add row in-place | 31 × 3, float64 | 575.5 | 341.0 | 1.69× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,347.7 | 1,390.6 | 1.69× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 2,756.1 | 1,631.6 | 1.69× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 324,579.5 | 191,971.0 | 1.69× faster |
| Arguments: isclose atol | 512 × 3, float64 | 11,890.0 | 7,030.0 | 1.69× faster |
| Contour: add row in-place | 32 × 3, float64 | 576.0 | 340.5 | 1.69× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,004.7 | 2,957.8 | 1.69× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,354.3 | 1,390.2 | 1.69× faster |
| integer minimum | 1,024 elements, int64 | 532.2 | 314.1 | 1.69× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,361.7 | 1,393.4 | 1.69× faster |
| Column-major output: multiply | 15 × 9, float64, transposed | 373.0 | 219.7 | 1.70× faster |
| integer maximum | 1,024 elements, int64 | 532.9 | 313.9 | 1.70× faster |
| Output reuse: negative **Below 2.0×** | 15 × 9, float64, column-major input and output | 297.7 | 175.2 | 1.70× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 7,754.6 | 4,563.6 | 1.70× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 4,097 × 3 | 7,087.5 | 4,162.5 | 1.70× faster |
| sin out **Below 2.0×** | 8 elements | 290.0 | 170.0 | 1.71× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 407.7 | 239.0 | 1.71× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 65,440.0 | 38,320.0 | 1.71× faster |
| arange: bool | 2 elements | 225.0 | 131.8 | 1.71× faster |
| Arguments: full dtype | 512 × 3, int64 | 940.0 | 550.0 | 1.71× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 2,586.5 | 1,513.2 | 1.71× faster |
| Output reuse: floor **Below 2.0×** | 15 × 9, float64, column-major input and output | 297.2 | 173.7 | 1.71× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 23,014.5 | 13,444.5 | 1.71× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,373.5 | 4,301.5 | 1.71× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 5,015.5 | 2,919.5 | 1.72× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 7,562.5 | 4,400.0 | 1.72× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,721.1 | 1,580.7 | 1.72× faster |
| frombuffer | 3 elements | 172.7 | 100.2 | 1.72× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 294.0 | 170.5 | 1.72× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 1,899.9 | 1,100.1 | 1.73× faster |
| integer floor divide | 3 elements, int64 | 264.4 | 153.1 | 1.73× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 38,660.0 | 22,380.0 | 1.73× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 8,100.2 | 1.73× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,560.9 | 1,481.3 | 1.73× faster |
| Column-major output: add | 16 × 8, float64, transposed | 371.8 | 215.0 | 1.73× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 8,500.2 | 1.73× faster |
| Column-major output: multiply | 99 × 331, float64, transposed | 8,618.8 | 4,982.9 | 1.73× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.1 | 8,200.1 | 1.73× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 259.0 | 149.2 | 1.74× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 256,880.0 | 147,900.0 | 1.74× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,745.6 | 1,580.7 | 1.74× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 3,171.4 | 1,823.8 | 1.74× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 2,738.6 | 1,573.7 | 1.74× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 257,400.0 | 147,880.0 | 1.74× faster |
| sqrt out **Below 2.0×** | 512 elements | 470.0 | 270.0 | 1.74× faster |
| Contour: add row in-place | 36 × 2, float64 | 581.5 | 334.0 | 1.74× faster |
| Column-major output: add | 15 × 9, float64, transposed | 383.8 | 220.3 | 1.74× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 19,121.5 | 10,972.0 | 1.74× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,350.0 | 4,215.5 | 1.74× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 490.0 | 281.0 | 1.74× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.1 | 8,600.1 | 1.74× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,124.8 | 4,656.0 | 1.75× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 490.0 | 280.5 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 693.7 | 396.9 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 699.9 | 400.0 | 1.75× faster |
| Arguments: full array fill | 8 × 3, float64 | 508.0 | 290.0 | 1.75× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 1,504.6 | 858.5 | 1.75× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 493.5 | 281.5 | 1.75× faster |
| Column-major output: subtract | 99 × 331, float64, transposed | 8,604.3 | 4,904.5 | 1.75× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 298.2 | 170.0 | 1.75× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 494.0 | 281.5 | 1.75× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 278,020.0 | 158,340.0 | 1.76× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,884.0 | 2,211.8 | 1.76× faster |
| frombuffer | 1,024 elements | 173.5 | 98.8 | 1.76× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,870.2 | 1,633.3 | 1.76× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 495.0 | 281.5 | 1.76× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 494.5 | 281.0 | 1.76× faster |
| Arguments: interp boundaries | 512 elements | 1,955.0 | 1,110.0 | 1.76× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 495.0 | 281.0 | 1.76× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 300.0 | 170.0 | 1.76× faster |
| arcsinh | 3 elements | 295.5 | 167.3 | 1.77× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 496.5 | 281.0 | 1.77× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 496.5 | 281.0 | 1.77× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 497.5 | 281.5 | 1.77× faster |
| Output reuse: amax **Below 2.0×** | 512 × 3, float64 | 9,274.0 | 5,246.5 | 1.77× faster |
| Contour: add row in-place | 40 × 2, float64 | 595.0 | 336.5 | 1.77× faster |
| Output reuse: divide **Below 2.0×** | 15 × 9, float64, column-major input and output | 319.2 | 180.5 | 1.77× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 50,660.0 | 28,640.0 | 1.77× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 526.8 | 297.8 | 1.77× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 7,762.5 | 4,387.5 | 1.77× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 40,533.3 | 22,900.0 | 1.77× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 496.5 | 280.5 | 1.77× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 498.5 | 281.5 | 1.77× faster |
| Output reuse: absolute **Below 2.0×** | 15 × 9, float64, column-major input and output | 300.8 | 169.7 | 1.77× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 499.0 | 281.5 | 1.77× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,889.5 | 1,629.8 | 1.77× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 1,005.5 | 567.0 | 1.77× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,100.0 | 620.0 | 1.77× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 383.0 | 215.8 | 1.78× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 500.0 | 281.5 | 1.78× faster |
| sinh | 3 elements | 290.0 | 163.3 | 1.78× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 318.0 | 179.0 | 1.78× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,536.3 | 4,804.4 | 1.78× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 576 elements | 1,155.5 | 650.3 | 1.78× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 86,500.0 | 48,660.0 | 1.78× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 341,549.2 | 192,054.7 | 1.78× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 500.0 | 281.0 | 1.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 973.4 | 546.9 | 1.78× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 721.1 | 404.7 | 1.78× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 19,872.0 | 11,152.0 | 1.78× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 576 elements | 1,153.0 | 647.0 | 1.78× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 19,907.5 | 11,163.5 | 1.78× faster |
| Contour: multiply float tuple | 36 × 2, float64 | 843.5 | 473.0 | 1.78× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 2,499.9 | 1,400.0 | 1.79× faster |
| 2D reflected subtraction | 48 × 64 int64, reversed, scalar 17 | 2,499.9 | 1,400.0 | 1.79× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 2,069.0 | 1,158.0 | 1.79× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 503.0 | 281.5 | 1.79× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,087.5 | 2,283.3 | 1.79× faster |
| Arguments: repeat counts | 8 × 3, float64 | 576.5 | 322.0 | 1.79× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,104.2 | 2,291.7 | 1.79× faster |
| logical and: rank 2, same shape, allocate | 2,048 × 3, bool | 430.0 | 240.0 | 1.79× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,017.0 | 567.0 | 1.79× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 51,180.0 | 28,520.0 | 1.79× faster |
| Column-major output: square | 15 × 9, float64, transposed | 339.0 | 188.7 | 1.80× faster |
| add | 1,024 elements | 499.1 | 277.8 | 1.80× faster |
| Contour: add row in-place | 47 × 2, float64 | 612.0 | 340.5 | 1.80× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 7,462.5 | 4,150.0 | 1.80× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,020.5 | 567.5 | 1.80× faster |
| Column-major output: less | 128 × 256, float64, transposed | 8,535.0 | 4,743.7 | 1.80× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 899.9 | 500.1 | 1.80× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 899.9 | 500.0 | 1.80× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 7,499.9 | 1.80× faster |
| Contour: multiply float tuple | 40 × 2, float64 | 855.5 | 475.0 | 1.80× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 68,420.0 | 37,980.0 | 1.80× faster |
| logical and: int64 / float scalar first | 576 elements | 1,164.2 | 646.3 | 1.80× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 382,700.0 | 212,320.0 | 1.80× faster |
| size | 1,024 elements | 185.3 | 102.7 | 1.80× faster |
| logical and: int64 / float scalar | 576 elements | 1,161.7 | 644.2 | 1.80× faster |
| arctan | 3 elements | 289.0 | 160.2 | 1.80× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 11,850.0 | 6,570.0 | 1.80× faster |
| empty | 1,024 elements | 158.5 | 87.9 | 1.80× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 1,629.2 | 903.1 | 1.80× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 1,570.0 | 870.0 | 1.80× faster |
| Contour: add row in-place | 48 × 2, float64 | 611.0 | 338.5 | 1.81× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 4,150.0 | 2,295.8 | 1.81× faster |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,363.3 | 4,623.3 | 1.81× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 304,044.7 | 167,928.5 | 1.81× faster |
| log1p | 3 elements | 291.5 | 161.0 | 1.81× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 75,400.0 | 41,633.4 | 1.81× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 721.1 | 398.0 | 1.81× faster |
| size | 3 elements | 185.2 | 102.2 | 1.81× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 1,930.7 | 1,065.5 | 1.81× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,698.0 | 6,998.5 | 1.81× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 16,230.0 | 8,945.0 | 1.81× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 1,720.0 | 947.7 | 1.81× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 407.0 | 224.0 | 1.82× faster |
| Contour: multiply float tuple | 47 × 2, float64 | 869.0 | 478.0 | 1.82× faster |
| ones | 1,024 elements | 780.0 | 428.7 | 1.82× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 405.0 | 222.5 | 1.82× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 576 × 3 | 2,757.9 | 1,514.0 | 1.82× faster |
| Column-major output: subtract | 15 × 9, float64, transposed | 369.5 | 202.7 | 1.82× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 3,043.9 | 1,670.2 | 1.82× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,338.3 | 734.2 | 1.82× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,153,980.0 | 632,960.0 | 1.82× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 7,612.5 | 4,175.0 | 1.82× faster |
| Contour: isfinite all | 10,000 elements | 2,025.0 | 1,110.0 | 1.82× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 3,038.6 | 1,664.9 | 1.83× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 51,880.0 | 28,420.0 | 1.83× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 75,966.7 | 41,600.0 | 1.83× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,387.3 | 759.5 | 1.83× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,700.0 | 7,499.9 | 1.83× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 530.0 | 290.0 | 1.83× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 510.0 | 279.0 | 1.83× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 3,161.9 | 1,728.6 | 1.83× faster |
| arcsin | 3 elements | 295.0 | 161.0 | 1.83× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.1 | 600.0 | 1.83× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 576 × 3 | 2,735.1 | 1,491.2 | 1.83× faster |
| integer remainder | 3 elements, int64 | 266.0 | 144.9 | 1.84× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,891.5 | 2,116.0 | 1.84× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 291.5 | 158.5 | 1.84× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 6,216.0 | 3,379.0 | 1.84× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 709.4 | 385.5 | 1.84× faster |
| Arguments: searchsorted right | 512 elements | 690.0 | 375.0 | 1.84× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 76,233.3 | 41,400.0 | 1.84× faster |
| integer mod | 3 elements, int64 | 266.6 | 144.7 | 1.84× faster |
| Contour: multiply float tuple | 31 × 3, float64 | 856.0 | 464.5 | 1.84× faster |
| Column-major output: square | 16 × 8, float64, transposed | 347.5 | 188.5 | 1.84× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 1,600.0 | 867.7 | 1.84× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 5,540.0 | 3,003.0 | 1.84× faster |
| Output reuse: invert **Below 2.0×** | 15 × 9, int64, column-major input and output | 295.3 | 160.0 | 1.85× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 899.2 | 487.2 | 1.85× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 1,395.5 | 756.0 | 1.85× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 3,490.5 | 1,890.5 | 1.85× faster |
| expm1 | 3 elements | 288.2 | 156.0 | 1.85× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,523.1 | 4,612.2 | 1.85× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 576 × 3 | 2,754.4 | 1,489.5 | 1.85× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 1,513.8 | 818.5 | 1.85× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,975.0 | 2,689.5 | 1.85× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 | 23,475.0 | 12,687.5 | 1.85× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 **Below 2.0×** | 4,097 elements | 4,233.3 | 2,287.5 | 1.85× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,709.7 | 2,004.2 | 1.85× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,812.5 | 2,600.0 | 1.85× faster |
| Contour: multiply float tuple | 32 × 3, float64 | 856.5 | 462.5 | 1.85× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 273,620.0 | 147,700.0 | 1.85× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 273,560.0 | 147,540.0 | 1.85× faster |
| Contour: multiply float tuple | 48 × 2, float64 | 877.5 | 473.0 | 1.86× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 5,483.5 | 2,955.5 | 1.86× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 | 23,575.0 | 12,700.0 | 1.86× faster |
| exp | 3 elements | 281.8 | 151.7 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,400.0 | 1.86× faster |
| subtract | 1,024 elements | 511.6 | 275.3 | 1.86× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 23,675.0 | 12,737.5 | 1.86× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 42,566.6 | 22,900.0 | 1.86× faster |
| arctan2 | 3 elements | 287.7 | 154.7 | 1.86× faster |
| square | 3 elements | 281.2 | 151.2 | 1.86× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,999.5 | 2,688.5 | 1.86× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 674,300.0 | 362,400.0 | 1.86× faster |
| arange: integer step | 576 elements | 477.0 | 256.2 | 1.86× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 23,750.0 | 12,750.0 | 1.86× faster |
| Output reuse: square **Below 2.0×** | 8 × 3, float64 | 212.7 | 114.0 | 1.87× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,306.2 | 1,233.9 | 1.87× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,075.0 | 2,179.2 | 1.87× faster |
| copysign | 1,024 elements | 742.2 | 396.7 | 1.87× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 135,632.0 | 72,442.0 | 1.87× faster |
| Array method: prod | 1,024 elements | 1,725.0 | 921.2 | 1.87× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 4,097 × 9 | 20,233.4 | 10,800.0 | 1.87× faster |
| log10 | 3 elements | 292.8 | 156.2 | 1.87× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 87,340.0 | 46,580.0 | 1.88× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,391.7 | 2,341.7 | 1.88× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,177.7 | 1,160.9 | 1.88× faster |
| Contour: minimum identical | 2,048 elements | 763.9 | 407.2 | 1.88× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,262.5 | 4,937.5 | 1.88× faster |
| multiply | 1,024 elements | 517.9 | 276.0 | 1.88× faster |
| Output reuse: amin **Below 2.0×** | 512 × 3, float64 | 9,277.7 | 4,939.8 | 1.88× faster |
| log2 | 3 elements | 281.7 | 150.0 | 1.88× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 374.8 | 199.5 | 1.88× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,837.5 | 2,575.0 | 1.88× faster |
| log | 3 elements | 282.7 | 150.5 | 1.88× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 43,433.3 | 23,100.0 | 1.88× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 400.7 | 213.0 | 1.88× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 2,414.5 | 1,282.0 | 1.88× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, int64 | 136,766.0 | 72,596.0 | 1.88× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 27,728,266.7 | 14,713,716.7 | 1.88× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 739.8 | 392.6 | 1.88× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,429.2 | 2,350.0 | 1.88× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,091.7 | 2,170.8 | 1.88× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 3, float64/float64 | 2,201.5 | 1,168.0 | 1.88× faster |
| arange: fractional step | 576 elements | 555.8 | 294.7 | 1.89× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 3,308.3 | 1,754.2 | 1.89× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 10,061.5 | 5,332.0 | 1.89× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, int64 | 137,922.0 | 73,070.0 | 1.89× faster |
| Output reuse: bitwise and **Below 2.0×** | 15 × 9, int64, column-major input and output | 321.0 | 170.0 | 1.89× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 79,800.0 | 42,233.4 | 1.89× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 **Below 2.0×** | 4,097 elements | 3,300.0 | 1,745.8 | 1.89× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 662.0 | 350.0 | 1.89× faster |
| Output reuse: bitwise or **Below 2.0×** | 15 × 9, int64, column-major input and output | 323.0 | 170.8 | 1.89× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,180.9 | 1,152.3 | 1.89× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 696.9 | 368.0 | 1.89× faster |
| 2D vector component-wise division | pre-existing rows | 279.9 | 147.7 | 1.89× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,179.7 | 1,149.6 | 1.90× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 43,566.7 | 22,966.6 | 1.90× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 325.5 | 171.0 | 1.90× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 3,291.7 | 1,729.2 | 1.90× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,407.2 | 7,568.0 | 1.90× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 540.2 | 283.8 | 1.90× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,141.7 | 2,175.0 | 1.90× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 771.1 | 404.7 | 1.91× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,145.8 | 2,175.0 | 1.91× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 4,097 × 3 × 3 | 20,533.3 | 10,766.7 | 1.91× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 3,441.7 | 1,804.2 | 1.91× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 321.7 | 168.5 | 1.91× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 1,401,166.7 | 733,600.0 | 1.91× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 **Below 2.0×** | 4,097 elements | 3,279.2 | 1,716.7 | 1.91× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,172.7 | 1,136.7 | 1.91× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,166.4 | 1,133.2 | 1.91× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,090.0 | 570.0 | 1.91× faster |
| arange: descending float | 576 elements | 561.8 | 293.8 | 1.91× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 4,097 × 3 × 3 | 20,600.0 | 10,766.7 | 1.91× faster |
| isinf | 1,024 elements | 453.0 | 236.7 | 1.91× faster |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,044.5 | 545.5 | 1.91× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,044.5 | 545.5 | 1.91× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,174.2 | 1,135.2 | 1.92× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 2,158.0 | 1,126.5 | 1.92× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 121,187.2 | 63,257.0 | 1.92× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 3,441.7 | 1,795.8 | 1.92× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 7,550.0 | 3,937.5 | 1.92× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 121,485.7 | 63,351.8 | 1.92× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 320.7 | 167.2 | 1.92× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 3,437.5 | 1,791.7 | 1.92× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,842.2 | 3,044.7 | 1.92× faster |
| degrees | 3 elements | 241.1 | 125.5 | 1.92× faster |
| rad2deg | 3 elements | 241.6 | 125.7 | 1.92× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 4,097 × 3 × 3 | 20,700.0 | 10,766.6 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,499.9 | 1,299.9 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.1 | 1,299.9 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 981.3 | 510.2 | 1.92× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 2,028.5 | 1,054.5 | 1.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 689.8 | 358.6 | 1.92× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 874.2 | 453.0 | 1.93× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 5,706.0 | 2,953.0 | 1.93× faster |
| isnan | 1,024 elements | 457.0 | 236.5 | 1.93× faster |
| Array method: flatten | 3 elements | 177.6 | 91.8 | 1.93× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 3,666.7 | 1,895.2 | 1.93× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 3,458.3 | 1,787.5 | 1.93× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 406.5 | 209.8 | 1.94× faster |
| 2D add with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 563.3 | 290.6 | 1.94× faster |
| Output reuse: equal **Below 2.0×** | 512 × 3, float64 | 737.5 | 380.5 | 1.94× faster |
| Column-major output: not equal | 99 × 331, float64, transposed | 8,563.6 | 4,417.3 | 1.94× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 4,097 × 3 × 3 | 20,833.3 | 10,733.3 | 1.94× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 200,676.5 | 103,374.8 | 1.94× faster |
| divmod | 1,024 elements | 7,923.2 | 4,081.4 | 1.94× faster |
| Output reuse: less **Below 2.0×** | 512 × 3, float64 | 740.2 | 381.3 | 1.94× faster |
| Column-major output: less equal | 99 × 331, float64, transposed | 8,547.1 | 4,399.2 | 1.94× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 3,461.9 | 1,781.0 | 1.94× faster |
| in-place floor divide | 1,024 elements | 1,750.0 | 899.9 | 1.94× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 4,684.2 | 2,408.8 | 1.94× faster |
| integer operator.power | 3 elements, int64 | 285.0 | 146.4 | 1.95× faster |
| Output reuse: greater equal **Below 2.0×** | 512 × 3, float64 | 742.8 | 381.2 | 1.95× faster |
| squared length | 128 values, packed bool | 207.5 | 106.5 | 1.95× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 378.0 | 194.0 | 1.95× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,229.7 | 1,143.8 | 1.95× faster |
| Output reuse: less equal **Below 2.0×** | 512 × 3, float64 | 742.8 | 381.0 | 1.95× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,551.8 | 795.5 | 1.95× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 776.2 | 397.7 | 1.95× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 12,227.3 | 6,263.6 | 1.95× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 404.3 | 207.0 | 1.95× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,230.9 | 1,142.2 | 1.95× faster |
| Output reuse: greater **Below 2.0×** | 512 × 3, float64 | 744.3 | 381.0 | 1.95× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 12,236.4 | 6,263.6 | 1.95× faster |
| Output reuse: not equal **Below 2.0×** | 512 × 3, float64 | 743.5 | 380.5 | 1.95× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,234.4 | 1,143.4 | 1.95× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 12,454.5 | 6,372.7 | 1.95× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 12,454.6 | 6,372.7 | 1.95× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 7, float64 | 163,038.0 | 83,396.0 | 1.95× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,039.0 | 1,042.5 | 1.96× faster |
| Output reuse: logical not **Below 2.0×** | 15 × 9, float64, column-major input and output | 344.3 | 176.0 | 1.96× faster |
| deg2rad | 3 elements | 240.1 | 122.7 | 1.96× faster |
| isscalar | 3 elements | 437.2 | 223.5 | 1.96× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,350.0 | 1,200.0 | 1.96× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 53,400.0 | 27,240.0 | 1.96× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,239.5 | 1,142.2 | 1.96× faster |
| isscalar | 1,024 elements | 437.8 | 223.3 | 1.96× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 410.5 | 209.3 | 1.96× faster |
| radians | 3 elements | 241.2 | 122.9 | 1.96× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,665.5 | 2,376.5 | 1.96× faster |
| empty like | 3 elements | 231.8 | 118.0 | 1.96× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 4,698.2 | 2,391.2 | 1.96× faster |
| fmin | 1,024 elements | 552.7 | 281.3 | 1.97× faster |
| fmax | 1,024 elements | 550.0 | 279.5 | 1.97× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,839.9 | 4,489.8 | 1.97× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,247.7 | 1,141.4 | 1.97× faster |
| Arguments: divmod partial out **Below 2.0×** | 8 × 3, float64 | 952.7 | 483.7 | 1.97× faster |
| Output reuse: bitwise xor **Below 2.0×** | 15 × 9, int64, column-major input and output | 355.5 | 180.5 | 1.97× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 731.6 | 371.1 | 1.97× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 9,837.5 | 4,987.5 | 1.97× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 733.6 | 371.1 | 1.98× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 44,633.3 | 22,566.6 | 1.98× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, int64 | 136,018.0 | 68,770.0 | 1.98× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,706.5 | 2,378.0 | 1.98× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 343.5 | 173.5 | 1.98× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 9, float64 | 210,222.0 | 106,126.0 | 1.98× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,700,440.0 | 858,300.0 | 1.98× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 272,660.0 | 137,400.0 | 1.98× faster |
| Output reuse: greater equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,331.5 | 4,194.2 | 1.99× faster |
| Output reuse: sign **Below 2.0×** | 512 × 3, float64 | 955.0 | 480.8 | 1.99× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,389.1 | 1,202.3 | 1.99× faster |
| square | 1,024 elements | 467.0 | 235.0 | 1.99× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 729.7 | 367.2 | 1.99× faster |
| 2D true divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 555.9 | 279.7 | 1.99× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 9,887.5 | 4,975.0 | 1.99× faster |
| full | 1,024 elements | 726.8 | 365.5 | 1.99× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 724.2 | 364.1 | 1.99× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 7,437.5 | 3,737.5 | 1.99× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 10,200.1 | 1.99× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 7,712.5 | 3,875.0 | 1.99× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 272,960.0 | 137,080.0 | 1.99× faster |
| Column-major output: add | 15 × 9, int64, transposed | 367.3 | 184.3 | 1.99× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,400.0 | 1,203.9 | 1.99× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 1,334.2 | 668.7 | 2.00× faster |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 2,017.2 | 1,010.9 | 2.00× faster |
| Output reuse: logical and **Below 2.0×** | 15 × 9, float64, column-major input and output | 377.3 | 189.0 | 2.00× faster |
| isfinite | 3 elements | 284.3 | 142.2 | 2.00× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 4,995.8 | 2,500.0 | 2.00× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 930,220.0 | 465,260.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.1 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,300.1 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 559.4 | 279.7 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,299.9 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,299.9 | 2.00× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 599.9 | 299.9 | 2.00× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 499.9 | 2.00× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 299.9 | 2.00× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 299.9 | 2.00× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 9,862.5 | 4,925.0 | 2.00× faster |
| ndim | 3 elements | 155.7 | 77.8 | 2.00× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 4,097 × 3 × 9 | 58,899.9 | 29,400.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,407.4 | 1,200.8 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,016.0 | 1,005.5 | 2.01× faster |
| ndim | 1,024 elements | 157.0 | 78.3 | 2.01× faster |
| Output reuse: isinf | 512 × 3, float64 | 390.8 | 194.8 | 2.01× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,411.7 | 1,202.0 | 2.01× faster |
| Column-major output: sqrt | 15 × 9, float64, transposed | 353.8 | 176.2 | 2.01× faster |
| Output reuse: isnan | 512 × 3, float64 | 389.0 | 193.8 | 2.01× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 4,970.8 | 2,475.0 | 2.01× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 735.5 | 366.0 | 2.01× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 741.8 | 368.7 | 2.01× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,402.0 | 1,193.7 | 2.01× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,200,100.0 | 596,140.0 | 2.01× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 4,097 × 9 | 20,200.0 | 10,033.3 | 2.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,350.0 | 10,100.2 | 2.01× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,425.8 | 1,203.9 | 2.01× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 4,691.2 | 2,328.1 | 2.02× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 363,632.3 | 180,439.5 | 2.02× faster |
| true divide | 1,024 elements | 513.1 | 254.6 | 2.02× faster |
| divide | 1,024 elements | 513.5 | 254.7 | 2.02× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 50,900.0 | 25,240.0 | 2.02× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 3,508.5 | 1,739.0 | 2.02× faster |
| Arguments: empty like shape | 8 × 3, float64 | 283.5 | 140.5 | 2.02× faster |
| Array method: copy | 1,024 elements | 366.9 | 181.8 | 2.02× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 376.5 | 186.5 | 2.02× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 367.3 | 181.7 | 2.02× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 4,698.2 | 2,324.6 | 2.02× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,203,320.0 | 594,940.0 | 2.02× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 5, float64 | 122,294.0 | 60,410.0 | 2.02× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 765.6 | 378.1 | 2.02× faster |
| Column-major output: absolute | 15 × 9, float64, transposed | 340.3 | 168.0 | 2.03× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 4,097 × 3 × 9 | 58,933.3 | 29,066.7 | 2.03× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 702.7 | 346.5 | 2.03× faster |
| sort | 16 × 64, bool, strided axis 0 | 15,145.0 | 7,465.5 | 2.03× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,296.9 | 1,131.2 | 2.03× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 4,097 × 3 × 9 | 58,966.7 | 29,033.3 | 2.03× faster |
| Contour: assign row | 40 × 2, float64 | 196.0 | 96.5 | 2.03× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,784.0 | 1,368.7 | 2.03× faster |
| Array method: copy | 3 elements | 177.2 | 87.1 | 2.03× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 1,624.6 | 798.5 | 2.03× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 3,423.8 | 1,680.9 | 2.04× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,233.5 | 4,532.5 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,800.1 | 5,299.9 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,800.1 | 5,299.9 | 2.04× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 4,595.8 | 2,254.2 | 2.04× faster |
| arange: float stop | 10,000 elements | 3,439.5 | 1,686.8 | 2.04× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,793.7 | 1,369.5 | 2.04× faster |
| Output reuse: fmin: paired column views, reversed, left | 512 rows, parent width 2, float64 | 1,157.0 | 567.0 | 2.04× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 4,583.3 | 2,245.8 | 2.04× faster |
| Array method: flatten | 1,024 elements | 370.8 | 181.6 | 2.04× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 4,097 × 3 × 9 | 59,133.4 | 28,966.6 | 2.04× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 7,587.5 | 3,712.5 | 2.04× faster |
| squeeze | 1 × 16 × 64 | 254.0 | 124.2 | 2.04× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 5,460.0 | 2,670.0 | 2.04× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,263.5 | 4,529.0 | 2.05× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 730.5 | 357.0 | 2.05× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 45,633.3 | 22,300.0 | 2.05× faster |
| maximum | 3 elements | 271.8 | 132.8 | 2.05× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 | 7,087.5 | 3,462.5 | 2.05× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 707.8 | 345.7 | 2.05× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 1,723.1 | 840.0 | 2.05× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 720.7 | 350.8 | 2.05× faster |
| signbit | 3 elements | 284.8 | 138.5 | 2.06× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 2,262.5 | 1,100.0 | 2.06× faster |
| arccos | 3 elements | 250.5 | 121.7 | 2.06× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 3,638.1 | 1,766.7 | 2.06× faster |
| minimum | 3 elements | 274.0 | 133.1 | 2.06× faster |
| Column-major output: less | 99 × 331, float64, transposed | 8,540.7 | 4,144.3 | 2.06× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 352.0 | 170.7 | 2.06× faster |
| Column-major output: negative | 15 × 9, float64, transposed | 342.7 | 166.2 | 2.06× faster |
| maximum | 1,024 elements | 512.8 | 248.0 | 2.07× faster |
| Column-major output: add | 16 × 8, int64, transposed | 374.0 | 180.8 | 2.07× faster |
| isinf | 3 elements | 289.3 | 139.8 | 2.07× faster |
| integer minimum | 3 elements, int64 | 265.0 | 127.9 | 2.07× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 51,480.0 | 24,840.0 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 2,667.2 | 1,286.7 | 2.07× faster |
| integer maximum | 3 elements, int64 | 265.4 | 128.0 | 2.07× faster |
| tan | 3 elements | 250.2 | 120.7 | 2.07× faster |
| sin | 3 elements | 249.7 | 120.4 | 2.07× faster |
| logical and | 3 elements | 272.0 | 131.1 | 2.07× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 685.9 | 330.5 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,699.9 | 1,300.1 | 2.08× faster |
| Array method: astype | 3 elements | 225.4 | 108.5 | 2.08× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 343.2 | 165.2 | 2.08× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 47,233.3 | 22,733.4 | 2.08× faster |
| minimum | 1,024 elements | 515.5 | 248.0 | 2.08× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 8,551.5 | 4,112.7 | 2.08× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.1 | 4,999.8 | 2.08× faster |
| nanmax | 1,024 elements, finite/NaN | 1,889.0 | 907.8 | 2.08× faster |
| Contour: bound column add | 1,000 × 2, float64 | 570.5 | 274.0 | 2.08× faster |
| sqrt out | 8 elements | 250.0 | 120.0 | 2.08× faster |
| isnan | 3 elements | 288.3 | 138.2 | 2.08× faster |
| right shift | 1,024 elements | 547.4 | 262.5 | 2.09× faster |
| Contour: multiply integer tuple | 40 × 2, float64 | 1,031.5 | 494.5 | 2.09× faster |
| Output reuse: logical or | 15 × 9, float64, column-major input and output | 382.5 | 183.2 | 2.09× faster |
| fmin.different | 1,024 elements | 530.7 | 254.2 | 2.09× faster |
| Contour: multiply integer tuple | 31 × 3, float64 | 1,048.0 | 502.0 | 2.09× faster |
| Contour: multiply integer tuple | 32 × 3, float64 | 1,042.0 | 499.0 | 2.09× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 727.7 | 348.4 | 2.09× faster |
| cos | 3 elements | 247.5 | 118.5 | 2.09× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 561.3 | 268.8 | 2.09× faster |
| Output reuse: less equal | 15 × 9, float64, column-major input and output | 351.0 | 168.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.1 | 2.09× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 51,140.0 | 24,460.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,099.9 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,099.9 | 2.09× faster |
| Contour: multiply integer tuple | 36 × 2, float64 | 1,034.5 | 494.5 | 2.09× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 90,100.0 | 43,066.7 | 2.09× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 344.3 | 164.5 | 2.09× faster |
| Output reuse: signbit | 512 × 3, float64 | 354.8 | 169.5 | 2.09× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 89,733.3 | 42,866.7 | 2.09× faster |
| Output reuse: multiply | 99 × 331, float64, column-major input and output | 8,181.5 | 3,904.0 | 2.10× faster |
| Contour: readonly view | 1,000 × 2, float64 | 195.0 | 93.0 | 2.10× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 742.2 | 353.9 | 2.10× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 612.0 | 291.7 | 2.10× faster |
| operator.divmod | 3 elements | 593.5 | 282.8 | 2.10× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.1 | 5,000.0 | 2.10× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 840.0 | 400.0 | 2.10× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 840.0 | 400.0 | 2.10× faster |
| Output reuse: copysign | 512 × 3, float64 | 942.3 | 448.2 | 2.10× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 566.8 | 269.5 | 2.10× faster |
| Arguments: unravel index order | 8 coordinates, F order | 697.0 | 331.2 | 2.10× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 1,972.7 | 936.4 | 2.11× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 3,385.7 | 1,604.8 | 2.11× faster |
| Column-major output: logical and | 15 × 9, float64, transposed | 388.2 | 184.0 | 2.11× faster |
| Output reuse: logical and | 99 × 331, float64, column-major input and output | 16,478.0 | 7,807.4 | 2.11× faster |
| in-place multiply | 1,024 elements | 950.1 | 449.9 | 2.11× faster |
| Column-major output: divide | 15 × 9, float64, transposed | 372.2 | 176.2 | 2.11× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 40,816.0 | 19,318.0 | 2.11× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 3,542.9 | 1,676.2 | 2.11× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 170.0 | 2.12× faster |
| fmax | 3 elements | 314.0 | 148.3 | 2.12× faster |
| Contour: multiply integer tuple | 47 × 2, float64 | 1,058.0 | 499.5 | 2.12× faster |
| Contour: readonly view | 36 × 2, float64 | 196.0 | 92.5 | 2.12× faster |
| Contour: readonly view | 100 × 2, float64 | 196.0 | 92.5 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 751.6 | 354.7 | 2.12× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,566.8 | 4,042.8 | 2.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,958.6 | 924.2 | 2.12× faster |
| Contour: readonly view | 12 × 2, float64 | 195.0 | 92.0 | 2.12× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 384.8 | 181.5 | 2.12× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 15,703.0 | 7,405.0 | 2.12× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 367.0 | 173.0 | 2.12× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 347.5 | 163.8 | 2.12× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 4,097 × 3 × 9 | 58,800.1 | 27,700.0 | 2.12× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 4,097 × 3 × 9 | 58,966.6 | 27,766.6 | 2.12× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 15,716.5 | 7,398.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,550.1 | 1,200.0 | 2.13× faster |
| Output reuse: invert | 512 × 3, int64 | 419.2 | 197.3 | 2.13× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 15,825.5 | 7,431.8 | 2.13× faster |
| nanmin | 1,024 elements, finite/NaN | 1,933.8 | 908.0 | 2.13× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 7,609.1 | 3,572.7 | 2.13× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 4,097 × 3 × 9 | 58,866.6 | 27,633.3 | 2.13× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,802.0 | 6,006.3 | 2.13× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,553.0 | 728.0 | 2.13× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 41,187.0 | 19,305.5 | 2.13× faster |
| Column-major output: negative | 99 × 331, float64, transposed | 5,881.6 | 2,756.2 | 2.13× faster |
| Column-major output: bitwise xor | 15 × 9, int64, transposed | 367.2 | 172.0 | 2.14× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 15,831.7 | 7,414.5 | 2.14× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 940.0 | 440.0 | 2.14× faster |
| Column-major output: bitwise and | 15 × 9, int64, transposed | 367.5 | 172.0 | 2.14× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 5, float64 | 139,422.0 | 65,250.0 | 2.14× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 1,558.0 | 729.0 | 2.14× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 350.8 | 164.0 | 2.14× faster |
| fmin | 3 elements | 318.2 | 148.7 | 2.14× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 7,645.5 | 3,572.7 | 2.14× faster |
| Contour: multiply integer tuple | 48 × 2, float64 | 1,060.5 | 495.5 | 2.14× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 7,881.8 | 3,681.8 | 2.14× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 2,462.5 | 1,150.0 | 2.14× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 7,827.3 | 3,654.6 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,335.9 | 1,090.6 | 2.14× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 577.3 | 269.5 | 2.14× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 59,066.7 | 27,566.7 | 2.14× faster |
| array | 3 elements | 233.9 | 109.1 | 2.14× faster |
| concatenate | 3 elements | 440.5 | 205.2 | 2.15× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,512.8 | 5,829.7 | 2.15× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,509.6 | 3,961.0 | 2.15× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 732.0 | 340.6 | 2.15× faster |
| Column-major output: less equal | 15 × 9, float64, transposed | 367.0 | 170.7 | 2.15× faster |
| Output reuse: degrees | 8 × 3, float64 | 229.0 | 106.5 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,037.9 | 947.7 | 2.15× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 16,846.7 | 7,831.2 | 2.15× faster |
| full like | 1,024 elements | 876.8 | 407.5 | 2.15× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 6,629.8 | 3,081.3 | 2.15× faster |
| hypot | 3 elements | 269.7 | 125.3 | 2.15× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,270.0 | 590.0 | 2.15× faster |
| arange: float dtype | 10,000 elements | 3,435.5 | 1,595.5 | 2.15× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 365.8 | 169.8 | 2.15× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 589.5 | 273.5 | 2.16× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,953.5 | 906.3 | 2.16× faster |
| Output reuse: equal | 15 × 9, float64, column-major input and output | 354.8 | 164.5 | 2.16× faster |
| Column-major output: equal | 15 × 9, float64, transposed | 367.7 | 170.5 | 2.16× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 343,280.0 | 159,120.0 | 2.16× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 277.3 | 128.5 | 2.16× faster |
| Output reuse: add | 99 × 331, float64, column-major input and output | 8,196.7 | 3,797.4 | 2.16× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 364.3 | 168.7 | 2.16× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 801.7 | 371.3 | 2.16× faster |
| result type | 1,024 elements | 151.6 | 70.2 | 2.16× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 367.3 | 170.0 | 2.16× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 354.0 | 163.7 | 2.16× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 369.8 | 171.0 | 2.16× faster |
| result type | 3 elements | 151.8 | 70.1 | 2.16× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,250.0 | 1,040.0 | 2.16× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,464.8 | 1,139.1 | 2.16× faster |
| Output reuse: not equal | 15 × 9, float64, column-major input and output | 354.5 | 163.7 | 2.16× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 367.2 | 169.5 | 2.17× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 251.2 | 116.0 | 2.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 753.1 | 347.7 | 2.17× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 649.9 | 300.0 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 1,200.0 | 2.17× faster |
| Column-major output: not equal | 15 × 9, float64, transposed | 368.5 | 170.0 | 2.17× faster |
| Column-major output: bitwise or | 15 × 9, int64, transposed | 372.8 | 171.7 | 2.17× faster |
| Column-major output: logical not | 15 × 9, float64, transposed | 365.3 | 168.3 | 2.17× faster |
| Output reuse: floor divide | 8 × 3, float64 | 588.5 | 271.0 | 2.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 713.7 | 328.5 | 2.17× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 339.3 | 156.0 | 2.17× faster |
| Column-major output: floor | 15 × 9, float64, transposed | 338.7 | 155.8 | 2.17× faster |
| integer divmod | 3 elements, int64 | 579.9 | 266.5 | 2.18× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,644.3 | 755.5 | 2.18× faster |
| mean: empty rows | 10,000 elements | 7,130.2 | 3,274.5 | 2.18× faster |
| Output reuse: fmax | 512 × 3, float64 | 787.5 | 361.5 | 2.18× faster |
| left shift | 1,024 elements | 530.5 | 243.5 | 2.18× faster |
| logical and: int64 / int scalar first | 10,000 elements | 6,674.5 | 3,062.0 | 2.18× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 354.3 | 162.5 | 2.18× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 365.8 | 167.7 | 2.18× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 551.2 | 252.7 | 2.18× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 2,290.0 | 1,050.0 | 2.18× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 6,702.8 | 3,073.2 | 2.18× faster |
| Column-major output: logical or | 15 × 9, float64, transposed | 403.5 | 185.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,928.9 | 884.4 | 2.18× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 2,163.6 | 990.9 | 2.18× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 374.0 | 171.2 | 2.18× faster |
| Output reuse: logical xor | 15 × 9, float64, column-major input and output | 397.8 | 182.0 | 2.19× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 745.3 | 341.0 | 2.19× faster |
| rint | 3 elements | 279.3 | 127.8 | 2.19× faster |
| Output reuse: greater | 15 × 9, float64, column-major input and output | 358.7 | 164.0 | 2.19× faster |
| logical and: int64 / int scalar | 10,000 elements | 6,721.5 | 3,071.5 | 2.19× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 707.0 | 322.7 | 2.19× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 512 × 3 × 9 | 8,671.4 | 3,957.2 | 2.19× faster |
| integer negative | 1,024 elements, int64 | 422.5 | 192.8 | 2.19× faster |
| Output reuse: fmin | 512 × 3, float64 | 786.0 | 358.5 | 2.19× faster |
| fromiter | 3 elements | 411.7 | 187.7 | 2.19× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 745.3 | 339.8 | 2.19× faster |
| operator.floordiv | 3 elements | 284.9 | 129.9 | 2.19× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 707.8 | 322.7 | 2.19× faster |
| Column-major output: invert | 15 × 9, int64, transposed | 339.0 | 154.5 | 2.19× faster |
| Column-major output: equal | 99 × 331, float64, transposed | 8,565.0 | 3,903.3 | 2.19× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 391.3 | 178.2 | 2.19× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 152,626.0 | 69,527.5 | 2.20× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 363.5 | 165.5 | 2.20× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, int64 | 137,236.0 | 62,452.0 | 2.20× faster |
| Output reuse: subtract | 99 × 331, float64, column-major input and output | 8,168.2 | 3,716.0 | 2.20× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 57,016.3 | 25,934.5 | 2.20× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,396.1 | 1,089.8 | 2.20× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 330.0 | 150.0 | 2.20× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 1,099.9 | 500.0 | 2.20× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 3,509.5 | 1,595.2 | 2.20× faster |
| Arguments: empty like shape | 512 × 3, float64 | 330.0 | 150.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,099.9 | 499.9 | 2.20× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 308.8 | 140.0 | 2.21× faster |
| copysign | 3 elements | 302.3 | 137.0 | 2.21× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 187,100.0 | 84,800.0 | 2.21× faster |
| integer negative | 3 elements, int64 | 244.5 | 110.8 | 2.21× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 367.2 | 166.4 | 2.21× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 187,860.0 | 85,120.0 | 2.21× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 268.7 | 121.7 | 2.21× faster |
| Output reuse: greater equal | 15 × 9, float64, column-major input and output | 365.0 | 165.2 | 2.21× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, int64 | 137,220.0 | 62,116.0 | 2.21× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 188,260.0 | 85,220.0 | 2.21× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 393.5 | 178.0 | 2.21× faster |
| operator.right shift | 1,024 elements | 560.1 | 253.3 | 2.21× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,944.0 | 879.3 | 2.21× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 280.2 | 126.8 | 2.21× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 751.6 | 339.8 | 2.21× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 376,080.0 | 170,020.0 | 2.21× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 359.0 | 162.2 | 2.21× faster |
| shape | 3 elements | 174.2 | 78.7 | 2.21× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,529.3 | 1,143.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,099.9 | 1,400.0 | 2.21× faster |
| bitwise not | 3 elements | 244.1 | 110.2 | 2.22× faster |
| Output reuse: Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 13,554.5 | 6,116.5 | 2.22× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, int64 | 136,462.0 | 61,578.0 | 2.22× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 136,846.0 | 61,746.0 | 2.22× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 720.3 | 325.0 | 2.22× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 703.5 | 317.2 | 2.22× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 556.3 | 250.8 | 2.22× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 776.6 | 350.0 | 2.22× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,538.7 | 1,143.8 | 2.22× faster |
| bitwise invert | 3 elements | 244.3 | 110.1 | 2.22× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,085.7 | 939.5 | 2.22× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 119,884,833.3 | 53,982,366.7 | 2.22× faster |
| Output reuse: less | 15 × 9, float64, column-major input and output | 361.0 | 162.5 | 2.22× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 136,094.0 | 61,242.0 | 2.22× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,538.3 | 1,142.2 | 2.22× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 339.5 | 152.7 | 2.22× faster |
| Column-major output: greater equal | 15 × 9, float64, transposed | 381.2 | 171.5 | 2.22× faster |
| Column-major output: less | 16 × 8, float64, transposed | 375.5 | 168.7 | 2.23× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 790.2 | 355.1 | 2.23× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 28,237.5 | 12,687.5 | 2.23× faster |
| Array method: readonly_view | 1,024 elements | 192.0 | 86.3 | 2.23× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 28,412.5 | 12,762.5 | 2.23× faster |
| empty like | 1,024 elements | 250.5 | 112.5 | 2.23× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 728.9 | 327.3 | 2.23× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,544.1 | 1,142.2 | 2.23× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 557.0 | 250.0 | 2.23× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,548.4 | 1,143.0 | 2.23× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 290.0 | 130.0 | 2.23× faster |
| Column-major output: less | 15 × 9, float64, transposed | 378.3 | 169.5 | 2.23× faster |
| Column-major output: greater | 15 × 9, float64, transposed | 380.5 | 170.5 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,186.7 | 979.7 | 2.23× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 1,077.0 | 482.5 | 2.23× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 56,220.0 | 25,180.0 | 2.23× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 711.7 | 318.8 | 2.23× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 557.0 | 249.2 | 2.24× faster |
| Array method: readonly_view | 3 elements | 192.3 | 86.0 | 2.24× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 512 × 3 × 9 | 8,814.3 | 3,942.9 | 2.24× faster |
| invert | 3 elements | 245.9 | 110.0 | 2.24× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 559.0 | 250.0 | 2.24× faster |
| Arguments: interp period | 512 elements | 11,295.0 | 5,050.0 | 2.24× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 280.8 | 125.5 | 2.24× faster |
| shape | 1,024 elements | 174.0 | 77.7 | 2.24× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 727.3 | 325.0 | 2.24× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 377.8 | 168.7 | 2.24× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,345.6 | 2,387.7 | 2.24× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 4, float64 | 109,244.0 | 48,772.0 | 2.24× faster |
| trunc | 3 elements | 280.0 | 125.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,250.0 | 2.24× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 5,541.2 | 2,470.1 | 2.24× faster |
| Output reuse: absolute | 99 × 331, float64, column-major input and output | 5,528.2 | 2,464.1 | 2.24× faster |
| isfinite | 1,024 elements | 441.5 | 196.8 | 2.24× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,416.3 | 6,869.2 | 2.24× faster |
| Contour: isfinite all | 4,096 elements | 1,183.3 | 527.1 | 2.25× faster |
| bitwise or | 1,024 elements | 489.9 | 218.1 | 2.25× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 512 × 3 × 9 | 8,857.1 | 3,942.9 | 2.25× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,350.1 | 600.0 | 2.25× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 793.0 | 352.3 | 2.25× faster |
| Column-major output: add | 99 × 331, float64, transposed | 8,575.6 | 3,810.3 | 2.25× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 4,585.5 | 2,037.0 | 2.25× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 364.7 | 162.0 | 2.25× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 562.9 | 250.0 | 2.25× faster |
| ones like | 1,024 elements | 1,029.0 | 457.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 373.0 | 165.6 | 2.25× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 382.3 | 169.5 | 2.26× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,986.7 | 879.7 | 2.26× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 739.5 | 327.3 | 2.26× faster |
| rint | 1,024 elements | 472.8 | 209.2 | 2.26× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 720.3 | 318.8 | 2.26× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 8,548.6 | 3,782.2 | 2.26× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 104,080.5 | 46,047.0 | 2.26× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 553.5 | 244.8 | 2.26× faster |
| argsort | 16 × 64, bool, strided axis 0 | 16,145.7 | 7,139.2 | 2.26× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 92,733.3 | 41,000.0 | 2.26× faster |
| unravel index | 3 elements | 546.3 | 241.5 | 2.26× faster |
| Output reuse: add | 32,768 elements, packed float64 | 8,158.4 | 3,605.3 | 2.26× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 919.0 | 406.0 | 2.26× faster |
| Column-major output: bitwise and | 99 × 331, int64, transposed | 8,584.8 | 3,790.4 | 2.26× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 796.5 | 351.6 | 2.27× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 3, float64 | 102,186.0 | 45,078.0 | 2.27× faster |
| integer absolute | 1,024 elements, int64 | 435.0 | 191.9 | 2.27× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 100,700.0 | 44,400.0 | 2.27× faster |
| integer abs | 1,024 elements, int64 | 435.2 | 191.8 | 2.27× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,898.6 | 2,598.3 | 2.27× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 558.2 | 245.7 | 2.27× faster |
| Output reuse: radians | 8 × 3, float64 | 225.5 | 99.3 | 2.27× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 5,490.7 | 2,416.4 | 2.27× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,045.2 | 4,858.7 | 2.27× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 863,034.3 | 379,412.2 | 2.27× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,256.6 | 991.4 | 2.28× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,526.3 | 1,109.3 | 2.28× faster |
| round.decimals | 3 elements | 1,545.0 | 678.3 | 2.28× faster |
| Arguments: array dtype | 8 × 3, int64 | 1,659.0 | 728.3 | 2.28× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 4,097 × 3 × 3 | 20,433.4 | 8,966.7 | 2.28× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 13,840.5 | 6,072.0 | 2.28× faster |
| Array method: min | 1,024 elements | 528.8 | 231.6 | 2.28× faster |
| Arguments: transpose axes | 8 × 3, float64 | 346.5 | 151.8 | 2.28× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 99,080.0 | 43,380.0 | 2.28× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 512 × 3 × 3 | 3,176.2 | 1,390.5 | 2.28× faster |
| integer subtract | 1,024 elements, int64 | 491.7 | 215.3 | 2.28× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,029.5 | 888.0 | 2.29× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 35,439.0 | 15,506.0 | 2.29× faster |
| around.decimals | 3 elements | 1,553.7 | 679.8 | 2.29× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 210.0 | 2.29× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 93,166.6 | 40,733.3 | 2.29× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 93,100.0 | 40,700.0 | 2.29× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 512 × 3 × 3 | 3,171.4 | 1,385.7 | 2.29× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 4,097 × 3 × 3 | 20,533.3 | 8,966.7 | 2.29× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 829,380.0 | 362,100.0 | 2.29× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 4,097 × 3 × 3 | 20,466.7 | 8,933.3 | 2.29× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 843.4 | 368.0 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 551.6 | 240.6 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 721.9 | 314.8 | 2.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 761.3 | 332.0 | 2.29× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 22,297.0 | 9,721.5 | 2.29× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,911.5 | 833.3 | 2.29× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 512 × 3 × 9 | 9,014.3 | 3,928.6 | 2.29× faster |
| transpose | 1 × 3 | 289.8 | 126.3 | 2.30× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 5,832.3 | 2,540.6 | 2.30× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 5,482.9 | 2,388.0 | 2.30× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 554.7 | 241.4 | 2.30× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 371,210.7 | 161,477.2 | 2.30× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 93,500.1 | 40,666.7 | 2.30× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,150.0 | 1,369.9 | 2.30× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 35,658.0 | 15,506.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.1 | 1,000.0 | 2.30× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,571.0 | 683.0 | 2.30× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 422.3 | 183.5 | 2.30× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 583.5 | 253.5 | 2.30× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,273.7 | 1,422.0 | 2.30× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,118.2 | 3,090.9 | 2.30× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,060.0 | 460.0 | 2.30× faster |
| invert | 1,024 elements | 434.9 | 188.7 | 2.30× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,156.2 | 1,369.5 | 2.30× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 6,845.0 | 2,970.0 | 2.30× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 714.8 | 310.2 | 2.30× faster |
| trunc | 1,024 elements | 471.5 | 204.5 | 2.31× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,396.5 | 2,340.4 | 2.31× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,031.8 | 1,314.7 | 2.31× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 553.1 | 239.8 | 2.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,300.1 | 2.31× faster |
| where(condition): 1d | 8 elements | 300.0 | 130.0 | 2.31× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,838.3 | 2,530.1 | 2.31× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 553.5 | 239.8 | 2.31× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 512 × 3 × 9 | 8,671.4 | 3,757.1 | 2.31× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 602.3 | 260.9 | 2.31× faster |
| bitwise and | 1,024 elements | 496.5 | 215.1 | 2.31× faster |
| Arguments: fromiter count | 8 Python integers | 506.7 | 219.5 | 2.31× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 4,710.5 | 2,040.0 | 2.31× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 110,175.8 | 47,704.5 | 2.31× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 301.0 | 130.3 | 2.31× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 707.8 | 306.3 | 2.31× faster |
| integer operator.remainder | 3 elements, int64 | 282.6 | 122.0 | 2.32× faster |
| Column-major output: logical xor | 15 × 9, float64, transposed | 421.0 | 181.8 | 2.32× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,309.1 | 3,154.6 | 2.32× faster |
| reshape | 1,024 elements | 467.0 | 201.5 | 2.32× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,163.6 | 3,090.9 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,200.1 | 4,400.0 | 2.32× faster |
| Contour: multiply row | 31 × 3, float64 | 641.0 | 276.5 | 2.32× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 22,545.0 | 9,721.0 | 2.32× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,250.0 | 2.32× faster |
| floor | 1,024 elements | 433.6 | 186.9 | 2.32× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,938.0 | 4,711.2 | 2.32× faster |
| bitwise invert | 1,024 elements | 437.7 | 188.5 | 2.32× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 20,666.7 | 8,900.0 | 2.32× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 613.3 | 264.1 | 2.32× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 731.3 | 314.8 | 2.32× faster |
| transpose | 16 × 64 | 293.3 | 126.3 | 2.32× faster |
| signbit | 1,024 elements | 427.7 | 184.0 | 2.32× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 853.9 | 367.2 | 2.33× faster |
| Array protocol: unpickle | 3 int64 elements | 2,001.7 | 860.7 | 2.33× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,000.0 | 430.0 | 2.33× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,318.2 | 3,145.5 | 2.33× faster |
| operator.left shift | 1,024 elements | 545.6 | 234.5 | 2.33× faster |
| Arguments: full like array fill | 8 × 3, float64 | 634.2 | 272.5 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,744.1 | 1,178.9 | 2.33× faster |
| Array method: max | 1,024 elements | 534.3 | 229.5 | 2.33× faster |
| bitwise xor | 1,024 elements | 498.5 | 214.1 | 2.33× faster |
| fmin.different | 3 elements | 288.8 | 124.0 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,250.0 | 4,400.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 842.2 | 361.3 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 550.0 | 235.9 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 603.1 | 258.6 | 2.33× faster |
| Contour: multiply row | 32 × 3, float64 | 644.0 | 276.0 | 2.33× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,316.7 | 1,850.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.1 | 4,200.0 | 2.33× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 47,366.7 | 20,300.0 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.1 | 4,199.9 | 2.33× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,079.0 | 3,462.0 | 2.33× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 699.9 | 299.9 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 549.2 | 235.2 | 2.34× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 610.5 | 261.3 | 2.34× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,105.0 | 3,468.5 | 2.34× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 1,602.0 | 685.0 | 2.34× faster |
| Output reuse: equal | 99 × 331, float64, column-major input and output | 8,314.8 | 3,555.3 | 2.34× faster |
| integer positive | 1,024 elements, int64 | 438.5 | 187.4 | 2.34× faster |
| arange: float stop | 576 elements | 524.3 | 224.0 | 2.34× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,746.9 | 1,173.4 | 2.34× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 795.7 | 339.8 | 2.34× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,736.7 | 1,168.7 | 2.34× faster |
| Column-major output: floor | 99 × 331, float64, transposed | 5,841.7 | 2,493.9 | 2.34× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 112,738.5 | 48,119.8 | 2.34× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,325.0 | 1,845.8 | 2.34× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 680.0 | 290.0 | 2.34× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 559.0 | 238.3 | 2.35× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 557.4 | 237.5 | 2.35× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 857.4 | 365.2 | 2.35× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 112,631.7 | 47,947.5 | 2.35× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 583.2 | 248.2 | 2.35× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 412,590.5 | 175,577.2 | 2.35× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 512 × 3 × 9 | 8,771.4 | 3,728.6 | 2.35× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 796.1 | 338.3 | 2.35× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 796.1 | 338.3 | 2.35× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,491.7 | 1,908.3 | 2.35× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,030.0 | 437.5 | 2.35× faster |
| bitwise not | 1,024 elements | 443.7 | 188.4 | 2.36× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 849.2 | 360.5 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,761.7 | 1,171.9 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,764.8 | 1,171.9 | 2.36× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,904.8 | 807.0 | 2.36× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 739.8 | 313.3 | 2.36× faster |
| integer abs | 3 elements, int64 | 242.6 | 102.6 | 2.36× faster |
| stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 47,499.9 | 20,100.0 | 2.36× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,443.3 | 6,109.7 | 2.36× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 512 × 3 × 9 | 8,814.3 | 3,728.6 | 2.36× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 851.6 | 360.2 | 2.36× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 3,721.5 | 1,573.0 | 2.37× faster |
| integer absolute | 3 elements, int64 | 243.1 | 102.7 | 2.37× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 47,333.4 | 20,000.1 | 2.37× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 736.3 | 310.9 | 2.37× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,996.5 | 843.0 | 2.37× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 554.3 | 234.0 | 2.37× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 3,729.0 | 1,573.5 | 2.37× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 96,733.3 | 40,800.0 | 2.37× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 553.9 | 233.6 | 2.37× faster |
| Contour: multiply row | 40 × 2, float64 | 649.0 | 273.5 | 2.37× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,080.0 | 455.0 | 2.37× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 554.7 | 233.6 | 2.37× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,650.0 | 2,800.0 | 2.37× faster |
| Arguments: sort axis | 8 × 3, float64 | 802.5 | 337.5 | 2.38× faster |
| stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 47,733.3 | 20,066.7 | 2.38× faster |
| Output reuse: logical not | 8 × 3, float64 | 219.5 | 92.3 | 2.38× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,788.2 | 1,591.4 | 2.38× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 48,000.0 | 20,133.3 | 2.38× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,300.1 | 2.38× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.1 | 1,300.1 | 2.38× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 8,347.3 | 3,497.5 | 2.39× faster |
| Arguments: bincount weights | 512 elements | 1,110.0 | 465.0 | 2.39× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,395.3 | 1,003.1 | 2.39× faster |
| integer multiply | 1,024 elements, int64 | 793.4 | 332.0 | 2.39× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 980.0 | 410.0 | 2.39× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,483.3 | 1,875.0 | 2.39× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 8,717.0 | 3,644.5 | 2.39× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 47,600.0 | 19,900.0 | 2.39× faster |
| Contour: multiply row | 36 × 2, float64 | 650.0 | 271.5 | 2.39× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,360.2 | 1,402.5 | 2.40× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 612.1 | 255.5 | 2.40× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 6,634.5 | 2,768.0 | 2.40× faster |
| ceil | 1,024 elements | 439.5 | 183.3 | 2.40× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,780.0 | 6,580.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 566.0 | 236.0 | 2.40× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,503.5 | 5,211.8 | 2.40× faster |
| Arguments: eye dtype | 512 × 3, int64 | 960.0 | 400.0 | 2.40× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,402.3 | 1,000.0 | 2.40× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,810.0 | 6,580.0 | 2.40× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,616.5 | 1,503.7 | 2.40× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,970.0 | 6,640.0 | 2.41× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 552.7 | 229.7 | 2.41× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 512 × 3 × 9 | 8,942.9 | 3,714.3 | 2.41× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 566.8 | 235.2 | 2.41× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 556.2 | 230.7 | 2.41× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 551.6 | 228.5 | 2.41× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 551.6 | 228.5 | 2.41× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 18,947.0 | 7,847.0 | 2.41× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,899.9 | 1,200.0 | 2.42× faster |
| Output reuse: sqrt | 8 × 3, float64 | 210.3 | 87.0 | 2.42× faster |
| count nonzero | 3 elements | 228.0 | 94.2 | 2.42× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,635.1 | 675.4 | 2.42× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,090.0 | 450.0 | 2.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 916.0 | 378.1 | 2.42× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,539.0 | 1,873.5 | 2.42× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 5,051.5 | 2,081.5 | 2.43× faster |
| logical xor | 3 elements | 268.0 | 110.4 | 2.43× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 344.8 | 142.0 | 2.43× faster |
| pow | 3 elements | 307.7 | 126.7 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 649.2 | 267.2 | 2.43× faster |
| sqrt | 3 elements | 239.7 | 98.7 | 2.43× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 753.1 | 309.8 | 2.43× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,649.2 | 6,846.0 | 2.43× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 5,073.5 | 2,086.0 | 2.43× faster |
| Output reuse: vecdot | 8 × 3, float64 | 538.7 | 221.5 | 2.43× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 19,098.5 | 7,847.5 | 2.43× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,569.3 | 1,466.3 | 2.43× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 347.5 | 142.8 | 2.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 575.8 | 236.5 | 2.43× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,056.2 | 844.5 | 2.43× faster |
| Contour: multiply row | 47 × 2, float64 | 675.0 | 277.0 | 2.44× faster |
| Arguments: astype dtype | 8 × 3, float64 | 251.0 | 103.0 | 2.44× faster |
| power | 3 elements | 308.7 | 126.6 | 2.44× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 506.4 | 207.6 | 2.44× faster |
| concatenate | 1,024 elements | 931.0 | 381.5 | 2.44× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,858.8 | 42,110.5 | 2.44× faster |
| Arguments: bincount minlength | 8 elements | 347.0 | 142.0 | 2.44× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 899.9 | 2.44× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 553.9 | 226.6 | 2.44× faster |
| around.decimals | 1,024 elements | 2,151.7 | 879.5 | 2.45× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 6,803.0 | 2,778.0 | 2.45× faster |
| prod | 1,024 elements | 2,184.8 | 891.3 | 2.45× faster |
| Output reuse: floor | 8 × 3, float64 | 214.5 | 87.5 | 2.45× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,611.0 | 1,880.8 | 2.45× faster |
| Column-major output: absolute | 99 × 331, float64, transposed | 5,834.5 | 2,378.1 | 2.45× faster |
| operator.divmod | 1,024 elements | 1,959.0 | 798.3 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.1 | 1,100.1 | 2.45× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 692.5 | 282.0 | 2.46× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 748.4 | 304.7 | 2.46× faster |
| stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 50,866.7 | 20,700.0 | 2.46× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 562.5 | 228.9 | 2.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,762.5 | 716.8 | 2.46× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 101,100.0 | 41,100.0 | 2.46× faster |
| Contour: multiply row | 48 × 2, float64 | 677.0 | 275.0 | 2.46× faster |
| fabs | 3 elements | 284.0 | 115.3 | 2.46× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 3,026.3 | 1,228.1 | 2.46× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 25,969.0 | 10,537.0 | 2.46× faster |
| integer operator.negative | 1,024 elements, int64 | 446.3 | 180.9 | 2.47× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 29,380.0 | 11,905.0 | 2.47× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 104,094.8 | 42,162.3 | 2.47× faster |
| round.decimals | 1,024 elements | 2,133.3 | 864.0 | 2.47× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 10,750.0 | 4,350.0 | 2.47× faster |
| Output reuse: sign | 8 × 3, float64 | 226.2 | 91.5 | 2.47× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 660.9 | 267.2 | 2.47× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 3,029.8 | 1,224.6 | 2.47× faster |
| stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 8,054.6 | 3,254.5 | 2.47× faster |
| bincount | 3 elements | 291.5 | 117.8 | 2.48× faster |
| frombuffer.offset | 1,024 elements | 344.7 | 139.2 | 2.48× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,532.0 | 1,426.3 | 2.48× faster |
| integer greater equal | 1,024 elements, int64 | 456.0 | 184.1 | 2.48× faster |
| stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 10,937.5 | 4,412.5 | 2.48× faster |
| Output reuse: isfinite | 8 × 3, float64 | 219.5 | 88.5 | 2.48× faster |
| clip | 64 × 64, int64, broadcast array bounds | 8,198.3 | 3,301.3 | 2.48× faster |
| Contour: column slice add | 40 × 2, float64 | 611.0 | 246.0 | 2.48× faster |
| negative | 3 elements | 248.5 | 100.1 | 2.48× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,156.8 | 2,476.7 | 2.49× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,995.5 | 2,411.8 | 2.49× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 658.6 | 264.8 | 2.49× faster |
| stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 10,787.5 | 4,337.5 | 2.49× faster |
| integer positive | 3 elements, int64 | 242.5 | 97.5 | 2.49× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 8,027.3 | 3,227.3 | 2.49× faster |
| sign | 3 elements | 249.9 | 100.4 | 2.49× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 10,775.0 | 4,325.0 | 2.49× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 549.2 | 220.3 | 2.49× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 549.2 | 220.3 | 2.49× faster |
| integer operator.absolute | 1,024 elements, int64 | 454.0 | 182.1 | 2.49× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,961.3 | 786.3 | 2.49× faster |
| operator.xor | 1,024 elements | 507.1 | 203.2 | 2.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 711.7 | 285.2 | 2.50× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 510.0 | 204.2 | 2.50× faster |
| integer operator.subtract | 1,024 elements, int64 | 506.5 | 202.7 | 2.50× faster |
| stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 8,109.1 | 3,245.4 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,499.9 | 2,599.9 | 2.50× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 500.1 | 200.0 | 2.50× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 991,833.3 | 396,633.3 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,859.0 | 1,143.0 | 2.50× faster |
| Column-major output: logical and | 99 × 331, float64, transposed | 16,705.7 | 6,677.3 | 2.50× faster |
| frombuffer.offset | 3 elements | 348.5 | 139.2 | 2.50× faster |
| absolute | 3 elements | 247.5 | 98.9 | 2.50× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 3,105.3 | 1,240.4 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 551.6 | 220.3 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,867.6 | 1,145.3 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,865.6 | 1,144.5 | 2.50× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 7,990.9 | 3,190.9 | 2.50× faster |
| Output reuse: isinf | 8 × 3, float64 | 219.7 | 87.7 | 2.50× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,330.0 | 930.0 | 2.51× faster |
| positive | 3 elements | 244.4 | 97.5 | 2.51× faster |
| Output reuse: isnan | 8 × 3, float64 | 219.3 | 87.5 | 2.51× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 536.3 | 214.0 | 2.51× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 665.6 | 265.6 | 2.51× faster |
| abs | 3 elements | 247.8 | 98.8 | 2.51× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 729.7 | 291.0 | 2.51× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 568.0 | 226.5 | 2.51× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 3,119.3 | 1,243.9 | 2.51× faster |
| Output reuse: sum | 512 × 3, float64 | 4,126.5 | 1,645.3 | 2.51× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,867.2 | 1,143.0 | 2.51× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 7,915,666.7 | 3,152,266.7 | 2.51× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 29,473.5 | 11,734.5 | 2.51× faster |
| integer less equal | 1,024 elements, int64 | 462.0 | 183.9 | 2.51× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,872.3 | 1,143.0 | 2.51× faster |
| Array protocol: pickle | 3 int64 elements | 3,266.4 | 1,299.6 | 2.51× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 8,090.9 | 3,218.2 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,700.0 | 4,650.0 | 2.52× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 15,295.5 | 6,075.0 | 2.52× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 673.0 | 267.2 | 2.52× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 725.5 | 288.0 | 2.52× faster |
| Output reuse: add | 512 × 3, float64 | 608.5 | 241.5 | 2.52× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 1,698.5 | 674.0 | 2.52× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 17,073.4 | 6,770.9 | 2.52× faster |
| Output reuse: rint | 8 × 3, float64 | 208.8 | 82.7 | 2.52× faster |
| Output reuse: Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 54,860.0 | 21,745.5 | 2.52× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 330.5 | 131.0 | 2.52× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 571.5 | 226.5 | 2.52× faster |
| integer less | 1,024 elements, int64 | 463.7 | 183.7 | 2.52× faster |
| arange | 1,024 elements | 503.9 | 199.5 | 2.53× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 1,699.5 | 673.0 | 2.53× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 554.7 | 219.5 | 2.53× faster |
| logical or | 3 elements | 272.0 | 107.6 | 2.53× faster |
| integer equal | 1,024 elements, int64 | 465.9 | 184.3 | 2.53× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 10,587.5 | 4,187.5 | 2.53× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 545.3 | 215.6 | 2.53× faster |
| Arguments: tobytes order | 8 × 3, float64 | 248.0 | 98.0 | 2.53× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 840.2 | 332.0 | 2.53× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 7,052.0 | 2,786.0 | 2.53× faster |
| stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 2,437.5 | 962.5 | 2.53× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,878.9 | 1,136.8 | 2.53× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,870.2 | 1,133.3 | 2.53× faster |
| Output reuse: signbit | 8 × 3, float64 | 214.0 | 84.5 | 2.53× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 555.1 | 219.1 | 2.53× faster |
| Output reuse: minimum: paired column views, reversed, left | 512 rows, parent width 2, float64 | 1,383.5 | 546.0 | 2.53× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,710.8 | 1,462.7 | 2.54× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 234,367.0 | 92,383.3 | 2.54× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 614.5 | 242.2 | 2.54× faster |
| mod | 1,024 elements | 7,521.8 | 2,963.4 | 2.54× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 8,102,200.0 | 3,192,033.3 | 2.54× faster |
| reshape | 3 elements | 469.0 | 184.7 | 2.54× faster |
| remainder | 1,024 elements | 7,522.6 | 2,962.9 | 2.54× faster |
| Output reuse: maximum: paired column views, reversed, left | 512 rows, parent width 2, float64 | 1,386.5 | 546.0 | 2.54× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 625.4 | 246.1 | 2.54× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 8,109.1 | 3,190.9 | 2.54× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 615.6 | 242.2 | 2.54× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 667.6 | 262.5 | 2.54× faster |
| Output reuse: add | 99 × 331, int64, column-major input and output | 8,323.5 | 3,271.2 | 2.54× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 618.4 | 243.0 | 2.55× faster |
| integer operator.multiply | 1,024 elements, int64 | 811.7 | 318.9 | 2.55× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 112,880.8 | 44,350.7 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.1 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.1 | 2.55× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 543.0 | 213.3 | 2.55× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 406.2 | 159.5 | 2.55× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 7,781.8 | 3,054.5 | 2.55× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,991.0 | 1,173.4 | 2.55× faster |
| 3D vector absolute value | pre-existing rows | 252.1 | 98.9 | 2.55× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 2,455.2 | 962.8 | 2.55× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,994.1 | 1,173.0 | 2.55× faster |
| Output reuse: ceil | 8 × 3, float64 | 215.8 | 84.5 | 2.55× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,890.0 | 740.0 | 2.55× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 620.7 | 243.0 | 2.55× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 533.2 | 208.5 | 2.56× faster |
| divide | 3 elements | 260.9 | 102.0 | 2.56× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,930.5 | 754.8 | 2.56× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,538.3 | 992.2 | 2.56× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 668.0 | 260.9 | 2.56× faster |
| logical not | 3 elements | 245.2 | 95.8 | 2.56× faster |
| diagonal | 1 × 3 | 466.5 | 182.0 | 2.56× faster |
| Output reuse: negative | 8 × 3, float64 | 219.3 | 85.5 | 2.56× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,000.0 | 1,169.5 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,800.1 | 4,600.0 | 2.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 619.5 | 241.4 | 2.57× faster |
| floor divide | 3 elements | 289.9 | 112.9 | 2.57× faster |
| Output reuse: abs | 8 × 3, float64 | 219.0 | 85.3 | 2.57× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 407.2 | 158.5 | 2.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 662.5 | 257.8 | 2.57× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 2,126.8 | 827.5 | 2.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 670.7 | 260.9 | 2.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 622.7 | 242.2 | 2.57× faster |
| divide: rank 2, column divisor, allocate | 2,048 × 3, float64 | 6,744.0 | 2,622.0 | 2.57× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 3, float64 | 96,846.0 | 37,650.0 | 2.57× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,055.0 | 410.0 | 2.57× faster |
| Output reuse: concatenate | 8 × 3, float64 | 543.0 | 211.0 | 2.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 621.9 | 241.4 | 2.58× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 760.9 | 295.3 | 2.58× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 626.2 | 243.0 | 2.58× faster |
| integer operator.positive | 1,024 elements, int64 | 466.7 | 181.1 | 2.58× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,087.5 | 1,584.7 | 2.58× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 2,959.6 | 1,147.4 | 2.58× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,961.4 | 1,147.4 | 2.58× faster |
| true divide | 3 elements | 263.0 | 101.9 | 2.58× faster |
| Output reuse: positive | 8 × 3, float64 | 217.5 | 84.3 | 2.58× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,445.5 | 40,043.3 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 550.5 | 213.0 | 2.58× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 10,825.0 | 4,187.5 | 2.59× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,023.4 | 1,169.5 | 2.59× faster |
| where | 1,024 elements | 1,149.7 | 444.4 | 2.59× faster |
| atleast 1d | 3 elements | 233.5 | 90.3 | 2.59× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 13,562.1 | 5,241.8 | 2.59× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 8,000.0 | 3,090.9 | 2.59× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 849.9 | 2.59× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 719.9 | 278.1 | 2.59× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 394.7 | 152.5 | 2.59× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 625.0 | 241.4 | 2.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,316.8 | 894.5 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,700.0 | 2,200.0 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,400.1 | 4,400.0 | 2.59× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 582.7 | 224.7 | 2.59× faster |
| atleast 1d | 1,024 elements | 234.7 | 90.5 | 2.59× faster |
| 2D vector absolute value | pre-existing rows | 254.2 | 98.0 | 2.59× faster |
| integer divmod | 1,024 elements, int64 | 1,950.3 | 751.6 | 2.59× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,053.9 | 1,176.6 | 2.60× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,924.5 | 741.3 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 541.7 | 208.5 | 2.60× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 8,009.1 | 3,081.8 | 2.60× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,299.9 | 500.1 | 2.60× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,299.9 | 499.9 | 2.60× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 10,662.5 | 4,100.0 | 2.60× faster |
| integer greater | 1,024 elements, int64 | 477.7 | 183.7 | 2.60× faster |
| Output reuse: multiply | 512 × 3, float64 | 609.5 | 234.3 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 566.2 | 217.5 | 2.60× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,072.3 | 795.7 | 2.60× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,583.5 | 1,373.7 | 2.61× faster |
| Column-major output: bitwise or | 99 × 331, int64, transposed | 8,551.1 | 3,275.2 | 2.61× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 8,836.4 | 3,383.0 | 2.61× faster |
| Output reuse: divide: rank 3, column divisor, left | 1,000 × 100 × 3, float64 | 274,794.0 | 105,196.0 | 2.61× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 277,270.8 | 106,120.7 | 2.61× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 561.7 | 214.8 | 2.61× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 5,450.5 | 2,084.5 | 2.61× faster |
| Output reuse: subtract | 512 × 3, float64 | 616.5 | 235.7 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 567.5 | 217.0 | 2.62× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 6,836.5 | 2,613.5 | 2.62× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,802.7 | 1,452.6 | 2.62× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 7,972.7 | 3,045.5 | 2.62× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 13,654.3 | 5,215.6 | 2.62× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 562.5 | 214.8 | 2.62× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,387.2 | 1,674.5 | 2.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,778.1 | 678.5 | 2.62× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,910.0 | 1,110.0 | 2.62× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 13,671.5 | 5,214.8 | 2.62× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 466,800.1 | 177,933.3 | 2.62× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 633.6 | 241.4 | 2.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.1 | 800.0 | 2.63× faster |
| fliplr | 1,024 elements | 285.5 | 108.7 | 2.63× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 116,080.0 | 44,200.0 | 2.63× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 560.2 | 213.3 | 2.63× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 635.2 | 241.8 | 2.63× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 119,584.5 | 45,505.0 | 2.63× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 761.7 | 289.8 | 2.63× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 554.7 | 210.9 | 2.63× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 12,167.6 | 4,626.1 | 2.63× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 557.8 | 211.7 | 2.63× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 120,069.7 | 45,571.5 | 2.63× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 241,835.5 | 91,750.7 | 2.64× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,763.3 | 668.8 | 2.64× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 119,650.2 | 45,362.2 | 2.64× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 120,219.0 | 45,562.5 | 2.64× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 251.2 | 95.2 | 2.64× faster |
| fliplr | 3 elements | 285.7 | 108.2 | 2.64× faster |
| floor | 3 elements | 249.1 | 94.4 | 2.64× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 565.2 | 214.1 | 2.64× faster |
| integer operator.negative | 3 elements, int64 | 262.0 | 99.2 | 2.64× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 2,244.5 | 849.7 | 2.64× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,430.2 | 1,677.2 | 2.64× faster |
| diagonal | 32 × 32 | 475.5 | 180.0 | 2.64× faster |
| integer operator.invert | 1,024 elements, int64 | 464.3 | 175.7 | 2.64× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,582.7 | 1,355.3 | 2.64× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 566.0 | 214.1 | 2.64× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,026.6 | 1,144.5 | 2.64× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 557.8 | 210.9 | 2.64× faster |
| Arguments: array dtype | 512 × 3, int64 | 84,740.0 | 32,030.0 | 2.65× faster |
| divide: rank 2, column divisor, allocate | 100,000 × 3, float64 | 298,904.0 | 112,964.0 | 2.65× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 512 × 128 | 33,433.3 | 12,633.3 | 2.65× faster |
| bool | scalar 1,024 | 200.5 | 75.7 | 2.65× faster |
| Output reuse: divide: rank 2, column divisor, left | 2,048 × 3, float64 | 6,212.0 | 2,346.0 | 2.65× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 5,519.0 | 2,083.5 | 2.65× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,032.8 | 1,144.9 | 2.65× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 8,815.3 | 3,327.8 | 2.65× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 119,989.5 | 45,294.8 | 2.65× faster |
| Output reuse: divide: rank 2, column divisor, separate | 2,048 × 3, float64 | 6,524.0 | 2,462.0 | 2.65× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 236,468.5 | 89,216.0 | 2.65× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 563.3 | 212.5 | 2.65× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 563.3 | 212.5 | 2.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,400.1 | 4,300.1 | 2.65× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,030.9 | 1,143.0 | 2.65× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,031.3 | 1,143.0 | 2.65× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,899.9 | 2,600.0 | 2.65× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,899.9 | 2,600.0 | 2.65× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 99,175.5 | 37,366.5 | 2.65× faster |
| bool | scalar 3 | 203.8 | 76.7 | 2.65× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 908.6 | 342.2 | 2.66× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 560.2 | 210.9 | 2.66× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 566.4 | 213.3 | 2.66× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,630.0 | 990.0 | 2.66× faster |
| integer not equal | 1,024 elements, int64 | 489.1 | 184.1 | 2.66× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 10,900.0 | 4,100.0 | 2.66× faster |
| Arguments: tile reps | 512 × 3, float64 | 8,880.0 | 3,340.0 | 2.66× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 283,263.3 | 106,512.0 | 2.66× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 2,317.5 | 871.3 | 2.66× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,038.3 | 1,141.4 | 2.66× faster |
| subtract | 3 elements | 266.9 | 100.2 | 2.66× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,940.0 | 728.0 | 2.66× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.1 | 2,550.1 | 2.67× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 512 × 64 | 17,333.3 | 6,500.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,599.9 | 2,099.9 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,600.0 | 2,099.9 | 2.67× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 119,940.7 | 44,969.5 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 299.9 | 2.67× faster |
| in-place bitwise xor | 1,024 elements | 800.0 | 299.9 | 2.67× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 27,414.3 | 10,273.2 | 2.67× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,594.5 | 3,219.7 | 2.67× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 6,971.5 | 2,610.5 | 2.67× faster |
| integer operator.power | 1,024 elements, int64 | 1,336.0 | 500.2 | 2.67× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 225,778.8 | 84,507.2 | 2.67× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,477.7 | 927.3 | 2.67× faster |
| add | 3 elements | 267.7 | 100.2 | 2.67× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 111,852.5 | 41,833.8 | 2.67× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 114,066.7 | 42,633.3 | 2.68× faster |
| arange | 3 elements | 301.3 | 112.6 | 2.68× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,946.0 | 727.0 | 2.68× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,612.8 | 1,723.3 | 2.68× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 8,996.0 | 3,360.0 | 2.68× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,422.7 | 1,278.1 | 2.68× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 15,911.5 | 5,941.5 | 2.68× faster |
| integer operator.invert | 3 elements, int64 | 265.0 | 98.9 | 2.68× faster |
| stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 2,218.2 | 827.3 | 2.68× faster |
| where(condition): 1d | 512 elements | 1,180.0 | 440.0 | 2.68× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 681.2 | 253.9 | 2.68× faster |
| Output reuse: divide: rank 2, column divisor, left | 100,000 × 3, float64 | 281,328.0 | 104,788.0 | 2.68× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 550.5 | 205.0 | 2.69× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,492.0 | 927.2 | 2.69× faster |
| Column-major output: add | 99 × 331, int64, transposed | 8,565.6 | 3,187.2 | 2.69× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 741.4 | 275.8 | 2.69× faster |
| argsort | 64 × 64, bool, strided axis 0 | 30,404.0 | 11,307.8 | 2.69× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 551.2 | 205.0 | 2.69× faster |
| normalize | 1,024 elements | 2,039.9 | 758.3 | 2.69× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,032.2 | 1,870.0 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,300.1 | 2.69× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 590.0 | 219.0 | 2.69× faster |
| Arguments: tobytes order | 512 × 3, float64 | 970.0 | 360.0 | 2.69× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,483.3 | 2,034.0 | 2.70× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 20,133.3 | 7,466.6 | 2.70× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 122,800.0 | 45,520.0 | 2.70× faster |
| divide: rank 3, column divisor, allocate | 1,000 × 100 × 3, float64 | 305,292.0 | 113,142.0 | 2.70× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 4,097 × 3 × 3 | 20,166.6 | 7,466.6 | 2.70× faster |
| Column-major output: bitwise xor | 99 × 331, int64, transposed | 8,572.7 | 3,171.0 | 2.70× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 4,097 elements | 4,458.3 | 1,645.8 | 2.71× faster |
| ceil | 3 elements | 245.9 | 90.8 | 2.71× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,292.2 | 1,584.0 | 2.71× faster |
| Array method: all | 1,024 elements | 1,177.4 | 434.5 | 2.71× faster |
| Arguments: diag offset | 512 × 3, float64 | 705.0 | 260.0 | 2.71× faster |
| unravel index | 1,024 elements | 1,990.5 | 733.8 | 2.71× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 4,454.2 | 1,641.7 | 2.71× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 4,097 elements | 4,466.7 | 1,645.8 | 2.71× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,561.5 | 1,680.7 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.1 | 700.1 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.1 | 700.1 | 2.71× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,699.9 | 2,100.1 | 2.71× faster |
| integer floor divide | 1,024 elements, int64 | 1,436.2 | 528.7 | 2.72× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,250.0 | 2,300.1 | 2.72× faster |
| multiply | 3 elements | 272.5 | 100.3 | 2.72× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,553.2 | 3,145.9 | 2.72× faster |
| Output reuse: invert | 8 × 3, int64 | 212.8 | 78.3 | 2.72× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.1 | 2,500.0 | 2.72× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,689.5 | 621.1 | 2.72× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 246,908.0 | 90,671.0 | 2.72× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 7,075.0 | 2,598.0 | 2.72× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 669.1 | 245.7 | 2.72× faster |
| Contour: isfinite all | 2,048 elements | 1,000.0 | 367.0 | 2.72× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,000.0 | 1,100.1 | 2.73× faster |
| 2D reflected true division | 48 × 64 int64, contiguous, scalar 17 | 3,000.0 | 1,099.9 | 2.73× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 565,043.0 | 207,142.0 | 2.73× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 471,900.0 | 172,900.0 | 2.73× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 512 × 128 | 33,433.3 | 12,233.3 | 2.73× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 668.4 | 244.5 | 2.73× faster |
| Contour: flatnonzero sparse | 16,384 elements | 3,758.3 | 1,375.0 | 2.73× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,406.5 | 1,976.5 | 2.74× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 16,264.5 | 5,945.0 | 2.74× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,338.5 | 1,218.0 | 2.74× faster |
| integer operator.less | 1,024 elements, int64 | 471.6 | 172.0 | 2.74× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,691.0 | 1,709.7 | 2.74× faster |
| integer equal | 3 elements, int64 | 263.9 | 96.2 | 2.74× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 512 × 64 | 17,200.1 | 6,266.6 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,650.1 | 5,699.9 | 2.75× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,510.2 | 1,642.5 | 2.75× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,322.0 | 1,209.8 | 2.75× faster |
| integer operator.greater equal | 1,024 elements, int64 | 472.6 | 172.1 | 2.75× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,980.0 | 721.0 | 2.75× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 92,680.0 | 33,720.0 | 2.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 668.0 | 243.0 | 2.75× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,900.0 | 3,600.0 | 2.75× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 13,854.5 | 5,036.4 | 2.75× faster |
| integer remainder | 1,024 elements, int64 | 1,422.8 | 517.2 | 2.75× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 236,399.0 | 85,903.3 | 2.75× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,795.3 | 1,379.1 | 2.75× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,605.3 | 1,673.3 | 2.75× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 13,890.9 | 5,045.4 | 2.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 615.2 | 223.4 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,700.0 | 5,699.9 | 2.75× faster |
| Arguments: argsort axis | 8 × 3, float64 | 921.5 | 334.5 | 2.75× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 118,100.0 | 42,833.4 | 2.76× faster |
| integer operator.greater | 1,024 elements, int64 | 474.0 | 171.9 | 2.76× faster |
| Output reuse: trunc | 8 × 3, float64 | 213.8 | 77.5 | 2.76× faster |
| integer less | 3 elements, int64 | 265.6 | 96.2 | 2.76× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 616.8 | 223.4 | 2.76× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 640.6 | 232.0 | 2.76× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,899.9 | 1,049.9 | 2.76× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,686.0 | 1,333.7 | 2.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.8 | 796.1 | 2.76× faster |
| atleast 2d | 1,024 elements | 408.7 | 147.7 | 2.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,299.9 | 2.77× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 63,533.4 | 22,933.4 | 2.77× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 512 × 32 | 9,050.0 | 3,266.7 | 2.77× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,507.4 | 904.7 | 2.77× faster |
| integer greater | 3 elements, int64 | 266.2 | 96.1 | 2.77× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 483.2 | 174.2 | 2.77× faster |
| Arguments: eye dtype | 8 × 3, int64 | 775.2 | 279.5 | 2.77× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,057.0 | 741.4 | 2.77× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 7,222.5 | 2,603.0 | 2.77× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 481.3 | 173.4 | 2.77× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 7,702.5 | 2,775.0 | 2.78× faster |
| squeeze | 1 × 3 | 266.5 | 96.0 | 2.78× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 670.3 | 241.4 | 2.78× faster |
| integer mod | 1,024 elements, int64 | 1,423.3 | 512.5 | 2.78× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 119,999.2 | 43,198.5 | 2.78× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,499.9 | 899.9 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,850.1 | 5,700.2 | 2.78× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 494.5 | 177.7 | 2.78× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,300.1 | 2.78× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,300.1 | 2.78× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,399.8 | 2,300.0 | 2.78× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,399.9 | 2,300.0 | 2.78× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,299.9 | 2.78× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,030.0 | 370.0 | 2.78× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 674.6 | 242.2 | 2.79× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 2,502.7 | 898.4 | 2.79× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 120,853.0 | 43,375.5 | 2.79× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 619.9 | 222.3 | 2.79× faster |
| integer operator.absolute | 3 elements, int64 | 259.6 | 93.1 | 2.79× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 5,257.8 | 1,884.3 | 2.79× faster |
| integer operator.equal | 1,024 elements, int64 | 478.7 | 171.6 | 2.79× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 632.3 | 226.5 | 2.79× faster |
| copy | 1,024 elements | 547.5 | 196.0 | 2.79× faster |
| diag | 32 elements | 1,012.2 | 362.3 | 2.79× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,622.0 | 1,654.0 | 2.79× faster |
| integer greater equal | 3 elements, int64 | 268.8 | 96.2 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,100.0 | 5,400.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,800.0 | 5,650.0 | 2.80× faster |
| integer less equal | 3 elements, int64 | 267.8 | 95.7 | 2.80× faster |
| sum method: out | 8 × 4 × 3, float64 | 980.0 | 350.0 | 2.80× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,099.9 | 749.9 | 2.80× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,019.0 | 721.0 | 2.80× faster |
| integer not equal | 3 elements, int64 | 269.7 | 96.3 | 2.80× faster |
| integer operator.less equal | 1,024 elements, int64 | 479.5 | 171.1 | 2.80× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 4,554.2 | 1,625.0 | 2.80× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,158.7 | 1,839.0 | 2.81× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 675.0 | 240.6 | 2.81× faster |
| not equal | 3 elements | 273.4 | 97.4 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,149.9 | 5,400.0 | 2.81× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.1 | 2,600.0 | 2.81× faster |
| atleast 2d | 3 elements | 415.7 | 148.0 | 2.81× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,400.1 | 3,699.9 | 2.81× faster |
| integer subtract | 3 elements, int64 | 266.1 | 94.7 | 2.81× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 670.3 | 238.3 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,199.9 | 5,400.0 | 2.81× faster |
| integer pow | 3 elements, int64 | 263.4 | 93.6 | 2.82× faster |
| left shift | 3 elements | 264.3 | 93.8 | 2.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,128.0 | 400.3 | 2.82× faster |
| less equal | 3 elements | 273.8 | 97.1 | 2.82× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,590.5 | 1,983.2 | 2.82× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 612.5 | 217.2 | 2.82× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 681.2 | 241.4 | 2.82× faster |
| less | 3 elements | 273.6 | 97.0 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,100.0 | 5,350.1 | 2.82× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 679.3 | 240.6 | 2.82× faster |
| right shift | 3 elements | 265.7 | 94.1 | 2.83× faster |
| integer add | 3 elements, int64 | 269.2 | 95.3 | 2.83× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,299.9 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 680.5 | 240.6 | 2.83× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 15,304.0 | 5,411.2 | 2.83× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 512 × 3 × 9 | 8,328.6 | 2,942.8 | 2.83× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,913.8 | 46,246.5 | 2.83× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,942.0 | 686.0 | 2.83× faster |
| bitwise xor | 3 elements | 266.1 | 94.0 | 2.83× faster |
| integer multiply | 3 elements, int64 | 267.9 | 94.6 | 2.83× faster |
| sign | 1,024 elements | 958.2 | 338.1 | 2.83× faster |
| equal | 3 elements | 276.5 | 97.6 | 2.83× faster |
| variable-count repeat | 8 elements, float64, contiguous | 849.9 | 299.9 | 2.83× faster |
| integer power | 3 elements, int64 | 265.1 | 93.5 | 2.83× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 556.3 | 196.2 | 2.84× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,060.0 | 1,783.0 | 2.84× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,904.0 | 46,125.7 | 2.84× faster |
| greater equal | 3 elements | 276.0 | 97.2 | 2.84× faster |
| Arguments: diag offset | 8 × 3, float64 | 697.2 | 245.5 | 2.84× faster |
| Arguments: bincount weights | 8 elements | 387.7 | 136.5 | 2.84× faster |
| 2D vector addition | indexed row, tuple as right operand | 555.3 | 195.4 | 2.84× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,999.3 | 703.5 | 2.84× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,903.0 | 36,192.5 | 2.84× faster |
| where(condition): 2d | 512 × 2 | 4,265.0 | 1,500.0 | 2.84× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,009.8 | 1,058.5 | 2.84× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,119.0 | 1,096.7 | 2.84× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 793.5 | 279.0 | 2.84× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,250.0 | 2.84× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 600.2 | 211.0 | 2.84× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 561.6 | 197.4 | 2.85× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,021.5 | 1,413.2 | 2.85× faster |
| Arguments: interp boundaries | 8 elements | 1,055.0 | 370.7 | 2.85× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,399.8 | 2,600.0 | 2.85× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 10,597.5 | 3,719.8 | 2.85× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 305,000.0 | 107,045.5 | 2.85× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,833.7 | 45,917.0 | 2.85× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,575.8 | 1,605.7 | 2.85× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 618.0 | 216.8 | 2.85× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,652.2 | 1,631.2 | 2.85× faster |
| nonzero | 3 elements | 410.8 | 144.0 | 2.85× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,265.8 | 1,845.5 | 2.85× faster |
| Output reuse: fmax | 8 × 3, float64 | 379.5 | 133.0 | 2.85× faster |
| bitwise and | 3 elements | 269.0 | 94.3 | 2.85× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 246,431.5 | 86,322.3 | 2.85× faster |
| Array method: min | 3 elements | 414.4 | 145.1 | 2.86× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 691.0 | 242.0 | 2.86× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,959.0 | 686.0 | 2.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 680.5 | 238.3 | 2.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.1 | 2.86× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 259.2 | 90.7 | 2.86× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.1 | 3,499.9 | 2.86× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,099.9 | 2.86× faster |
| operator.floordiv | 1,024 elements | 1,455.2 | 509.2 | 2.86× faster |
| integer operator.positive | 3 elements, int64 | 259.5 | 90.8 | 2.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 677.7 | 236.7 | 2.86× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,629.0 | 1,616.8 | 2.86× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,004.2 | 1,747.7 | 2.86× faster |
| bitwise or | 3 elements | 269.5 | 94.1 | 2.86× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 6, float64 | 131,326.0 | 45,848.0 | 2.86× faster |
| Array method: max | 3 elements | 415.0 | 144.8 | 2.87× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,369.2 | 1,871.2 | 2.87× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,450.0 | 853.8 | 2.87× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 265,421.2 | 92,427.0 | 2.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,131.2 | 393.7 | 2.87× faster |
| matmul | 1,024 elements | 940.2 | 327.0 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.1 | 800.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.1 | 800.0 | 2.88× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 7,021.5 | 2,442.0 | 2.88× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,472.0 | 859.2 | 2.88× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,226.5 | 3,901.5 | 2.88× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,982.5 | 1,730.3 | 2.88× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,051.5 | 1,753.2 | 2.88× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,649.3 | 1,613.2 | 2.88× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 239,196.8 | 82,953.0 | 2.88× faster |
| greater | 3 elements | 281.3 | 97.5 | 2.88× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 2,719.5 | 942.5 | 2.89× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,093.5 | 1,765.0 | 2.89× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 4,404.0 | 1,526.0 | 2.89× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 8,310.5 | 2,879.3 | 2.89× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 2,005.7 | 694.8 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.1 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.1 | 2.89× faster |
| Output reuse: fabs | 8 × 3, float64 | 239.7 | 83.0 | 2.89× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,976.0 | 684.0 | 2.89× faster |
| column stack | 3 elements | 1,286.2 | 445.0 | 2.89× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 4,411.0 | 1,526.0 | 2.89× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 576.9 | 199.5 | 2.89× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 135,766.7 | 46,933.3 | 2.89× faster |
| integer operator.not equal | 1,024 elements, int64 | 499.1 | 172.2 | 2.90× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,450.0 | 3,600.0 | 2.90× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,007.5 | 1,379.3 | 2.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,202.7 | 757.8 | 2.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,112.5 | 726.6 | 2.91× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 695.3 | 239.1 | 2.91× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,467.0 | 1,877.5 | 2.91× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 184,940.0 | 63,500.0 | 2.91× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,187.5 | 1,780.8 | 2.91× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 512 × 3 × 9 | 8,328.6 | 2,857.1 | 2.92× faster |
| 3D vector unary plus | pre-existing rows | 264.7 | 90.8 | 2.92× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.1 | 1,200.0 | 2.92× faster |
| allclose | 1,024 elements | 12,319.8 | 4,219.5 | 2.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,299.9 | 2,500.1 | 2.92× faster |
| flip | 3 elements | 365.8 | 125.3 | 2.92× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 698.4 | 239.1 | 2.92× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 579.3 | 198.2 | 2.92× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.1 | 649.9 | 2.92× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,443.7 | 493.6 | 2.92× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 517,500.0 | 176,900.0 | 2.93× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 270,266.6 | 92,333.3 | 2.93× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 10,816.5 | 3,695.0 | 2.93× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,054.3 | 701.6 | 2.93× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,150.0 | 2,099.9 | 2.93× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,060.2 | 703.1 | 2.93× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 557.8 | 190.1 | 2.93× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 3,526,340.0 | 1,201,500.0 | 2.93× faster |
| 2D vector unary plus | pre-existing rows | 267.2 | 91.0 | 2.93× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 512 × 32 | 9,050.0 | 3,083.3 | 2.94× faster |
| Output reuse: logical not | 99 × 331, float64, column-major input and output | 10,325.7 | 3,517.5 | 2.94× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 1,963.3 | 668.7 | 2.94× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.2 | 2,350.0 | 2.94× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 42,100.0 | 14,337.5 | 2.94× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 174,969.5 | 59,582.7 | 2.94× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 271,904.0 | 92,575.5 | 2.94× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 175,290.3 | 59,669.8 | 2.94× faster |
| isclose | 128 × 128, strided int64, broadcast column | 50,729.3 | 17,263.5 | 2.94× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 270,766.0 | 92,115.5 | 2.94× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,499.9 | 849.9 | 2.94× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,108.5 | 1,735.8 | 2.94× faster |
| Output reuse: right shift | 512 × 3, int64 | 653.3 | 221.8 | 2.95× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, int64 | 3,006.0 | 1,020.0 | 2.95× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 4,499.5 | 1,526.0 | 2.95× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 3,594.5 | 1,219.0 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,900.0 | 2,000.0 | 2.95× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 10,249.5 | 3,474.3 | 2.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,340.0 | 1,131.7 | 2.95× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 32,140.0 | 10,880.0 | 2.95× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 3,162,320.0 | 1,070,020.0 | 2.96× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 671.0 | 227.0 | 2.96× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 660.0 | 223.0 | 2.96× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 239,557.0 | 80,930.5 | 2.96× faster |
| flip | 1,024 elements | 373.0 | 126.0 | 2.96× faster |
| Contour: flatnonzero sparse | 10,000 elements | 2,665.0 | 900.0 | 2.96× faster |
| 3D vector addition | indexed row, tuple as right operand | 582.9 | 196.8 | 2.96× faster |
| 2D vector addition | indexed row, tuple as left operand | 558.1 | 188.4 | 2.96× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,296.5 | 7,524.0 | 2.96× faster |
| integer pow | 1,024 elements, int64 | 1,320.5 | 445.6 | 2.96× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 4,097 × 3 × 9 | 58,700.0 | 19,800.0 | 2.96× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 565.3 | 190.6 | 2.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,202.7 | 742.2 | 2.97× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 4,540.5 | 1,528.5 | 2.97× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 666.3 | 224.3 | 2.97× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 3,028.6 | 1,019.1 | 2.97× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 280,156.8 | 94,239.0 | 2.97× faster |
| intp | scalar 3 | 223.3 | 75.0 | 2.98× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 7,228.5 | 2,427.5 | 2.98× faster |
| Output reuse: left shift | 512 × 3, int64 | 654.5 | 219.8 | 2.98× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, int64 | 3,058.0 | 1,026.0 | 2.98× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,442.3 | 819.3 | 2.98× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 556.6 | 186.7 | 2.98× faster |
| integer power | 1,024 elements, int64 | 1,321.1 | 443.1 | 2.98× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 32,140.0 | 10,760.0 | 2.99× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, int64 | 3,066.0 | 1,026.0 | 2.99× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 272,533.3 | 91,166.7 | 2.99× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,012.0 | 673.0 | 2.99× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 714.8 | 239.1 | 2.99× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,585.0 | 530.0 | 2.99× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 3,183,560.0 | 1,064,280.0 | 2.99× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 4,616.7 | 1,541.7 | 2.99× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 4,572.5 | 1,526.5 | 3.00× faster |
| Output reuse: fmin | 8 × 3, float64 | 379.7 | 126.8 | 3.00× faster |
| mod | 3 elements | 287.4 | 95.9 | 3.00× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 702.7 | 234.5 | 3.00× faster |
| in-place power | 3 elements | 300.1 | 100.1 | 3.00× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 899.9 | 300.1 | 3.00× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 899.9 | 300.1 | 3.00× faster |
| eye | 32 × 32 | 1,052.5 | 351.0 | 3.00× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 900.1 | 300.1 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.1 | 300.1 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,499.9 | 2,500.1 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| in-place bitwise or | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place bitwise xor | 3 elements | 600.0 | 200.0 | 3.00× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 512 × 17 | 5,181.8 | 1,727.3 | 3.00× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,600.0 | 4,199.9 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,899.9 | 2,299.9 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,699.9 | 899.9 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.1 | 300.0 | 3.00× faster |
| remainder | 3 elements | 288.7 | 96.2 | 3.00× faster |
| in-place true divide | 1,024 elements | 899.9 | 299.9 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 900.0 | 299.9 | 3.00× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 900.1 | 299.9 | 3.00× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,395.0 | 1,130.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 690.6 | 229.7 | 3.01× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 7,435,066.6 | 2,472,733.4 | 3.01× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 576.4 | 191.7 | 3.01× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 4,637.5 | 1,541.7 | 3.01× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 688.7 | 228.9 | 3.01× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 58,600.1 | 19,466.7 | 3.01× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,288.7 | 1,091.4 | 3.01× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,429.0 | 1,469.2 | 3.01× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,336.5 | 7,408.0 | 3.02× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 13,291.0 | 4,406.7 | 3.02× faster |
| Output reuse: divide: rank 2, column divisor, separate | 100,000 × 3, float64 | 303,606.0 | 100,622.0 | 3.02× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,993.7 | 992.0 | 3.02× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 270,969.0 | 89,735.8 | 3.02× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,093.7 | 1,686.7 | 3.02× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 13,288.5 | 4,396.3 | 3.02× faster |
| Output reuse: remainder | 8 × 3, float64 | 580.5 | 192.0 | 3.02× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 28,170.0 | 9,315.5 | 3.02× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 279,307.7 | 92,355.5 | 3.02× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,050.0 | 2,000.0 | 3.02× faster |
| intp | scalar 1,024 | 226.3 | 74.7 | 3.03× faster |
| 3D vector addition | indexed row, tuple as left operand | 577.8 | 190.8 | 3.03× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 278,893.0 | 92,090.3 | 3.03× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,490.8 | 1,481.5 | 3.03× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 584.8 | 192.9 | 3.03× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 10,529.3 | 3,472.1 | 3.03× faster |
| 3D vector negation | pre-existing rows | 270.6 | 89.2 | 3.03× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 552.3 | 182.0 | 3.03× faster |
| int64 | scalar 1,024 | 227.0 | 74.7 | 3.04× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 559.2 | 184.1 | 3.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,096.1 | 689.8 | 3.04× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 408.6 | 134.4 | 3.04× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 4,653.0 | 1,530.0 | 3.04× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.1 | 2,300.1 | 3.04× faster |
| int64 | scalar 3 | 227.5 | 74.7 | 3.04× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 4,654.2 | 1,529.2 | 3.04× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 4,654.2 | 1,529.2 | 3.04× faster |
| Column-major output: logical not | 99 × 331, float64, transposed | 10,576.1 | 3,473.2 | 3.05× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 2,308.8 | 757.9 | 3.05× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 19,208.1 | 6,302.1 | 3.05× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,500.0 | 4,100.1 | 3.05× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 279,795.0 | 91,710.3 | 3.05× faster |
| linalg.norm | 1,024 elements | 1,251.3 | 410.0 | 3.05× faster |
| random.rand | 1,024 elements | 3,882.5 | 1,271.0 | 3.05× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.1 | 899.9 | 3.06× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 25,981.0 | 8,500.3 | 3.06× faster |
| Output reuse: divide | 8 × 3, float64 | 363.8 | 119.0 | 3.06× faster |
| Output reuse: add | 8 × 3, float64 | 373.0 | 122.0 | 3.06× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 633,293.7 | 207,087.5 | 3.06× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 570.7 | 186.3 | 3.06× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,645.5 | 1,839.5 | 3.07× faster |
| Output reuse: greater | 99 × 331, float64, column-major input and output | 8,302.3 | 2,703.7 | 3.07× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,791.7 | 908.3 | 3.07× faster |
| clip | 1,024 elements | 1,991.9 | 647.9 | 3.07× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,186.0 | 1,686.3 | 3.08× faster |
| Array method: prod | 3 elements | 485.5 | 157.8 | 3.08× faster |
| Output reuse: logical xor | 99 × 331, float64, column-major input and output | 19,175.0 | 6,230.0 | 3.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,123.4 | 689.8 | 3.08× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 2,444.2 | 794.0 | 3.08× faster |
| diag | 3 elements | 794.5 | 257.7 | 3.08× faster |
| Array method: any | 3 elements | 790.7 | 256.5 | 3.08× faster |
| 2D vector negation | pre-existing rows | 272.4 | 88.4 | 3.08× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 249,544.0 | 80,941.3 | 3.08× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,699.9 | 1,200.0 | 3.08× faster |
| Output reuse: not equal | 99 × 331, float64, column-major input and output | 8,305.9 | 2,693.5 | 3.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,036.7 | 660.2 | 3.09× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 16,666.5 | 5,396.8 | 3.09× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 557.4 | 180.5 | 3.09× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 13,675.4 | 4,426.6 | 3.09× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 13,674.6 | 4,425.8 | 3.09× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 19,411.4 | 6,277.2 | 3.09× faster |
| eye | 2 × 2 | 761.2 | 246.0 | 3.09× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,103.8 | 679.8 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,350.0 | 2,050.0 | 3.10× faster |
| Output reuse: less equal | 99 × 331, float64, column-major input and output | 8,304.8 | 2,680.1 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,099.9 | 1,000.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,099.9 | 1,000.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.1 | 1,000.0 | 3.10× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 584.1 | 188.4 | 3.10× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,134.0 | 688.3 | 3.10× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 342,110.2 | 110,301.5 | 3.10× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,360.0 | 760.0 | 3.11× faster |
| column stack | 1,024 elements | 2,308.8 | 743.5 | 3.11× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 9,709.5 | 3,125.8 | 3.11× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 410.2 | 132.0 | 3.11× faster |
| Output reuse: divide: rank 3, column divisor, separate | 1,000 × 100 × 3, float64 | 321,772.0 | 103,564.0 | 3.11× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 4,024.5 | 1,295.3 | 3.11× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 578.5 | 186.2 | 3.11× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 5,038.3 | 1,621.0 | 3.11× faster |
| count nonzero | 128 values, packed bool | 208.3 | 67.0 | 3.11× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 8,336.5 | 2,681.9 | 3.11× faster |
| sort | 3 elements, non-monotonic | 642.8 | 206.7 | 3.11× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 8,312.8 | 2,673.5 | 3.11× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 820.3 | 263.7 | 3.11× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 121,002.0 | 38,904.2 | 3.11× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 6,595.0 | 2,118.5 | 3.11× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 408.6 | 131.3 | 3.11× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 284,940.2 | 91,431.3 | 3.12× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,758.0 | 563.2 | 3.12× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,499.9 | 800.0 | 3.12× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 345,060.7 | 110,411.0 | 3.13× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 512 × 17 | 5,172.7 | 1,654.6 | 3.13× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 463.8 | 148.3 | 3.13× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 13,962.1 | 4,462.9 | 3.13× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,226,120.0 | 1,031,080.0 | 3.13× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,300.0 | 4,250.0 | 3.13× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 32,500.0 | 10,383.3 | 3.13× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,100,700.0 | 990,300.0 | 3.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,207.4 | 704.7 | 3.13× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,445.0 | 780.0 | 3.13× faster |
| outer | 1,024 elements | 7,140.0 | 2,276.5 | 3.14× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,452.5 | 781.0 | 3.14× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 111,094.7 | 35,377.3 | 3.14× faster |
| squared distance | 1,024 elements | 1,406.0 | 447.6 | 3.14× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 699.9 | 3.14× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,420.7 | 1,087.9 | 3.14× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 346,444.0 | 110,142.8 | 3.15× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 2,073.5 | 658.8 | 3.15× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 111,207.2 | 35,329.5 | 3.15× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,776.5 | 564.2 | 3.15× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,313.7 | 1,052.3 | 3.15× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,102.0 | 1,302.5 | 3.15× faster |
| Arguments: reshape copy | 8 × 3, float64 | 712.7 | 226.0 | 3.15× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 349,178.3 | 110,686.7 | 3.15× faster |
| Column-major output: logical xor | 99 × 331, float64, transposed | 19,410.3 | 6,151.7 | 3.16× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 448.5 | 142.0 | 3.16× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,949.9 | 4,099.9 | 3.16× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,150.6 | 1,630.4 | 3.16× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,950.1 | 2,200.0 | 3.16× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,161,240.0 | 1,000,480.0 | 3.16× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 2,003.8 | 634.0 | 3.16× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 45,400.0 | 14,362.5 | 3.16× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 138,466.7 | 43,800.0 | 3.16× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,961.7 | 935.9 | 3.16× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,771.0 | 559.5 | 3.17× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,783.3 | 879.2 | 3.17× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 135,733.4 | 42,866.6 | 3.17× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 33,066.7 | 10,441.7 | 3.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 950.1 | 300.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.1 | 600.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.1 | 600.0 | 3.17× faster |
| Array method: sum | 1,024 elements | 633.9 | 200.0 | 3.17× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 290,568.0 | 91,631.8 | 3.17× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 339,580.7 | 107,066.0 | 3.17× faster |
| logical and | 1,024 elements | 1,035.7 | 326.5 | 3.17× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 2,453.5 | 772.5 | 3.18× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.1 | 849.9 | 3.18× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 458.5 | 144.3 | 3.18× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 14,883.5 | 4,679.2 | 3.18× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 340,381.0 | 106,923.2 | 3.18× faster |
| Output reuse: less | 99 × 331, float64, column-major input and output | 8,313.0 | 2,611.2 | 3.18× faster |
| arange: float dtype | 576 elements | 506.2 | 159.0 | 3.18× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 2,335.1 | 733.3 | 3.18× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,142,580.0 | 986,740.0 | 3.18× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 3,057.9 | 959.7 | 3.19× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 3,059.6 | 959.7 | 3.19× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,299.0 | 1,034.5 | 3.19× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 3,066.7 | 961.4 | 3.19× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,399.9 | 4,200.0 | 3.19× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 624.0 | 195.5 | 3.19× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 341,848.8 | 107,090.0 | 3.19× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 45,837.5 | 14,350.0 | 3.19× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 20,582.5 | 6,442.8 | 3.19× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,100.0 | 4,099.9 | 3.20× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 111,456.8 | 34,850.7 | 3.20× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,284.2 | 1,026.5 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,399.8 | 2,000.0 | 3.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,508.8 | 471.5 | 3.20× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 499.9 | 3.20× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 499.9 | 3.20× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 249.9 | 3.20× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,370.0 | 740.0 | 3.20× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 3,073.7 | 957.9 | 3.21× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,000.0 | 4,050.0 | 3.21× faster |
| Array method: astype | 1,024 elements | 686.0 | 213.7 | 3.21× faster |
| Output reuse: multiply | 8 × 3, float64 | 371.7 | 115.8 | 3.21× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 102,300.0 | 31,840.0 | 3.21× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,135.0 | 2,220.0 | 3.21× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 196,580.8 | 61,148.0 | 3.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.2 | 635.2 | 3.22× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 466.3 | 145.0 | 3.22× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 345,168.0 | 107,304.8 | 3.22× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 103,687.8 | 32,230.5 | 3.22× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 196,358.5 | 61,028.3 | 3.22× faster |
| floor divide | 1,024 elements | 7,553.4 | 2,346.5 | 3.22× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 102,500.0 | 31,840.0 | 3.22× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 111,268.0 | 34,556.8 | 3.22× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 16,100.0 | 4,999.9 | 3.22× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,900.0 | 4,000.0 | 3.22× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 1,750.0 | 542.5 | 3.23× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 557.0 | 172.7 | 3.23× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,550.1 | 1,099.9 | 3.23× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,592.8 | 1,421.8 | 3.23× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 8,544.2 | 2,644.6 | 3.23× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 8,560.2 | 2,648.2 | 3.23× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 103,224.2 | 31,911.2 | 3.23× faster |
| linalg.det | 32 × 32 | 6,359.2 | 1,964.4 | 3.24× faster |
| 3D vector subtraction | pre-existing rows | 283.4 | 87.5 | 3.24× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 15,290.5 | 4,719.0 | 3.24× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,900.0 | 4,900.2 | 3.24× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,900.0 | 4,900.2 | 3.24× faster |
| 2D vector subtraction | existing row, tuple as right operand | 466.7 | 143.8 | 3.25× faster |
| copy | 3 elements | 349.0 | 107.5 | 3.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 555.5 | 171.1 | 3.25× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,450.0 | 1,370.0 | 3.25× faster |
| Output reuse: subtract | 8 × 3, float64 | 374.5 | 115.0 | 3.26× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 271,056.8 | 83,143.0 | 3.26× faster |
| 3D vector component-wise multiplication | pre-existing rows | 283.3 | 86.9 | 3.26× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 452.1 | 138.5 | 3.26× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,965.0 | 602.0 | 3.26× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 340.0 | 3.26× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,749.9 | 3,899.9 | 3.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,538.5 | 470.5 | 3.27× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 858.5 | 262.5 | 3.27× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 15,481.0 | 4,733.3 | 3.27× faster |
| 3D vector component-wise division | pre-existing rows | 279.6 | 85.5 | 3.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,100.1 | 3.27× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,559,660.0 | 476,580.0 | 3.27× faster |
| matmul | 3 elements | 509.4 | 155.6 | 3.27× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,315.8 | 707.0 | 3.28× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,400.0 | 4,699.9 | 3.28× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 124,551.2 | 38,011.2 | 3.28× faster |
| operator.matmul | 1,024 elements | 944.5 | 288.0 | 3.28× faster |
| 3D vector addition | pre-existing rows | 284.2 | 86.6 | 3.28× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 741.0 | 225.8 | 3.28× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,970.0 | 600.0 | 3.28× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,984.0 | 604.0 | 3.28× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,100.0 | 4,900.2 | 3.29× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 35,360.0 | 10,760.0 | 3.29× faster |
| 2D vector subtraction | pre-existing rows | 283.5 | 86.3 | 3.29× faster |
| 2D vector addition | existing row, tuple as right operand | 464.0 | 141.1 | 3.29× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 970.0 | 295.0 | 3.29× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 256,953.0 | 78,128.0 | 3.29× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 197,098.5 | 59,892.2 | 3.29× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 15,557.1 | 4,723.8 | 3.29× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 35,440.0 | 10,760.0 | 3.29× faster |
| 2D vector component-wise multiplication | pre-existing rows | 282.8 | 85.8 | 3.30× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 744.5 | 225.8 | 3.30× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,927.5 | 1,191.0 | 3.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,500.0 | 4,700.0 | 3.30× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,500.0 | 4,699.9 | 3.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,500.0 | 4,699.9 | 3.30× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 555.5 | 168.4 | 3.30× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 137,366.7 | 41,633.4 | 3.30× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 688.3 | 208.6 | 3.30× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,018,900.0 | 611,780.0 | 3.30× faster |
| Output reuse: copysign | 8 × 3, float64 | 370.5 | 112.3 | 3.30× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 557.0 | 168.7 | 3.30× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 258,397.8 | 78,201.0 | 3.30× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,983.0 | 600.0 | 3.31× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,993.0 | 603.0 | 3.31× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 655,880.0 | 198,300.0 | 3.31× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,338.6 | 707.0 | 3.31× faster |
| determinant | 32 × 32 | 6,452.2 | 1,947.1 | 3.31× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 555.5 | 167.6 | 3.31× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,600.0 | 3,800.0 | 3.32× faster |
| equal | 1,024 elements | 610.5 | 184.1 | 3.32× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 304,218.0 | 91,716.8 | 3.32× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 335,381.0 | 101,083.0 | 3.32× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 335,962.8 | 101,243.0 | 3.32× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 8,528.4 | 2,569.3 | 3.32× faster |
| Arguments: index tuple | 8 × 3, float64 | 941.5 | 283.5 | 3.32× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 475.3 | 143.0 | 3.32× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,300.0 | 4,000.0 | 3.32× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 860.5 | 258.7 | 3.33× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,306.5 | 693.5 | 3.33× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,119.3 | 636.8 | 3.33× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,430.0 | 730.0 | 3.33× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,670.8 | 1,402.5 | 3.33× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 300.1 | 3.33× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,237.0 | 971.3 | 3.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,999.8 | 1,800.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 899.9 | 3.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 899.9 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 899.9 | 3.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 899.9 | 3.33× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 15,781.0 | 4,733.3 | 3.33× faster |
| less | 1,024 elements | 613.7 | 184.1 | 3.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 299.9 | 3.33× faster |
| repeat | 1,024 elements | 1,748.2 | 524.3 | 3.33× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 15,838.1 | 4,747.6 | 3.34× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 200,092.3 | 59,953.7 | 3.34× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 335,615.8 | 100,498.8 | 3.34× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,151.0 | 943.5 | 3.34× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 2,011.0 | 602.0 | 3.34× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,022.0 | 605.0 | 3.34× faster |
| Arguments: index tuple | 512 × 3, float64 | 970.0 | 290.0 | 3.34× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,998.0 | 596.9 | 3.35× faster |
| less equal | 1,024 elements | 616.0 | 183.9 | 3.35× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 191,560.0 | 57,200.0 | 3.35× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 270,154.5 | 80,628.0 | 3.35× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,080,660.0 | 1,216,440.0 | 3.35× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 485.5 | 144.7 | 3.36× faster |
| 2D vector addition | pre-existing rows | 286.4 | 85.4 | 3.36× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 269,953.0 | 80,386.5 | 3.36× faster |
| count nonzero | 1,024 elements | 587.8 | 175.0 | 3.36× faster |
| random.uniform | 1,024 elements | 4,766.7 | 1,418.7 | 3.36× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,050.0 | 1,800.0 | 3.36× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,237.1 | 368.0 | 3.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,122.7 | 631.3 | 3.36× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.2 | 3,299.9 | 3.36× faster |
| greater | 1,024 elements | 618.6 | 183.9 | 3.36× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,002,267.2 | 297,790.2 | 3.37× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,020.0 | 600.0 | 3.37× faster |
| diff | 3 elements | 1,326.5 | 394.0 | 3.37× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,300.0 | 3,950.0 | 3.37× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,337.5 | 693.7 | 3.37× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,335.2 | 693.0 | 3.37× faster |
| integer true divide | 3 elements, int64 | 570.1 | 169.1 | 3.37× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 5,453.0 | 1,617.0 | 3.37× faster |
| stack: rank 2, bool, column, axis=0 | 576 × 3 | 1,668.4 | 494.7 | 3.37× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,261.5 | 967.0 | 3.37× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,896.8 | 1,155.2 | 3.37× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,699.9 | 800.0 | 3.37× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.1 | 3,200.0 | 3.38× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.1 | 800.0 | 3.38× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,884.8 | 1,150.8 | 3.38× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,150.0 | 3,299.9 | 3.38× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,481.5 | 438.5 | 3.38× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,745.8 | 516.7 | 3.38× faster |
| not equal | 1,024 elements | 622.4 | 184.1 | 3.38× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 122,410.7 | 36,212.8 | 3.38× faster |
| cumprod | 1,024 elements | 4,315.1 | 1,276.4 | 3.38× faster |
| greater equal | 1,024 elements | 620.6 | 183.5 | 3.38× faster |
| operator.right shift | 3 elements | 283.6 | 83.9 | 3.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 671.9 | 198.4 | 3.39× faster |
| 2D vector subtraction | existing row, tuple as left operand | 468.0 | 138.2 | 3.39× faster |
| integer operator.bitwise and | 3 elements, int64 | 285.4 | 84.3 | 3.39× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,049.0 | 605.0 | 3.39× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 7,476,566.7 | 2,207,566.7 | 3.39× faster |
| isclose | 1,024 elements | 10,972.0 | 3,234.0 | 3.39× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,149.1 | 633.3 | 3.39× faster |
| logical or | 1,024 elements | 1,038.4 | 306.0 | 3.39× faster |
| Arguments: unique equal nan | 512 elements | 7,910.0 | 2,330.0 | 3.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,064.5 | 607.4 | 3.40× faster |
| count nonzero | 16,384 values, packed bool | 791.2 | 232.7 | 3.40× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 1,500.1 | 3.40× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,099.9 | 1,500.0 | 3.40× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,599.9 | 4,000.0 | 3.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,699.9 | 499.9 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.1 | 499.9 | 3.40× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 3,155.4 | 927.7 | 3.40× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 67,252.5 | 19,764.0 | 3.40× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 3,101.5 | 910.8 | 3.41× faster |
| random.rand | 3 elements | 464.0 | 136.3 | 3.41× faster |
| integer divide | 3 elements, int64 | 578.3 | 169.8 | 3.41× faster |
| 3D vector subtraction | existing row, tuple as right operand | 496.1 | 145.6 | 3.41× faster |
| vstack | 1,024 elements | 1,960.5 | 574.8 | 3.41× faster |
| Output reuse: logical not | 512 × 3, float64 | 789.2 | 231.3 | 3.41× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 470.0 | 137.7 | 3.41× faster |
| trace | 32 × 32 | 766.7 | 224.3 | 3.42× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 678.5 | 198.4 | 3.42× faster |
| diff | 1,024 elements | 1,605.5 | 469.5 | 3.42× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 10,106.5 | 2,955.0 | 3.42× faster |
| operator.left shift | 3 elements | 285.6 | 83.4 | 3.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,700.0 | 4,000.0 | 3.42× faster |
| integer operator.less equal | 3 elements, int64 | 284.6 | 83.0 | 3.43× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 19,900.0 | 5,800.0 | 3.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 1,948.8 | 567.6 | 3.43× faster |
| integer operator.bitwise or | 3 elements, int64 | 284.5 | 82.8 | 3.43× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 462.8 | 134.4 | 3.44× faster |
| integer operator.not equal | 3 elements, int64 | 285.6 | 82.9 | 3.44× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 275,487.5 | 79,998.8 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.1 | 900.0 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 899.9 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.1 | 899.9 | 3.45× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 558.6 | 162.1 | 3.45× faster |
| 3D vector addition | existing row, tuple as right operand | 492.0 | 142.8 | 3.45× faster |
| operator.xor | 3 elements | 285.2 | 82.7 | 3.45× faster |
| 2D vector addition | existing row, tuple as left operand | 473.0 | 137.1 | 3.45× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 555.5 | 160.9 | 3.45× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,100.1 | 3.45× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 3,311,900.0 | 959,360.0 | 3.45× faster |
| array equiv | 3 elements | 1,132.0 | 327.7 | 3.45× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 558.6 | 161.7 | 3.45× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 34,610.5 | 10,019.0 | 3.45× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,300.0 | 3,850.0 | 3.45× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 342,967.5 | 99,265.3 | 3.46× faster |
| rollaxis | 1 × 3 | 533.0 | 154.2 | 3.46× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 277,822.5 | 80,223.5 | 3.46× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,944.5 | 561.2 | 3.46× faster |
| integer operator.equal | 3 elements, int64 | 287.6 | 82.9 | 3.47× faster |
| squared length | 16,384 values, packed bool | 788.0 | 227.0 | 3.47× faster |
| rollaxis | 16 × 64 | 534.0 | 153.8 | 3.47× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 24,850.0 | 7,150.0 | 3.48× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 14,254.5 | 4,100.0 | 3.48× faster |
| 3D vector subtraction | existing row, tuple as left operand | 487.0 | 140.1 | 3.48× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 14,200.0 | 4,081.8 | 3.48× faster |
| broadcast arrays | 3 elements | 862.5 | 247.7 | 3.48× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,915.0 | 550.0 | 3.48× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 68,233.3 | 19,566.7 | 3.49× faster |
| integer operator.add | 3 elements, int64 | 283.5 | 81.3 | 3.49× faster |
| integer operator.greater equal | 3 elements, int64 | 289.4 | 83.0 | 3.49× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 5,058.3 | 1,450.0 | 3.49× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 2,028.5 | 581.3 | 3.49× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,920.0 | 550.0 | 3.49× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,230,920.0 | 638,680.0 | 3.49× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,164,760.0 | 1,192,260.0 | 3.49× faster |
| all | 1,024 elements | 1,601.7 | 458.1 | 3.50× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,481.0 | 423.5 | 3.50× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 3,047.6 | 871.4 | 3.50× faster |
| Output reuse: positive | 512 × 3, float64 | 751.5 | 214.7 | 3.50× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 3,239,500.0 | 925,540.0 | 3.50× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 14,785.0 | 4,220.0 | 3.50× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 68,133.4 | 19,433.4 | 3.51× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 1,989.3 | 567.2 | 3.51× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,093.4 | 596.9 | 3.51× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 3,971.5 | 1,132.0 | 3.51× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 185,640.0 | 52,900.0 | 3.51× faster |
| integer operator.subtract | 3 elements, int64 | 286.1 | 81.5 | 3.51× faster |
| Arguments: searchsorted right | 8 elements | 653.3 | 186.0 | 3.51× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 721.9 | 205.5 | 3.51× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,300.0 | 370.0 | 3.51× faster |
| integer operator.greater | 3 elements, int64 | 291.5 | 83.0 | 3.51× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 24,055.7 | 6,839.3 | 3.52× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,216.2 | 1,483.0 | 3.52× faster |
| integer operator.less | 3 elements, int64 | 291.6 | 82.9 | 3.52× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 490.8 | 139.4 | 3.52× faster |
| integer operator.multiply | 3 elements, int64 | 284.4 | 80.7 | 3.52× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 24,675.0 | 7,000.0 | 3.53× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,400.1 | 3,800.0 | 3.53× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 24,687.5 | 7,000.0 | 3.53× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,163.0 | 329.7 | 3.53× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,076.2 | 1,155.5 | 3.53× faster |
| logical xor | 1,024 elements | 946.5 | 268.3 | 3.53× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 377,877.7 | 107,102.5 | 3.53× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,176.7 | 1,466.8 | 3.53× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 24,862.5 | 7,037.5 | 3.53× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 111,025.0 | 31,416.8 | 3.53× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,889.5 | 1,099.7 | 3.54× faster |
| Output reuse: maximum | 8 × 3, float64 | 378.5 | 107.0 | 3.54× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 727.3 | 205.5 | 3.54× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,210.9 | 907.0 | 3.54× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 706.5 | 199.5 | 3.54× faster |
| Output reuse: mean | 512 × 3, float64 | 5,304.5 | 1,497.8 | 3.54× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 561.7 | 158.6 | 3.54× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 16,804.8 | 4,742.9 | 3.54× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,270.0 | 1,205.0 | 3.54× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 650.8 | 183.6 | 3.54× faster |
| dot | 1,024 elements | 851.6 | 240.2 | 3.55× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,901.8 | 817.5 | 3.55× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 17,766.7 | 5,000.0 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.1 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 900.1 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 900.1 | 3.56× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,920.0 | 540.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 899.9 | 3.56× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 449.9 | 3.56× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 899.9 | 3.56× faster |
| array equal | 3 elements | 975.3 | 274.3 | 3.56× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 2,039.8 | 573.4 | 3.56× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,903.5 | 815.8 | 3.56× faster |
| inner | 1,024 elements | 984.5 | 276.0 | 3.57× faster |
| positive | 1,024 elements | 670.0 | 187.8 | 3.57× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 2, float64 | 93,988.0 | 26,332.0 | 3.57× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 14,227.3 | 3,981.8 | 3.57× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 375,399.8 | 105,054.0 | 3.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,986.3 | 555.9 | 3.57× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 14,200.0 | 3,972.7 | 3.57× faster |
| Output reuse: minimum | 8 × 3, float64 | 382.5 | 107.0 | 3.57× faster |
| 3D vector addition | existing row, tuple as left operand | 495.5 | 138.4 | 3.58× faster |
| logical not | 1,024 elements | 685.0 | 191.3 | 3.58× faster |
| vstack | 3 elements | 1,384.5 | 386.2 | 3.58× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 2,061.3 | 575.0 | 3.58× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,034.0 | 567.2 | 3.59× faster |
| coplanar: integer points | 10,000 elements | 67,156.3 | 18,725.5 | 3.59× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 10,417.6 | 2,904.4 | 3.59× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 14,227.3 | 3,963.6 | 3.59× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 14,227.3 | 3,963.6 | 3.59× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 1,929.0 | 537.0 | 3.59× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 653.9 | 182.0 | 3.59× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,381.0 | 1,219.5 | 3.59× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 36,666.7 | 10,200.0 | 3.59× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 9,350.0 | 2,600.0 | 3.60× faster |
| broadcast arrays | 1,024 elements | 865.0 | 240.5 | 3.60× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 472.5 | 131.2 | 3.60× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,047.7 | 2,512.9 | 3.60× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 383,936.0 | 106,584.7 | 3.60× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,071.9 | 575.0 | 3.60× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 18,466.7 | 5,123.8 | 3.60× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 656.2 | 182.0 | 3.61× faster |
| ix | 1,024 elements | 1,501.8 | 416.5 | 3.61× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 659.4 | 182.8 | 3.61× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 385,576.3 | 106,854.5 | 3.61× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 488.6 | 135.4 | 3.61× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 899.9 | 3.61× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 19,866.7 | 5,500.0 | 3.61× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 635.2 | 175.8 | 3.61× faster |
| Array protocol: iter | 3 int64 elements | 394.8 | 109.2 | 3.61× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 24,747.9 | 6,846.3 | 3.61× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 36,633.3 | 10,133.3 | 3.62× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,414.0 | 1,220.5 | 3.62× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,033.5 | 562.0 | 3.62× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,753.3 | 1,037.0 | 3.62× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,129.7 | 2,521.9 | 3.62× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,899.9 | 800.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,899.9 | 800.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,899.9 | 800.0 | 3.62× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 17,766.7 | 4,900.0 | 3.63× faster |
| ravel multi index | 3 elements | 675.5 | 186.3 | 3.63× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 114,554.0 | 31,584.7 | 3.63× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 3,832.0 | 1,052.5 | 3.64× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 8, float64 | 184,072.0 | 50,540.0 | 3.64× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 18,371.4 | 5,033.3 | 3.65× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 9,481.1 | 2,596.6 | 3.65× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 639.1 | 175.0 | 3.65× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 627.7 | 171.9 | 3.65× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,322.7 | 909.4 | 3.65× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,061.7 | 564.1 | 3.66× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,484.6 | 406.2 | 3.66× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 12,873.0 | 3,515.5 | 3.66× faster |
| Output reuse: prod | 512 × 3, float64 | 3,830.0 | 1,045.7 | 3.66× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 18,442.8 | 5,033.3 | 3.66× faster |
| identity | 32 × 32 | 1,379.0 | 376.2 | 3.67× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,377.6 | 375.8 | 3.67× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 18,504.8 | 5,047.6 | 3.67× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 1,099.9 | 300.0 | 3.67× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,499.9 | 1,499.9 | 3.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.2 | 1,499.9 | 3.67× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,527.3 | 689.1 | 3.67× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 232,820.0 | 63,460.0 | 3.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 676.6 | 184.4 | 3.67× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,529.3 | 688.3 | 3.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,460.2 | 668.7 | 3.68× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 3,842.5 | 1,044.5 | 3.68× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 12,267.5 | 3,334.5 | 3.68× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 3,843.0 | 1,044.5 | 3.68× faster |
| Arguments: astype dtype | 512 × 3, float64 | 920.0 | 250.0 | 3.68× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 643.0 | 174.6 | 3.68× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 233,540.0 | 63,420.0 | 3.68× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 3,850.5 | 1,045.5 | 3.68× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 12,282.0 | 3,333.5 | 3.68× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,008.0 | 1,359.0 | 3.69× faster |
| trace | 1 × 3 | 767.2 | 208.0 | 3.69× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 18,761.9 | 5,085.7 | 3.69× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 204,388.3 | 55,393.5 | 3.69× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,851.6 | 1,043.8 | 3.69× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 9,350.0 | 2,533.4 | 3.69× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,852.7 | 1,043.8 | 3.69× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,856.3 | 1,044.5 | 3.69× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 17,481.0 | 4,733.3 | 3.69× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 190.6 | 51.6 | 3.70× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 493.0 | 133.3 | 3.70× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,096.9 | 566.8 | 3.70× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,550.1 | 1,499.9 | 3.70× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 185.2 | 50.0 | 3.70× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,956.1 | 798.2 | 3.70× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 680.1 | 183.6 | 3.70× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,229.9 | 332.0 | 3.70× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 2,002.0 | 539.8 | 3.71× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 734.0 | 197.8 | 3.71× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,657.5 | 984.2 | 3.72× faster |
| integer operator.matmul | 3 elements, int64 | 502.8 | 135.2 | 3.72× faster |
| ix | 3 elements | 1,506.5 | 404.6 | 3.72× faster |
| Output reuse: logical or | 99 × 331, float64, column-major input and output | 25,238.0 | 6,775.1 | 3.73× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 9,868.2 | 2,649.0 | 3.73× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,048.2 | 1,354.8 | 3.73× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 240,840.0 | 64,620.0 | 3.73× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 192.2 | 51.6 | 3.73× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,963.2 | 794.7 | 3.73× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,157.0 | 1,650.0 | 3.73× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,990.2 | 533.2 | 3.73× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 239,180.0 | 64,080.0 | 3.73× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 231,177.7 | 61,844.0 | 3.74× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 660.5 | 176.6 | 3.74× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 239,380.0 | 63,940.0 | 3.74× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,236.5 | 330.2 | 3.74× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,695.7 | 986.7 | 3.75× faster |
| array equiv | 1,024 elements | 1,560.0 | 416.5 | 3.75× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 5,058.3 | 1,350.0 | 3.75× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 231,491.8 | 61,750.3 | 3.75× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 121,866.0 | 32,505.5 | 3.75× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 4, float64 | 117,814.0 | 31,422.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,499.9 | 400.0 | 3.75× faster |
| Arguments: full array fill | 512 × 3, float64 | 1,950.0 | 520.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.1 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.1 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.1 | 400.0 | 3.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 190.6 | 50.8 | 3.75× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 193.7 | 51.6 | 3.76× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,200.0 | 1,650.0 | 3.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,354.7 | 892.2 | 3.76× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,756.3 | 466.7 | 3.76× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,109.4 | 560.2 | 3.77× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,368.8 | 894.5 | 3.77× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 241,580.0 | 64,140.0 | 3.77× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 18,981.0 | 5,038.1 | 3.77× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,881.0 | 1,028.5 | 3.77× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 24,387.5 | 6,462.5 | 3.77× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 24,350.0 | 6,450.0 | 3.78× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 207,267.7 | 54,897.5 | 3.78× faster |
| squared length | 128 values, stepped bool | 255.0 | 67.5 | 3.78× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,699.9 | 449.9 | 3.78× faster |
| Column-major output: logical or | 99 × 331, float64, transposed | 25,651.6 | 6,788.4 | 3.78× faster |
| divmod | 3 elements | 619.1 | 163.8 | 3.78× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 19,128.6 | 5,061.9 | 3.78× faster |
| Arguments: take clip | 8 × 3, float64 | 724.0 | 191.5 | 3.78× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,330.5 | 880.8 | 3.78× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 24,312.5 | 6,425.0 | 3.78× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 18,042.9 | 4,766.7 | 3.79× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,625.0 | 693.4 | 3.79× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,121.5 | 560.2 | 3.79× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 208,094.7 | 54,930.7 | 3.79× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 1,947.0 | 513.5 | 3.79× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 910.0 | 240.0 | 3.79× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,499.9 | 1,450.0 | 3.79× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 632.0 | 166.4 | 3.80× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 379,140.7 | 99,806.2 | 3.80× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 635.2 | 167.2 | 3.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 671.1 | 176.6 | 3.80× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 1,955.0 | 513.5 | 3.81× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 2,652.6 | 696.5 | 3.81× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 24,662.5 | 6,475.0 | 3.81× faster |
| Arguments: index range | 512 × 3, float64 | 17,130.0 | 4,490.0 | 3.82× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 7,250.0 | 1,900.0 | 3.82× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,600.0 | 1,465.0 | 3.82× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 111,630.8 | 29,183.8 | 3.83× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,420.3 | 893.7 | 3.83× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,306,400.0 | 602,560.0 | 3.83× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,589.5 | 415.3 | 3.83× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,794.7 | 729.8 | 3.83× faster |
| cross | 1,024 × 3 | 16,779.5 | 4,381.6 | 3.83× faster |
| Contour: flatnonzero sparse | 4,096 elements | 1,604.2 | 418.8 | 3.83× faster |
| Arguments: full dtype | 8 × 3, int64 | 670.5 | 175.0 | 3.83× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 382,708.3 | 99,864.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.1 | 600.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,300.1 | 600.0 | 3.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 675.4 | 176.2 | 3.83× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 19,619.1 | 5,114.3 | 3.84× faster |
| Output reuse: round | 512 × 3, float64 | 837.2 | 218.3 | 3.84× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,676.0 | 956.8 | 3.84× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 74,594.5 | 19,389.5 | 3.85× faster |
| distance | 1,024 elements | 1,871.8 | 486.5 | 3.85× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,520.0 | 914.8 | 3.85× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,091.5 | 1,063.3 | 3.85× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 210,281.0 | 54,572.8 | 3.85× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,800.0 | 726.3 | 3.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,699.9 | 700.1 | 3.86× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 19,895.2 | 5,157.1 | 3.86× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,803.2 | 985.5 | 3.86× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,483.7 | 901.8 | 3.86× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,309.0 | 856.5 | 3.86× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 19,428.6 | 5,028.6 | 3.86× faster |
| array equal | 1,024 elements | 1,395.5 | 361.0 | 3.87× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,286.3 | 849.5 | 3.87× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,699.5 | 956.0 | 3.87× faster |
| Output reuse: greater | 8 × 3, float64 | 379.5 | 98.0 | 3.87× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.87× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.1 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.1 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.1 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.1 | 400.0 | 3.88× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,178.5 | 304.0 | 3.88× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,283.0 | 846.7 | 3.88× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 383,471.0 | 98,898.0 | 3.88× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,282.8 | 846.5 | 3.88× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 1,711.0 | 441.0 | 3.88× faster |
| Output reuse: greater equal | 8 × 3, float64 | 381.3 | 98.3 | 3.88× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,727.0 | 445.0 | 3.88× faster |
| vecdot | 3 elements | 498.7 | 128.5 | 3.88× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 637.1 | 164.1 | 3.88× faster |
| interp.unordered | 3 elements | 686.8 | 176.8 | 3.89× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,576.6 | 2,464.5 | 3.89× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 7,237.5 | 1,862.5 | 3.89× faster |
| argmax | 1,024 elements | 1,211.5 | 311.7 | 3.89× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 212,011.7 | 54,554.5 | 3.89× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 188.3 | 48.4 | 3.89× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,700.0 | 2,750.1 | 3.89× faster |
| Array protocol: iter | 1,024 int64 elements | 19,388.0 | 4,980.4 | 3.89× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,751.5 | 1,475.2 | 3.90× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 2,954.8 | 756.8 | 3.90× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,286,000.0 | 841,200.0 | 3.91× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 19,747.6 | 5,047.6 | 3.91× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 20,090.5 | 5,133.3 | 3.91× faster |
| squared length | 1,024 elements | 900.3 | 230.0 | 3.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,343.4 | 853.1 | 3.92× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,971.0 | 5,094.1 | 3.92× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,360.7 | 857.0 | 3.92× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 649.6 | 165.6 | 3.92× faster |
| Output reuse: less equal | 8 × 3, float64 | 383.5 | 97.7 | 3.92× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 1,735.0 | 442.0 | 3.93× faster |
| identity | 2 × 2 | 1,068.3 | 272.0 | 3.93× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 644.9 | 164.1 | 3.93× faster |
| Output reuse: not equal | 8 × 3, float64 | 383.8 | 97.5 | 3.94× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 884.8 | 224.5 | 3.94× faster |
| Output reuse: equal | 8 × 3, float64 | 383.5 | 97.3 | 3.94× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,365.0 | 1,106.7 | 3.94× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,312.3 | 331.5 | 3.96× faster |
| Output reuse: less | 8 × 3, float64 | 386.0 | 97.2 | 3.97× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 6,790.0 | 1,710.0 | 3.97× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 691.8 | 174.2 | 3.97× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,908.8 | 983.7 | 3.97× faster |
| Arguments: randint dtype | 512 Boolean elements | 3,220.0 | 810.0 | 3.98× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,313.5 | 832.3 | 3.98× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 20,047.6 | 5,033.3 | 3.98× faster |
| Arguments: full like dtype | 8 × 3, int64 | 839.5 | 210.7 | 3.98× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 20,109.5 | 5,047.6 | 3.98× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,748.8 | 2,441.8 | 3.99× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,773.8 | 694.5 | 3.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,599.9 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 600.0 | 4.00× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 800.0 | 200.0 | 4.00× faster |
| in-place add | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place subtract | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise and | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise or | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place right shift | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,299.8 | 824.8 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 399.9 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 399.9 | 4.00× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,362.7 | 840.0 | 4.00× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,980.0 | 494.0 | 4.01× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 185,042.0 | 46,166.2 | 4.01× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 708.2 | 176.6 | 4.01× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,782.8 | 693.7 | 4.01× faster |
| stack | 1,024 elements | 1,909.1 | 475.3 | 4.02× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,909.0 | 973.3 | 4.02× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 2,002.0 | 498.0 | 4.02× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,771.0 | 440.0 | 4.03× faster |
| full like | 3 elements | 694.7 | 172.5 | 4.03× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,946.0 | 483.0 | 4.03× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 490,400.0 | 121,560.0 | 4.03× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,016.3 | 995.0 | 4.04× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,963.0 | 486.0 | 4.04× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,964.0 | 486.0 | 4.04× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,908.5 | 966.8 | 4.04× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 1,958.0 | 484.0 | 4.05× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,980.0 | 489.0 | 4.05× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 4,188.0 | 1,034.0 | 4.05× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 770.0 | 190.0 | 4.05× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,540.0 | 380.0 | 4.05× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,027.0 | 500.0 | 4.05× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 17,166.7 | 4,233.3 | 4.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,366.8 | 829.7 | 4.06× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 36,360.5 | 8,960.2 | 4.06× faster |
| Arguments: full like array fill | 512 × 3, float64 | 2,070.0 | 510.0 | 4.06× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 2,026.0 | 499.0 | 4.06× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 33,433.3 | 8,233.4 | 4.06× faster |
| Arguments: take wrap | 8 × 3, float64 | 731.0 | 180.0 | 4.06× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 803,273.7 | 197,688.7 | 4.06× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 709.0 | 174.2 | 4.07× faster |
| interp | 3 elements | 683.0 | 167.8 | 4.07× faster |
| degrees | 1,024 elements | 1,226.5 | 301.2 | 4.07× faster |
| Array protocol: repr | 1,024 int64 elements | 15,865.0 | 3,895.6 | 4.07× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,998.0 | 981.0 | 4.08× faster |
| where | 3 elements | 525.2 | 128.9 | 4.08× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,590.0 | 390.0 | 4.08× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,899.9 | 1,200.0 | 4.08× faster |
| rad2deg | 1,024 elements | 1,231.8 | 301.1 | 4.09× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,135.5 | 766.4 | 4.09× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 773.3 | 189.0 | 4.09× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 996,800.0 | 243,380.0 | 4.10× faster |
| integer operator.true divide | 3 elements, int64 | 594.6 | 144.9 | 4.10× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 558.5 | 136.0 | 4.11× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,699.9 | 900.1 | 4.11× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 33,433.3 | 8,133.3 | 4.11× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,100.0 | 2,699.9 | 4.11× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,011.0 | 489.0 | 4.11× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,152.7 | 766.4 | 4.11× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,779.0 | 1,647.8 | 4.11× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 2,855.5 | 694.0 | 4.11× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,354.3 | 571.9 | 4.12× faster |
| searchsorted | 3 elements | 623.0 | 151.2 | 4.12× faster |
| interp.unordered | 1,024 elements | 41,912.7 | 10,149.0 | 4.13× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 754.0 | 182.5 | 4.13× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,286.7 | 795.3 | 4.13× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,099.9 | 750.1 | 4.13× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,272,240.0 | 790,220.0 | 4.14× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,339.1 | 564.8 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.1 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,899.9 | 699.9 | 4.14× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 2,018.0 | 487.0 | 4.14× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,271.7 | 789.5 | 4.14× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 60,263.0 | 14,535.7 | 4.15× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,413.0 | 823.0 | 4.15× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 2,062.0 | 497.0 | 4.15× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,390.6 | 576.2 | 4.15× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 24,275.0 | 5,850.0 | 4.15× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,246.7 | 782.0 | 4.15× faster |
| around | 1,024 elements | 905.3 | 218.0 | 4.15× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 2,882.0 | 693.5 | 4.16× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,276,000.0 | 788,120.0 | 4.16× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 20,961.9 | 5,042.9 | 4.16× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 2,008.0 | 483.0 | 4.16× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 2,499.9 | 600.0 | 4.17× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.1 | 600.0 | 4.17× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 3,050.9 | 731.6 | 4.17× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 24,712.5 | 5,925.0 | 4.17× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 3,050.9 | 729.8 | 4.18× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 24,750.0 | 5,912.5 | 4.19× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 17,166.7 | 4,100.0 | 4.19× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,281.3 | 782.8 | 4.19× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,347.7 | 559.8 | 4.19× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,245,720.0 | 773,860.0 | 4.19× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,962.7 | 944.0 | 4.20× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 41,188.5 | 9,806.5 | 4.20× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 9,033.3 | 2,150.0 | 4.20× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,274.6 | 303.1 | 4.20× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,057.0 | 489.0 | 4.21× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,021.3 | 955.0 | 4.21× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,399.2 | 807.2 | 4.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,474.5 | 825.0 | 4.21× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 21,223.8 | 5,038.1 | 4.21× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 50,097.0 | 11,892.0 | 4.21× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,339.0 | 792.5 | 4.21× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 21,209.5 | 5,033.3 | 4.21× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,509.0 | 832.0 | 4.22× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 21,438.1 | 5,076.2 | 4.22× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 851.3 | 201.5 | 4.22× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 24,775.0 | 5,862.5 | 4.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,484.8 | 824.2 | 4.23× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 29,586.0 | 6,993.0 | 4.23× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,396.1 | 802.0 | 4.23× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 2,689.5 | 635.1 | 4.23× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 86,540.0 | 20,400.0 | 4.24× faster |
| cumsum | 1,024 elements | 4,306.2 | 1,014.5 | 4.24× faster |
| repeat | 3 elements | 612.7 | 144.3 | 4.25× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 9,133.3 | 2,150.0 | 4.25× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,238.5 | 291.5 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,699.9 | 400.0 | 4.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,699.9 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.1 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.1 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.1 | 400.0 | 4.25× faster |
| full | 3 elements | 542.0 | 127.5 | 4.25× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 41,010.5 | 9,643.7 | 4.25× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 268,507.8 | 62,979.5 | 4.26× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,696.5 | 866.8 | 4.26× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 710.2 | 166.4 | 4.27× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 707.0 | 165.6 | 4.27× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 209,685.7 | 49,104.5 | 4.27× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,147,620.0 | 502,120.0 | 4.28× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 1,913.5 | 447.2 | 4.28× faster |
| Arguments: full like shape | 8 × 3, float64 | 866.5 | 202.5 | 4.28× faster |
| hypot | 1,024 elements | 3,062.3 | 715.3 | 4.28× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,999.9 | 700.1 | 4.28× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 210,958.8 | 49,156.0 | 4.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,391.4 | 789.8 | 4.29× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,299.9 | 1,000.0 | 4.30× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,747.9 | 406.3 | 4.30× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 23,034.0 | 5,345.0 | 4.31× faster |
| vecdot | 1,024 elements | 923.0 | 214.0 | 4.31× faster |
| meshgrid | two 32-element vectors | 7,207.0 | 1,670.0 | 4.32× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 1,706.0 | 395.0 | 4.32× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,201.8 | 740.5 | 4.32× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,875.0 | 895.3 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 520,320.0 | 119,940.0 | 4.34× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 5,172.7 | 1,190.9 | 4.34× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 1,029,440.0 | 236,880.0 | 4.35× faster |
| Arguments: bincount minlength | 512 elements | 1,000.0 | 230.0 | 4.35× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,771.9 | 866.8 | 4.35× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,700.0 | 1,080.0 | 4.35× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 3,047.6 | 700.0 | 4.35× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 186,376.5 | 42,767.5 | 4.36× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,925.5 | 441.3 | 4.36× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,389.1 | 776.6 | 4.36× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 187,391.2 | 42,935.0 | 4.36× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,891.3 | 891.5 | 4.36× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,255.5 | 287.3 | 4.37× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 186,715.3 | 42,706.5 | 4.37× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,612.5 | 368.5 | 4.38× faster |
| logical and: int64 / int scalar first | 576 elements | 1,250.5 | 285.8 | 4.38× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,201.3 | 728.5 | 4.39× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 71,587.5 | 16,274.5 | 4.40× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,335,200.0 | 530,300.0 | 4.40× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 101,100.0 | 22,940.0 | 4.41× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,346.2 | 985.0 | 4.41× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,233.0 | 279.4 | 4.41× faster |
| Output reuse: argmax | 8 × 3, float64 | 640.3 | 145.0 | 4.42× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,924.8 | 886.7 | 4.43× faster |
| Arguments: ones like shape | 8 × 3, float64 | 889.8 | 201.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.1 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.1 | 700.1 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,099.9 | 699.9 | 4.43× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,640.0 | 370.0 | 4.43× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,257.3 | 734.8 | 4.43× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,621.1 | 590.6 | 4.44× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,775.0 | 625.0 | 4.44× faster |
| Arguments: index range | 8 × 3, float64 | 1,273.0 | 286.5 | 4.44× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 1,730.0 | 389.0 | 4.45× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,945.2 | 887.0 | 4.45× faster |
| Output reuse: argmin | 8 × 3, float64 | 630.8 | 141.8 | 4.45× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,511.3 | 563.3 | 4.46× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,357.5 | 976.8 | 4.46× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 503.3 | 112.8 | 4.46× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,732.0 | 388.0 | 4.46× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,791.7 | 625.0 | 4.47× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,760.0 | 394.0 | 4.47× faster |
| integer divide | 1,024 elements, int64 | 1,744.0 | 390.1 | 4.47× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 684.3 | 153.0 | 4.47× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,599.8 | 1,028.0 | 4.47× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 77,495.0 | 17,288.0 | 4.48× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 44,304.7 | 9,879.0 | 4.48× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 3,033.3 | 676.2 | 4.49× faster |
| logical and: int64 / int scalar | 576 elements | 1,274.3 | 284.0 | 4.49× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,750.0 | 390.0 | 4.49× faster |
| integer true divide | 1,024 elements, int64 | 1,753.1 | 390.5 | 4.49× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,781.2 | 396.7 | 4.49× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 103,112.5 | 22,957.5 | 4.49× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,662.5 | 591.8 | 4.50× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,873.7 | 861.0 | 4.50× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 899.9 | 200.0 | 4.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 899.9 | 200.0 | 4.50× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 102,961.8 | 22,883.3 | 4.50× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,529.3 | 562.1 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,699.9 | 600.0 | 4.50× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,510.0 | 780.0 | 4.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,657.8 | 590.6 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.1 | 600.0 | 4.50× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 17,973.0 | 3,990.5 | 4.50× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 103,172.8 | 22,906.3 | 4.50× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,385.0 | 1,195.0 | 4.51× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,300.3 | 731.5 | 4.51× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,265.5 | 723.5 | 4.51× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 36,733.4 | 8,133.3 | 4.52× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,777.5 | 393.5 | 4.52× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,656.8 | 1,030.5 | 4.52× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,544.1 | 562.9 | 4.52× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 37,396.0 | 8,268.5 | 4.52× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 103,066.3 | 22,782.2 | 4.52× faster |
| operator.matmul | 3 elements | 535.0 | 118.3 | 4.52× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,790.0 | 395.5 | 4.53× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 104,246.0 | 23,025.2 | 4.53× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,425.0 | 535.2 | 4.53× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,227.2 | 712.0 | 4.53× faster |
| Array method: mean | 1,024 elements | 1,636.8 | 361.0 | 4.53× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 164,729.7 | 36,291.2 | 4.54× faster |
| round | 1,024 elements | 848.3 | 186.8 | 4.54× faster |
| broadcast shapes | 3 elements | 858.7 | 189.0 | 4.54× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 5,163.7 | 1,136.4 | 4.54× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,869.8 | 851.5 | 4.54× faster |
| broadcast shapes | 1,024 elements | 858.5 | 188.7 | 4.55× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,570.7 | 564.8 | 4.55× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,787.0 | 392.5 | 4.55× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,378.7 | 961.7 | 4.55× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,730.8 | 380.0 | 4.55× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 447.0 | 98.0 | 4.56× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 483.5 | 106.0 | 4.56× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 103,157.2 | 22,613.5 | 4.56× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,344.2 | 732.5 | 4.57× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,496.9 | 327.7 | 4.57× faster |
| Contour: flatnonzero sparse | 2,048 elements | 1,224.7 | 268.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,599.9 | 350.1 | 4.57× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,199.8 | 700.1 | 4.57× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.1 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 350.1 | 4.57× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,833.0 | 2,807.0 | 4.57× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 699.9 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 349.9 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,397.7 | 305.5 | 4.58× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 485.0 | 106.0 | 4.58× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 206,353.5 | 45,057.2 | 4.58× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,989.0 | 434.0 | 4.58× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,750.1 | 600.0 | 4.58× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 206,334.7 | 44,957.2 | 4.59× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 40,237.5 | 8,765.0 | 4.59× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,690.5 | 802.2 | 4.60× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 93,940.0 | 20,420.0 | 4.60× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 213,348.7 | 46,313.3 | 4.61× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,987.0 | 431.0 | 4.61× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,661.0 | 794.0 | 4.61× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 211,540.3 | 45,857.7 | 4.61× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 19,550.0 | 4,237.5 | 4.61× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 383,283.8 | 83,045.7 | 4.62× faster |
| Output reuse: hypot | 8 × 3, float64 | 434.5 | 94.0 | 4.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,699.9 | 800.0 | 4.62× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,406.0 | 951.2 | 4.63× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,756.3 | 379.2 | 4.63× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,520.0 | 1,190.0 | 4.64× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 271,933.4 | 58,566.6 | 4.64× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,353.0 | 291.0 | 4.65× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 43,912.2 | 9,440.5 | 4.65× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 96,040.0 | 20,640.0 | 4.65× faster |
| flatnonzero | 3 elements | 782.0 | 167.7 | 4.66× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 19,700.0 | 4,225.0 | 4.66× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,634.4 | 564.8 | 4.66× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.1 | 4.66× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,493.8 | 320.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 299.9 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 299.9 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 299.9 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 299.9 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 299.9 | 4.67× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 273,966.6 | 58,633.4 | 4.67× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,281.0 | 699.0 | 4.69× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 831,760.0 | 176,800.0 | 4.70× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 725.0 | 153.9 | 4.71× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 85,580.0 | 18,160.0 | 4.71× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,527.0 | 324.0 | 4.71× faster |
| take | 3 elements | 656.5 | 139.3 | 4.71× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,754.0 | 795.3 | 4.72× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,101.8 | 1,078.9 | 4.73× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,770.0 | 796.8 | 4.73× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,315.0 | 700.2 | 4.73× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,249.5 | 263.9 | 4.73× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 97,380.0 | 20,560.0 | 4.74× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,256.6 | 476.2 | 4.74× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,289.7 | 693.8 | 4.74× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 4,943.9 | 1,042.1 | 4.74× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,114.0 | 1,077.2 | 4.75× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 447.5 | 94.0 | 4.76× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 4,964.9 | 1,042.1 | 4.76× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 448.7 | 94.0 | 4.77× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 298.4 | 62.5 | 4.77× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,987,440.0 | 833,820.0 | 4.78× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 299.2 | 62.5 | 4.79× faster |
| moveaxis | 16 × 64 | 1,735.5 | 362.3 | 4.79× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 292.2 | 60.9 | 4.79× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,322.0 | 692.7 | 4.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 499.9 | 4.80× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 97,680.0 | 20,320.0 | 4.81× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,459.8 | 718.8 | 4.81× faster |
| moveaxis | 1 × 3 | 1,745.5 | 362.5 | 4.82× faster |
| ravel multi index | 1,024 elements | 3,719.5 | 772.3 | 4.82× faster |
| ptp | 1,024 elements | 1,766.5 | 366.7 | 4.82× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 1,756.5 | 364.5 | 4.82× faster |
| Array protocol: contains | 1,024 int64 elements | 1,251.4 | 259.6 | 4.82× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,291.8 | 682.0 | 4.83× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,662.3 | 344.2 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,450.0 | 300.1 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,450.0 | 300.1 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.1 | 600.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.1 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,450.0 | 299.9 | 4.84× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,450.0 | 299.9 | 4.84× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 1,766.5 | 365.0 | 4.84× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 23,675.0 | 4,887.5 | 4.84× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,890.0 | 390.0 | 4.85× faster |
| stack | 3 elements | 1,378.0 | 284.3 | 4.85× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 10,322.0 | 2,127.5 | 4.85× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,214.7 | 662.3 | 4.85× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.1 | 350.1 | 4.86× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,160.0 | 6,415.0 | 4.86× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,810.0 | 5,725.0 | 4.86× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 23,987.5 | 4,937.5 | 4.86× faster |
| argmin | 3 elements | 695.0 | 143.0 | 4.86× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 3,668,880.0 | 753,920.0 | 4.87× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 24,037.5 | 4,937.5 | 4.87× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,259.0 | 258.6 | 4.87× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,942.5 | 604.2 | 4.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,400.0 | 899.9 | 4.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 449.9 | 4.89× faster |
| hstack | 1,024 elements | 1,571.9 | 321.4 | 4.89× faster |
| argmax | 3 elements | 694.7 | 142.0 | 4.89× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 56,633.3 | 11,566.7 | 4.90× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 23,937.5 | 4,887.5 | 4.90× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 83,966.6 | 17,133.3 | 4.90× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,789.9 | 364.5 | 4.91× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,549.7 | 519.3 | 4.91× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 3,559,940.0 | 723,300.0 | 4.92× faster |
| 2D vector cross product | pre-existing rows | 347.3 | 70.5 | 4.93× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,271.5 | 257.8 | 4.93× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 975.0 | 197.7 | 4.93× faster |
| Array method: any | 1,024 elements | 1,270.5 | 257.5 | 4.93× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,600.2 | 729.5 | 4.94× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 103,353.7 | 20,926.2 | 4.94× faster |
| Arguments: ones dtype | 8 × 3, int64 | 689.5 | 139.5 | 4.94× faster |
| Output reuse: right shift | 8 × 3, int64 | 446.8 | 90.3 | 4.95× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 447,220.0 | 90,280.0 | 4.95× faster |
| Output reuse: left shift | 8 × 3, int64 | 442.8 | 89.2 | 4.96× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 57,133.4 | 11,500.0 | 4.97× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 84,000.0 | 16,900.0 | 4.97× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 982.0 | 197.3 | 4.98× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 102,891.8 | 20,663.8 | 4.98× faster |
| Array method: sum | 3 elements | 417.0 | 83.7 | 4.98× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,550.0 | 6,335.0 | 4.98× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,639.8 | 730.5 | 4.98× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 83,900.0 | 16,800.1 | 4.99× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 23,487.5 | 4,700.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,499.9 | 300.1 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,499.9 | 300.1 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,499.9 | 300.1 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,499.9 | 300.1 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,499.9 | 300.1 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,499.9 | 300.1 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,499.9 | 300.1 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.1 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.1 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.1 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.1 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.1 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.1 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.1 | 300.1 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.1 | 300.1 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.1 | 300.1 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.1 | 300.1 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.1 | 300.1 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.1 | 300.1 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.1 | 300.1 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.1 | 300.1 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.1 | 300.1 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.1 | 300.1 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.1 | 300.1 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.1 | 300.1 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.1 | 300.1 | 5.00× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,550.0 | 310.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,499.9 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,499.9 | 299.9 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,499.9 | 299.9 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,499.9 | 299.9 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,499.9 | 299.9 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 299.9 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 299.9 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.1 | 299.9 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,560.0 | 5,685.0 | 5.02× faster |
| around | 3 elements | 695.0 | 138.2 | 5.03× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,155.0 | 5,000.0 | 5.03× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,716.4 | 2,719.5 | 5.04× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,730.9 | 2,719.5 | 5.05× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 23,487.5 | 4,650.0 | 5.05× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,389.1 | 275.0 | 5.05× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,210.0 | 4,990.0 | 5.05× faster |
| argsort | 3 elements, non-monotonic | 806.5 | 159.5 | 5.06× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,252.7 | 247.7 | 5.06× faster |
| Arguments: fromiter count | 512 Python integers | 7,290.0 | 1,440.0 | 5.06× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 3,642,840.0 | 716,380.0 | 5.09× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,398.4 | 275.0 | 5.09× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,244.0 | 637.7 | 5.09× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 576 × 3 | 4,721.1 | 928.1 | 5.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,459.0 | 679.7 | 5.09× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 5,000.0 | 982.5 | 5.09× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 442,380.0 | 86,920.0 | 5.09× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,850.0 | 2,720.3 | 5.09× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,271.1 | 249.2 | 5.10× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 5,021.1 | 984.2 | 5.10× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 17,213.5 | 3,374.0 | 5.10× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,847.7 | 2,712.5 | 5.11× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 6,126,780.0 | 1,199,960.0 | 5.11× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 23,962.5 | 4,687.5 | 5.11× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 576 × 3 | 4,728.1 | 924.6 | 5.11× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 23,987.5 | 4,687.5 | 5.12× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,862.9 | 558.6 | 5.13× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 2, float64 | 90,004.0 | 17,542.0 | 5.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,596.1 | 700.8 | 5.13× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 405.8 | 79.0 | 5.14× faster |
| broadcast to | 3 elements | 1,535.5 | 298.8 | 5.14× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,766.0 | 2,678.1 | 5.14× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 350.1 | 5.14× faster |
| inner | 3 elements | 549.3 | 106.7 | 5.15× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,931,360.0 | 958,320.0 | 5.15× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,488.0 | 289.0 | 5.15× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 85,100.0 | 16,520.0 | 5.15× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 6,403.5 | 1,243.0 | 5.15× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 6,368.5 | 1,236.0 | 5.15× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 195,791.5 | 37,991.7 | 5.15× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,320.0 | 450.0 | 5.16× faster |
| broadcast to | 1,024 elements | 1,543.7 | 299.0 | 5.16× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.1 | 300.1 | 5.16× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,550.1 | 300.1 | 5.16× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,099.9 | 600.0 | 5.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,099.9 | 600.0 | 5.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.1 | 600.0 | 5.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.1 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,550.0 | 299.9 | 5.17× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 17,766.7 | 3,433.3 | 5.17× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 17,766.7 | 3,433.3 | 5.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 853.9 | 164.8 | 5.18× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 1,039,140.0 | 199,980.0 | 5.20× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,495.3 | 287.8 | 5.20× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 473,660.0 | 91,100.0 | 5.20× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,020.0 | 580.0 | 5.21× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 1,996.0 | 383.0 | 5.21× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 209,076.0 | 40,113.7 | 5.21× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,860.0 | 4,960.0 | 5.21× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,920.0 | 4,960.0 | 5.23× faster |
| indices | 32 × 32 | 2,528.0 | 483.7 | 5.23× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 198,775.2 | 38,006.7 | 5.23× faster |
| sum | 1,024 elements | 1,116.7 | 213.5 | 5.23× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,033.2 | 2,682.8 | 5.23× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,651.0 | 697.7 | 5.23× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 19,900.0 | 3,800.0 | 5.24× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 240,313.5 | 45,874.0 | 5.24× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 868.0 | 165.6 | 5.24× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 210,929.8 | 40,209.3 | 5.25× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,229.0 | 1,186.8 | 5.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,099.9 | 400.0 | 5.25× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 800.0 | 5.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.1 | 400.0 | 5.25× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,570.0 | 1,060.0 | 5.25× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 450,200.0 | 85,580.0 | 5.26× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 6,931.5 | 1,316.5 | 5.27× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 83,833.4 | 15,900.0 | 5.27× faster |
| array | 1,024 elements | 20,979.0 | 3,978.1 | 5.27× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 4,963.2 | 940.3 | 5.28× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,011.0 | 381.0 | 5.28× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 286,800.0 | 54,300.0 | 5.28× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,536,680.0 | 480,240.0 | 5.28× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 19,900.0 | 3,766.7 | 5.28× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 2,043.0 | 386.0 | 5.29× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 241,350.0 | 45,595.5 | 5.29× faster |
| nonzero | 1,024 elements | 2,990.7 | 565.0 | 5.29× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,650.0 | 5,030.0 | 5.30× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 4,843.9 | 914.0 | 5.30× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,363.7 | 1,012.1 | 5.30× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 36,633.3 | 6,899.9 | 5.31× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,373.4 | 1,011.7 | 5.31× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 35,937 × 2 × 3 | 852,000.0 | 160,160.0 | 5.32× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 242,841.3 | 45,641.0 | 5.32× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,081,160.0 | 954,720.0 | 5.32× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,648.3 | 685.3 | 5.32× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 82,900.0 | 15,560.0 | 5.33× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 213,966.7 | 40,145.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,599.9 | 300.1 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.1 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.1 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.1 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 300.1 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 300.1 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.1 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.1 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 300.1 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.1 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.1 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.1 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.1 | 5.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.1 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 300.1 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.1 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.1 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.1 | 5.33× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 214,460.7 | 40,225.2 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,599.9 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,599.9 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 4,828.1 | 905.3 | 5.33× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 150.0 | 5.33× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 68,100.0 | 12,766.7 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,599.9 | 299.9 | 5.34× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 299.9 | 5.34× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| amin | 1,024 elements | 1,004.6 | 188.2 | 5.34× faster |
| fromiter | 1,024 elements | 14,108.3 | 2,641.8 | 5.34× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 9,350.0 | 1,750.0 | 5.34× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 9,350.0 | 1,750.0 | 5.34× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 6,603.5 | 1,235.5 | 5.34× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,850.0 | 5,020.0 | 5.35× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 988,500.0 | 184,780.0 | 5.35× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 245,162.2 | 45,776.8 | 5.36× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 6,630.0 | 1,237.5 | 5.36× faster |
| take | 1,024 elements | 2,465.5 | 460.0 | 5.36× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 68,100.0 | 12,700.0 | 5.36× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 206,327.8 | 38,445.8 | 5.37× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 206,290.0 | 38,389.0 | 5.37× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 2,059.0 | 383.0 | 5.38× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 284,660.0 | 52,920.0 | 5.38× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 207,802.2 | 38,611.2 | 5.38× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 893.7 | 166.0 | 5.38× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 208,697.7 | 38,749.8 | 5.39× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 296,000.0 | 54,933.4 | 5.39× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 465,360.0 | 86,360.0 | 5.39× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 1,191,680.0 | 221,100.0 | 5.39× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 207,826.3 | 38,513.7 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.1 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.1 | 500.1 | 5.40× faster |
| amax | 1,024 elements | 1,010.0 | 186.8 | 5.41× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,587.5 | 663.3 | 5.41× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,045.0 | 5,000.0 | 5.41× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 4,964.9 | 917.5 | 5.41× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 208,306.8 | 38,492.5 | 5.41× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 208,743.8 | 38,565.8 | 5.41× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,032.0 | 559.4 | 5.42× faster |
| zeros like | 1,024 elements | 929.9 | 171.5 | 5.42× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,863.3 | 343.2 | 5.43× faster |
| Output reuse: stack | 8 × 3, float64 | 1,598.5 | 293.7 | 5.44× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 210,078.3 | 38,530.8 | 5.45× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 7, float64 | 548,300.0 | 100,540.0 | 5.45× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 903.9 | 165.6 | 5.46× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,230.0 | 4,970.0 | 5.48× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 198,078.8 | 36,139.7 | 5.48× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 198,360.3 | 36,151.7 | 5.49× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,650.0 | 300.1 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,199.8 | 400.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 400.0 | 5.50× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,400.0 | 800.0 | 5.50× faster |
| interp | 1,024 elements | 4,815.5 | 875.0 | 5.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,384.5 | 251.5 | 5.50× faster |
| argwhere | 1,024 elements | 4,067.6 | 738.8 | 5.51× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 10,190.0 | 1,850.0 | 5.51× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 555,161.0 | 100,551.0 | 5.52× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,324.0 | 1,142.5 | 5.54× faster |
| Arguments: split axis | 512 × 3, float64 | 3,875.0 | 700.0 | 5.54× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,934.0 | 1,790.5 | 5.55× faster |
| Arguments: split axis | 8 × 3, float64 | 3,843.3 | 692.5 | 5.55× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,135.5 | 564.8 | 5.55× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 86,960.0 | 15,660.0 | 5.55× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 200,734.2 | 36,091.0 | 5.56× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 2,025.0 | 363.5 | 5.57× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,145.7 | 564.5 | 5.57× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 15,653.0 | 2,807.5 | 5.58× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 299,000.0 | 53,599.9 | 5.58× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 375.0 | 67.2 | 5.58× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,201.8 | 573.5 | 5.58× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 669,020.0 | 119,780.0 | 5.59× faster |
| zeros like: dtype=int | 512 elements | 950.0 | 170.0 | 5.59× faster |
| zeros like: dtype=float | 512 elements | 950.0 | 170.0 | 5.59× faster |
| Output reuse: var | 512 × 3, float64 | 13,346.0 | 2,385.5 | 5.59× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,600.0 | 1,000.0 | 5.60× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,065,240.0 | 725,600.0 | 5.60× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 1,043,100.0 | 186,020.0 | 5.61× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 2,033.0 | 362.5 | 5.61× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 4,817.5 | 857.9 | 5.62× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,900.5 | 516.2 | 5.62× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,646.5 | 293.0 | 5.62× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 203,235.5 | 36,153.7 | 5.62× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,189.3 | 567.0 | 5.62× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,188.3 | 566.4 | 5.63× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,355.5 | 2,550.0 | 5.63× faster |
| expand dims | 3 elements | 1,078.3 | 191.5 | 5.63× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 4,836.8 | 857.9 | 5.64× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,360.2 | 2,546.9 | 5.64× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,383.6 | 2,548.4 | 5.64× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,369.9 | 2,545.3 | 5.65× faster |
| fabs | 1,024 elements | 1,570.8 | 277.8 | 5.66× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,699.9 | 300.1 | 5.66× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,699.9 | 300.1 | 5.66× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,699.9 | 300.1 | 5.66× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,699.9 | 300.1 | 5.66× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 1,053,180.0 | 185,920.0 | 5.66× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.1 | 300.1 | 5.66× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.1 | 300.1 | 5.66× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.1 | 300.1 | 5.66× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,700.0 | 300.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.2 | 899.9 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.1 | 299.9 | 5.67× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,868.7 | 1,209.0 | 5.68× faster |
| Output reuse: amax | 8 × 3, float64 | 1,252.7 | 220.5 | 5.68× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 7,250.0 | 1,275.0 | 5.69× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 871.1 | 153.1 | 5.69× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 227,871.8 | 40,037.5 | 5.69× faster |
| unique: return index | 512 elements | 13,390.0 | 2,350.0 | 5.70× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,250.8 | 570.5 | 5.70× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,269.5 | 2,503.9 | 5.70× faster |
| expand dims | 1,024 elements | 1,082.3 | 189.7 | 5.70× faster |
| Output reuse: stack | 512 × 3, float64 | 4,444.2 | 778.7 | 5.71× faster |
| Output reuse: std | 512 × 3, float64 | 13,979.8 | 2,447.3 | 5.71× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 375.0 | 65.6 | 5.71× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,149.9 | 900.1 | 5.72× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,894.3 | 505.7 | 5.72× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,480.3 | 782.7 | 5.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,432.5 | 599.5 | 5.73× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,890.0 | 330.0 | 5.73× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 453,001.0 | 79,083.3 | 5.73× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 194,169.5 | 33,870.0 | 5.73× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,078,160.0 | 362,500.0 | 5.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,430.3 | 598.0 | 5.74× faster |
| split | 1,024 elements | 4,404.0 | 767.5 | 5.74× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,356.3 | 584.4 | 5.74× faster |
| array split | 1,024 elements | 3,970.3 | 690.7 | 5.75× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,299.9 | 400.0 | 5.75× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,530.0 | 440.0 | 5.75× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 800.0 | 5.75× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 87,880.0 | 15,280.0 | 5.75× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 229,506.2 | 39,868.0 | 5.76× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 4,859.6 | 843.9 | 5.76× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 230,572.0 | 39,943.5 | 5.77× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 495,544.2 | 85,820.8 | 5.77× faster |
| Output reuse: amin | 8 × 3, float64 | 1,256.2 | 217.5 | 5.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 900.1 | 5.78× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 4,864.9 | 842.1 | 5.78× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 891.4 | 153.9 | 5.79× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 30,814.0 | 5,320.0 | 5.79× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,403.8 | 587.5 | 5.79× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,450.0 | 249.9 | 5.80× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 196,662.5 | 33,866.3 | 5.81× faster |
| flatnonzero | 1,024 elements | 3,401.5 | 585.3 | 5.81× faster |
| radians | 1,024 elements | 1,223.0 | 210.0 | 5.82× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 231,957.0 | 39,812.0 | 5.83× faster |
| meshgrid | two 3-element vectors | 6,564.0 | 1,126.3 | 5.83× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 88,480.0 | 15,180.0 | 5.83× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,250.0 | 900.1 | 5.83× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 7,237.5 | 1,237.5 | 5.85× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,644.9 | 2,503.9 | 5.85× faster |
| deg2rad | 1,024 elements | 1,227.9 | 209.9 | 5.85× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,100.0 | 700.1 | 5.86× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,520.0 | 600.0 | 5.87× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 31,144.5 | 5,306.0 | 5.87× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,699.9 | 800.0 | 5.87× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 450.0 | 76.6 | 5.88× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 4,900.0 | 833.3 | 5.88× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 4,910.5 | 835.1 | 5.88× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,954.7 | 1,012.5 | 5.88× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 5,050.0 | 858.3 | 5.88× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,299.9 | 900.1 | 5.89× faster |
| Array method: mean | 3 elements | 1,439.8 | 244.5 | 5.89× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 451.6 | 76.6 | 5.90× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 451.6 | 76.6 | 5.90× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 451.6 | 76.6 | 5.90× faster |
| split | 3 elements | 3,828.2 | 649.0 | 5.90× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 98,538.3 | 16,683.0 | 5.91× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 452.3 | 76.6 | 5.91× faster |
| dot | 3 elements | 422.1 | 71.4 | 5.91× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 265,225.5 | 44,822.8 | 5.92× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 87,940.0 | 14,860.0 | 5.92× faster |
| array split | 3 elements | 3,415.0 | 576.0 | 5.93× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 454.7 | 76.6 | 5.94× faster |
| round | 3 elements | 642.2 | 107.9 | 5.95× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 290,933.4 | 48,833.3 | 5.96× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 5,066.7 | 850.0 | 5.96× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,475.0 | 415.0 | 5.96× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,850.0 | 310.0 | 5.97× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 10,190.0 | 1,705.0 | 5.98× faster |
| argmin | 1,024 elements | 1,222.5 | 204.5 | 5.98× faster |
| 2D vector dot product | pre-existing rows | 420.3 | 70.2 | 5.98× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 16,447.0 | 2,746.5 | 5.99× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 100.1 | 5.99× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 100.1 | 5.99× faster |
| in-place add | 3 elements | 600.0 | 100.1 | 5.99× faster |
| in-place subtract | 3 elements | 600.0 | 100.1 | 5.99× faster |
| in-place multiply | 3 elements | 600.0 | 100.1 | 5.99× faster |
| in-place true divide | 3 elements | 600.0 | 100.1 | 5.99× faster |
| in-place floor divide | 3 elements | 600.0 | 100.1 | 5.99× faster |
| in-place mod | 3 elements | 600.0 | 100.1 | 5.99× faster |
| in-place bitwise and | 3 elements | 600.0 | 100.1 | 5.99× faster |
| in-place left shift | 3 elements | 600.0 | 100.1 | 5.99× faster |
| in-place right shift | 3 elements | 600.0 | 100.1 | 5.99× faster |
| searchsorted | 1,024 elements | 9,553.8 | 1,593.0 | 6.00× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 18,251.3 | 3,042.5 | 6.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 849.9 | 6.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 299.9 | 6.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,025.0 | 170.3 | 6.02× faster |
| 3D vector dot product | pre-existing rows | 428.6 | 71.2 | 6.02× faster |
| Arguments: var correction | 512 × 3, float64 | 13,695.0 | 2,270.0 | 6.03× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 247,633.3 | 41,033.3 | 6.03× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,937.0 | 1,645.5 | 6.04× faster |
| nansum | 1,024 elements, finite/NaN | 4,571.5 | 755.8 | 6.05× faster |
| Arguments: flip axis | 512 × 3, float64 | 1,030.0 | 170.0 | 6.06× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,550.3 | 1,078.5 | 6.07× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 16,699.0 | 2,747.0 | 6.08× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,870.0 | 2,280.0 | 6.08× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,685.0 | 2,240.0 | 6.11× faster |
| Arguments: std correction | 512 × 3, float64 | 14,175.0 | 2,315.0 | 6.12× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 6, float64 | 485,308.0 | 79,246.0 | 6.12× faster |
| mean: empty rows | 576 elements | 4,093.7 | 668.3 | 6.13× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,764.8 | 287.5 | 6.14× faster |
| zeros like: dtype=int | 8 elements | 800.0 | 130.0 | 6.15× faster |
| zeros like: dtype=float | 8 elements | 800.0 | 130.0 | 6.15× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,095.7 | 178.0 | 6.16× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,778.7 | 288.0 | 6.18× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 14,720.3 | 2,380.0 | 6.18× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,266.8 | 204.7 | 6.19× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,290.0 | 370.0 | 6.19× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,708,680.0 | 437,560.0 | 6.19× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,780.0 | 610.0 | 6.20× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,355.0 | 380.0 | 6.20× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 44,285.0 | 7,144.5 | 6.20× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,860.0 | 300.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.1 | 499.9 | 6.20× faster |
| zeros like: dtype=bool | 512 elements | 870.0 | 140.0 | 6.21× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 6,840.5 | 1,100.0 | 6.22× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 86,740.0 | 13,940.0 | 6.22× faster |
| isneginf | 1,024 elements | 1,343.8 | 215.3 | 6.24× faster |
| random.randint | 1,024 elements | 8,125.5 | 1,300.5 | 6.25× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,250.0 | 360.0 | 6.25× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 252,800.0 | 40,400.0 | 6.26× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,460.0 | 2,310.0 | 6.26× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 3,082,380.0 | 492,340.0 | 6.26× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,469.9 | 553.9 | 6.26× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,198.4 | 510.5 | 6.26× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,535.0 | 2,320.0 | 6.27× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 342,940.0 | 54,700.0 | 6.27× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 186,615.8 | 29,741.7 | 6.27× faster |
| Arguments: flip axis | 8 × 3, float64 | 1,001.0 | 159.5 | 6.28× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,390.0 | 540.0 | 6.28× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 185,455.5 | 29,540.0 | 6.28× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,100.0 | 175.0 | 6.29× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 500.0 | 6.30× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,150.0 | 499.9 | 6.30× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,340.0 | 370.0 | 6.32× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,811,640.0 | 444,560.0 | 6.32× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 3,181,140.0 | 502,740.0 | 6.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,899.9 | 300.1 | 6.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,899.9 | 300.1 | 6.33× faster |
| Arguments: interp period | 8 elements | 6,022.5 | 945.2 | 6.37× faster |
| bincount | 1,024 elements | 1,573.0 | 246.5 | 6.38× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,189.6 | 1,908.1 | 6.39× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,955.0 | 931.2 | 6.39× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 3,710.0 | 580.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 499.9 | 6.40× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 851.5 | 133.0 | 6.40× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 13,290.9 | 2,072.7 | 6.41× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,695.0 | 420.0 | 6.42× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,189.8 | 964.5 | 6.42× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 13,300.0 | 2,063.6 | 6.44× faster |
| cumsum | 3 elements | 923.5 | 143.3 | 6.45× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 3,750.0 | 580.0 | 6.47× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 190,995.0 | 29,533.7 | 6.47× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 194,824.3 | 30,093.0 | 6.47× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 6,785.0 | 1,047.5 | 6.48× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 35,887.5 | 5,540.0 | 6.48× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 474.2 | 73.0 | 6.50× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 195,935.0 | 30,159.0 | 6.50× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,915,240.0 | 448,460.0 | 6.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 499.9 | 6.50× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 192,193.2 | 29,523.8 | 6.51× faster |
| ones like | 3 elements | 840.3 | 129.0 | 6.51× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 13,281.8 | 2,036.4 | 6.52× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,953.7 | 912.0 | 6.53× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 480.2 | 73.5 | 6.53× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,887,400.0 | 441,500.0 | 6.54× faster |
| Arguments: take clip | 512 × 3, float64 | 3,730.0 | 570.0 | 6.54× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 368.8 | 56.3 | 6.56× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 196,492.5 | 29,955.5 | 6.56× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 35,835.5 | 5,462.5 | 6.56× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 7,045.5 | 1,072.7 | 6.57× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 2,365,866.7 | 360,199.9 | 6.57× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,235.0 | 340.0 | 6.57× faster |
| diagflat | 32 elements | 2,791.5 | 424.0 | 6.58× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 13,254.5 | 2,009.1 | 6.60× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 93,220.0 | 14,120.0 | 6.60× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 281,333.3 | 42,566.7 | 6.61× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 196,220.0 | 29,676.8 | 6.61× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 194,929.7 | 29,380.2 | 6.63× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 199,869.5 | 30,003.2 | 6.66× faster |
| linspace: dtype=bool | 512 samples | 3,935.0 | 590.0 | 6.67× faster |
| linspace: dtype=int64 | 512 samples | 4,275.0 | 640.0 | 6.68× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 161,700.3 | 24,176.0 | 6.69× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,785.0 | 2,360.0 | 6.69× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,124.5 | 167.5 | 6.71× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 19,070.5 | 2,840.0 | 6.71× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 198,150.8 | 29,428.5 | 6.73× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,189.8 | 473.4 | 6.74× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 19,161.0 | 2,839.0 | 6.75× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,235.0 | 1,220.0 | 6.75× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,320.0 | 1,230.0 | 6.76× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 6,834,160.0 | 1,010,140.0 | 6.77× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 199,301.8 | 29,458.0 | 6.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,580.5 | 528.1 | 6.78× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 7,275,500.0 | 1,070,220.0 | 6.80× faster |
| ones | 3 elements | 586.3 | 86.1 | 6.81× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 6,900.0 | 1,009.1 | 6.84× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 5,000.0 | 730.0 | 6.85× faster |
| unique: return index | 8 elements | 2,880.0 | 420.0 | 6.86× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,502.2 | 801.8 | 6.86× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 2,573.8 | 373.5 | 6.89× faster |
| isneginf | 3 elements | 944.0 | 136.8 | 6.90× faster |
| outer | 3 elements | 1,246.2 | 180.5 | 6.90× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,280.0 | 330.0 | 6.91× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 442,172.0 | 63,988.3 | 6.91× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 289,133.4 | 41,833.3 | 6.91× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,506.5 | 795.5 | 6.92× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,537.2 | 222.0 | 6.92× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 443,778.0 | 63,831.3 | 6.95× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 630,454.2 | 90,381.2 | 6.98× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 7,684.0 | 1,101.0 | 6.98× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,336.8 | 191.3 | 6.99× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| Output reuse: round | 8 × 3, float64 | 597.0 | 85.3 | 7.00× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 6,531.5 | 932.0 | 7.01× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 399,321.2 | 56,856.7 | 7.02× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 192,159.5 | 27,338.5 | 7.03× faster |
| any | 3 elements | 1,197.0 | 170.0 | 7.04× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 14,000.0 | 1,988.2 | 7.04× faster |
| Output reuse: radians | 512 × 3, float64 | 1,616.2 | 229.5 | 7.04× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,539.0 | 784.2 | 7.06× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 4,822.8 | 682.5 | 7.07× faster |
| random.uniform | 3 elements | 1,235.7 | 174.2 | 7.09× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 564.7 | 79.5 | 7.10× faster |
| mean | 1,024 elements | 1,897.0 | 266.8 | 7.11× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 4,833.3 | 678.9 | 7.12× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 2,627,833.3 | 368,766.6 | 7.13× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 407,202.0 | 57,020.3 | 7.14× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,538.7 | 773.8 | 7.16× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,843.5 | 257.5 | 7.16× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 9, float64 | 699,844.0 | 97,466.0 | 7.18× faster |
| Output reuse: sum | 8 × 3, float64 | 1,195.5 | 166.0 | 7.20× faster |
| hstack | 3 elements | 1,010.6 | 140.1 | 7.22× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 192,682.3 | 26,677.0 | 7.22× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,532.8 | 488.3 | 7.24× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,237.2 | 171.0 | 7.24× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 207,688.2 | 28,683.5 | 7.24× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 206,881.7 | 28,536.5 | 7.25× faster |
| tile | 1,024 elements | 2,291.3 | 316.0 | 7.25× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 691,345.3 | 95,334.5 | 7.25× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 207,899.3 | 28,587.0 | 7.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,099.9 | 700.1 | 7.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 699.9 | 7.29× faster |
| clip | 3 elements | 1,230.5 | 168.5 | 7.30× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,850.0 | 390.0 | 7.31× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 300.1 | 7.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.1 | 449.9 | 7.33× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 983,720.0 | 133,860.0 | 7.35× faster |
| sort | 64 × 64, bool, strided axis 0 | 29,970.2 | 4,077.2 | 7.35× faster |
| Output reuse: prod | 8 × 3, float64 | 1,125.0 | 153.0 | 7.35× faster |
| interp.periodic | 3 elements | 5,909.2 | 802.5 | 7.36× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 48,415.5 | 6,566.5 | 7.37× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 658,618.0 | 89,280.5 | 7.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,596.5 | 352.0 | 7.38× faster |
| prod | 3 elements | 933.7 | 126.5 | 7.38× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 778,140.0 | 105,309.0 | 7.39× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 499.9 | 7.40× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.1 | 499.9 | 7.40× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 8, float64 | 548,080.0 | 73,568.0 | 7.45× faster |
| Arguments: index memoryview | 8 × 3, float64 | 940.2 | 126.0 | 7.46× faster |
| squared length | 3 elements | 464.7 | 62.0 | 7.49× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,499.9 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,499.9 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,499.9 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.1 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.1 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.1 | 200.0 | 7.50× faster |
| 3D vector squared length | pre-existing rows | 465.2 | 61.8 | 7.52× faster |
| Contour: bound column add | 40 × 2, float64 | 369.0 | 49.0 | 7.53× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,225.0 | 1,225.0 | 7.53× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,323.6 | 1,765.3 | 7.55× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,199,100.0 | 158,820.0 | 7.55× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 405,740.0 | 53,680.0 | 7.56× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 268,799.8 | 35,559.2 | 7.56× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,515.0 | 2,840.0 | 7.58× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 324,682.8 | 42,830.2 | 7.58× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 404,658.5 | 53,354.0 | 7.58× faster |
| Output reuse: logical and | 8 × 3, float64 | 928.5 | 122.3 | 7.60× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,050.0 | 1,187.5 | 7.62× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,200.0 | 1,600.0 | 7.62× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 691,994.8 | 90,728.5 | 7.63× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 6,564.0 | 859.0 | 7.64× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 408,488.5 | 53,429.2 | 7.65× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 308,066.8 | 40,260.8 | 7.65× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,316.5 | 171.7 | 7.67× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,248.0 | 162.0 | 7.70× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,080.0 | 140.0 | 7.71× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,128.5 | 146.3 | 7.72× faster |
| 2D vector squared length | pre-existing rows | 468.0 | 60.6 | 7.73× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,099.9 | 400.0 | 7.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.1 | 400.0 | 7.75× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 1,839.8 | 237.0 | 7.76× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 927.7 | 119.5 | 7.76× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,321.0 | 170.0 | 7.77× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 471,540.0 | 60,480.0 | 7.80× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,100.0 | 1,550.0 | 7.81× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 253,740.0 | 32,420.0 | 7.83× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 254,660.0 | 32,520.0 | 7.83× faster |
| zeros like | 3 elements | 742.4 | 94.5 | 7.85× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,680.0 | 340.0 | 7.88× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,114.3 | 141.3 | 7.89× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 253,560.0 | 32,140.0 | 7.89× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 253,520.0 | 32,120.0 | 7.89× faster |
| ptp | 3 elements | 1,539.0 | 194.3 | 7.92× faster |
| var | 1,024 elements | 5,850.3 | 738.0 | 7.93× faster |
| std | 1,024 elements | 6,234.8 | 785.8 | 7.93× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,700.0 | 340.0 | 7.94× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,105.3 | 138.5 | 7.98× faster |
| cumprod | 3 elements | 874.4 | 109.5 | 7.99× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 186,804.0 | 23,351.2 | 8.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| diagflat | 3 elements | 2,506.8 | 313.0 | 8.01× faster |
| isposinf | 1,024 elements | 1,707.7 | 212.8 | 8.03× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,155,260.0 | 143,780.0 | 8.03× faster |
| linspace: subnormal scalar endpoints, retstep=True | 512 samples | 4,040.0 | 500.0 | 8.08× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,010,380.0 | 124,740.0 | 8.10× faster |
| linspace: dtype=int64 | 8 samples | 3,410.0 | 420.0 | 8.12× faster |
| Arguments: unique options | 512 elements | 21,010.0 | 2,570.0 | 8.18× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,040.0 | 370.0 | 8.22× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 186,738.7 | 22,683.0 | 8.23× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 6,768.5 | 821.5 | 8.24× faster |
| Output reuse: any | 8 × 3, float64 | 1,174.0 | 141.8 | 8.28× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 3,038,600.0 | 366,666.7 | 8.29× faster |
| indices | 2 × 2 | 1,707.5 | 205.8 | 8.30× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 657,933.0 | 79,226.0 | 8.30× faster |
| Output reuse: logical or | 8 × 3, float64 | 929.0 | 111.2 | 8.35× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 6,737.5 | 805.0 | 8.37× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,348.5 | 279.3 | 8.41× faster |
| Output reuse: logical xor | 8 × 3, float64 | 910.5 | 108.2 | 8.41× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 701,041.0 | 83,245.0 | 8.42× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 702,647.5 | 83,128.7 | 8.45× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.1 | 800.0 | 8.50× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 72,933.0 | 8,579.0 | 8.50× faster |
| Arguments: randint dtype | 8 Boolean elements | 2,883.0 | 339.0 | 8.50× faster |
| Output reuse: all | 8 × 3, float64 | 1,186.5 | 139.5 | 8.51× faster |
| Array method: all | 3 elements | 687.8 | 80.7 | 8.53× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,365.0 | 160.0 | 8.53× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,280.0 | 150.0 | 8.53× faster |
| isposinf | 3 elements | 1,158.0 | 135.5 | 8.55× faster |
| Output reuse: take | 8 × 3, float64 | 1,026.5 | 120.0 | 8.55× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,393,400.0 | 162,860.0 | 8.56× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 184,246.0 | 21,533.0 | 8.56× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 38,300.0 | 4,466.7 | 8.57× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 464,000.0 | 54,000.0 | 8.59× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 38,133.3 | 4,433.3 | 8.60× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 368,056.5 | 42,771.8 | 8.61× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 38,188.0 | 4,436.0 | 8.61× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 78,023.0 | 9,052.0 | 8.62× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.1 | 800.0 | 8.62× faster |
| amax | 3 elements | 887.1 | 102.8 | 8.63× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 185,886.5 | 21,475.0 | 8.66× faster |
| linspace: endpoint=False | 512 samples | 3,030.0 | 350.0 | 8.66× faster |
| sum | 128 values, packed bool | 1,305.2 | 150.8 | 8.66× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,316.0 | 267.2 | 8.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 299.9 | 8.67× faster |
| amin | 3 elements | 892.0 | 102.5 | 8.70× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,790.0 | 550.0 | 8.71× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 373,351.7 | 42,807.0 | 8.72× faster |
| linspace: retstep=True | 512 samples | 3,230.0 | 370.0 | 8.73× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 40,704.0 | 4,659.5 | 8.74× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,017,360.0 | 116,420.0 | 8.74× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,667.3 | 189.5 | 8.80× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,422,060.0 | 274,520.0 | 8.82× faster |
| linspace: dtype=bool | 8 samples | 3,180.0 | 360.0 | 8.83× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,480.0 | 1,520.0 | 8.87× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 192,785.3 | 21,685.8 | 8.89× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 185,752.3 | 20,679.0 | 8.98× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,436,160.0 | 158,720.0 | 9.05× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 30,195.2 | 3,314.0 | 9.11× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 187,323.5 | 20,466.8 | 9.15× faster |
| squared length | 16,384 values, stepped bool | 5,095.0 | 556.2 | 9.16× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 10,715.5 | 1,167.7 | 9.18× faster |
| Output reuse: take | 512 × 3, float64 | 3,445.8 | 375.3 | 9.18× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,640.7 | 177.5 | 9.24× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 1,942.0 | 210.0 | 9.25× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,711.3 | 184.4 | 9.28× faster |
| sum | 3 elements | 903.4 | 97.1 | 9.30× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,725.8 | 184.8 | 9.34× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 192,238.8 | 20,538.3 | 9.36× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,109.0 | 118.3 | 9.38× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,699.9 | 500.1 | 9.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,699.9 | 500.0 | 9.40× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 1,967.8 | 209.0 | 9.42× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,144.8 | 120.5 | 9.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.1 | 200.0 | 9.50× faster |
| any | 1,024 elements | 1,666.7 | 174.7 | 9.54× faster |
| linspace: endpoint=False | 8 samples | 2,580.0 | 270.0 | 9.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.2 | 700.1 | 9.57× faster |
| roll | 1,024 elements | 4,056.5 | 423.5 | 9.58× faster |
| linspace | 1,024 elements | 3,397.2 | 354.6 | 9.58× faster |
| squared distance | 3 elements | 721.2 | 75.3 | 9.58× faster |
| linspace: dtype=float64 | 512 samples | 3,450.0 | 360.0 | 9.58× faster |
| linspace: retstep=True | 8 samples | 2,780.0 | 290.0 | 9.59× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 273,184.3 | 28,495.5 | 9.59× faster |
| 3D vector squared distance | pre-existing rows | 721.0 | 75.1 | 9.60× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,536,640.0 | 159,400.0 | 9.64× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.1 | 700.1 | 9.71× faster |
| Output reuse: any | 512 × 3, float64 | 4,308.3 | 443.3 | 9.72× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 3,094,820.0 | 317,800.0 | 9.74× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 18,438.1 | 1,890.5 | 9.75× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,345.3 | 137.8 | 9.77× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,400.0 | 245.0 | 9.80× faster |
| Output reuse: clip | 8 × 3, float64 | 1,258.7 | 128.3 | 9.81× faster |
| stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 231,000.0 | 23,500.0 | 9.83× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 14,537.7 | 1,475.2 | 9.85× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 512 × 3 × 3 | 13,866.7 | 1,404.8 | 9.87× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,767.0 | 179.0 | 9.87× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,067.0 | 207.5 | 9.96× faster |
| 3D vector distance | pre-existing rows | 1,137.3 | 114.1 | 9.97× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,760.2 | 176.2 | 9.99× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,830.0 | 1,280.0 | 10.02× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 512 × 3 × 3 | 14,309.5 | 1,419.0 | 10.08× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 324,050.2 | 32,129.5 | 10.09× faster |
| linspace: subnormal scalar endpoints | 512 samples | 3,935.0 | 390.0 | 10.09× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 512 × 3 × 3 | 14,909.5 | 1,476.2 | 10.10× faster |
| 2D vector squared distance | pre-existing rows | 729.7 | 72.2 | 10.11× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 512 × 3 × 3 | 14,847.6 | 1,466.7 | 10.12× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,662,460.0 | 163,440.0 | 10.17× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 15,339.3 | 1,508.0 | 10.17× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,750.3 | 171.8 | 10.19× faster |
| distance | 3 elements | 1,160.2 | 113.6 | 10.21× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 512 × 3 × 3 | 14,333.3 | 1,400.0 | 10.24× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,380.0 | 330.0 | 10.24× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,535.0 | 1,220.0 | 10.27× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,570.0 | 1,220.0 | 10.30× faster |
| 2D vector distance | pre-existing rows | 1,167.2 | 112.7 | 10.36× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,250.0 | 699.9 | 10.36× faster |
| all | 3 elements | 1,101.2 | 106.2 | 10.37× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 334,683.0 | 32,209.0 | 10.39× faster |
| random.randint | 3 elements | 2,469.5 | 237.3 | 10.41× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 338,381.5 | 32,488.5 | 10.42× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,299.9 | 699.9 | 10.43× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.1 | 699.9 | 10.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,695.7 | 162.5 | 10.44× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 337,212.7 | 32,262.0 | 10.45× faster |
| Output reuse: all | 512 × 3, float64 | 4,617.0 | 440.0 | 10.49× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,719,960.0 | 258,880.0 | 10.51× faster |
| 3D vector length (norm) | pre-existing rows | 821.7 | 78.0 | 10.54× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,425.0 | 230.0 | 10.54× faster |
| Output reuse: isneginf | 8 × 3, float64 | 871.0 | 82.5 | 10.56× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,400.1 | 699.9 | 10.57× faster |
| linalg.norm | 3 elements | 821.9 | 77.7 | 10.57× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 16,131.8 | 1,512.5 | 10.67× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 512 × 3 × 3 | 15,600.0 | 1,457.1 | 10.71× faster |
| determinant | 3 × 3 | 1,463.0 | 136.5 | 10.72× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 383,580.0 | 35,720.0 | 10.74× faster |
| 2D vector length (norm) | pre-existing rows | 818.0 | 76.2 | 10.74× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,784.5 | 165.7 | 10.77× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,499.9 | 600.0 | 10.83× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 20,638.1 | 1,904.8 | 10.83× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,726.3 | 159.2 | 10.84× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,250.0 | 760.0 | 10.86× faster |
| linalg.det | 3 × 3 | 1,499.2 | 136.5 | 10.99× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,299.9 | 299.9 | 11.00× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 239,604.0 | 21,707.7 | 11.04× faster |
| linspace: dtype=float64 | 8 samples | 2,990.0 | 270.0 | 11.07× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 512 × 3 × 3 | 15,914.3 | 1,428.6 | 11.14× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 2,143.8 | 191.5 | 11.19× faster |
| stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 235,366.7 | 20,966.7 | 11.23× faster |
| mean | 3 elements | 1,684.0 | 150.0 | 11.23× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,427.8 | 1,099.2 | 11.31× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,386.3 | 122.5 | 11.32× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 300.1 | 11.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 300.1 | 11.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 300.1 | 11.33× faster |
| Arguments: tile reps | 8 × 3, float64 | 2,189.2 | 192.0 | 11.40× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,642,100.0 | 318,480.0 | 11.44× faster |
| stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 238,666.7 | 20,833.3 | 11.46× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 131,520.0 | 11,460.0 | 11.48× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 4,975.5 | 433.5 | 11.48× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,450.0 | 299.9 | 11.50× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,598.3 | 138.5 | 11.54× faster |
| stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 239,133.3 | 20,666.7 | 11.57× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 13,540.0 | 1,170.0 | 11.57× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.1 | 300.1 | 11.66× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 299.9 | 11.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,314.1 | 196.9 | 11.75× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,319.1 | 196.9 | 11.78× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,127.0 | 435.0 | 11.79× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 512 × 3 × 3 | 17,633.3 | 1,481.0 | 11.91× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,670.0 | 140.0 | 11.93× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 299.9 | 12.00× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,340.5 | 943.5 | 12.02× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,360.0 | 1,110.0 | 12.04× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 3,380.0 | 280.0 | 12.07× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 3,878,600.0 | 319,000.0 | 12.16× faster |
| Arguments: size axis | 512 × 3, float64 | 1,470.0 | 120.0 | 12.25× faster |
| tile | 3 elements | 1,779.2 | 144.5 | 12.31× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,024.6 | 164.1 | 12.34× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,868.5 | 231.0 | 12.42× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 576 × 3 | 4,677.2 | 373.7 | 12.52× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 1,939.8 | 154.7 | 12.54× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,790.0 | 2,130.0 | 12.58× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,123.5 | 167.5 | 12.68× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,830.0 | 2,110.0 | 12.72× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 6,988,580.0 | 548,380.0 | 12.74× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,180.1 | 170.7 | 12.77× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 500.1 | 12.80× faster |
| argwhere | 3 elements | 1,418.0 | 110.0 | 12.89× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,267.7 | 174.8 | 12.97× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,075.0 | 930.0 | 12.98× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.2 | 500.1 | 13.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.2 | 500.1 | 13.00× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,499.9 | 499.9 | 13.00× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 8,900.5 | 681.8 | 13.06× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 206,385.0 | 15,698.0 | 13.15× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,904.2 | 144.8 | 13.16× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,125.0 | 2,060.0 | 13.17× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,190.0 | 2,060.0 | 13.20× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,094.7 | 82.5 | 13.27× faster |
| Arguments: size axis | 8 × 3, float64 | 1,436.2 | 107.5 | 13.36× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,122,980.0 | 233,720.0 | 13.36× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 9,126.2 | 682.2 | 13.38× faster |
| Output reuse: mean | 8 × 3, float64 | 2,256.2 | 168.5 | 13.39× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,367,220.0 | 325,980.0 | 13.40× faster |
| unique: return counts | 8 elements | 4,970.0 | 370.0 | 13.43× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.1 | 200.0 | 13.50× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 107,733.5 | 7,952.8 | 13.55× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 2,888.0 | 213.0 | 13.56× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,045.0 | 150.0 | 13.63× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,850.0 | 499.9 | 13.70× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,899.9 | 500.1 | 13.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,899.9 | 500.1 | 13.80× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.2 | 500.1 | 13.80× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 7,198,160.0 | 520,240.0 | 13.84× faster |
| nanmax | 3 elements, finite/NaN | 1,739.3 | 124.8 | 13.94× faster |
| nanmin | 3 elements, finite/NaN | 1,753.5 | 124.5 | 14.08× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,800.0 | 620.0 | 14.19× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,699.9 | 400.0 | 14.25× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,695,200.0 | 329,280.0 | 14.26× faster |
| normalize | 3 elements | 1,305.8 | 91.3 | 14.31× faster |
| roll | 3 elements | 3,690.0 | 255.5 | 14.44× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 2,440.6 | 165.6 | 14.74× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,899.9 | 400.0 | 14.75× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 23,312.5 | 1,580.3 | 14.75× faster |
| 3D vector normalization | pre-existing rows | 1,346.9 | 91.2 | 14.78× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 54,984.5 | 3,720.5 | 14.78× faster |
| linspace | 3 elements | 2,625.8 | 176.9 | 14.84× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,950.1 | 400.0 | 14.88× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 306,701.2 | 20,576.3 | 14.91× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 400.0 | 15.00× faster |
| random.seed | seed value | 1,440.5 | 95.8 | 15.04× faster |
| Output reuse: var | 8 × 3, float64 | 5,487.5 | 363.5 | 15.10× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,635.0 | 1,960.0 | 15.12× faster |
| 2D vector normalization | pre-existing rows | 1,351.9 | 89.0 | 15.18× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,345.2 | 476.5 | 15.41× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,250.1 | 400.0 | 15.63× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,905.0 | 1,580.0 | 15.76× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,350.1 | 400.0 | 15.88× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,090.0 | 1,580.0 | 15.88× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,340.0 | 1,910.0 | 15.88× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 400.0 | 16.00× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 27,157.7 | 1,690.3 | 16.07× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,727.0 | 167.3 | 16.30× faster |
| coplanar: integer points | 576 elements | 18,911.3 | 1,145.7 | 16.51× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,571.5 | 155.5 | 16.54× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,565.0 | 1,545.0 | 16.55× faster |
| Output reuse: std | 8 × 3, float64 | 5,875.5 | 354.5 | 16.57× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,635.0 | 460.0 | 16.60× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 27,018.0 | 1,626.0 | 16.62× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,760.0 | 1,550.0 | 16.62× faster |
| Array protocol: contains | 3 int64 elements | 1,004.0 | 59.7 | 16.82× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,305.0 | 1,960.0 | 16.99× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 25,362.0 | 1,480.7 | 17.13× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 23,303.2 | 1,359.5 | 17.14× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,690.0 | 1,920.0 | 17.55× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 26,637.0 | 1,510.0 | 17.64× faster |
| Arguments: unique equal nan | 8 elements | 4,769.3 | 265.0 | 18.00× faster |
| nansum | 3 elements, finite/NaN | 2,378.5 | 131.5 | 18.09× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 27,227.2 | 1,493.5 | 18.23× faster |
| linspace: subnormal scalar endpoints | 8 samples | 3,330.0 | 180.0 | 18.50× faster |
| Arguments: unique options | 8 elements | 8,462.0 | 448.0 | 18.89× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,967.3 | 209.0 | 18.98× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,585.0 | 291.5 | 19.16× faster |
| Arguments: var correction | 8 × 3, float64 | 5,561.3 | 285.5 | 19.48× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,967.5 | 198.5 | 19.99× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 39,491.0 | 1,953.5 | 20.22× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 40,387.0 | 1,965.3 | 20.55× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,519.0 | 119.5 | 21.08× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 40,241.5 | 1,902.8 | 21.15× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 40,976.7 | 1,935.0 | 21.18× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 41,531.0 | 1,942.2 | 21.38× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 18,530.0 | 860.0 | 21.55× faster |
| sum | 16,384 values, packed bool | 5,911.8 | 273.8 | 21.60× faster |
| unique: return counts | 512 elements | 7,430.0 | 335.0 | 22.18× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,523.5 | 245.7 | 22.48× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,119.0 | 802.0 | 22.59× faster |
| Arguments: isclose atol | 8 × 3, float64 | 8,392.0 | 367.5 | 22.84× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,899.5 | 255.0 | 23.14× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 8,379.0 | 361.8 | 23.16× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,836.0 | 246.0 | 23.72× faster |
| Arguments: std correction | 8 × 3, float64 | 5,925.3 | 248.5 | 23.84× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,334.0 | 445.3 | 25.46× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 31,904.3 | 1,236.2 | 25.81× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 23,487.5 | 900.0 | 26.10× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 25,032.7 | 921.2 | 27.17× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 31,903.7 | 1,111.3 | 28.71× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 32,776.5 | 1,129.7 | 29.01× faster |
| unique | 1,024 elements | 12,516.0 | 424.4 | 29.49× faster |
| unique | 3 elements | 5,000.0 | 165.9 | 30.15× faster |
| Arguments: allclose atol | 8 × 3, float64 | 9,580.7 | 305.5 | 31.36× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 9,566.7 | 299.5 | 31.94× faster |
| isclose | 3 elements | 8,392.0 | 254.2 | 33.01× faster |
| std | 3 elements | 5,299.7 | 159.5 | 33.23× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,525.5 | 521.5 | 33.61× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,625.0 | 5,390.0 | 34.81× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 9,400.0 | 265.3 | 35.44× faster |
| unique: axis=0, return index | 8 × 2 | 14,650.0 | 395.0 | 37.09× faster |
| unique: axis=0, return counts | 512 × 2 | 136,905.0 | 3,680.0 | 37.20× faster |
| var | 3 elements | 4,971.3 | 131.0 | 37.95× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,210.0 | 530.0 | 38.13× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 154,395.0 | 3,960.0 | 38.99× faster |
| unique: axis=0, return index | 512 × 2 | 146,180.0 | 3,630.0 | 40.27× faster |
| unique: axis=0, return counts | 8 × 2 | 16,490.0 | 390.0 | 42.28× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 67,023.0 | 1,501.0 | 44.65× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 10,560.2 | 217.5 | 48.55× faster |
| allclose | 3 elements | 9,542.3 | 181.2 | 52.65× faster |
| 3D vector cross product | pre-existing rows | 10,019.0 | 95.7 | 104.65× faster |
| cross | 3 elements | 10,115.0 | 95.6 | 105.79× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 21,199.2 | 193.8 | 109.42× faster |
| Array protocol: repr | 3 int64 elements | 11,310.0 | 86.2 | 131.19× faster |
| coplanar | 4 points | 12,763.8 | 67.7 | 188.40× faster |
| coplanar | 1,024 points | 807,204.3 | 992.2 | 813.51× faster |
| get vector math | Python setting | — | 54.6 | — |
| set vector math | Python setting | — | 52.8 | — |
| vector math | Python setting | — | 847.6 | — |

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

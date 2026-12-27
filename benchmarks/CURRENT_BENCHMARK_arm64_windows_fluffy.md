# nvarray full benchmark (arm64, windows)

**Run started** 2026-12-26 15:19 Mountain Standard Time on **fluffy**

Transcendental math: **scalar default**

**10087 benchmark measurements** · **5042 NumPy comparisons**

nvarray faster than NumPy: **4747/5042**
Output reuse at or above 2.0× NumPy: **677/1372**
Median nvarray vs NumPy: **2.53× faster** · Average nvarray vs NumPy: **3.68× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 13,762.3 | 41,884.2 | 3.04× slower |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,302.8 | 3,330.2 | 2.56× slower |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,304.5 | 3,334.2 | 2.56× slower |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 11,360.2 | 29,012.0 | 2.55× slower |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,241.2 | 3,163.3 | 2.55× slower |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,250.7 | 3,161.8 | 2.53× slower |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,326.0 | 3,344.8 | 2.52× slower |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,331.7 | 3,338.3 | 2.51× slower |
| linalg.norm **NumPy wins** | 24 × 18, float64, ord='nuc' | 26,319.8 | 63,985.8 | 2.43× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,080.0 | 25,960.0 | 2.15× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,100.0 | 25,940.0 | 2.14× slower |
| 2D reflected divmod **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 5,200.0 | 11,100.0 | 2.13× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,040.0 | 28,800.0 | 2.05× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,780.0 | 30,280.0 | 2.05× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 1,470.0 | 2,963.5 | 2.02× slower |
| 2D reflected divmod **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 5,200.0 | 10,150.0 | 1.95× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,060.0 | 29,120.0 | 1.93× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,040.0 | 28,920.0 | 1.92× slower |
| integer divmod **NumPy wins** | 1,024 elements, int64 | 2,055.3 | 3,942.0 | 1.92× slower |
| random.rand **NumPy wins** | 1,024 elements | 4,132.0 | 7,917.3 | 1.92× slower |
| Output reuse: nanmin across strided rows **Below 2.0×** | 512 × 64, float64, step -1 | 15,860.0 | 30,349.5 | 1.91× slower |
| Output reuse: nanmax across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 15,900.3 | 30,257.2 | 1.90× slower |
| Output reuse: nanmax across strided rows **Below 2.0×** | 512 × 64, float64, step -1 | 16,242.7 | 30,036.0 | 1.85× slower |
| Output reuse: nanmin across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 16,944.3 | 31,147.0 | 1.84× slower |
| operator.divmod **NumPy wins** | 1,024 elements | 2,053.8 | 3,773.4 | 1.84× slower |
| sort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 4,914.0 | 8,828.2 | 1.80× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,780.0 | 26,540.0 | 1.80× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,720.0 | 26,320.0 | 1.79× slower |
| argsort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 4,881.5 | 8,438.3 | 1.73× slower |
| integer pow **NumPy wins** | 1,024 elements, int64 | 1,324.2 | 2,237.0 | 1.69× slower |
| interp **NumPy wins** | 1,024 elements | 4,866.8 | 8,152.5 | 1.68× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,800.0 | 22,960.0 | 1.66× slower |
| integer power **NumPy wins** | 1,024 elements, int64 | 1,384.2 | 2,237.7 | 1.62× slower |
| integer operator.power **NumPy wins** | 1,024 elements, int64 | 1,341.1 | 2,118.1 | 1.58× slower |
| Output reuse: square **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,518.7 | 8,706.3 | 1.58× slower |
| sort **NumPy wins** | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,040.5 | 7,875.5 | 1.56× slower |
| random.uniform **NumPy wins** | 1,024 elements | 5,112.3 | 7,957.7 | 1.56× slower |
| sort **NumPy wins** | 16 × 64, int64, wide range, strided axis 0 | 5,119.8 | 7,888.0 | 1.54× slower |
| Output reuse: divide **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,286.4 | 12,607.4 | 1.52× slower |
| Output reuse: multiply **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,322.6 | 12,439.8 | 1.49× slower |
| Output reuse: subtract **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,307.5 | 12,415.9 | 1.49× slower |
| argsort **NumPy wins** | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,173.7 | 7,705.0 | 1.49× slower |
| Output reuse: add **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,411.2 | 12,500.9 | 1.49× slower |
| Output reuse: nanmin across rows **Below 2.0×** | 512 × 64, float64 | 12,570.5 | 18,637.0 | 1.48× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 53.2 | 78.8 | 1.48× slower |
| Output reuse: floor **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,573.0 | 8,226.3 | 1.48× slower |
| argsort **NumPy wins** | 16 × 64, int64, wide range, strided axis 0 | 5,270.0 | 7,770.5 | 1.47× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 330.0 | 480.0 | 1.45× slower |
| operator.floordiv **NumPy wins** | 1,024 elements | 1,446.4 | 2,099.0 | 1.45× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 327.0 | 473.5 | 1.45× slower |
| Output reuse: greater equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,427.2 | 12,163.3 | 1.44× slower |
| Output reuse: less **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,461.3 | 12,117.3 | 1.43× slower |
| Output reuse: nanmax across rows **Below 2.0×** | 512 × 64, float64 | 13,127.2 | 18,784.5 | 1.43× slower |
| Output reuse: not equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,350.1 | 11,909.6 | 1.43× slower |
| Output reuse: equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,449.2 | 12,020.0 | 1.42× slower |
| Output reuse: greater **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,373.2 | 11,902.7 | 1.42× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,700.0 | 1.42× slower |
| Output reuse: less equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,466.4 | 11,978.4 | 1.41× slower |
| 2D reflected floor division **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 4,400.0 | 6,200.0 | 1.41× slower |
| integer floor divide **NumPy wins** | 1,024 elements, int64 | 1,458.1 | 2,051.0 | 1.41× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 53.1 | 74.7 | 1.41× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,760.0 | 17,880.0 | 1.40× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 3,900.0 | 1.39× slower |
| 2D reflected floor division **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 4,100.0 | 5,700.0 | 1.39× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,900.0 | 17,840.0 | 1.38× slower |
| random.seed **NumPy wins** | seed value | 1,501.0 | 2,069.3 | 1.38× slower |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,505.3 | 11,684.4 | 1.37× slower |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,462.2 | 11,621.2 | 1.37× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,080.0 | 17,940.0 | 1.37× slower |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,480.2 | 11,606.3 | 1.37× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,620.0 | 20,000.0 | 1.37× slower |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,479.6 | 11,572.6 | 1.36× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,640.0 | 19,980.0 | 1.36× slower |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,511.7 | 11,616.3 | 1.36× slower |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,513.0 | 11,573.8 | 1.36× slower |
| Output reuse: divide: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, float64 | 81,542.0 | 110,674.0 | 1.36× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,840.0 | 20,020.0 | 1.35× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,700.0 | 19,780.0 | 1.35× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 3,900.0 | 1.34× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 3,900.0 | 1.34× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 1,436.2 | 1,906.8 | 1.33× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 20,100.0 | 26,666.7 | 1.33× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,950.0 | 3,900.0 | 1.32× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 20,100.0 | 26,200.0 | 1.30× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 39,180.0 | 51,060.0 | 1.30× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,840.0 | 16,560.0 | 1.29× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,860.0 | 16,540.0 | 1.29× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,280.0 | 18,300.0 | 1.28× slower |
| Output reuse: absolute **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,603.3 | 7,170.8 | 1.28× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,220.0 | 18,180.0 | 1.28× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,880.0 | 18,980.0 | 1.28× slower |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 | 7,075.0 | 9,000.0 | 1.27× slower |
| Output reuse: negative **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,655.5 | 7,193.5 | 1.27× slower |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 | 7,112.5 | 9,025.0 | 1.27× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 13,240.0 | 16,660.0 | 1.26× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,780.0 | 19,840.0 | 1.26× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,840.0 | 18,600.0 | 1.25× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 58,600.0 | 73,266.7 | 1.25× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,500.0 | 1.25× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,860.0 | 18,520.0 | 1.25× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,440.0 | 21,720.0 | 1.25× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, bool, reversed | 3,555.9 | 4,426.2 | 1.24× slower |
| Output reuse: invert **Below 2.0×** | 99 × 331, int64, column-major input and output | 5,614.2 | 6,979.4 | 1.24× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 13,180.0 | 16,380.0 | 1.24× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,700.0 | 17,000.0 | 1.24× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 15,820.0 | 19,620.0 | 1.24× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,820.0 | 19,580.0 | 1.24× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,880.0 | 17,160.0 | 1.24× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 59,166.7 | 73,133.3 | 1.24× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 1,434.7 | 1,773.0 | 1.24× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,700.0 | 19,400.0 | 1.24× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,880.0 | 18,240.0 | 1.23× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,740.0 | 19,280.0 | 1.22× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,920.0 | 18,240.0 | 1.22× slower |
| left shift **NumPy wins** | 1,024 elements | 526.1 | 642.0 | 1.22× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,285.5 | 4,003.9 | 1.22× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,460.0 | 21,260.0 | 1.22× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 13,960.0 | 16,980.0 | 1.22× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 28,600.0 | 34,760.0 | 1.22× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,260.0 | 19,680.0 | 1.21× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,440.0 | 19,880.0 | 1.21× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,840.0 | 17,940.0 | 1.21× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,420.0 | 19,820.0 | 1.21× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,560.0 | 21,140.0 | 1.20× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 13,980.0 | 16,820.0 | 1.20× slower |
| Output reuse: divide: rank 1, same shape, separate **Below 2.0×** | 300,000, float64 | 81,064.0 | 97,460.0 | 1.20× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,260.0 | 19,540.0 | 1.20× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 15,100.0 | 18,100.0 | 1.20× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 9 | 20,366.7 | 24,400.0 | 1.20× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,480.0 | 20,940.0 | 1.20× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 14,980.0 | 17,920.0 | 1.20× slower |
| stack: rank 3, float64, contiguous, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 24,966.7 | 29,733.3 | 1.19× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 15,200.0 | 18,080.0 | 1.19× slower |
| divide: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 63,788.0 | 75,430.0 | 1.18× slower |
| add: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 68,492.0 | 80,684.0 | 1.18× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 1,424.6 | 1,677.6 | 1.18× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,584.0 | 2,999.2 | 1.16× slower |
| right shift **NumPy wins** | 1,024 elements | 548.8 | 632.4 | 1.15× slower |
| bitwise xor: rank 1, same shape, allocate **NumPy wins** | 300,000, int64 | 83,050.0 | 95,608.0 | 1.15× slower |
| 2D reflected remainder **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 4,100.0 | 4,700.0 | 1.15× slower |
| multiply: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 68,942.0 | 78,972.0 | 1.15× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 42,120.0 | 48,160.0 | 1.14× slower |
| Output reuse: bitwise and **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,409.5 | 9,608.6 | 1.14× slower |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 6,471.9 | 7,343.6 | 1.13× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 560.5 | 633.8 | 1.13× slower |
| Output reuse: divide: rank 1, same shape, left **Below 2.0×** | 300,000, float64 | 64,434.0 | 72,650.0 | 1.13× slower |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, float64 | 62,586.0 | 70,562.0 | 1.13× slower |
| Output reuse: add **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,385.9 | 9,450.1 | 1.13× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 8,714.3 | 9,800.0 | 1.12× slower |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 5,580.1 | 6,269.4 | 1.12× slower |
| tan **NumPy wins** | 1,024 elements | 3,736.4 | 4,195.0 | 1.12× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 8,757.1 | 9,814.3 | 1.12× slower |
| subtract: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 69,434.0 | 77,738.0 | 1.12× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 3,161.9 | 3,538.1 | 1.12× slower |
| Output reuse: bitwise or **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,351.9 | 9,335.4 | 1.12× slower |
| interp **NumPy wins** | 128 × 128, strided float64 queries, 2 samples | 57,578.5 | 64,284.2 | 1.12× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 3,161.9 | 3,528.6 | 1.12× slower |
| Output reuse: bitwise xor **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,541.1 | 9,488.3 | 1.11× slower |
| bitwise xor: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, int64 | 91,388.0 | 101,462.0 | 1.11× slower |
| divide: rank 1, same shape, in-place **NumPy wins** | 300,000, float64 | 62,478.0 | 69,126.0 | 1.11× slower |
| Array method: max **NumPy wins** | 1,024 elements | 543.5 | 599.7 | 1.10× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 43,660.0 | 48,140.0 | 1.10× slower |
| Output reuse: divide: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, float64 | 104,602.0 | 115,092.0 | 1.10× slower |
| 2D repeat, axis 1 **NumPy wins** | 8 × 12, reversed bool, variable counts | 873.5 | 960.8 | 1.10× slower |
| Array method: min **NumPy wins** | 1,024 elements | 521.8 | 572.0 | 1.10× slower |
| bitwise or: rank 1, same shape, allocate **NumPy wins** | 300,000, int64 | 88,606.0 | 97,082.0 | 1.10× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, bool, transposed-strided | 2,664.1 | 2,914.1 | 1.09× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,190.6 | 3,489.1 | 1.09× slower |
| Order queries: searchsorted **NumPy wins** | 4,096 int64 values, 32 × 32 queries, strided | 10,368.5 | 11,338.0 | 1.09× slower |
| bitwise or: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, int64 | 96,792.0 | 105,496.0 | 1.09× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 23,733.3 | 25,866.7 | 1.09× slower |
| 2D reflected remainder **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 4,900.0 | 1.09× slower |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 12,283.9 | 13,374.2 | 1.09× slower |
| stack: rank 3, int64, reversed, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 42,633.3 | 46,333.3 | 1.09× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 440.5 | 478.5 | 1.09× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,700.0 | 20,220.0 | 1.08× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 595.0 | 643.3 | 1.08× slower |
| subtract: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,370.0 | 1,480.0 | 1.08× slower |
| multiply: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,374.0 | 1,478.0 | 1.08× slower |
| add: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,376.0 | 1,480.0 | 1.08× slower |
| bitwise and: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, int64 | 98,268.0 | 105,620.0 | 1.07× slower |
| Column-major output: not equal **NumPy wins** | 16 × 8, float64, transposed | 361.8 | 388.3 | 1.07× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 38,520.0 | 41,340.0 | 1.07× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,700.0 | 10,400.0 | 1.07× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 439.0 | 470.5 | 1.07× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 441.5 | 473.0 | 1.07× slower |
| Column-major output: less **NumPy wins** | 15 × 9, float64, transposed | 363.3 | 388.0 | 1.07× slower |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,275.7 | 8,838.4 | 1.07× slower |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 565.3 | 603.0 | 1.07× slower |
| Column-major output: not equal **NumPy wins** | 15 × 9, float64, transposed | 367.5 | 391.7 | 1.07× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 442.5 | 471.5 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 76.5 | 81.5 | 1.07× slower |
| Column-major output: less **NumPy wins** | 16 × 8, float64, transposed | 379.2 | 403.5 | 1.06× slower |
| Column-major output: logical or **NumPy wins** | 15 × 9, float64, transposed | 385.0 | 409.5 | 1.06× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,440.0 | 23,860.0 | 1.06× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 20,550.0 | 21,800.0 | 1.06× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 415.2 | 440.5 | 1.06× slower |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 4,802.3 | 5,090.0 | 1.06× slower |
| Column-major output: square **NumPy wins** | 15 × 9, float64, transposed | 342.3 | 362.5 | 1.06× slower |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,271.3 | 8,756.7 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 76.8 | 81.2 | 1.06× slower |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 8,917.5 | 9,422.5 | 1.06× slower |
| Column-major output: equal **NumPy wins** | 16 × 8, float64, transposed | 383.0 | 404.5 | 1.06× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 443.0 | 467.5 | 1.06× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 443.5 | 468.0 | 1.06× slower |
| divide: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,414.0 | 1,492.0 | 1.06× slower |
| Column-major output: greater equal **NumPy wins** | 16 × 8, float64, transposed | 362.7 | 382.8 | 1.06× slower |
| Column-major output: greater **NumPy wins** | 16 × 8, float64, transposed | 382.0 | 403.0 | 1.05× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 43,440.0 | 45,820.0 | 1.05× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 441.5 | 465.5 | 1.05× slower |
| Strided predicates: signbit **NumPy wins** | 16 × 8, float64, transposed, column-major output | 269.7 | 284.3 | 1.05× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 51,660.0 | 54,400.0 | 1.05× slower |
| stack: rank 3, float64, reversed, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 40,433.3 | 42,566.7 | 1.05× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,500.0 | 10,000.0 | 1.05× slower |
| Contour: read-only buffer **NumPy wins** | 1,000 × 2, float64 | 373.5 | 393.0 | 1.05× slower |
| Column-major output: less equal **NumPy wins** | 16 × 8, float64, transposed | 364.5 | 383.3 | 1.05× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 440.5 | 463.0 | 1.05× slower |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,264.5 | 3,428.5 | 1.05× slower |
| Column-major output: logical and **NumPy wins** | 15 × 9, float64, transposed | 417.2 | 438.0 | 1.05× slower |
| Column-major output: greater equal **NumPy wins** | 15 × 9, float64, transposed | 365.7 | 383.8 | 1.05× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 443.0 | 464.0 | 1.05× slower |
| Column-major output: less equal **NumPy wins** | 15 × 9, float64, transposed | 385.2 | 403.5 | 1.05× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 445.0 | 465.5 | 1.05× slower |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,584.9 | 5,841.0 | 1.05× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 441.0 | 461.0 | 1.05× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 39,680.0 | 41,440.0 | 1.04× slower |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,371.6 | 8,729.7 | 1.04× slower |
| Column-major output: greater **NumPy wins** | 15 × 9, float64, transposed | 365.3 | 380.5 | 1.04× slower |
| Contour: read-only buffer **NumPy wins** | 100 × 2, float64 | 364.0 | 379.0 | 1.04× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 40,520.0 | 42,180.0 | 1.04× slower |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,410.7 | 8,750.5 | 1.04× slower |
| Column-major output: bitwise and **NumPy wins** | 15 × 9, int64, transposed | 370.8 | 385.5 | 1.04× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,550.0 | 2,650.0 | 1.04× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 2,700.0 | 1.04× slower |
| arctan2 **NumPy wins** | 1,024 elements | 8,699.1 | 9,026.1 | 1.04× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,500.0 | 14,000.0 | 1.04× slower |
| Slice assignment **NumPy wins** | 4 × 4 × 8, int64 to float64, reversed middle axis | 362.2 | 375.5 | 1.04× slower |
| pow **NumPy wins** | 1,024 elements | 6,874.3 | 7,125.7 | 1.04× slower |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,411.8 | 8,715.8 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.5 | 79.2 | 1.04× slower |
| divide: rank 1, same shape, allocate **NumPy wins** | 300,000, float64 | 89,116.0 | 92,308.0 | 1.04× slower |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,418.7 | 8,717.8 | 1.04× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 444.5 | 459.5 | 1.03× slower |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,541.7 | 8,829.2 | 1.03× slower |
| Contour: read-only buffer **NumPy wins** | 36 × 2, float64 | 363.5 | 375.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 76.5 | 79.0 | 1.03× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 44,200.0 | 45,640.0 | 1.03× slower |
| bitwise or: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, bool | 8,362.0 | 8,628.0 | 1.03× slower |
| Output reuse: logical and: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 8,564.0 | 8,836.0 | 1.03× slower |
| Output reuse: sin **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 210,350.0 | 216,871.7 | 1.03× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 442.0 | 455.5 | 1.03× slower |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 6,821.2 | 7,019.2 | 1.03× slower |
| Column-major output: multiply **NumPy wins** | 16 × 8, float64, transposed | 397.2 | 408.5 | 1.03× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 445.5 | 458.0 | 1.03× slower |
| Temporary arrays: multiply **NumPy wins** | 35,937 elements, float64, vector/vector | 9,191.5 | 9,447.5 | 1.03× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first **NumPy wins** | 512 × 9 | 3,157.1 | 3,242.9 | 1.03× slower |
| inner **NumPy wins** | 4,096 values per vector, 8 × 8 Boolean inner products | 828.5 | 850.7 | 1.03× slower |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, float64 | 94,386.0 | 96,838.0 | 1.03× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 9 | 3,152.4 | 3,233.3 | 1.03× slower |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,605.1 | 8,821.5 | 1.03× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 44,840.0 | 45,840.0 | 1.02× slower |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 44,033.3 | 45,000.0 | 1.02× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 13,800.0 | 14,100.0 | 1.02× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 48,320.0 | 49,360.0 | 1.02× slower |
| Column-major output: subtract **NumPy wins** | 16 × 8, float64, transposed | 375.2 | 383.0 | 1.02× slower |
| Column-major output: divide **NumPy wins** | 15 × 9, float64, transposed | 388.5 | 396.5 | 1.02× slower |
| mean: empty rows **NumPy wins** | 10,000 elements | 7,315.3 | 7,463.8 | 1.02× slower |
| Contour: read-only buffer **NumPy wins** | 12 × 2, float64 | 376.0 | 383.5 | 1.02× slower |
| Strided predicates: isinf **NumPy wins** | 16 × 8, float64, transposed, column-major output | 280.0 | 285.5 | 1.02× slower |
| Column-major output: equal **NumPy wins** | 15 × 9, float64, transposed | 397.2 | 404.5 | 1.02× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,750.0 | 2,800.0 | 1.02× slower |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 9,812.0 | 9,989.2 | 1.02× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 448.5 | 456.5 | 1.02× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 447.0 | 454.5 | 1.02× slower |
| Column-major output: add **NumPy wins** | 15 × 9, int64, transposed | 393.2 | 399.2 | 1.02× slower |
| bitwise xor: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, int64 | 109,332.0 | 110,872.0 | 1.01× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 49,720.0 | 50,340.0 | 1.01× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 403.5 | 408.2 | 1.01× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 29,660.0 | 30,000.0 | 1.01× slower |
| Column-major output: add **NumPy wins** | 16 × 8, int64, transposed | 394.8 | 398.7 | 1.01× slower |
| Output reuse: sqrt **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,795.5 | 10,902.2 | 1.01× slower |
| Column-major output: sqrt **NumPy wins** | 15 × 9, float64, transposed | 347.3 | 350.5 | 1.01× slower |
| Column-major output: bitwise and **NumPy wins** | 16 × 8, int64, transposed | 380.7 | 384.3 | 1.01× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 11,600.0 | 11,700.0 | 1.01× slower |
| Column-major output: sqrt **NumPy wins** | 16 × 8, float64, transposed | 352.0 | 355.0 | 1.01× slower |
| Column-major output: subtract **NumPy wins** | 15 × 9, float64, transposed | 400.2 | 403.5 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 7,232.2 | 7,286.6 | 1.01× slower |
| 2D floor divide with broadcast row **NumPy wins** | 35,937 × 3, int64/int64 | 203,532.8 | 205,004.5 | 1.01× slower |
| Column-major output: add **NumPy wins** | 16 × 8, float64, transposed | 375.7 | 377.2 | 1.00× slower |
| Column-major output: bitwise or **NumPy wins** | 15 × 9, int64, transposed | 374.8 | 375.8 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 55.2 | 55.3 | 1.00× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 2,600.0 | 1.00× slower |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| in-place power | 3 elements | 300.0 | 300.0 | same speed |
| Column-major output: divide | 16 × 8, float64, transposed | 393.3 | 393.3 | same speed |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 600.0 | 1.00× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, int64 | 99,866.0 | 99,852.0 | 1.00× faster |
| log10 | 1,024 elements | 4,713.8 | 4,712.8 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 51.2 | 51.2 | 1.00× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 275.5 | 275.2 | 1.00× faster |
| arcsinh | 1,024 elements | 7,075.7 | 7,059.0 | 1.00× faster |
| Column-major output: bitwise xor | 15 × 9, int64, transposed | 391.3 | 390.3 | 1.00× faster |
| Column-major output: multiply | 15 × 9, float64, transposed | 417.2 | 416.0 | 1.00× faster |
| Array method: tobytes | 1,024 elements | 197.9 | 197.3 | 1.00× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,446.9 | 3,434.0 | 1.00× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 26,640.0 | 26,540.0 | 1.00× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 42,400.0 | 42,233.3 | 1.00× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, int64 | 90,016.0 | 89,428.0 | 1.01× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 275.5 | 273.5 | 1.01× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 29,400.0 | 29,160.0 | 1.01× faster |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 301.5 | 299.0 | 1.01× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 398.5 | 395.0 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,200.0 | 11,100.0 | 1.01× faster |
| Column-major output: add | 15 × 9, float64, transposed | 401.0 | 397.2 | 1.01× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 10,430.0 | 10,320.0 | 1.01× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 300.5 | 297.3 | 1.01× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 9,312.0 | 9,208.0 | 1.01× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 174,820.0 | 172,860.0 | 1.01× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,784.8 | 2,753.1 | 1.01× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,780.3 | 10,638.7 | 1.01× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,223.5 | 10,084.2 | 1.01× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, bool | 7,820.0 | 7,708.0 | 1.01× faster |
| Output reuse: logical and: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 10,016.0 | 9,870.0 | 1.01× faster |
| Column-major output: floor | 15 × 9, float64, transposed | 345.3 | 339.8 | 1.02× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, bool | 8,252.0 | 8,118.0 | 1.02× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 7,604.5 | 7,475.8 | 1.02× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,260.0 | 7,136.5 | 1.02× faster |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 496.0 | 487.5 | 1.02× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 376.8 | 370.3 | 1.02× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 373.5 | 367.0 | 1.02× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 30,600.0 | 30,040.0 | 1.02× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, bool | 7,846.0 | 7,702.0 | 1.02× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 8,368.0 | 8,212.0 | 1.02× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 6,452.3 | 6,328.8 | 1.02× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 26,100.0 | 25,600.0 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 7,060.0 | 6,920.8 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 15,000.0 | 14,700.0 | 1.02× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 4,536.2 | 4,443.5 | 1.02× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,140.0 | 20,700.0 | 1.02× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,333.5 | 7,180.5 | 1.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 13,700.0 | 1.02× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,159.0 | 6,024.5 | 1.02× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 8,900.0 | 1.02× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 17,040.0 | 16,660.0 | 1.02× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,817.6 | 8,617.6 | 1.02× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 5,771.8 | 5,638.3 | 1.02× faster |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 469.5 | 458.5 | 1.02× faster |
| Output reuse: logical or: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 9,244.0 | 9,024.0 | 1.02× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 20,980.0 | 20,480.0 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 8,100.0 | 1.02× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 382.8 | 373.5 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 8,000.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,000.0 | 11,700.0 | 1.03× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 412.0 | 401.5 | 1.03× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,186.2 | 5,051.2 | 1.03× faster |
| Column-major output: logical xor | 15 × 9, float64, transposed | 412.5 | 401.8 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,400.0 | 11,100.0 | 1.03× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 40,333.3 | 39,266.7 | 1.03× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 8,002.0 | 7,790.0 | 1.03× faster |
| Output reuse: logical or: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 9,364.0 | 9,112.0 | 1.03× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,471.0 | 4,348.0 | 1.03× faster |
| Output reuse: logical and: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 9,368.0 | 9,110.0 | 1.03× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 343.7 | 334.2 | 1.03× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 4,383.5 | 4,260.2 | 1.03× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 17,580.0 | 17,080.0 | 1.03× faster |
| sinh | 1,024 elements | 4,934.0 | 4,792.7 | 1.03× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,400.0 | 20,780.0 | 1.03× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 2,896.0 | 2,809.5 | 1.03× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 26,120.0 | 25,320.0 | 1.03× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 4,512.5 | 4,373.8 | 1.03× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,750.5 | 4,603.8 | 1.03× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 8,040.0 | 7,786.0 | 1.03× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 24,620.0 | 23,840.0 | 1.03× faster |
| Output reuse: logical and: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 9,080.0 | 8,786.0 | 1.03× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 20,880.0 | 20,200.0 | 1.03× faster |
| Column-major output: square | 16 × 8, float64, transposed | 411.0 | 397.5 | 1.03× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 24,280.0 | 23,480.0 | 1.03× faster |
| Column-major output: negative | 15 × 9, float64, transposed | 354.0 | 342.2 | 1.03× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 8,600.0 | 1.03× faster |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 474.5 | 458.5 | 1.03× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 15,940.0 | 15,400.0 | 1.04× faster |
| Output reuse: logical or: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 8,004.0 | 7,728.0 | 1.04× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 43,700.0 | 42,160.0 | 1.04× faster |
| Output reuse: divide: rank 1, same shape, right **Below 2.0×** | 300,000, float64 | 63,446.0 | 61,208.0 | 1.04× faster |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 474.0 | 457.0 | 1.04× faster |
| Output reuse: logical and: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 8,060.0 | 7,770.0 | 1.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,200.0 | 14,650.0 | 1.04× faster |
| Output reuse: logical or: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 9,064.0 | 8,734.0 | 1.04× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,500.0 | 20,700.0 | 1.04× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 477.5 | 459.5 | 1.04× faster |
| Column-major output: logical not | 15 × 9, float64, transposed | 362.0 | 348.3 | 1.04× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 48,760.0 | 46,900.0 | 1.04× faster |
| Output reuse: logical xor: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 10,866.0 | 10,446.0 | 1.04× faster |
| arccos | 1,024 elements | 4,237.6 | 4,073.5 | 1.04× faster |
| Arguments: asarray copy | 8 × 3, float64 | 96.3 | 92.5 | 1.04× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 346.5 | 332.7 | 1.04× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 8,436.0 | 8,100.0 | 1.04× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,200.0 | 11,700.0 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,400.0 | 13,800.0 | 1.04× faster |
| integer abs | 1,024 elements, int64 | 436.3 | 417.8 | 1.04× faster |
| integer absolute | 1,024 elements, int64 | 483.5 | 463.0 | 1.04× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 23,040.0 | 22,060.0 | 1.04× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 3,386.0 | 3,240.3 | 1.04× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 23,633.3 | 22,600.0 | 1.05× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 17,209.2 | 16,455.7 | 1.05× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,249.9 | 5,019.6 | 1.05× faster |
| Output reuse: logical or: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 8,018.0 | 7,666.0 | 1.05× faster |
| integer positive | 1,024 elements, int64 | 446.1 | 426.0 | 1.05× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 473.0 | 451.5 | 1.05× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 6,169.5 | 5,887.0 | 1.05× faster |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 480.0 | 458.0 | 1.05× faster |
| logical and: rank 1, same shape, allocate | 300,000, bool | 9,556.0 | 9,118.0 | 1.05× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 18,680.0 | 17,820.0 | 1.05× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 6,200.0 | 1.05× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, bool | 9,950.0 | 9,488.0 | 1.05× faster |
| Output reuse: logical and: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 8,046.0 | 7,670.0 | 1.05× faster |
| sin | 1,024 elements | 4,341.9 | 4,138.1 | 1.05× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 474.0 | 451.5 | 1.05× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 21,060.0 | 20,060.0 | 1.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 8,000.0 | 1.05× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 25,440.0 | 24,220.0 | 1.05× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 21,420.0 | 20,380.0 | 1.05× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 475.0 | 451.5 | 1.05× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 46,060.0 | 43,780.0 | 1.05× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 23,100.0 | 21,920.0 | 1.05× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 23,333.3 | 22,133.3 | 1.05× faster |
| stack: rank 3, bool, inner step, axis=0 | 4,097 × 3 × 5 | 39,466.7 | 37,433.3 | 1.05× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 24,380.0 | 23,120.0 | 1.05× faster |
| arcsin | 1,024 elements | 4,461.5 | 4,230.5 | 1.05× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,296.5 | 3,125.2 | 1.05× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 24,420.0 | 23,140.0 | 1.06× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 23,240.0 | 22,020.0 | 1.06× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,400.0 | 10,800.0 | 1.06× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, bool | 10,914.0 | 10,338.0 | 1.06× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 23,366.7 | 22,133.3 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,400.0 | 8,900.0 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,450.0 | 8,000.0 | 1.06× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 24,280.0 | 22,980.0 | 1.06× faster |
| stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 23,933.3 | 22,633.3 | 1.06× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 8,700.0 | 1.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 8,600.0 | 1.06× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 16,680.0 | 15,760.0 | 1.06× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 9,622.0 | 9,090.0 | 1.06× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,290.5 | 6,886.0 | 1.06× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 486.0 | 459.0 | 1.06× faster |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 474.5 | 448.0 | 1.06× faster |
| logical and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 11,062.0 | 10,438.0 | 1.06× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 478.0 | 451.0 | 1.06× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,180.0 | 16,200.0 | 1.06× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, bool | 9,606.0 | 9,052.0 | 1.06× faster |
| Output reuse: logical xor: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 9,652.0 | 9,094.0 | 1.06× faster |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 6,664.7 | 6,277.3 | 1.06× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 474.0 | 446.0 | 1.06× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,617.0 | 7,165.0 | 1.06× faster |
| arctan | 1,024 elements | 3,611.0 | 3,393.5 | 1.06× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,940.6 | 2,761.3 | 1.06× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 24,580.0 | 23,080.0 | 1.06× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 474.0 | 445.0 | 1.07× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 17,240.0 | 16,180.0 | 1.07× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 58,160.0 | 54,560.0 | 1.07× faster |
| sin out **Below 2.0×** | 512 elements | 2,880.0 | 2,700.0 | 1.07× faster |
| Contour: bound column add | 10,000 × 2, float64 | 2,400.0 | 2,250.0 | 1.07× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 27,960.0 | 26,180.0 | 1.07× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,942.2 | 3,690.2 | 1.07× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 7,602.0 | 7,114.5 | 1.07× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 41,400.0 | 38,733.3 | 1.07× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 26,900.0 | 25,160.0 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 96.5 | 90.3 | 1.07× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 16,800.0 | 15,700.0 | 1.07× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,240.0 | 17,040.0 | 1.07× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 23,880.0 | 22,300.0 | 1.07× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 26,560.0 | 24,780.0 | 1.07× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,946.9 | 3,680.5 | 1.07× faster |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 483.5 | 450.5 | 1.07× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 24,560.0 | 22,880.0 | 1.07× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 50,966.7 | 47,466.7 | 1.07× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 2,690.0 | 2,502.5 | 1.07× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,692.5 | 2,504.5 | 1.08× faster |
| Column-major output: invert | 15 × 9, int64, transposed | 368.0 | 342.2 | 1.08× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 26,040.0 | 24,200.0 | 1.08× faster |
| divide: rank 2, same shape, allocate | 100,000 × 3, float64 | 105,750.0 | 98,238.0 | 1.08× faster |
| log2 | 1,024 elements | 3,141.0 | 2,917.0 | 1.08× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 650.0 | 1.08× faster |
| logical or: rank 1, same shape, allocate | 300,000, bool | 9,694.0 | 9,000.0 | 1.08× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 27,080.0 | 25,140.0 | 1.08× faster |
| logical or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 10,810.0 | 10,034.0 | 1.08× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 16,700.0 | 15,500.0 | 1.08× faster |
| logical xor: rank 2, same shape, allocate | 100,000 × 3, bool | 10,262.0 | 9,518.0 | 1.08× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,820.0 | 14,660.0 | 1.08× faster |
| log | 1,024 elements | 3,160.2 | 2,927.5 | 1.08× faster |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 486.0 | 450.0 | 1.08× faster |
| integer operator.positive | 1,024 elements, int64 | 467.9 | 433.1 | 1.08× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,620.0 | 17,220.0 | 1.08× faster |
| minimum | 35,937 × 1, float64 | 9,348.0 | 8,645.0 | 1.08× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,460.0 | 17,060.0 | 1.08× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 17,260.0 | 15,940.0 | 1.08× faster |
| Output reuse: logical or: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 11,072.0 | 10,212.0 | 1.08× faster |
| Output reuse: logical xor: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 10,994.0 | 10,138.0 | 1.08× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 24,980.0 | 23,020.0 | 1.09× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 23,700.0 | 21,840.0 | 1.09× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,400.0 | 8,650.0 | 1.09× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 347.5 | 319.7 | 1.09× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 20,860.0 | 19,180.0 | 1.09× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 15,102.7 | 13,884.8 | 1.09× faster |
| Column-major output: absolute | 15 × 9, float64, transposed | 351.0 | 322.5 | 1.09× faster |
| logical xor: rank 1, same shape, allocate | 300,000, bool | 9,798.0 | 9,000.0 | 1.09× faster |
| Contour: bound column add | 1,000 × 2, float64 | 556.0 | 510.5 | 1.09× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, bool | 9,788.0 | 8,986.0 | 1.09× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 17,660.0 | 16,200.0 | 1.09× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,360.0 | 15,000.0 | 1.09× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 3,489.0 | 3,196.0 | 1.09× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 48,400.0 | 44,266.7 | 1.09× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,394.5 | 3,103.5 | 1.09× faster |
| Arguments: tobytes order | 8 × 3, float64 | 244.5 | 223.5 | 1.09× faster |
| logical xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 11,614.0 | 10,614.0 | 1.09× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,960.0 | 14,560.0 | 1.10× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 24,540.0 | 22,380.0 | 1.10× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,800.0 | 6,200.0 | 1.10× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 369.5 | 336.3 | 1.10× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 550.0 | 500.0 | 1.10× faster |
| Arguments: asarray copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Array method: tolist | 3 elements | 108.9 | 99.0 | 1.10× faster |
| cos | 1,024 elements | 3,079.7 | 2,799.2 | 1.10× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 17,120.0 | 15,560.0 | 1.10× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,240.0 | 14,760.0 | 1.10× faster |
| Arguments: unravel index order | 512 coordinates, F order | 1,640.0 | 1,490.0 | 1.10× faster |
| fmax: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 17,240.0 | 15,660.0 | 1.10× faster |
| logical and: rank 2, same shape, allocate | 100,000 × 3, bool | 9,942.0 | 9,028.0 | 1.10× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 2,450.0 | 1.10× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 17,560.0 | 15,920.0 | 1.10× faster |
| Contour: column slice add | 10,000 × 2, float64 | 2,750.0 | 2,490.0 | 1.10× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 40,533.3 | 36,700.0 | 1.10× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, int64 | 111,818.0 | 101,238.0 | 1.10× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 320.2 | 289.8 | 1.11× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 17,820.0 | 16,120.0 | 1.11× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 419.0 | 379.0 | 1.11× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, bool | 10,640.0 | 9,622.0 | 1.11× faster |
| expm1 | 1,024 elements | 3,059.0 | 2,764.5 | 1.11× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,200.0 | 14,620.0 | 1.11× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,700.0 | 12,360.0 | 1.11× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,680.0 | 12,340.0 | 1.11× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 17,540.0 | 15,820.0 | 1.11× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 32,800.0 | 29,580.0 | 1.11× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 9,544.5 | 8,607.4 | 1.11× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,880.0 | 14,320.0 | 1.11× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 17,220.0 | 15,520.0 | 1.11× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,374.5 | 4,841.1 | 1.11× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,260.0 | 12,840.0 | 1.11× faster |
| exp | 1,024 elements | 2,314.8 | 2,083.8 | 1.11× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 450.0 | 1.11× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 9,112.0 | 8,188.0 | 1.11× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 27,760.0 | 24,940.0 | 1.11× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,300.0 | 14,640.0 | 1.11× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 27,340.0 | 24,500.0 | 1.12× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,380.0 | 12,880.0 | 1.12× faster |
| Contour: add row in-place | 32 × 3, float64 | 577.0 | 516.5 | 1.12× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 6,397.0 | 5,720.5 | 1.12× faster |
| minimum: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 16,220.0 | 14,500.0 | 1.12× faster |
| fmin: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 16,280.0 | 14,520.0 | 1.12× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 436.8 | 389.5 | 1.12× faster |
| log1p | 1,024 elements | 5,197.0 | 4,634.5 | 1.12× faster |
| Arguments: unique equal nan | 512 elements | 8,190.0 | 7,300.0 | 1.12× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 47,800.0 | 42,600.0 | 1.12× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 429.5 | 382.5 | 1.12× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 298.4 | 265.6 | 1.12× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 17,380.0 | 15,460.0 | 1.12× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,137.5 | 8,125.0 | 1.12× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 416.7 | 370.5 | 1.12× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 93,200.0 | 82,800.0 | 1.13× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 93,333.3 | 82,866.7 | 1.13× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 9,527.7 | 8,456.6 | 1.13× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 31,915.0 | 28,325.0 | 1.13× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,380.0 | 12,760.0 | 1.13× faster |
| integer operator.absolute | 1,024 elements, int64 | 456.6 | 404.9 | 1.13× faster |
| Output reuse: divide **Below 2.0×** | 15 × 9, float64, column-major input and output | 322.3 | 285.7 | 1.13× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 9,280.0 | 8,228.0 | 1.13× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 885.0 | 784.3 | 1.13× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 93,633.3 | 82,966.7 | 1.13× faster |
| Output reuse: subtract **Below 2.0×** | 15 × 9, float64, column-major input and output | 325.2 | 288.0 | 1.13× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 93,000.0 | 82,333.3 | 1.13× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 17,420.0 | 15,400.0 | 1.13× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 90,466.7 | 79,966.7 | 1.13× faster |
| Contour: add row in-place | 31 × 3, float64 | 611.5 | 540.5 | 1.13× faster |
| maximum: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 16,320.0 | 14,420.0 | 1.13× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,277.0 | 4,658.8 | 1.13× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 324.2 | 286.2 | 1.13× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, float64, column-major input and output | 325.8 | 287.5 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 59,875.5 | 52,843.8 | 1.13× faster |
| fmin.different | 1,024 elements | 566.0 | 498.7 | 1.13× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 301.6 | 265.6 | 1.14× faster |
| Array method: tolist | 1,024 elements | 12,176.0 | 10,716.0 | 1.14× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 423.8 | 372.8 | 1.14× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 90,933.3 | 79,933.3 | 1.14× faster |
| maximum: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 14,620.0 | 12,840.0 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 45,013.7 | 39,529.7 | 1.14× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 93,766.7 | 82,300.0 | 1.14× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 430.5 | 377.5 | 1.14× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,540.0 | 12,740.0 | 1.14× faster |
| Contour: add row in-place | 36 × 2, float64 | 626.0 | 548.0 | 1.14× faster |
| in-place power | 1,024 elements | 800.0 | 700.0 | 1.14× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 1,492.3 | 1,304.6 | 1.14× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 314,420.0 | 274,620.0 | 1.14× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,275.0 | 8,100.0 | 1.15× faster |
| Contour: add row in-place | 40 × 2, float64 | 590.5 | 515.5 | 1.15× faster |
| where | 1,024 elements | 1,199.8 | 1,047.2 | 1.15× faster |
| Column-major output: invert | 99 × 331, int64, transposed | 6,004.6 | 5,238.8 | 1.15× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,200.0 | 8,025.0 | 1.15× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 13,980.0 | 12,180.0 | 1.15× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 303.1 | 264.1 | 1.15× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 331.2 | 288.5 | 1.15× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 323.5 | 281.8 | 1.15× faster |
| minimum: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 14,640.0 | 12,740.0 | 1.15× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 11,434.0 | 9,944.0 | 1.15× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 28,500.0 | 24,780.0 | 1.15× faster |
| Arguments: rollaxis start | 512 × 1 × 3, float64 | 610.0 | 530.0 | 1.15× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 322.0 | 279.5 | 1.15× faster |
| Output reuse: bitwise xor **Below 2.0×** | 15 × 9, int64, column-major input and output | 342.7 | 297.5 | 1.15× faster |
| Array method: tobytes | 3 elements | 86.8 | 75.4 | 1.15× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 342.2 | 297.0 | 1.15× faster |
| Output reuse: bitwise and **Below 2.0×** | 15 × 9, int64, column-major input and output | 328.5 | 285.0 | 1.15× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 1,496.9 | 1,298.5 | 1.15× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 60,735.8 | 52,660.0 | 1.15× faster |
| Contour: minimum identical | 16,384 elements | 3,816.7 | 3,308.3 | 1.15× faster |
| fmax: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 14,680.0 | 12,720.0 | 1.15× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 13,920.0 | 12,060.0 | 1.15× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, float64 | 1,896.0 | 1,642.0 | 1.15× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 11,294.0 | 9,756.0 | 1.16× faster |
| Contour: add row in-place | 47 × 2, float64 | 605.0 | 522.5 | 1.16× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 11,360.0 | 9,800.0 | 1.16× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,300.0 | 2,844.5 | 1.16× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, int64, column-major input and output | 326.0 | 281.0 | 1.16× faster |
| logical or: rank 2, same shape, allocate | 100,000 × 3, bool | 14,498.0 | 12,490.0 | 1.16× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 323.8 | 278.8 | 1.16× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 325.8 | 280.3 | 1.16× faster |
| argsort | 64 × 64, bool, strided axis 0 | 30,200.0 | 25,979.0 | 1.16× faster |
| Output reuse: multiply **Below 2.0×** | 15 × 9, float64, column-major input and output | 337.5 | 290.0 | 1.16× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 9,127.3 | 7,840.6 | 1.16× faster |
| fmin: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 14,720.0 | 12,640.0 | 1.16× faster |
| Output reuse: bitwise or **Below 2.0×** | 15 × 9, int64, column-major input and output | 327.8 | 281.0 | 1.17× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 9,018.0 | 7,721.1 | 1.17× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,962.5 | 8,525.0 | 1.17× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,851.5 | 2,439.5 | 1.17× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,676.0 | 8,269.5 | 1.17× faster |
| Contour: add row in-place | 48 × 2, float64 | 611.0 | 521.5 | 1.17× faster |
| Contour: column slice add | 1,000 × 2, float64 | 835.0 | 712.0 | 1.17× faster |
| searchsorted | 1,024 elements | 8,815.2 | 7,512.5 | 1.17× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 456.0 | 388.0 | 1.18× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 35,937 × 3 | 87,960.0 | 74,840.0 | 1.18× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 10,087.5 | 8,562.5 | 1.18× faster |
| Array protocol: reversed | 3 int64 elements | 219.5 | 186.2 | 1.18× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,399.8 | 4,571.0 | 1.18× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 458.5 | 387.5 | 1.18× faster |
| divide: rank 3, same shape, allocate | 1,000 × 100 × 3, float64 | 128,312.0 | 107,988.0 | 1.19× faster |
| Arguments: identity dtype | 512 × 512, int64 | 20,040.0 | 16,825.0 | 1.19× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,912.5 | 8,312.5 | 1.19× faster |
| Contour: minimum identical | 10,000 elements | 2,490.0 | 2,085.0 | 1.19× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 9,575.0 | 8,012.5 | 1.20× faster |
| Output reuse: hypot **Below 2.0×** | 512 × 3, float64 | 4,504.3 | 3,769.0 | 1.20× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,009.1 | 5,863.6 | 1.20× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 455.5 | 381.0 | 1.20× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,420.0 | 12,060.0 | 1.20× faster |
| hypot | 1,024 elements | 3,221.8 | 2,694.4 | 1.20× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,381.8 | 6,163.6 | 1.20× faster |
| Arguments: rollaxis start | 8 × 1 × 3, float64 | 598.2 | 499.5 | 1.20× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 3,158.0 | 2,635.0 | 1.20× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 2,062.5 | 1,719.5 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,002.0 | 8,326.5 | 1.20× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,440.0 | 12,020.0 | 1.20× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,412.5 | 7,825.0 | 1.20× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 1,041.5 | 863.3 | 1.21× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 350.0 | 290.0 | 1.21× faster |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 9,892.0 | 8,190.0 | 1.21× faster |
| Output reuse: logical xor: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 10,550.0 | 8,716.0 | 1.21× faster |
| Output reuse: logical xor: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 9,412.0 | 7,772.0 | 1.21× faster |
| count nonzero | 16,384 values, packed bool | 790.0 | 651.3 | 1.21× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 454.5 | 374.5 | 1.21× faster |
| integer maximum | 1,024 elements, int64 | 554.8 | 456.6 | 1.21× faster |
| squared length | 16,384 values, packed bool | 791.5 | 651.5 | 1.21× faster |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, float64 | 1,466.0 | 1,206.0 | 1.22× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, bool | 9,418.0 | 7,730.0 | 1.22× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 9,741.0 | 7,994.1 | 1.22× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 53,033.3 | 43,500.0 | 1.22× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 9,612.5 | 7,875.0 | 1.22× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 7,172.7 | 5,872.7 | 1.22× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 9,962.0 | 8,156.0 | 1.22× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 10,100.0 | 8,262.5 | 1.22× faster |
| integer minimum | 1,024 elements, int64 | 556.4 | 454.2 | 1.23× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,624.7 | 9,467.7 | 1.23× faster |
| Array method: transpose | 3 elements | 196.5 | 160.0 | 1.23× faster |
| Array method: reshape | 1,024 elements | 149.1 | 121.4 | 1.23× faster |
| Output reuse: logical xor: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 9,424.0 | 7,664.0 | 1.23× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 35,937 × 3 | 89,640.0 | 72,880.0 | 1.23× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 14,640.0 | 11,880.0 | 1.23× faster |
| Output reuse: logical and **Below 2.0×** | 99 × 331, float64, column-major input and output | 16,615.0 | 13,463.7 | 1.23× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 10,250.0 | 8,300.0 | 1.23× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 382.5 | 309.5 | 1.24× faster |
| Column-major output: logical xor | 99 × 331, float64, transposed | 19,640.3 | 15,870.8 | 1.24× faster |
| Arguments: add casting unsafe **Below 2.0×** | 8 × 3, float64 | 774.0 | 625.2 | 1.24× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 447.2 | 361.0 | 1.24× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,120.7 | 1,711.7 | 1.24× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 14,720.0 | 11,880.0 | 1.24× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, bool | 10,600.0 | 8,540.0 | 1.24× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 196.1 | 157.8 | 1.24× faster |
| Array method: transpose | 1,024 elements | 190.5 | 153.3 | 1.24× faster |
| Output reuse: logical or **Below 2.0×** | 16 × 8, float64, column-major input and output | 370.0 | 297.5 | 1.24× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, float64 | 1,494.0 | 1,200.0 | 1.25× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 109,466.7 | 87,866.7 | 1.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,097.7 | 1,683.6 | 1.25× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,139.6 | 8,929.4 | 1.25× faster |
| stack: rank 3, bool, inner step, axis=0 | 576 × 3 × 5 | 7,536.4 | 6,036.4 | 1.25× faster |
| Array method: tolist.rows | 3 × 3 float64 | 165.5 | 132.5 | 1.25× faster |
| Output reuse: logical and **Below 2.0×** | 16 × 8, float64, column-major input and output | 397.0 | 317.7 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 750.0 | 600.0 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 35,937 elements | 31,040.0 | 24,820.0 | 1.25× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,645.5 | 6,109.1 | 1.25× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,227.3 | 5,772.7 | 1.25× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 797.5 | 636.2 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 200.0 | 159.4 | 1.25× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 423.3 | 337.0 | 1.26× faster |
| Output reuse: logical and **Below 2.0×** | 15 × 9, float64, column-major input and output | 396.5 | 315.2 | 1.26× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,789.3 | 3,011.0 | 1.26× faster |
| integer greater equal | 1,024 elements, int64 | 453.7 | 359.7 | 1.26× faster |
| ravel multi index | 3 elements | 718.7 | 569.8 | 1.26× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,281.8 | 5,763.6 | 1.26× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 35,937 elements | 30,640.0 | 24,240.0 | 1.26× faster |
| integer less | 1,024 elements, int64 | 446.4 | 353.1 | 1.26× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,402.8 | 1,109.6 | 1.26× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,333.5 | 8,168.0 | 1.27× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 465.2 | 367.2 | 1.27× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 1,066,533.3 | 840,733.3 | 1.27× faster |
| Arguments: interp boundaries | 512 elements | 2,120.0 | 1,670.0 | 1.27× faster |
| Output reuse: logical or **Below 2.0×** | 15 × 9, float64, column-major input and output | 382.5 | 301.2 | 1.27× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 198.4 | 156.3 | 1.27× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,915.0 | 8,594.0 | 1.27× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 450.8 | 354.7 | 1.27× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 450.0 | 353.9 | 1.27× faster |
| Array method: prod | 1,024 elements | 1,727.0 | 1,358.0 | 1.27× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 200.8 | 157.8 | 1.27× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 451.6 | 354.7 | 1.27× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 11,705.0 | 9,182.8 | 1.27× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 452.3 | 354.7 | 1.28× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 256,174.0 | 200,671.2 | 1.28× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,819.5 | 2,991.7 | 1.28× faster |
| Arguments: astype copy | 512 × 3, float64 | 115.0 | 90.0 | 1.28× faster |
| linalg.det | 32 × 32 | 6,560.1 | 5,130.6 | 1.28× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,409.1 | 5,790.9 | 1.28× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,128.0 | 1,662.0 | 1.28× faster |
| Arguments: astype copy | 8 × 3, float64 | 107.0 | 83.5 | 1.28× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,020.0 | 1,576.0 | 1.28× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 336.5 | 262.5 | 1.28× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 34,581.5 | 26,947.5 | 1.28× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 313.5 | 244.3 | 1.28× faster |
| divide: rank 3, same shape, in-place | 1,000 × 100 × 3, float64 | 73,844.0 | 57,512.0 | 1.28× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 258,225.2 | 201,060.3 | 1.28× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 253,275.8 | 197,074.3 | 1.29× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 339.8 | 264.2 | 1.29× faster |
| Array method: reshape | 3 elements | 147.8 | 115.0 | 1.29× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,655.0 | 1,286.2 | 1.29× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 203.1 | 157.8 | 1.29× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 454.7 | 353.1 | 1.29× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 327.2 | 254.0 | 1.29× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 325.3 | 252.3 | 1.29× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 273,960.2 | 212,288.5 | 1.29× faster |
| Arguments: argsort axis | 512 × 3, float64 | 17,945.0 | 13,890.0 | 1.29× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 272,862.7 | 211,163.2 | 1.29× faster |
| unique | 1,024 elements | 13,798.0 | 10,677.0 | 1.29× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,327.3 | 5,663.6 | 1.29× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 850.0 | 1.29× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,427.3 | 5,736.4 | 1.29× faster |
| Contour: add tuple in-place | 36 × 2, float64 | 827.0 | 638.5 | 1.30× faster |
| divide: rank 2, same shape, allocate | 2,048 × 3, float64 | 2,018.0 | 1,558.0 | 1.30× faster |
| Arguments: sort descending | 512 × 3, float64 | 9,030.0 | 6,970.0 | 1.30× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 275,136.0 | 212,248.7 | 1.30× faster |
| Contour: minimum identical | 4,096 elements | 1,037.5 | 800.0 | 1.30× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,828.5 | 2,950.7 | 1.30× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,128.0 | 1,640.0 | 1.30× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 3,405.5 | 2,624.5 | 1.30× faster |
| fmax | 1,024 elements | 543.5 | 418.2 | 1.30× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 6,903.5 | 5,310.0 | 1.30× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 4,629.0 | 3,558.5 | 1.30× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 205.5 | 157.8 | 1.30× faster |
| integer less equal | 1,024 elements, int64 | 467.9 | 359.4 | 1.30× faster |
| stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 5,300.0 | 4,066.7 | 1.30× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 277,025.8 | 212,292.0 | 1.30× faster |
| integer greater | 1,024 elements, int64 | 471.8 | 360.9 | 1.31× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,837.5 | 8,287.5 | 1.31× faster |
| fmin | 1,024 elements | 646.8 | 494.5 | 1.31× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,850.0 | 8,287.5 | 1.31× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 6,325.0 | 4,825.0 | 1.31× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 7,518.2 | 5,727.3 | 1.31× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 7,527.3 | 5,718.2 | 1.32× faster |
| Output reuse: divide: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, float64 | 67,360.0 | 51,150.0 | 1.32× faster |
| integer equal | 1,024 elements, int64 | 455.8 | 346.0 | 1.32× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 43,866.7 | 33,266.7 | 1.32× faster |
| Output reuse: logical and **Below 2.0×** | 128 × 256, float64, column-major input and output | 17,085.5 | 12,950.7 | 1.32× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 6,111.0 | 4,625.3 | 1.32× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 11,000.0 | 8,325.0 | 1.32× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 427.0 | 323.0 | 1.32× faster |
| Output reuse: logical not **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,346.7 | 7,814.8 | 1.32× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 487.5 | 368.0 | 1.32× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 60,866.7 | 45,900.0 | 1.33× faster |
| Arguments: add output broadcast **Below 2.0×** | 8 × 3, float64 | 700.2 | 527.8 | 1.33× faster |
| Contour: add tuple in-place | 40 × 2, float64 | 784.0 | 590.5 | 1.33× faster |
| logical and: int64 / float scalar first | 10,000 elements | 6,581.8 | 4,956.3 | 1.33× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 10,265.5 | 7,729.8 | 1.33× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 64,633.3 | 48,633.3 | 1.33× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 10,986.0 | 8,266.0 | 1.33× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 490.5 | 369.0 | 1.33× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 799.2 | 600.8 | 1.33× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 341.2 | 256.5 | 1.33× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 489.0 | 367.5 | 1.33× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 6,325.0 | 4,750.0 | 1.33× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 4,486.3 | 3,368.8 | 1.33× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 11,087.5 | 8,325.0 | 1.33× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 332.8 | 249.8 | 1.33× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,184.5 | 6,888.5 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 92,933.3 | 69,700.0 | 1.33× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,800.0 | 2,100.0 | 1.33× faster |
| Arguments: sort axis | 512 × 3, float64 | 18,715.0 | 14,030.0 | 1.33× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 13,837.5 | 10,369.0 | 1.33× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,759.3 | 4,313.7 | 1.34× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 492.0 | 368.5 | 1.34× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 308,180.0 | 230,660.0 | 1.34× faster |
| Contour: add tuple in-place | 47 × 2, float64 | 799.0 | 597.5 | 1.34× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 474.3 | 354.3 | 1.34× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 4,496.0 | 3,353.2 | 1.34× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 4,097 × 3 × 3 | 20,566.7 | 15,333.3 | 1.34× faster |
| determinant | 32 × 32 | 6,477.0 | 4,827.9 | 1.34× faster |
| stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 6,525.0 | 4,862.5 | 1.34× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 4,097 × 3 × 3 | 20,533.3 | 15,300.0 | 1.34× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 4,745.5 | 3,535.0 | 1.34× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 53,336.7 | 39,707.5 | 1.34× faster |
| Array method: ravel | 3 elements | 103.2 | 76.7 | 1.35× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 288.0 | 214.0 | 1.35× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 477.3 | 354.7 | 1.35× faster |
| Output reuse: logical xor **Below 2.0×** | 15 × 9, float64, column-major input and output | 395.8 | 294.0 | 1.35× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 4,097 × 3 × 3 | 20,600.0 | 15,300.0 | 1.35× faster |
| Contour: add tuple in-place | 48 × 2, float64 | 802.0 | 595.5 | 1.35× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 4,097 × 3 × 9 | 58,866.7 | 43,700.0 | 1.35× faster |
| stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 6,875.0 | 5,100.0 | 1.35× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 46,700.0 | 34,633.3 | 1.35× faster |
| Contour: add tuple in-place | 32 × 3, float64 | 782.0 | 579.5 | 1.35× faster |
| Output reuse: greater **Below 2.0×** | 16 × 8, float64, column-major input and output | 347.0 | 257.0 | 1.35× faster |
| Output reuse: greater equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 346.0 | 256.2 | 1.35× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 4,097 × 3 × 3 | 20,766.7 | 15,366.7 | 1.35× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 207.3 | 153.3 | 1.35× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,562.5 | 2,634.0 | 1.35× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 758.6 | 560.5 | 1.35× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,390.2 | 2,504.7 | 1.35× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 344.5 | 254.5 | 1.35× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 6,500.0 | 4,787.5 | 1.36× faster |
| Output reuse: logical xor **Below 2.0×** | 16 × 8, float64, column-major input and output | 395.0 | 290.8 | 1.36× faster |
| ptp | 1,024 elements | 1,740.0 | 1,280.2 | 1.36× faster |
| Contour: add tuple in-place | 31 × 3, float64 | 824.5 | 606.5 | 1.36× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 2,302.0 | 1,691.5 | 1.36× faster |
| Output reuse: invert **Below 2.0×** | 15 × 9, int64, column-major input and output | 299.8 | 220.3 | 1.36× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 6,500.0 | 4,775.0 | 1.36× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 4,097 × 3 × 9 | 58,900.0 | 43,266.7 | 1.36× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,322.3 | 2,437.1 | 1.36× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 4,097 × 3 × 9 | 62,433.3 | 45,766.7 | 1.36× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 45,066.7 | 33,033.3 | 1.36× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 21,465.0 | 15,720.0 | 1.37× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,451.5 | 1,063.0 | 1.37× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 312.2 | 228.5 | 1.37× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 4,097 × 3 × 9 | 58,900.0 | 43,100.0 | 1.37× faster |
| Output reuse: negative **Below 2.0×** | 15 × 9, float64, column-major input and output | 299.0 | 218.5 | 1.37× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 31,533.3 | 23,033.3 | 1.37× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 59,100.0 | 43,166.7 | 1.37× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 241,377.7 | 176,240.0 | 1.37× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 4,097 × 3 × 9 | 59,000.0 | 43,066.7 | 1.37× faster |
| Output reuse: absolute **Below 2.0×** | 15 × 9, float64, column-major input and output | 302.5 | 220.8 | 1.37× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,263.6 | 6,027.3 | 1.37× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,104.3 | 1,534.8 | 1.37× faster |
| Output reuse: logical not **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,479.2 | 7,641.2 | 1.37× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 65,666.7 | 47,800.0 | 1.37× faster |
| Output reuse: floor **Below 2.0×** | 15 × 9, float64, column-major input and output | 305.0 | 222.0 | 1.37× faster |
| float64 | scalar 3 | 106.5 | 77.5 | 1.37× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 414.8 | 301.8 | 1.37× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 301.7 | 219.5 | 1.37× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 45,000.0 | 32,733.3 | 1.37× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 295.0 | 214.5 | 1.38× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, int64 | 150,886.0 | 109,710.0 | 1.38× faster |
| Output reuse: less equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 348.8 | 253.5 | 1.38× faster |
| integer operator.greater | 1,024 elements, int64 | 467.6 | 339.9 | 1.38× faster |
| Output reuse: equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 346.3 | 251.5 | 1.38× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,730.0 | 6,340.0 | 1.38× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,263.6 | 6,000.0 | 1.38× faster |
| float64 | scalar 1,024 | 109.5 | 79.5 | 1.38× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 93,266.7 | 67,666.7 | 1.38× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 63,066.7 | 45,733.3 | 1.38× faster |
| Output reuse: greater **Below 2.0×** | 15 × 9, float64, column-major input and output | 351.5 | 254.7 | 1.38× faster |
| Output reuse: greater equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 351.0 | 254.2 | 1.38× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 305.2 | 221.0 | 1.38× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,352.0 | 2,425.8 | 1.38× faster |
| power | 3 elements | 286.9 | 207.6 | 1.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,186.3 | 1,581.3 | 1.38× faster |
| integer operator.less equal | 1,024 elements, int64 | 471.2 | 340.6 | 1.38× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 4,097 × 3 × 9 | 60,466.7 | 43,700.0 | 1.38× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,950.0 | 1.38× faster |
| Arguments: ravel multi index modes | 8 elements | 704.3 | 508.3 | 1.39× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 45,233.3 | 32,633.3 | 1.39× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 4,097 × 3 × 9 | 60,666.7 | 43,766.7 | 1.39× faster |
| stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 5,072.7 | 3,654.5 | 1.39× faster |
| Column-major output: logical and | 99 × 331, float64, transposed | 16,953.2 | 12,213.3 | 1.39× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 98,233.3 | 70,766.7 | 1.39× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 302.0 | 217.5 | 1.39× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,051.0 | 6,515.5 | 1.39× faster |
| Output reuse: less equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 364.0 | 262.0 | 1.39× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 31,600.0 | 22,733.3 | 1.39× faster |
| Output reuse: less **Below 2.0×** | 16 × 8, float64, column-major input and output | 345.5 | 248.5 | 1.39× faster |
| Output reuse: not equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 347.3 | 249.8 | 1.39× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 31,666.7 | 22,766.7 | 1.39× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 123.2 | 88.5 | 1.39× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 98,666.7 | 70,833.3 | 1.39× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 4,120.8 | 2,958.3 | 1.39× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,610.7 | 1,156.0 | 1.39× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 302.5 | 217.0 | 1.39× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 1,590.0 | 1,140.0 | 1.39× faster |
| Output reuse: not equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 350.2 | 251.0 | 1.40× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 92,433.3 | 66,233.3 | 1.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,161.7 | 1,548.8 | 1.40× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 4,108.3 | 2,941.7 | 1.40× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 2,710.0 | 1,940.0 | 1.40× faster |
| Arguments: bincount weights | 512 elements | 1,090.0 | 780.0 | 1.40× faster |
| integer not equal | 1,024 elements, int64 | 480.6 | 343.7 | 1.40× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 1,127,733.3 | 806,066.7 | 1.40× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 350.0 | 250.0 | 1.40× faster |
| Output reuse: less **Below 2.0×** | 15 × 9, float64, column-major input and output | 353.2 | 252.2 | 1.40× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,367.0 | 4,544.3 | 1.40× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 31,900.0 | 22,766.7 | 1.40× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 17,354.8 | 12,382.5 | 1.40× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 301.7 | 215.3 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,122.7 | 1,513.7 | 1.40× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 8,427.3 | 6,009.1 | 1.40× faster |
| Output reuse: equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 349.0 | 248.8 | 1.40× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 97,700.0 | 69,600.0 | 1.40× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 4,097 × 3 × 9 | 92,700.0 | 66,033.3 | 1.40× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 4,097 × 9 | 20,566.7 | 14,633.3 | 1.41× faster |
| Column-major output: square | 99 × 331, float64, transposed | 5,898.0 | 4,195.8 | 1.41× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 8,063.6 | 5,736.4 | 1.41× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 287.5 | 204.5 | 1.41× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 8,436.4 | 6,000.0 | 1.41× faster |
| count nonzero | 3 elements | 234.5 | 166.5 | 1.41× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,150.0 | 2,945.8 | 1.41× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 14,632.5 | 10,377.0 | 1.41× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 794.9 | 563.3 | 1.41× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 42,833.3 | 30,333.3 | 1.41× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 42,433.3 | 30,033.3 | 1.41× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 31,533.3 | 22,300.0 | 1.41× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 373.4 | 264.1 | 1.41× faster |
| Output reuse: positive **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 16,361.0 | 11,565.8 | 1.41× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 42,400.0 | 29,966.7 | 1.41× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 459,062.3 | 324,364.2 | 1.42× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 12,414.3 | 8,771.4 | 1.42× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,145.8 | 2,929.2 | 1.42× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 489,584.0 | 345,795.8 | 1.42× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 4,097 × 9 | 31,633.3 | 22,333.3 | 1.42× faster |
| Contour: same column | 1,000 × 2, float64 | 171.5 | 121.0 | 1.42× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 791.8 | 558.6 | 1.42× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 12,457.1 | 8,785.7 | 1.42× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 323.7 | 228.2 | 1.42× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, bool | 16,690.0 | 11,764.0 | 1.42× faster |
| Contour: same column | 40 × 2, float64 | 171.0 | 120.5 | 1.42× faster |
| integer pow | 3 elements, int64 | 265.5 | 187.1 | 1.42× faster |
| Array method: ravel | 1,024 elements | 108.7 | 76.6 | 1.42× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 653.9 | 460.2 | 1.42× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 4,097 × 9 | 31,833.3 | 22,400.0 | 1.42× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 57,233.3 | 40,266.7 | 1.42× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 4,097 × 9 | 20,566.7 | 14,466.7 | 1.42× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 456,925.3 | 321,353.7 | 1.42× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 4,097 × 9 | 20,666.7 | 14,533.3 | 1.42× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 494,403.7 | 347,570.8 | 1.42× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,672.0 | 5,375.5 | 1.43× faster |
| integer operator.less | 1,024 elements, int64 | 474.2 | 332.2 | 1.43× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 13,085.7 | 9,157.1 | 1.43× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 12,542.9 | 8,771.4 | 1.43× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,495.3 | 4,542.0 | 1.43× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 4,097 × 9 | 20,833.3 | 14,566.7 | 1.43× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 512 × 3 × 9 | 12,442.9 | 8,700.0 | 1.43× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,887.8 | 1,319.8 | 1.43× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 4,631.7 | 3,238.0 | 1.43× faster |
| logical and: int64 / int scalar | 10,000 elements | 6,661.0 | 4,654.0 | 1.43× faster |
| Output reuse: radians **Below 2.0×** | 8 × 3, float64 | 247.7 | 173.0 | 1.43× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 54,966.7 | 38,366.7 | 1.43× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 301.8 | 210.5 | 1.43× faster |
| pow | 3 elements | 289.5 | 201.9 | 1.43× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 4,111.8 | 2,867.0 | 1.43× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 12,657.1 | 8,814.3 | 1.44× faster |
| integer operator.equal | 1,024 elements, int64 | 497.7 | 346.6 | 1.44× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 10,000.0 | 6,962.5 | 1.44× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 7,778.8 | 5,415.7 | 1.44× faster |
| stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 5,027.3 | 3,500.0 | 1.44× faster |
| integer power | 3 elements, int64 | 264.0 | 183.8 | 1.44× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 32,133.3 | 22,366.7 | 1.44× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 7,410.2 | 5,157.2 | 1.44× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 54,566.7 | 37,966.7 | 1.44× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,785.7 | 6,111.6 | 1.44× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 10,075.0 | 7,000.0 | 1.44× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 7,404.2 | 5,143.5 | 1.44× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, int64 | 155,216.0 | 107,806.0 | 1.44× faster |
| Contour: same column | 10,000 × 2, float64 | 180.0 | 125.0 | 1.44× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 6,623.0 | 4,597.0 | 1.44× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 12,542.9 | 8,700.0 | 1.44× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 99,300.0 | 68,833.3 | 1.44× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 47,800.0 | 33,133.3 | 1.44× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 4,097 × 9 | 20,500.0 | 14,200.0 | 1.44× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 57,466.7 | 39,800.0 | 1.44× faster |
| Output reuse: logical and: int64 / int scalar first **Below 2.0×** | 10,000 elements | 6,643.5 | 4,600.0 | 1.44× faster |
| Contour: isfinite all | 16,384 elements | 3,033.3 | 2,100.0 | 1.44× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 10,625.0 | 7,350.0 | 1.45× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 14,589.5 | 10,085.5 | 1.45× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 456,546.0 | 315,585.0 | 1.45× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 50,933.3 | 35,200.0 | 1.45× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 12,671.4 | 8,757.1 | 1.45× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 4,097 × 9 | 20,766.7 | 14,333.3 | 1.45× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 382.8 | 264.1 | 1.45× faster |
| Arguments: randint dtype | 512 Boolean elements | 3,300.0 | 2,275.0 | 1.45× faster |
| integer operator.greater equal | 1,024 elements, int64 | 483.1 | 332.7 | 1.45× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 10,712.5 | 7,375.0 | 1.45× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 4,097 × 3 × 3 | 20,433.3 | 14,066.7 | 1.45× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 4,690.5 | 3,228.6 | 1.45× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,386.5 | 5,081.0 | 1.45× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 53,700.0 | 36,933.3 | 1.45× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 47,500.0 | 32,666.7 | 1.45× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 4,800.0 | 3,300.0 | 1.45× faster |
| logical and: int64 / float scalar | 10,000 elements | 6,604.8 | 4,533.0 | 1.46× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 4,097 × 3 × 3 | 20,500.0 | 14,066.7 | 1.46× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 7,688.2 | 5,275.5 | 1.46× faster |
| Output reuse: logical and: int64 / int scalar **Below 2.0×** | 10,000 elements | 6,651.0 | 4,562.7 | 1.46× faster |
| divmod | 1,024 elements | 7,958.7 | 5,457.3 | 1.46× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 47,600.0 | 32,633.3 | 1.46× faster |
| integer operator.not equal | 1,024 elements, int64 | 497.9 | 341.3 | 1.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,697.3 | 1,163.3 | 1.46× faster |
| logical and: int64 / int scalar first | 10,000 elements | 6,648.5 | 4,555.5 | 1.46× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 53,900.0 | 36,900.0 | 1.46× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 4,097 × 3 × 3 | 20,566.7 | 14,066.7 | 1.46× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 149,552.0 | 102,160.0 | 1.46× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 8,775.5 | 5,994.0 | 1.46× faster |
| Output reuse: degrees **Below 2.0×** | 8 × 3, float64 | 249.0 | 169.7 | 1.47× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 20,733.3 | 14,133.3 | 1.47× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 4,525.8 | 3,083.7 | 1.47× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,445.5 | 5,072.7 | 1.47× faster |
| unravel index | 1,024 elements | 1,934.3 | 1,317.7 | 1.47× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 4,700.0 | 3,200.0 | 1.47× faster |
| Column-major output: square | 128 × 256, float64, transposed | 6,181.0 | 4,206.0 | 1.47× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 47,933.3 | 32,600.0 | 1.47× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 4,800.0 | 3,263.6 | 1.47× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 700.4 | 475.8 | 1.47× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 223,014.5 | 151,466.8 | 1.47× faster |
| squared length | 16,384 values, stepped bool | 5,092.0 | 3,457.2 | 1.47× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 4,525.2 | 3,072.0 | 1.47× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 11,062.5 | 7,500.0 | 1.48× faster |
| signbit | 1,024 elements | 420.8 | 285.2 | 1.48× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 272,894.8 | 184,893.3 | 1.48× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 325.0 | 1.48× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 4,809.1 | 3,254.5 | 1.48× faster |
| bincount | 1,024 elements | 1,663.5 | 1,125.5 | 1.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,544.7 | 1,043.7 | 1.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,545.7 | 1,043.0 | 1.48× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 4,097 × 9 | 21,100.0 | 14,233.3 | 1.48× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 766.4 | 516.8 | 1.48× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,947.3 | 2,660.8 | 1.48× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 5,023.8 | 3,381.0 | 1.49× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/int64, contiguous | 568.0 | 382.0 | 1.49× faster |
| Arguments: ravel multi index modes | 512 elements | 2,410.0 | 1,620.0 | 1.49× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,975.5 | 4,013.4 | 1.49× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 510,831.0 | 343,018.7 | 1.49× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 4,097 × 9 | 21,166.7 | 14,200.0 | 1.49× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 393.8 | 264.1 | 1.49× faster |
| stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 11,150.0 | 7,462.5 | 1.49× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,383.2 | 1,592.6 | 1.50× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 54,266.7 | 36,233.3 | 1.50× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 14,634.3 | 9,770.7 | 1.50× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 5,028.6 | 3,357.1 | 1.50× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 5,076.2 | 3,385.7 | 1.50× faster |
| variable-count repeat | 8 elements, int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| variable-count repeat | 8 elements, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| in-place true divide | 1,024 elements | 900.0 | 600.0 | 1.50× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 10,650.0 | 7,100.0 | 1.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,800.0 | 1.50× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 400.0 | 1.50× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 12,342.5 | 8,205.5 | 1.50× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 10,512.5 | 6,987.5 | 1.50× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 7,927.3 | 5,263.6 | 1.51× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 14,927.3 | 9,909.1 | 1.51× faster |
| Column-major output: equal | 99 × 331, float64, transposed | 8,752.5 | 5,806.8 | 1.51× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,516.7 | 2,995.8 | 1.51× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 10,775.3 | 7,144.2 | 1.51× faster |
| Output reuse: logical xor **Below 2.0×** | 99 × 331, float64, column-major input and output | 19,315.2 | 12,791.7 | 1.51× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 5,033.3 | 3,333.3 | 1.51× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,270.2 | 2,827.7 | 1.51× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 586.3 | 388.0 | 1.51× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 258,900.0 | 171,340.0 | 1.51× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 10,550.0 | 6,975.0 | 1.51× faster |
| sqrt | 1,024 elements | 639.9 | 422.9 | 1.51× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,815.7 | 2,520.7 | 1.51× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 4,981.8 | 3,290.9 | 1.51× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,454.2 | 2,941.7 | 1.51× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,681.8 | 5,072.7 | 1.51× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 524,415.2 | 346,293.5 | 1.51× faster |
| Arguments: bincount minlength | 512 elements | 1,030.0 | 680.0 | 1.51× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 7,781.8 | 5,136.4 | 1.52× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 11,137.5 | 7,350.0 | 1.52× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 4,990.9 | 3,290.9 | 1.52× faster |
| arctan2 | 3 elements | 290.3 | 191.3 | 1.52× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 7,781.8 | 5,127.3 | 1.52× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 259.9 | 171.1 | 1.52× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,454.2 | 2,933.3 | 1.52× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 5,228.6 | 3,442.9 | 1.52× faster |
| Output reuse: logical not **Below 2.0×** | 15 × 9, float64, column-major input and output | 338.5 | 222.7 | 1.52× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 8,027.3 | 5,281.8 | 1.52× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,072.7 | 6,627.3 | 1.52× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 593.7 | 390.6 | 1.52× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 92,066.7 | 60,566.7 | 1.52× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 7,377.8 | 4,852.7 | 1.52× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 74,520.5 | 49,011.5 | 1.52× faster |
| stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 10,762.5 | 7,075.0 | 1.52× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 91,633.3 | 60,233.3 | 1.52× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 5,100.0 | 3,352.4 | 1.52× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,745.5 | 5,090.9 | 1.52× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 258,980.0 | 170,220.0 | 1.52× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,329.3 | 1,530.9 | 1.52× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,470.8 | 2,937.5 | 1.52× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 91,500.0 | 60,100.0 | 1.52× faster |
| stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 8,045.5 | 5,281.8 | 1.52× faster |
| stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 8,045.5 | 5,281.8 | 1.52× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 4,097 × 3 × 9 | 91,533.3 | 60,066.7 | 1.52× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,891.5 | 6,487.5 | 1.52× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,763.6 | 5,090.9 | 1.52× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 259,540.0 | 170,160.0 | 1.53× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,520.8 | 2,962.5 | 1.53× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 4,097 × 3 × 9 | 91,766.7 | 60,133.3 | 1.53× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,100.0 | 6,618.2 | 1.53× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 11,237.5 | 7,362.5 | 1.53× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 14,390.9 | 9,427.3 | 1.53× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 91,833.3 | 60,133.3 | 1.53× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 92,100.0 | 60,300.0 | 1.53× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 7,345.2 | 4,805.7 | 1.53× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 31,400.0 | 20,533.3 | 1.53× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 31,300.0 | 20,466.7 | 1.53× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 442.0 | 289.0 | 1.53× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 8,072.7 | 5,272.7 | 1.53× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 4,558.3 | 2,975.0 | 1.53× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, int64 | 144,396.0 | 94,240.0 | 1.53× faster |
| sort | 64 × 64, bool, strided axis 0 | 31,046.0 | 20,238.7 | 1.53× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 5,233.3 | 3,409.5 | 1.53× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 14,372.7 | 9,363.6 | 1.53× faster |
| deg2rad | 3 elements | 253.5 | 165.0 | 1.54× faster |
| Column-major output: logical not | 99 × 331, float64, transposed | 10,608.9 | 6,908.6 | 1.54× faster |
| Output reuse: square **Below 2.0×** | 8 × 3, float64 | 231.5 | 150.8 | 1.54× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 31,500.0 | 20,500.0 | 1.54× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 4,566.7 | 2,970.8 | 1.54× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 14,409.1 | 9,372.7 | 1.54× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 650.0 | 1.54× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 31,600.0 | 20,533.3 | 1.54× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 31,400.0 | 20,366.7 | 1.54× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 12,357.1 | 8,014.3 | 1.54× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,047.3 | 1,327.7 | 1.54× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 4,097 × 9 | 31,500.0 | 20,400.0 | 1.54× faster |
| isclose | 128 × 128, strided int64, broadcast column | 51,368.5 | 33,266.0 | 1.54× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 31,533.3 | 20,400.0 | 1.55× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 10,263.6 | 6,636.4 | 1.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,198.4 | 1,421.1 | 1.55× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 10,300.0 | 6,654.5 | 1.55× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 38,359.0 | 24,781.5 | 1.55× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 467.5 | 302.0 | 1.55× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,405.8 | 2,198.5 | 1.55× faster |
| where(condition): 1d | 8 elements | 310.0 | 200.0 | 1.55× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 355.7 | 229.5 | 1.55× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 12,357.1 | 7,971.4 | 1.55× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 12,428.6 | 8,014.3 | 1.55× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 470.0 | 303.0 | 1.55× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 439.0 | 283.0 | 1.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,996.5 | 1,286.7 | 1.55× faster |
| Arguments: empty dtype | 8 × 3, int64 | 202.5 | 130.5 | 1.55× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 512 × 3 × 9 | 12,414.3 | 8,000.0 | 1.55× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 512 × 3 × 9 | 8,628.6 | 5,557.1 | 1.55× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 463.5 | 298.5 | 1.55× faster |
| arange: integer step float dtype | 10,000 elements | 3,505.5 | 2,256.0 | 1.55× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 12,500.0 | 8,042.9 | 1.55× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 464.0 | 298.5 | 1.55× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 4,097 × 9 | 31,766.7 | 20,433.3 | 1.55× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 7,446.5 | 4,788.0 | 1.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,800.0 | 1,800.0 | 1.56× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 265,380.0 | 170,600.0 | 1.56× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 5, float64 | 147,388.0 | 94,670.0 | 1.56× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 12,457.1 | 8,000.0 | 1.56× faster |
| degrees | 3 elements | 255.3 | 163.8 | 1.56× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 461.0 | 295.5 | 1.56× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 8,009.1 | 5,127.3 | 1.56× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,600.0 | 1.56× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 3,200.0 | 1.56× faster |
| radians | 3 elements | 252.7 | 161.6 | 1.56× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 12,642.9 | 8,085.7 | 1.56× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 467.0 | 298.5 | 1.56× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 233,549.8 | 149,239.2 | 1.56× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 512 × 3 × 9 | 8,671.4 | 5,528.6 | 1.57× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 99,600.0 | 63,500.0 | 1.57× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,429.0 | 2,821.7 | 1.57× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 12,628.6 | 8,042.9 | 1.57× faster |
| Output reuse: 2D logical or with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 293,894.5 | 187,053.5 | 1.57× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 700.0 | 1.57× faster |
| Arguments: empty dtype | 512 × 3, int64 | 220.0 | 140.0 | 1.57× faster |
| Output reuse: divmod **Below 2.0×** | 512 × 3, float64 | 12,809.8 | 8,141.0 | 1.57× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 485.5 | 308.5 | 1.57× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 257,540.0 | 163,620.0 | 1.57× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 512 × 3 × 9 | 8,571.4 | 5,442.9 | 1.57× faster |
| iterable | 1,024 elements | 117.0 | 74.3 | 1.58× faster |
| iterable | 3 elements | 117.0 | 74.3 | 1.58× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 512 × 3 × 9 | 8,757.1 | 5,557.1 | 1.58× faster |
| Output reuse: logical xor **Below 2.0×** | 128 × 256, float64, column-major input and output | 19,556.0 | 12,385.0 | 1.58× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 10,185.0 | 6,447.5 | 1.58× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 8,072.7 | 5,109.1 | 1.58× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,098.0 | 5,117.0 | 1.58× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 5, float64 | 133,662.0 | 84,446.0 | 1.58× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 1,194,400.0 | 754,466.7 | 1.58× faster |
| stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 39,633.3 | 25,033.3 | 1.58× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 950.0 | 600.0 | 1.58× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 778.9 | 491.8 | 1.58× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 775.4 | 489.5 | 1.58× faster |
| isfinite | 3 elements | 277.3 | 175.0 | 1.58× faster |
| hstack: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,399.0 | 5,932.5 | 1.58× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 197,660.0 | 124,720.0 | 1.58× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 470.0 | 296.5 | 1.59× faster |
| integer operator.power | 3 elements, int64 | 299.9 | 189.2 | 1.59× faster |
| stack: rank 3, bool, contiguous, axis=3 | 4,097 × 3 × 5 | 38,900.0 | 24,533.3 | 1.59× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 4,833.3 | 3,047.6 | 1.59× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,640.0 | 1,664.3 | 1.59× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,302.3 | 1,450.4 | 1.59× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 472.5 | 297.5 | 1.59× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 471.0 | 296.5 | 1.59× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 5,009.5 | 3,147.6 | 1.59× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 512 × 3 × 9 | 9,414.3 | 5,914.3 | 1.59× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 821.0 | 515.3 | 1.59× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,325.2 | 2,083.8 | 1.60× faster |
| zeros | 1,024 elements | 258.4 | 161.9 | 1.60× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,503.1 | 1,568.0 | 1.60× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 464.0 | 290.5 | 1.60× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 195,800.0 | 122,440.0 | 1.60× faster |
| stack: rank 3, bool, reversed, axis=3 | 4,097 × 3 × 5 | 41,366.7 | 25,866.7 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 512 × 3 × 9 | 9,171.4 | 5,728.6 | 1.60× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 41,100.0 | 25,633.3 | 1.60× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 461.0 | 287.5 | 1.60× faster |
| arange: float stop | 10,000 elements | 3,482.8 | 2,168.7 | 1.61× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 240,693.7 | 149,836.5 | 1.61× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 512 × 3 × 9 | 9,342.9 | 5,814.3 | 1.61× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 512 × 3 × 9 | 8,800.0 | 5,471.4 | 1.61× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 1,229,833.3 | 764,433.3 | 1.61× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 4,881.0 | 3,033.3 | 1.61× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 41,266.7 | 25,633.3 | 1.61× faster |
| arange: descending float | 10,000 elements | 3,509.3 | 2,178.2 | 1.61× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,552.0 | 2,203.5 | 1.61× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 463.5 | 287.5 | 1.61× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 466.0 | 289.0 | 1.61× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,477.0 | 2,155.8 | 1.61× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,483.5 | 5,240.5 | 1.62× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 442.0 | 273.0 | 1.62× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 432.0 | 266.7 | 1.62× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,490.9 | 5,854.5 | 1.62× faster |
| nvarray | 1,024 elements | 262.0 | 161.6 | 1.62× faster |
| arange: fractional step | 10,000 elements | 3,515.7 | 2,167.7 | 1.62× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 40,233.3 | 24,800.0 | 1.62× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,912.5 | 3,025.0 | 1.62× faster |
| interp.periodic | 1,024 elements | 27,298.2 | 16,807.7 | 1.62× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,509.1 | 5,854.5 | 1.62× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 5, float64 | 145,788.0 | 89,732.0 | 1.62× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,411.5 | 2,099.5 | 1.62× faster |
| Output reuse: 2D logical and with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 297,139.2 | 182,832.5 | 1.63× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,925.0 | 3,029.2 | 1.63× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,988.5 | 3,679.1 | 1.63× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 471.5 | 289.5 | 1.63× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 471.0 | 289.0 | 1.63× faster |
| Output reuse: sqrt **Below 2.0×** | 8 × 3, float64 | 229.5 | 140.7 | 1.63× faster |
| ceil | 1,024 elements | 441.6 | 270.7 | 1.63× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 494.0 | 302.5 | 1.63× faster |
| Output reuse: vecdot **Below 2.0×** | 8 × 3, float64 | 567.5 | 347.5 | 1.63× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 401.8 | 246.0 | 1.63× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 245.0 | 150.0 | 1.63× faster |
| stack: rank 3, bool, inner step, axis=3 | 4,097 × 3 × 5 | 40,166.7 | 24,566.7 | 1.64× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 7,450.0 | 4,550.0 | 1.64× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 5,014.3 | 3,061.9 | 1.64× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 436.8 | 266.5 | 1.64× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 6, float64 | 160,936.0 | 98,064.0 | 1.64× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,503.1 | 1,525.0 | 1.64× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 547.5 | 333.5 | 1.64× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 9,690.9 | 5,900.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,175.4 | 1,323.8 | 1.64× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 9,763.6 | 5,936.4 | 1.64× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 81,170.5 | 49,285.5 | 1.65× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,727.3 | 4,690.9 | 1.65× faster |
| Output reuse: isnan **Below 2.0×** | 512 × 3, float64 | 412.8 | 250.5 | 1.65× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,718.2 | 4,681.8 | 1.65× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 207.0 | 125.5 | 1.65× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 768.8 | 466.0 | 1.65× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 495.0 | 300.0 | 1.65× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,771.3 | 5,312.2 | 1.65× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 5,450.0 | 3,300.0 | 1.65× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 479.5 | 290.0 | 1.65× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 5,016.7 | 3,033.3 | 1.65× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 4,938.1 | 2,985.7 | 1.65× faster |
| square | 1,024 elements | 459.5 | 277.8 | 1.65× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 5,028.6 | 3,038.1 | 1.66× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,727.3 | 5,272.7 | 1.66× faster |
| arange: integer step | 10,000 elements | 2,183.0 | 1,318.2 | 1.66× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,619.9 | 1,582.0 | 1.66× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 7,537.5 | 4,550.0 | 1.66× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,021.0 | 615.5 | 1.66× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 5,020.8 | 3,025.0 | 1.66× faster |
| Output reuse: positive **Below 2.0×** | 8 × 3, float64 | 241.5 | 145.5 | 1.66× faster |
| Contour: isfinite all | 10,000 elements | 2,025.0 | 1,220.0 | 1.66× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,236.4 | 5,563.6 | 1.66× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 7,575.0 | 4,562.5 | 1.66× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,016.5 | 611.5 | 1.66× faster |
| maximum | 1,024 elements | 509.0 | 305.9 | 1.66× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| sin out **Below 2.0×** | 8 elements | 300.0 | 180.0 | 1.67× faster |
| Arguments: add output broadcast **Below 2.0×** | 512 × 3, float64 | 1,700.0 | 1,020.0 | 1.67× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 735,760.0 | 441,240.0 | 1.67× faster |
| arange: integer step float dtype | 576 elements | 527.5 | 316.3 | 1.67× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 236,100.0 | 141,460.0 | 1.67× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 8,137.5 | 4,875.0 | 1.67× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 9,709.1 | 5,809.1 | 1.67× faster |
| Column-major output: not equal | 99 × 331, float64, transposed | 8,685.1 | 5,195.5 | 1.67× faster |
| greater equal | 1,024 elements | 607.5 | 363.0 | 1.67× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 5,181.0 | 3,095.2 | 1.67× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 1,025.5 | 612.5 | 1.67× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 9,718.2 | 5,800.0 | 1.68× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 4,923.8 | 2,938.1 | 1.68× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 7,437.5 | 4,437.5 | 1.68× faster |
| Output reuse: signbit **Below 2.0×** | 8 × 3, float64 | 234.2 | 139.7 | 1.68× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,230.5 | 732.8 | 1.68× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 7,927.3 | 4,718.2 | 1.68× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 5,893.1 | 3,506.9 | 1.68× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 542.0 | 322.5 | 1.68× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 233.0 | 138.5 | 1.68× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 41,166.7 | 24,466.7 | 1.68× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 785.5 | 466.8 | 1.68× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 9,409.1 | 5,590.9 | 1.68× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 9,700.0 | 5,763.6 | 1.68× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,027.0 | 1,203.9 | 1.68× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 220,354.5 | 130,853.5 | 1.68× faster |
| Output reuse: rint **Below 2.0×** | 8 × 3, float64 | 230.8 | 137.0 | 1.68× faster |
| Output reuse: invert **Below 2.0×** | 512 × 3, int64 | 468.3 | 278.0 | 1.68× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 7,918.2 | 4,700.0 | 1.68× faster |
| Output reuse: isnan **Below 2.0×** | 8 × 3, float64 | 239.3 | 142.0 | 1.68× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 7,500.0 | 4,450.0 | 1.69× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 8,963.6 | 5,318.2 | 1.69× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 9,700.0 | 5,754.5 | 1.69× faster |
| stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 44,433.3 | 26,300.0 | 1.69× faster |
| sqrt out **Below 2.0×** | 512 elements | 490.0 | 290.0 | 1.69× faster |
| stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 44,800.0 | 26,466.7 | 1.69× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 3,194.3 | 1,887.0 | 1.69× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 145,732.0 | 86,066.0 | 1.69× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 495.7 | 292.7 | 1.69× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 20,074.1 | 11,848.2 | 1.69× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 5,020.8 | 2,962.5 | 1.69× faster |
| Output reuse: abs **Below 2.0×** | 8 × 3, float64 | 238.7 | 140.8 | 1.70× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 1,029.0 | 606.5 | 1.70× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 493.2 | 290.5 | 1.70× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 490.8 | 289.0 | 1.70× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 41,430.0 | 24,392.0 | 1.70× faster |
| Output reuse: logical not **Below 2.0×** | 8 × 3, float64 | 241.3 | 142.0 | 1.70× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 850.0 | 500.0 | 1.70× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 8,688.2 | 5,109.3 | 1.70× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 335,066.7 | 196,866.7 | 1.70× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 7,575.0 | 4,450.0 | 1.70× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 493.0 | 289.5 | 1.70× faster |
| Column-major output: absolute | 99 × 331, float64, transposed | 5,919.2 | 3,475.3 | 1.70× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 784.8 | 460.2 | 1.71× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 7,675.0 | 4,500.0 | 1.71× faster |
| rad2deg | 3 elements | 265.3 | 155.5 | 1.71× faster |
| Arguments: divmod partial out **Below 2.0×** | 8 × 3, float64 | 971.7 | 569.5 | 1.71× faster |
| Array protocol: iter | 1,024 int64 elements | 19,635.0 | 11,507.0 | 1.71× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 11,167.6 | 6,541.9 | 1.71× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,277.0 | 1,332.8 | 1.71× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 42,433.3 | 24,833.3 | 1.71× faster |
| Output reuse: negative **Below 2.0×** | 8 × 3, float64 | 239.8 | 140.2 | 1.71× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 851.0 | 497.8 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,085.9 | 1,219.9 | 1.71× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,676.2 | 3,314.3 | 1.71× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,681.0 | 3,314.3 | 1.71× faster |
| Output reuse: isinf **Below 2.0×** | 8 × 3, float64 | 241.8 | 141.0 | 1.71× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,527.5 | 2,055.8 | 1.72× faster |
| empty | 3 elements | 138.1 | 80.5 | 1.72× faster |
| prod | 1,024 elements | 2,360.8 | 1,375.5 | 1.72× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 3,436.7 | 2,000.7 | 1.72× faster |
| square | 3 elements | 274.0 | 159.2 | 1.72× faster |
| Output reuse: isfinite **Below 2.0×** | 8 × 3, float64 | 239.0 | 138.8 | 1.72× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 16,897.0 | 9,805.8 | 1.72× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 605.7 | 351.5 | 1.72× faster |
| less equal | 1,024 elements | 602.7 | 349.7 | 1.72× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 3,904.0 | 2,263.5 | 1.72× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 231,632.8 | 134,001.0 | 1.73× faster |
| Column-major output: less | 99 × 331, float64, transposed | 9,083.7 | 5,252.5 | 1.73× faster |
| Output reuse: invert **Below 2.0×** | 8 × 3, int64 | 252.3 | 145.5 | 1.73× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,805.6 | 2,194.6 | 1.73× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 555.0 | 320.0 | 1.73× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 11,064.5 | 6,378.5 | 1.73× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 850.0 | 490.0 | 1.73× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 515.5 | 297.0 | 1.74× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,900.0 | 1.74× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 752,400.0 | 433,140.0 | 1.74× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,459.8 | 1,990.8 | 1.74× faster |
| arange: float dtype | 10,000 elements | 3,664.7 | 2,108.0 | 1.74× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,945.7 | 1,119.1 | 1.74× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,366.7 | 3,085.7 | 1.74× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,871.9 | 2,225.7 | 1.74× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,366.7 | 3,081.0 | 1.74× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 8, float64 | 196,208.0 | 112,552.0 | 1.74× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,053.0 | 604.0 | 1.74× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 780.5 | 447.7 | 1.74× faster |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 823.0 | 472.0 | 1.74× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 9, float64 | 251,128.0 | 144,006.0 | 1.74× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 3,892.0 | 2,231.5 | 1.74× faster |
| Array method: astype | 3 elements | 260.5 | 149.1 | 1.75× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 514.5 | 294.5 | 1.75× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 225,581.2 | 129,083.8 | 1.75× faster |
| not equal | 1,024 elements | 602.6 | 344.7 | 1.75× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 496.5 | 284.0 | 1.75× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 225,721.5 | 129,077.3 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 700.0 | 400.0 | 1.75× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 700.0 | 400.0 | 1.75× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 8,891.9 | 5,080.7 | 1.75× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 500.0 | 285.5 | 1.75× faster |
| rint | 1,024 elements | 451.5 | 257.7 | 1.75× faster |
| Column-major output: less | 128 × 256, float64, transposed | 9,233.4 | 5,270.9 | 1.75× faster |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,046.5 | 597.0 | 1.75× faster |
| hypot | 3 elements | 283.0 | 161.4 | 1.75× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 7,654.5 | 4,363.6 | 1.75× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 471.0 | 268.5 | 1.75× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 496.5 | 283.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 806.3 | 459.4 | 1.76× faster |
| Column-major output: greater | 99 × 331, float64, transposed | 8,707.7 | 4,960.2 | 1.76× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 497.0 | 283.0 | 1.76× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 523.5 | 298.0 | 1.76× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 473.5 | 269.5 | 1.76× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 499.0 | 284.0 | 1.76× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 526.5 | 299.5 | 1.76× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 144,934.0 | 82,440.0 | 1.76× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 471.5 | 268.0 | 1.76× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 498.0 | 283.0 | 1.76× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 228,159.0 | 129,639.8 | 1.76× faster |
| Output reuse: 2D multiply with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 224,337.2 | 127,434.8 | 1.76× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 496.5 | 282.0 | 1.76× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 496.5 | 282.0 | 1.76× faster |
| Output reuse: sign **Below 2.0×** | 8 × 3, float64 | 244.7 | 139.0 | 1.76× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 526.0 | 298.5 | 1.76× faster |
| greater | 1,024 elements | 604.9 | 343.2 | 1.76× faster |
| Output reuse: floor **Below 2.0×** | 8 × 3, float64 | 249.0 | 141.2 | 1.76× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 497.5 | 282.0 | 1.76× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 500.0 | 283.0 | 1.77× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 9, float64 | 218,660.0 | 123,746.0 | 1.77× faster |
| Output reuse: trunc **Below 2.0×** | 8 × 3, float64 | 249.8 | 141.2 | 1.77× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 509.5 | 288.0 | 1.77× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 9, float64 | 218,602.0 | 123,532.0 | 1.77× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 785.2 | 443.4 | 1.77× faster |
| copysign | 1,024 elements | 772.7 | 436.3 | 1.77× faster |
| Array protocol: reversed | 1,024 int64 elements | 20,530.5 | 11,583.0 | 1.77× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 502.5 | 283.5 | 1.77× faster |
| Arguments: full dtype | 512 × 3, int64 | 940.0 | 530.0 | 1.77× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 408.0 | 230.0 | 1.77× faster |
| Arguments: ones dtype | 512 × 3, int64 | 905.0 | 510.0 | 1.77× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 40,233.3 | 22,666.7 | 1.77× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 4,981.0 | 2,805.5 | 1.78× faster |
| equal | 1,024 elements | 607.1 | 341.9 | 1.78× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, int64 | 148,008.0 | 83,360.0 | 1.78× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 324,500.0 | 182,666.7 | 1.78× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 **Below 2.0×** | 4,097 elements | 3,354.2 | 1,887.5 | 1.78× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 7,772.7 | 4,372.7 | 1.78× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 20,560.5 | 11,561.0 | 1.78× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 228,757.7 | 128,583.5 | 1.78× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 3,366.7 | 1,891.7 | 1.78× faster |
| concatenate | 3 elements | 466.5 | 262.0 | 1.78× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,866.3 | 2,731.2 | 1.78× faster |
| Output reuse: fabs **Below 2.0×** | 8 × 3, float64 | 261.5 | 146.8 | 1.78× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 9,250.0 | 5,187.5 | 1.78× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 25,013.0 | 14,024.0 | 1.78× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,187.5 | 5,150.0 | 1.78× faster |
| minimum | 1,024 elements | 543.2 | 304.5 | 1.78× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 9,300.0 | 5,212.5 | 1.78× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 3,391.7 | 1,900.0 | 1.79× faster |
| isfinite | 1,024 elements | 438.3 | 245.5 | 1.79× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 507.5 | 284.0 | 1.79× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 551.0 | 308.0 | 1.79× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 11,648.5 | 6,504.5 | 1.79× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 **Below 2.0×** | 4,097 elements | 3,575.0 | 1,995.8 | 1.79× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 412.0 | 230.0 | 1.79× faster |
| Column-major output: negative | 99 × 331, float64, transposed | 5,969.4 | 3,332.3 | 1.79× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 577.3 | 322.3 | 1.79× faster |
| zeros | 3 elements | 135.4 | 75.5 | 1.79× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 229,162.7 | 127,844.5 | 1.79× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 7,337.0 | 4,091.5 | 1.79× faster |
| Contour: minimum identical | 2,048 elements | 808.2 | 450.5 | 1.79× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 6, float64 | 153,700.0 | 85,650.0 | 1.79× faster |
| Output reuse: ceil **Below 2.0×** | 8 × 3, float64 | 242.5 | 135.0 | 1.80× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, bool | 388.0 | 216.0 | 1.80× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 406.0 | 226.0 | 1.80× faster |
| nvarray | 3 elements | 134.6 | 74.9 | 1.80× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 585.8 | 326.0 | 1.80× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 592.5 | 329.5 | 1.80× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 513.5 | 285.5 | 1.80× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 42,466.7 | 23,600.0 | 1.80× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| Output reuse: 2D add with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,365.0 | 1,868.7 | 1.80× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,547.3 | 1,414.1 | 1.80× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 669,660.0 | 371,720.0 | 1.80× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 4,979.3 | 2,763.8 | 1.80× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 511.0 | 283.5 | 1.80× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, int64/int64, contiguous | 594.5 | 329.7 | 1.80× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 594.9 | 329.7 | 1.80× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 408.0 | 226.0 | 1.81× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 512 × 3 × 3 | 3,357.1 | 1,857.1 | 1.81× faster |
| less | 1,024 elements | 635.7 | 351.7 | 1.81× faster |
| amin | 1,024 elements | 1,061.7 | 586.6 | 1.81× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 502.8 | 277.5 | 1.81× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 351,600.0 | 194,066.7 | 1.81× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, bool | 366.0 | 202.0 | 1.81× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 9,005.0 | 4,961.7 | 1.81× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 567.2 | 312.5 | 1.82× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 9,350.0 | 5,150.0 | 1.82× faster |
| Output reuse: positive **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 606.5 | 334.0 | 1.82× faster |
| trunc | 1,024 elements | 464.0 | 255.5 | 1.82× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 2,000.0 | 1,100.0 | 1.82× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 455.5 | 250.5 | 1.82× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 404.0 | 222.0 | 1.82× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 532.5 | 292.5 | 1.82× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 522.5 | 287.0 | 1.82× faster |
| Column-major output: floor | 99 × 331, float64, transposed | 6,170.1 | 3,389.0 | 1.82× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 1,640.0 | 900.0 | 1.82× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 234,807.5 | 128,717.2 | 1.82× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 2,749.1 | 1,507.0 | 1.82× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 474.5 | 260.0 | 1.82× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 16,577.0 | 9,078.5 | 1.83× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 511.8 | 280.3 | 1.83× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 2,733.3 | 1,496.5 | 1.83× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 3,470.8 | 1,900.0 | 1.83× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,580.2 | 1,959.8 | 1.83× faster |
| count nonzero | 1,024 elements | 593.8 | 325.0 | 1.83× faster |
| Output reuse: 2D multiply with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,415.5 | 1,869.0 | 1.83× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 3,342.9 | 1,828.6 | 1.83× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 2,583.2 | 1,412.1 | 1.83× faster |
| true divide | 1,024 elements | 517.6 | 282.9 | 1.83× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 512 × 3 × 3 | 3,323.8 | 1,814.3 | 1.83× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 487.0 | 265.5 | 1.83× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 483.5 | 263.5 | 1.83× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 3,479.2 | 1,895.8 | 1.84× faster |
| Output reuse: 2D add with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 236,457.0 | 128,761.5 | 1.84× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 453.2 | 246.7 | 1.84× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 456.5 | 248.5 | 1.84× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 3,470.8 | 1,887.5 | 1.84× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 982.8 | 534.0 | 1.84× faster |
| Column-major output: greater equal | 99 × 331, float64, transposed | 8,656.8 | 4,702.1 | 1.84× faster |
| Output reuse: negative **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 577.2 | 313.5 | 1.84× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 24,803.5 | 13,470.5 | 1.84× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 4,948.5 | 2,687.0 | 1.84× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 530.3 | 287.8 | 1.84× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 525.5 | 285.0 | 1.84× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 525.5 | 285.0 | 1.84× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,575,780.0 | 854,400.0 | 1.84× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,367.6 | 1,280.5 | 1.85× faster |
| arange: bool | 1 elements | 233.5 | 126.2 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,140.2 | 1,157.0 | 1.85× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 236,975.8 | 128,036.5 | 1.85× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,529.2 | 2,445.8 | 1.85× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, int64/int64, contiguous | 593.4 | 320.3 | 1.85× faster |
| Arguments: repeat counts | 8 × 3, float64 | 614.5 | 331.5 | 1.85× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 730.0 | 393.8 | 1.85× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 3,545.8 | 1,912.5 | 1.85× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 8, float64 | 178,634.0 | 96,304.0 | 1.85× faster |
| floor | 1,024 elements | 451.6 | 243.4 | 1.86× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 4,633.3 | 2,495.8 | 1.86× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 **Below 2.0×** | 576 × 3 | 2,740.4 | 1,475.4 | 1.86× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, int64/int64, contiguous | 564.5 | 303.9 | 1.86× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 542.5 | 291.5 | 1.86× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 3,414.3 | 1,833.3 | 1.86× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 68,393.5 | 36,715.0 | 1.86× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed bool input and stepped output | 601.7 | 323.0 | 1.86× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 2,636.5 | 1,415.0 | 1.86× faster |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,281.6 | 1,224.2 | 1.86× faster |
| arcsinh | 3 elements | 305.7 | 164.0 | 1.86× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 512 × 3 × 3 | 3,481.0 | 1,866.7 | 1.86× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,483.3 | 2,404.2 | 1.86× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 8,154.5 | 4,372.7 | 1.86× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 414.0 | 222.0 | 1.86× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 4,612.5 | 2,470.8 | 1.87× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 4,625.0 | 2,475.0 | 1.87× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 676.7 | 362.0 | 1.87× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 512 × 3 × 3 | 3,428.6 | 1,833.3 | 1.87× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,475,220.0 | 1,323,360.0 | 1.87× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 565.0 | 302.0 | 1.87× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 104,478.5 | 55,819.7 | 1.87× faster |
| stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 9,850.0 | 5,262.5 | 1.87× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,497.0 | 1,868.3 | 1.87× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 8,928.5 | 4,769.8 | 1.87× faster |
| arctan | 3 elements | 280.5 | 149.7 | 1.87× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 488.0 | 260.5 | 1.87× faster |
| divide | 1,024 elements | 529.5 | 282.5 | 1.87× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 578.3 | 308.5 | 1.87× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 9,013.7 | 4,808.4 | 1.87× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,963.5 | 2,113.9 | 1.87× faster |
| log10 | 3 elements | 286.0 | 152.5 | 1.88× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 545.8 | 291.0 | 1.88× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 23,303.0 | 12,421.5 | 1.88× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,253.1 | 1,199.2 | 1.88× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 242,693.7 | 129,134.0 | 1.88× faster |
| frombuffer.writable | 1,024 elements | 203.0 | 108.0 | 1.88× faster |
| Array method: flatten | 1,024 elements | 352.1 | 187.2 | 1.88× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,756.1 | 1,464.9 | 1.88× faster |
| sinh | 3 elements | 282.2 | 150.0 | 1.88× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 3, float64/float64 | 104,506.5 | 55,530.2 | 1.88× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,900.0 | 6,850.0 | 1.88× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 3,328.6 | 1,766.7 | 1.88× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 2,600.0 | 1.88× faster |
| Arguments: tobytes order | 512 × 3, float64 | 980.0 | 520.0 | 1.88× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 332,718.7 | 176,520.2 | 1.88× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 104,526.5 | 55,437.8 | 1.89× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 548.2 | 290.8 | 1.89× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 6, float64 | 162,296.0 | 85,998.0 | 1.89× faster |
| Output reuse: less **Below 2.0×** | 512 × 3, float64 | 765.5 | 405.5 | 1.89× faster |
| Column-major output: less equal | 99 × 331, float64, transposed | 9,106.7 | 4,822.5 | 1.89× faster |
| stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 9,962.5 | 5,275.0 | 1.89× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 10,300.0 | 5,450.0 | 1.89× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 3,447.6 | 1,823.8 | 1.89× faster |
| Output reuse: greater **Below 2.0×** | 512 × 3, float64 | 768.0 | 406.3 | 1.89× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 595.5 | 315.0 | 1.89× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,711.8 | 1,434.0 | 1.89× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,118.2 | 3,763.6 | 1.89× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 4,595.8 | 2,429.2 | 1.89× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 491.0 | 259.5 | 1.89× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 80,452.5 | 42,518.0 | 1.89× faster |
| Contour: isfinite all | 4,096 elements | 1,170.8 | 618.7 | 1.89× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 492.0 | 260.0 | 1.89× faster |
| ravel multi index | 1,024 elements | 3,750.0 | 1,981.5 | 1.89× faster |
| isscalar | 1,024 elements | 449.5 | 237.5 | 1.89× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 2,063.7 | 1,090.2 | 1.89× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 7,163.6 | 3,781.8 | 1.89× faster |
| log1p | 3 elements | 284.7 | 150.2 | 1.90× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 2,658.0 | 1,402.5 | 1.90× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 455.0 | 240.0 | 1.90× faster |
| squared length | 128 values, stepped bool | 255.5 | 134.7 | 1.90× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 494.5 | 260.5 | 1.90× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 29,068.3 | 15,310.8 | 1.90× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 496.5 | 261.5 | 1.90× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 497.5 | 262.0 | 1.90× faster |
| take | 1,024 elements | 2,487.3 | 1,309.5 | 1.90× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,458.6 | 1,293.8 | 1.90× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, int64 | 142,754.0 | 75,022.0 | 1.90× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 7,254.5 | 3,809.1 | 1.90× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 **Below 2.0×** | 4,097 elements | 4,658.3 | 2,445.8 | 1.90× faster |
| amax | 1,024 elements | 1,064.9 | 559.0 | 1.90× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 106,888.2 | 56,096.0 | 1.91× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,343.8 | 1,229.7 | 1.91× faster |
| Output reuse: not equal **Below 2.0×** | 512 × 3, float64 | 770.7 | 404.3 | 1.91× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,350.8 | 1,232.8 | 1.91× faster |
| Column-major output: add | 128 × 256, int64, transposed | 9,624.0 | 5,045.9 | 1.91× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 2,385.0 | 1,250.0 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 975.8 | 511.3 | 1.91× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 3,590.5 | 1,881.0 | 1.91× faster |
| size | 1,024 elements | 194.3 | 101.8 | 1.91× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 512 × 3 × 3 | 3,400.0 | 1,781.0 | 1.91× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 594.0 | 311.0 | 1.91× faster |
| Output reuse: greater equal **Below 2.0×** | 512 × 3, float64 | 769.3 | 402.8 | 1.91× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 4,687.5 | 2,454.2 | 1.91× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 2,565.2 | 1,343.0 | 1.91× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 502.5 | 263.0 | 1.91× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,349.2 | 1,228.9 | 1.91× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 4,620.8 | 2,416.7 | 1.91× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 247,256.0 | 129,307.8 | 1.91× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 8, float64 | 182,490.0 | 95,428.0 | 1.91× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 **Below 2.0×** | 4,097 elements | 4,608.3 | 2,408.3 | 1.91× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 482.5 | 252.0 | 1.91× faster |
| isclose | 128 × 128, strided float64, broadcast column | 52,920.5 | 27,629.0 | 1.92× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 2,571.1 | 1,341.8 | 1.92× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 640.0 | 334.0 | 1.92× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 3,395.2 | 1,771.4 | 1.92× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,150.0 | 600.0 | 1.92× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 535.8 | 279.5 | 1.92× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 484.0 | 252.5 | 1.92× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,297.7 | 1,198.4 | 1.92× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 2,573.8 | 1,341.8 | 1.92× faster |
| arange: bool | 2 elements | 242.2 | 126.3 | 1.92× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,487.7 | 775.3 | 1.92× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,473.0 | 1,288.7 | 1.92× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 512 × 3 × 3 | 3,628.6 | 1,890.5 | 1.92× faster |
| Output reuse: logical or **Below 2.0×** | 99 × 331, float64, column-major input and output | 25,570.5 | 13,317.8 | 1.92× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,289.7 | 1,191.5 | 1.92× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,346.1 | 1,220.7 | 1.92× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, int64 | 144,336.0 | 75,098.0 | 1.92× faster |
| Output reuse: equal **Below 2.0×** | 512 × 3, float64 | 778.8 | 405.0 | 1.92× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 486.5 | 253.0 | 1.92× faster |
| Output reuse: logical not **Below 2.0×** | 512 × 3, float64 | 817.7 | 425.3 | 1.92× faster |
| isscalar | 3 elements | 458.0 | 237.7 | 1.93× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 515.5 | 267.5 | 1.93× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 540.8 | 280.5 | 1.93× faster |
| Output reuse: less equal **Below 2.0×** | 512 × 3, float64 | 775.5 | 402.3 | 1.93× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 512 × 3 × 3 | 3,442.9 | 1,785.7 | 1.93× faster |
| expm1 | 3 elements | 280.2 | 145.3 | 1.93× faster |
| isinf | 1,024 elements | 446.2 | 231.3 | 1.93× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 44,966.7 | 23,300.0 | 1.93× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 2,711.3 | 1,404.7 | 1.93× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,994.5 | 1,032.8 | 1.93× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 2,569.5 | 1,330.5 | 1.93× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 515.0 | 266.5 | 1.93× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,389.1 | 1,235.9 | 1.93× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 5,066.7 | 2,620.8 | 1.93× faster |
| empty | 1,024 elements | 161.3 | 83.3 | 1.94× faster |
| arcsin | 3 elements | 296.3 | 153.0 | 1.94× faster |
| 2D logical or with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 558.2 | 288.3 | 1.94× faster |
| Output reuse: logical or **Below 2.0×** | 128 × 256, float64, column-major input and output | 25,522.9 | 13,180.2 | 1.94× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 868,000.0 | 448,160.0 | 1.94× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 4,754.2 | 2,454.2 | 1.94× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 18,283.3 | 9,433.3 | 1.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,375.4 | 1,741.0 | 1.94× faster |
| size | 3 elements | 190.0 | 98.0 | 1.94× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 364.5 | 188.0 | 1.94× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,386.7 | 1,230.9 | 1.94× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,514.5 | 1,295.7 | 1.94× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 290,585.5 | 149,668.0 | 1.94× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 491.5 | 253.0 | 1.94× faster |
| Array method: copy | 1,024 elements | 340.3 | 175.2 | 1.94× faster |
| Output reuse: positive **Below 2.0×** | 512 × 3, float64 | 773.3 | 398.0 | 1.94× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 493.5 | 254.0 | 1.94× faster |
| Output reuse: fmax **Below 2.0×** | 512 × 3, float64 | 810.5 | 417.0 | 1.94× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 3,452.4 | 1,776.2 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 927.3 | 477.0 | 1.94× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,514.5 | 1,293.0 | 1.94× faster |
| allclose | 128 × 128, strided float64, broadcast column | 53,693.0 | 27,594.3 | 1.95× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 491.5 | 252.5 | 1.95× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 16,020.0 | 8,230.0 | 1.95× faster |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,391.0 | 1,228.1 | 1.95× faster |
| Contour: column slice add | 40 × 2, float64 | 624.0 | 320.5 | 1.95× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 1,909.5 | 980.7 | 1.95× faster |
| log2 | 3 elements | 275.5 | 141.5 | 1.95× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,389.8 | 1,227.3 | 1.95× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 512 × 3 × 3 | 3,571.4 | 1,833.3 | 1.95× faster |
| sort | 16 × 64, bool, strided axis 0 | 15,178.3 | 7,791.5 | 1.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,660.2 | 1,877.7 | 1.95× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,394.1 | 1,228.1 | 1.95× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 476.0 | 244.0 | 1.95× faster |
| 2D true divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 544.9 | 279.3 | 1.95× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,500.0 | 6,400.0 | 1.95× faster |
| log | 3 elements | 275.5 | 141.0 | 1.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,559.4 | 1,821.1 | 1.95× faster |
| frombuffer | 1,024 elements | 204.8 | 104.8 | 1.95× faster |
| 2D add with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 556.6 | 284.8 | 1.95× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 47,700.0 | 24,400.0 | 1.95× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 7, float64 | 179,106.0 | 91,556.0 | 1.96× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,345.5 | 3,754.5 | 1.96× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 497.0 | 254.0 | 1.96× faster |
| Arguments: unravel index order | 8 coordinates, F order | 718.5 | 367.0 | 1.96× faster |
| 2D divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 546.9 | 279.3 | 1.96× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 3,609.5 | 1,842.9 | 1.96× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 583.8 | 298.0 | 1.96× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,345.5 | 3,745.5 | 1.96× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 47,800.0 | 24,366.7 | 1.96× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 498.5 | 254.0 | 1.96× faster |
| divide: rank 2, column divisor, in-place | 2,048 × 3, float64 | 6,120.0 | 3,118.0 | 1.96× faster |
| Output reuse: concatenate **Below 2.0×** | 8 × 3, float64 | 586.2 | 298.5 | 1.96× faster |
| Arguments: astype dtype | 8 × 3, float64 | 275.0 | 140.0 | 1.96× faster |
| exp | 3 elements | 274.5 | 139.5 | 1.97× faster |
| 2D subtract with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 578.1 | 293.7 | 1.97× faster |
| 2D add with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 554.7 | 281.6 | 1.97× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 523.3 | 265.5 | 1.97× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 497.0 | 252.0 | 1.97× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,598.5 | 1,824.5 | 1.97× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 82,566.7 | 41,833.3 | 1.97× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 565.0 | 286.2 | 1.97× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 83,966.7 | 42,500.0 | 1.98× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 7,527.3 | 3,809.1 | 1.98× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 2,024.0 | 1,024.0 | 1.98× faster |
| Arguments: fmax zero out **Below 2.0×** | 512 × 3, float64 | 870.0 | 440.0 | 1.98× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,303.9 | 1,164.5 | 1.98× faster |
| 2D multiply with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 555.9 | 280.9 | 1.98× faster |
| 2D multiply with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 553.9 | 279.7 | 1.98× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 560.2 | 282.8 | 1.98× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,780.0 | 7,965.0 | 1.98× faster |
| Arguments: bincount minlength | 8 elements | 348.7 | 176.0 | 1.98× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 16,675.0 | 8,415.0 | 1.98× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,140.0 | 575.0 | 1.98× faster |
| 2D logical and with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 598.0 | 301.6 | 1.98× faster |
| 2D logical or with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 564.1 | 284.4 | 1.98× faster |
| squared length | 128 values, packed bool | 210.8 | 106.3 | 1.98× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 44,966.7 | 22,666.7 | 1.98× faster |
| 2D subtract with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 582.8 | 293.7 | 1.98× faster |
| nonzero | 3 elements | 421.0 | 212.0 | 1.99× faster |
| copysign | 3 elements | 316.3 | 159.2 | 1.99× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 576 × 3 | 2,893.0 | 1,456.1 | 1.99× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,336.4 | 7,200.0 | 1.99× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,390.0 | 1,200.0 | 1.99× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 2,057.0 | 1,032.8 | 1.99× faster |
| integer divmod | 3 elements, int64 | 596.1 | 299.2 | 1.99× faster |
| minimum | 512 × 1, float64 | 467.7 | 234.7 | 1.99× faster |
| 2D logical or with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 561.3 | 281.6 | 1.99× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,336.4 | 7,190.9 | 1.99× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 565.0 | 283.2 | 1.99× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 40,665.5 | 20,353.5 | 2.00× faster |
| Column-major output: add | 99 × 331, int64, transposed | 8,635.4 | 4,320.7 | 2.00× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 565.2 | 282.8 | 2.00× faster |
| in-place mod | 3 elements | 600.0 | 300.0 | 2.00× faster |
| sqrt out **Below 2.0×** | 8 elements | 260.0 | 130.0 | 2.00× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| in-place multiply | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place floor divide | 3 elements | 600.0 | 300.0 | 2.00× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 280.0 | 140.0 | 2.00× faster |
| Array method: flatten | 3 elements | 180.4 | 90.1 | 2.00× faster |
| Output reuse: sign | 512 × 3, float64 | 982.2 | 490.2 | 2.00× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 726.5 | 362.5 | 2.00× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 19,333.3 | 9,633.3 | 2.01× faster |
| Column-major output: subtract | 99 × 331, float64, transposed | 9,422.7 | 4,694.9 | 2.01× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,534.0 | 1,262.5 | 2.01× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,891.2 | 1,440.4 | 2.01× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,588.2 | 1,289.2 | 2.01× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 132,244.5 | 65,804.5 | 2.01× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 699.0 | 347.2 | 2.01× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 24,798.9 | 12,317.6 | 2.01× faster |
| arange: integer step | 576 elements | 471.3 | 234.0 | 2.01× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 6,063,240.0 | 3,009,680.0 | 2.01× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 132,868.3 | 65,950.0 | 2.01× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 565.2 | 280.5 | 2.02× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 563.7 | 279.7 | 2.02× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,486.7 | 1,233.6 | 2.02× faster |
| clip | 64 × 64, int64, broadcast array bounds | 8,504.3 | 4,217.7 | 2.02× faster |
| full | 1,024 elements | 733.2 | 363.5 | 2.02× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 589.5 | 292.2 | 2.02× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 133,814.2 | 66,321.5 | 2.02× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 548.8 | 271.9 | 2.02× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 9,007.8 | 4,462.1 | 2.02× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,979.1 | 4,447.5 | 2.02× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 14,289.5 | 7,075.0 | 2.02× faster |
| Array method: copy | 3 elements | 184.0 | 91.1 | 2.02× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,723.0 | 1,842.2 | 2.02× faster |
| Column-major output: bitwise xor | 99 × 331, int64, transposed | 8,612.8 | 4,257.9 | 2.02× faster |
| fabs | 3 elements | 275.2 | 136.0 | 2.02× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,456.7 | 1,213.2 | 2.02× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 550.0 | 271.5 | 2.03× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 557.4 | 275.0 | 2.03× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 578.9 | 285.5 | 2.03× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,769.9 | 1,859.0 | 2.03× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 562.9 | 277.3 | 2.03× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 561.7 | 276.6 | 2.03× faster |
| frombuffer.writable | 3 elements | 207.2 | 102.0 | 2.03× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 387.0 | 190.2 | 2.03× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 7, float64 | 220,670.0 | 108,420.0 | 2.04× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 563.3 | 276.6 | 2.04× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,055.2 | 1,008.5 | 2.04× faster |
| divide: rank 2, column divisor, allocate | 100,000 × 3, float64 | 293,792.0 | 144,116.0 | 2.04× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 728.0 | 357.0 | 2.04× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 105,710.0 | 51,783.0 | 2.04× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 3,000.0 | 1,466.7 | 2.05× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,901.0 | 1,907.0 | 2.05× faster |
| Column-major output: bitwise and | 99 × 331, int64, transposed | 8,660.8 | 4,232.2 | 2.05× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,503.5 | 1,222.3 | 2.05× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 562.5 | 274.6 | 2.05× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 79,100.0 | 38,600.0 | 2.05× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 515.5 | 251.5 | 2.05× faster |
| fmin | 3 elements | 308.0 | 150.2 | 2.05× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 78,533.3 | 38,300.0 | 2.05× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 3,001.8 | 1,463.2 | 2.05× faster |
| count nonzero | 128 values, packed bool | 208.2 | 101.5 | 2.05× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 135,161.0 | 65,864.0 | 2.05× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 13,603.0 | 6,627.5 | 2.05× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 95,966.7 | 46,700.0 | 2.05× faster |
| logical or | 1,024 elements | 1,028.1 | 500.3 | 2.06× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 3,040.4 | 1,478.9 | 2.06× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 3,036.8 | 1,477.2 | 2.06× faster |
| Contour: fill rows | 40 × 2, float64 | 454.5 | 221.0 | 2.06× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 39,433.3 | 19,166.7 | 2.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,050.4 | 510.2 | 2.06× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 104,597.5 | 50,777.3 | 2.06× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 662,668.5 | 321,574.8 | 2.06× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 591.0 | 286.7 | 2.06× faster |
| Column-major output: add | 99 × 331, float64, transposed | 9,393.8 | 4,554.7 | 2.06× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 330.0 | 160.0 | 2.06× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 39,533.3 | 19,166.7 | 2.06× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 4,532.5 | 2,196.5 | 2.06× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 78,500.0 | 38,033.3 | 2.06× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 39,433.3 | 19,100.0 | 2.06× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 39,533.3 | 19,133.3 | 2.07× faster |
| Arguments: index memoryview | 8 × 3, float64 | 946.0 | 457.7 | 2.07× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,750.0 | 5,200.0 | 2.07× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,079.7 | 1,005.7 | 2.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 667.0 | 322.5 | 2.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 1,938.7 | 936.7 | 2.07× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 29,834.0 | 14,390.0 | 2.07× faster |
| arange: float stop | 576 elements | 529.7 | 255.5 | 2.07× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 191,766.7 | 92,433.3 | 2.07× faster |
| fmax | 3 elements | 309.5 | 149.0 | 2.08× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 79,033.3 | 38,033.3 | 2.08× faster |
| Arguments: empty like shape | 8 × 3, float64 | 287.0 | 138.0 | 2.08× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 105,766.5 | 50,814.0 | 2.08× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 521.5 | 250.5 | 2.08× faster |
| Column-major output: divide | 99 × 331, float64, transposed | 9,158.1 | 4,393.0 | 2.08× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 488.0 | 234.0 | 2.09× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 3,133.3 | 1,501.8 | 2.09× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 31,079.5 | 14,895.5 | 2.09× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 514.5 | 246.5 | 2.09× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 593.0 | 284.0 | 2.09× faster |
| random.randint | 1,024 elements | 8,669.5 | 4,149.2 | 2.09× faster |
| argsort | 16 × 64, bool, strided axis 0 | 16,397.0 | 7,846.5 | 2.09× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 488.5 | 233.5 | 2.09× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 9,017.0 | 4,309.6 | 2.09× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 3,159.6 | 1,508.8 | 2.09× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 521.5 | 249.0 | 2.09× faster |
| Output reuse: assign float to bool | 576 elements | 377.0 | 180.0 | 2.09× faster |
| logical xor | 1,024 elements | 1,032.9 | 493.2 | 2.09× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 519.5 | 248.0 | 2.09× faster |
| Output reuse: assign bool to bool | 576 elements | 374.5 | 178.8 | 2.10× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 518.0 | 247.0 | 2.10× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 490.0 | 233.5 | 2.10× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 3,214,640.0 | 1,531,760.0 | 2.10× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 518.5 | 247.0 | 2.10× faster |
| integer subtract | 1,024 elements, int64 | 490.2 | 233.5 | 2.10× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 524.0 | 249.5 | 2.10× faster |
| integer add | 1,024 elements, int64 | 492.5 | 234.5 | 2.10× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 518.0 | 246.5 | 2.10× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 518.0 | 246.5 | 2.10× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,540.2 | 1,208.6 | 2.10× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,476.2 | 1,177.8 | 2.10× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 490.0 | 233.0 | 2.10× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 519.5 | 247.0 | 2.10× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 18,266.7 | 8,683.3 | 2.10× faster |
| frombuffer | 3 elements | 206.2 | 98.0 | 2.10× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 521.0 | 247.5 | 2.11× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,484.5 | 1,180.0 | 2.11× faster |
| subtract | 1,024 elements | 521.4 | 247.5 | 2.11× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 565.6 | 268.4 | 2.11× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 520.0 | 246.5 | 2.11× faster |
| Output reuse: divide: rank 2, column divisor, left | 2,048 × 3, float64 | 6,228.0 | 2,952.0 | 2.11× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 519.0 | 246.0 | 2.11× faster |
| Column-major output: multiply | 99 × 331, float64, transposed | 9,183.3 | 4,351.5 | 2.11× faster |
| Output reuse: divide: rank 2, column divisor, separate | 2,048 × 3, float64 | 6,460.0 | 3,058.0 | 2.11× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,198.5 | 2,934.0 | 2.11× faster |
| ndim | 3 elements | 162.8 | 77.0 | 2.11× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 520.0 | 246.0 | 2.11× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 3, float64 | 112,644.0 | 53,276.0 | 2.11× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 521.5 | 246.5 | 2.12× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 87,966.7 | 41,566.7 | 2.12× faster |
| Column-major output: bitwise or | 99 × 331, int64, transposed | 8,612.8 | 4,067.9 | 2.12× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,946.5 | 918.5 | 2.12× faster |
| around.decimals | 1,024 elements | 2,304.3 | 1,087.0 | 2.12× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 1,945.7 | 917.2 | 2.12× faster |
| multiply | 1,024 elements | 528.9 | 249.2 | 2.12× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 18,333.3 | 8,633.3 | 2.12× faster |
| divide: rank 3, column divisor, allocate | 1,000 × 100 × 3, float64 | 316,168.0 | 148,846.0 | 2.12× faster |
| Output reuse: add | 32,768 elements, packed float64 | 8,523.8 | 4,011.9 | 2.12× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 850.0 | 400.0 | 2.12× faster |
| Output reuse: copysign | 512 × 3, float64 | 953.5 | 448.5 | 2.13× faster |
| Arguments: bincount weights | 8 elements | 362.5 | 170.5 | 2.13× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,133.3 | 1,941.7 | 2.13× faster |
| Output reuse: round | 512 × 3, float64 | 840.8 | 394.8 | 2.13× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 1,504.6 | 706.2 | 2.13× faster |
| bitwise xor | 1,024 elements | 502.5 | 235.5 | 2.13× faster |
| Arguments: empty like shape | 512 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 526.0 | 246.5 | 2.13× faster |
| sin | 3 elements | 257.5 | 120.7 | 2.13× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 103,415.5 | 48,434.2 | 2.14× faster |
| Column-major output: logical or | 99 × 331, float64, transposed | 25,933.4 | 12,143.9 | 2.14× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 769.1 | 360.2 | 2.14× faster |
| ndim | 1,024 elements | 164.5 | 77.0 | 2.14× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 13,731.0 | 6,426.5 | 2.14× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 7, float64 | 190,478.0 | 89,124.0 | 2.14× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 766.4 | 358.6 | 2.14× faster |
| integer mod | 3 elements, int64 | 265.5 | 124.2 | 2.14× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,945.0 | 909.7 | 2.14× faster |
| Output reuse: assign int to bool | 576 elements | 381.7 | 178.5 | 2.14× faster |
| integer remainder | 3 elements, int64 | 265.7 | 124.2 | 2.14× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,924.0 | 899.3 | 2.14× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 200,033.3 | 93,466.7 | 2.14× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,615.8 | 48,400.3 | 2.14× faster |
| rint | 3 elements | 269.8 | 126.0 | 2.14× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,780.4 | 4,100.8 | 2.14× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 14,415.5 | 6,732.0 | 2.14× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 1,513.8 | 706.2 | 2.14× faster |
| round.decimals | 1,024 elements | 2,319.8 | 1,081.2 | 2.15× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 531.0 | 247.5 | 2.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,108.8 | 516.5 | 2.15× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,917.8 | 893.3 | 2.15× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 580.0 | 270.0 | 2.15× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 104,541.0 | 48,611.5 | 2.15× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 9,197.4 | 4,274.2 | 2.15× faster |
| Arguments: sort axis | 8 × 3, float64 | 806.0 | 374.5 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,535.5 | 1,177.7 | 2.15× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 534.0 | 248.0 | 2.15× faster |
| variable-count repeat | 512 elements, int64, contiguous | 11,200.0 | 5,200.0 | 2.15× faster |
| logical and | 1,024 elements | 1,027.4 | 476.2 | 2.16× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,170.8 | 1,933.3 | 2.16× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 575.0 | 266.5 | 2.16× faster |
| concatenate | 1,024 elements | 1,018.5 | 472.0 | 2.16× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 6,808.5 | 3,154.5 | 2.16× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 509.5 | 235.9 | 2.16× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,204.2 | 1,945.8 | 2.16× faster |
| Output reuse: hypot | 8 × 3, float64 | 456.5 | 211.3 | 2.16× faster |
| divide: rank 2, column divisor, in-place | 100,000 × 3, float64 | 285,006.0 | 131,792.0 | 2.16× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,093.5 | 968.0 | 2.16× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,200.0 | 1,941.7 | 2.16× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 869.2 | 401.8 | 2.16× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,183.3 | 1,933.3 | 2.16× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 6,834.5 | 3,157.0 | 2.16× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,086.7 | 963.7 | 2.17× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 4,730.0 | 2,184.5 | 2.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 765.6 | 353.5 | 2.17× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 4, float64 | 131,424.0 | 60,620.0 | 2.17× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 13,225.0 | 6,100.0 | 2.17× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,570.0 | 1,185.3 | 2.17× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 2, float64 | 102,198.0 | 47,110.0 | 2.17× faster |
| remainder | 3 elements | 301.6 | 139.0 | 2.17× faster |
| logical and: rank 2, same shape, allocate | 2,048 × 3, bool | 422.0 | 194.0 | 2.18× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 770.7 | 354.3 | 2.18× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 304.0 | 139.8 | 2.18× faster |
| Arguments: fromiter count | 8 Python integers | 511.2 | 235.0 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 991.4 | 455.5 | 2.18× faster |
| signbit | 3 elements | 277.0 | 127.3 | 2.18× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 4,502.5 | 2,067.5 | 2.18× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,220.8 | 1,937.5 | 2.18× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 772.3 | 354.3 | 2.18× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,090.0 | 500.0 | 2.18× faster |
| divide: rank 2, column divisor, allocate | 2,048 × 3, float64 | 6,642.0 | 3,046.0 | 2.18× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 92,766.7 | 42,533.3 | 2.18× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 5,785.0 | 2,650.0 | 2.18× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 13,118.2 | 6,009.1 | 2.18× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 13,127.3 | 6,009.1 | 2.18× faster |
| integer operator.positive | 3 elements, int64 | 260.6 | 119.3 | 2.18× faster |
| squeeze | 1 × 16 × 64 | 271.0 | 124.0 | 2.19× faster |
| isnan | 1,024 elements | 445.5 | 203.8 | 2.19× faster |
| mod | 3 elements | 304.1 | 138.9 | 2.19× faster |
| Output reuse: maximum: paired column views, reversed, left | 512 rows, parent width 2, float64 | 1,300.0 | 594.0 | 2.19× faster |
| 2D vector unary plus | pre-existing rows | 258.3 | 118.0 | 2.19× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, bool | 486.0 | 222.0 | 2.19× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,911.3 | 873.0 | 2.19× faster |
| Output reuse: logical xor: rank 2, same shape, separate | 2,048 × 3, bool | 500.0 | 228.0 | 2.19× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 22,883.3 | 10,433.3 | 2.19× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,913.7 | 872.5 | 2.19× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 141,565.7 | 64,535.7 | 2.19× faster |
| Output reuse: left shift | 512 × 3, int64 | 709.8 | 323.5 | 2.19× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 778.5 | 354.7 | 2.19× faster |
| bitwise and | 1,024 elements | 638.7 | 291.0 | 2.19× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 9,934.0 | 4,525.5 | 2.20× faster |
| Output reuse: divide: rank 2, column divisor, separate | 100,000 × 3, float64 | 298,140.0 | 135,792.0 | 2.20× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,200.0 | 5,100.0 | 2.20× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,266.7 | 1,941.7 | 2.20× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 140,513.0 | 63,911.3 | 2.20× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 293,500.0 | 133,460.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 263.2 | 119.5 | 2.20× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 4,339.0 | 1,969.5 | 2.20× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,039.0 | 925.2 | 2.20× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 578.5 | 262.5 | 2.20× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 16,608.5 | 7,534.5 | 2.20× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 23,000.0 | 10,433.3 | 2.20× faster |
| arccos | 3 elements | 254.2 | 115.2 | 2.21× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 104,423.8 | 47,324.5 | 2.21× faster |
| Output reuse: minimum: paired column views, reversed, left | 512 rows, parent width 2, float64 | 1,376.0 | 623.5 | 2.21× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,919.5 | 869.8 | 2.21× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 106,437.8 | 48,226.0 | 2.21× faster |
| Output reuse: divide: rank 2, column divisor, left | 100,000 × 3, float64 | 283,750.0 | 128,526.0 | 2.21× faster |
| arange: descending float | 576 elements | 562.0 | 254.5 | 2.21× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,237.9 | 1,466.0 | 2.21× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,354.2 | 1,970.8 | 2.21× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 179,800.0 | 81,366.7 | 2.21× faster |
| arange: fractional step | 576 elements | 561.0 | 253.8 | 2.21× faster |
| Output reuse: logical xor: rank 2, same shape, left | 2,048 × 3, bool | 500.0 | 226.0 | 2.21× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,942.0 | 877.7 | 2.21× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 475.2 | 214.8 | 2.21× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 13,225.0 | 5,975.0 | 2.21× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 384,347.5 | 173,628.2 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| where(condition): 1d | 512 elements | 1,240.0 | 560.0 | 2.21× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 552.3 | 249.2 | 2.22× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 24,233.3 | 10,933.3 | 2.22× faster |
| cos | 3 elements | 264.0 | 119.0 | 2.22× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 1,587.7 | 715.4 | 2.22× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 553.1 | 249.2 | 2.22× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,692.2 | 1,212.5 | 2.22× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 558.6 | 251.6 | 2.22× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 104,478.7 | 47,042.3 | 2.22× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 181,033.3 | 81,500.0 | 2.22× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 6,669,220.0 | 3,002,120.0 | 2.22× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 559.0 | 251.6 | 2.22× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 1,590.8 | 715.4 | 2.22× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 102,300.0 | 46,000.0 | 2.22× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,296.1 | 1,482.0 | 2.22× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 13,354.5 | 6,000.0 | 2.23× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 13,363.6 | 6,000.0 | 2.23× faster |
| 3D vector unary plus | pre-existing rows | 265.4 | 119.1 | 2.23× faster |
| logical or: rank 2, same shape, allocate | 2,048 × 3, bool | 428.0 | 192.0 | 2.23× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,150.0 | 5,000.0 | 2.23× faster |
| isnan | 3 elements | 281.0 | 126.0 | 2.23× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 584.0 | 261.7 | 2.23× faster |
| Output reuse: logical xor: rank 2, same shape, right | 2,048 × 3, bool | 500.0 | 224.0 | 2.23× faster |
| full like | 1,024 elements | 927.0 | 415.3 | 2.23× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 24,483.3 | 10,966.7 | 2.23× faster |
| integer floor divide | 3 elements, int64 | 279.9 | 125.4 | 2.23× faster |
| trunc | 3 elements | 275.7 | 123.5 | 2.23× faster |
| empty like | 3 elements | 232.3 | 104.0 | 2.23× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,298.2 | 581.2 | 2.23× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,189.3 | 2,322.5 | 2.23× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 558.6 | 250.0 | 2.23× faster |
| integer negative | 1,024 elements, int64 | 440.8 | 197.1 | 2.24× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 104,339.7 | 46,648.0 | 2.24× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 767.2 | 343.0 | 2.24× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,621.9 | 1,171.5 | 2.24× faster |
| integer operator.subtract | 1,024 elements, int64 | 528.4 | 236.1 | 2.24× faster |
| integer multiply | 1,024 elements, int64 | 787.4 | 351.6 | 2.24× faster |
| add | 1,024 elements | 530.3 | 236.7 | 2.24× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 16,167.5 | 7,213.5 | 2.24× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 362,340.0 | 161,560.0 | 2.24× faster |
| isinf | 3 elements | 280.5 | 125.0 | 2.24× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 13,325.0 | 5,937.5 | 2.24× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 587.5 | 261.7 | 2.24× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 1,960.2 | 873.0 | 2.25× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 16,294.5 | 7,257.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 439.5 | 195.7 | 2.25× faster |
| operator.divmod | 3 elements | 600.6 | 267.4 | 2.25× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 301,708.0 | 134,285.2 | 2.25× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,956.0 | 870.2 | 2.25× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 25,712.5 | 11,437.5 | 2.25× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 25,800.0 | 11,475.0 | 2.25× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 25,750.0 | 11,450.0 | 2.25× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 7,101.0 | 3,157.5 | 2.25× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 24,462.5 | 10,875.0 | 2.25× faster |
| integer operator.add | 1,024 elements, int64 | 529.0 | 235.2 | 2.25× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 1,400.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,150.0 | 1,400.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| in-place mod | 1,024 elements | 1,800.0 | 800.0 | 2.25× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 574.0 | 255.0 | 2.25× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 7,094.0 | 3,146.0 | 2.25× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,133.0 | 2,274.5 | 2.26× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 1,621.5 | 718.5 | 2.26× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 105,849.0 | 46,898.0 | 2.26× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 84,033.3 | 37,200.0 | 2.26× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,046.1 | 1,348.0 | 2.26× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,215.2 | 1,420.3 | 2.26× faster |
| bincount | 3 elements | 323.3 | 142.7 | 2.26× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 105,178.5 | 46,432.8 | 2.27× faster |
| tan | 3 elements | 261.1 | 115.2 | 2.27× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,046.1 | 1,344.1 | 2.27× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 598.8 | 264.1 | 2.27× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 804.7 | 354.7 | 2.27× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 1,724.6 | 760.0 | 2.27× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 565.6 | 249.2 | 2.27× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 390.2 | 171.9 | 2.27× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 569.5 | 250.8 | 2.27× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,022,000.0 | 449,920.0 | 2.27× faster |
| unravel index | 3 elements | 561.7 | 247.3 | 2.27× faster |
| Arguments: interp period | 512 elements | 11,430.0 | 5,030.0 | 2.27× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 598.2 | 263.2 | 2.27× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 390.6 | 171.9 | 2.27× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 806.6 | 354.7 | 2.27× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 568.8 | 250.0 | 2.27× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 1,627.7 | 715.4 | 2.28× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 88,433.3 | 38,866.7 | 2.28× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,233.6 | 1,421.1 | 2.28× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 660.0 | 290.0 | 2.28× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 1,726.2 | 758.5 | 2.28× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 810.9 | 355.9 | 2.28× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,929.2 | 845.8 | 2.28× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,622.0 | 1,149.3 | 2.28× faster |
| Contour: isfinite all | 2,048 elements | 990.7 | 434.0 | 2.28× faster |
| divmod | 3 elements | 632.0 | 276.9 | 2.28× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 819.5 | 359.0 | 2.28× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 512.7 | 224.6 | 2.28× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 3,403,940.0 | 1,490,940.0 | 2.28× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 824.2 | 360.9 | 2.28× faster |
| logical or | 3 elements | 269.5 | 118.0 | 2.28× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 391.4 | 171.1 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 694.1 | 303.1 | 2.29× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,371.1 | 1,471.9 | 2.29× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,055.9 | 1,334.0 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 646.1 | 282.0 | 2.29× faster |
| fmin.different | 3 elements | 315.0 | 137.5 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 787.9 | 343.7 | 2.29× faster |
| true divide | 3 elements | 269.7 | 117.6 | 2.29× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 4, float64 | 122,430.0 | 53,368.0 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 587.9 | 256.3 | 2.29× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 579.5 | 252.5 | 2.30× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 562.1 | 244.9 | 2.30× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 584.8 | 254.7 | 2.30× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 639.8 | 278.5 | 2.30× faster |
| Output reuse: Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 85,259.5 | 37,105.5 | 2.30× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 560.2 | 243.7 | 2.30× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 564.1 | 245.3 | 2.30× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 644.9 | 280.5 | 2.30× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 5,823.5 | 2,532.0 | 2.30× faster |
| Arguments: searchsorted right | 512 elements | 690.0 | 300.0 | 2.30× faster |
| bitwise not | 1,024 elements | 464.6 | 202.0 | 2.30× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 577.5 | 251.0 | 2.30× faster |
| bitwise invert | 1,024 elements | 470.3 | 204.3 | 2.30× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,936.2 | 841.0 | 2.30× faster |
| positive | 3 elements | 246.7 | 107.0 | 2.30× faster |
| floor divide | 3 elements | 302.4 | 131.2 | 2.31× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 739.0 | 320.5 | 2.31× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,421.5 | 2,349.5 | 2.31× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 607.0 | 263.0 | 2.31× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 74,633.3 | 32,333.3 | 2.31× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,120.5 | 918.0 | 2.31× faster |
| Output reuse: divide: rank 3, column divisor, left | 1,000 × 100 × 3, float64 | 310,298.0 | 134,332.0 | 2.31× faster |
| result type | 3 elements | 155.3 | 67.2 | 2.31× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 561.7 | 243.0 | 2.31× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 323,884.8 | 140,025.7 | 2.31× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 788.3 | 340.6 | 2.31× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 74,600.0 | 32,233.3 | 2.31× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 562.5 | 243.0 | 2.32× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 562.5 | 243.0 | 2.32× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 426,251.8 | 184,097.5 | 2.32× faster |
| integer maximum | 3 elements, int64 | 278.1 | 120.1 | 2.32× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 2, float64 | 98,730.0 | 42,622.0 | 2.32× faster |
| negative | 1,024 elements | 436.2 | 188.3 | 2.32× faster |
| invert | 1,024 elements | 461.2 | 199.0 | 2.32× faster |
| fromiter | 3 elements | 404.5 | 174.5 | 2.32× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 74,733.3 | 32,233.3 | 2.32× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 23,966.7 | 10,333.3 | 2.32× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 458.2 | 197.5 | 2.32× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 559.4 | 241.0 | 2.32× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 644.1 | 277.3 | 2.32× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 591.8 | 254.7 | 2.32× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 694.5 | 298.8 | 2.32× faster |
| divide | 3 elements | 259.7 | 111.7 | 2.32× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 512 × 3 × 9 | 12,385.7 | 5,328.6 | 2.32× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 562.5 | 241.8 | 2.33× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 6,495.5 | 2,792.0 | 2.33× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 916.0 | 393.5 | 2.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,407.4 | 1,893.4 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 682.0 | 293.0 | 2.33× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,943.7 | 834.3 | 2.33× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 512 × 3 × 9 | 12,428.6 | 5,328.6 | 2.33× faster |
| in-place true divide | 3 elements | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 785.9 | 336.7 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 689.5 | 295.3 | 2.33× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 12,357.1 | 5,285.7 | 2.34× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 4,097 × 9 | 31,333.3 | 13,400.0 | 2.34× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 425.8 | 182.0 | 2.34× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 4,097 × 3 × 9 | 91,633.3 | 39,166.7 | 2.34× faster |
| Output reuse: divide: rank 3, column divisor, separate | 1,000 × 100 × 3, float64 | 353,048.0 | 150,896.0 | 2.34× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 75,233.3 | 32,133.3 | 2.34× faster |
| ones | 1,024 elements | 797.8 | 340.8 | 2.34× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 450.0 | 192.2 | 2.34× faster |
| integer positive | 3 elements, int64 | 248.8 | 106.3 | 2.34× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,945.3 | 830.7 | 2.34× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 569.1 | 243.0 | 2.34× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 640.6 | 273.4 | 2.34× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,426.6 | 1,462.5 | 2.34× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 819.5 | 349.6 | 2.34× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 500.0 | 213.2 | 2.34× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 12,628.6 | 5,385.7 | 2.34× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 12,400.0 | 5,285.7 | 2.35× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 4,097 × 3 × 9 | 96,500.0 | 41,133.3 | 2.35× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 4,097 × 3 × 9 | 96,833.3 | 41,266.7 | 2.35× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 4,097 × 3 × 9 | 96,666.7 | 41,166.7 | 2.35× faster |
| integer minimum | 3 elements, int64 | 265.3 | 113.0 | 2.35× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 5,954,740.0 | 2,533,540.0 | 2.35× faster |
| divide: rank 3, column divisor, in-place | 1,000 × 100 × 3, float64 | 355,822.0 | 151,388.0 | 2.35× faster |
| operator.xor | 1,024 elements | 528.3 | 224.7 | 2.35× faster |
| absolute | 1,024 elements | 438.8 | 186.6 | 2.35× faster |
| logical not | 1,024 elements | 684.6 | 291.1 | 2.35× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 512 × 9 | 4,628.6 | 1,966.7 | 2.35× faster |
| stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 24,333.3 | 10,333.3 | 2.35× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,327.3 | 2,262.0 | 2.36× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,422.0 | 603.7 | 2.36× faster |
| integer operator.multiply | 1,024 elements, int64 | 844.9 | 358.7 | 2.36× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 12,585.7 | 5,342.9 | 2.36× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 512 × 3 × 9 | 12,585.7 | 5,342.9 | 2.36× faster |
| array | 3 elements | 242.1 | 102.7 | 2.36× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 4,097 × 9 | 31,500.0 | 13,366.7 | 2.36× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 12,457.1 | 5,285.7 | 2.36× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 675.8 | 286.7 | 2.36× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 2, float64 | 105,166.0 | 44,618.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 335,820.0 | 142,408.0 | 2.36× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 4,097 × 9 | 31,600.0 | 13,400.0 | 2.36× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,860.7 | 2,060.8 | 2.36× faster |
| add | 3 elements | 267.1 | 113.2 | 2.36× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 4,097 × 9 | 33,400.0 | 14,133.3 | 2.36× faster |
| bitwise and | 3 elements | 272.0 | 115.1 | 2.36× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 644.9 | 272.7 | 2.37× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 610.5 | 258.0 | 2.37× faster |
| multiply | 3 elements | 281.0 | 118.6 | 2.37× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 332,334.2 | 140,242.5 | 2.37× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 76,600.0 | 32,300.0 | 2.37× faster |
| arange | 1,024 elements | 552.3 | 232.7 | 2.37× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 91,800.0 | 38,666.7 | 2.37× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 76,466.7 | 32,200.0 | 2.37× faster |
| Arguments: transpose axes | 512 × 3, float64 | 380.0 | 160.0 | 2.37× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 682.8 | 287.5 | 2.37× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 96,600.0 | 40,666.7 | 2.38× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 96,566.7 | 40,633.3 | 2.38× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 91,900.0 | 38,666.7 | 2.38× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 475.0 | 199.7 | 2.38× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 4,642.9 | 1,952.4 | 2.38× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 80,733.3 | 33,933.3 | 2.38× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 593.4 | 249.2 | 2.38× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 4,766.0 | 2,001.0 | 2.38× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 4,719.0 | 1,981.0 | 2.38× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,213.7 | 1,348.8 | 2.38× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 490.2 | 205.7 | 2.38× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 28,193,700.0 | 11,830,783.3 | 2.38× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 4,733.5 | 1,985.5 | 2.38× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 31,566.7 | 13,233.3 | 2.39× faster |
| Output reuse: divide: rank 2, same shape, right | 100,000 × 3, float64 | 60,750.0 | 25,462.0 | 2.39× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,050.0 | 440.0 | 2.39× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 768.4 | 321.9 | 2.39× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 31,433.3 | 13,166.7 | 2.39× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 980.0 | 410.0 | 2.39× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 803.9 | 336.3 | 2.39× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 650.4 | 271.9 | 2.39× faster |
| shape | 3 elements | 186.0 | 77.8 | 2.39× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,595.7 | 1,502.7 | 2.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 719.9 | 300.8 | 2.39× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 662.5 | 276.6 | 2.40× faster |
| positive | 1,024 elements | 663.5 | 276.9 | 2.40× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 612.5 | 255.5 | 2.40× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,456.2 | 1,858.5 | 2.40× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, bool | 446.0 | 186.0 | 2.40× faster |
| where(condition): 2d | 512 × 2 | 4,520.0 | 1,885.0 | 2.40× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 31,733.3 | 13,233.3 | 2.40× faster |
| in-place bitwise or | 3 elements | 600.0 | 250.0 | 2.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 312.5 | 2.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 742.6 | 309.4 | 2.40× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,245.3 | 2,184.5 | 2.40× faster |
| minimum | 3 elements | 283.5 | 118.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 681.6 | 283.6 | 2.40× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 13,250.0 | 5,512.5 | 2.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,558.6 | 1,480.5 | 2.40× faster |
| abs | 1,024 elements | 448.4 | 186.5 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 670.7 | 278.9 | 2.40× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 4,776.2 | 1,985.7 | 2.41× faster |
| Array method: max | 3 elements | 406.2 | 168.8 | 2.41× faster |
| bitwise or | 3 elements | 326.9 | 135.8 | 2.41× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 673.4 | 279.7 | 2.41× faster |
| integer abs | 3 elements, int64 | 245.1 | 101.8 | 2.41× faster |
| stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 2,500.0 | 1,037.5 | 2.41× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,564.3 | 1,064.0 | 2.41× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,657.0 | 1,101.8 | 2.41× faster |
| maximum | 3 elements | 285.1 | 118.1 | 2.41× faster |
| integer subtract | 3 elements, int64 | 265.4 | 110.0 | 2.41× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 4, float64 | 126,442.0 | 52,368.0 | 2.41× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 728.1 | 301.6 | 2.41× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,078,500.0 | 446,480.0 | 2.42× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 696.5 | 288.3 | 2.42× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 78,466.7 | 32,466.7 | 2.42× faster |
| logical and | 3 elements | 271.6 | 112.4 | 2.42× faster |
| integer add | 3 elements, int64 | 266.2 | 110.1 | 2.42× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 268,850.7 | 111,130.0 | 2.42× faster |
| subtract | 3 elements | 277.8 | 114.8 | 2.42× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 32,266.7 | 13,333.3 | 2.42× faster |
| Output reuse: multiply | 512 × 3, float64 | 628.0 | 259.5 | 2.42× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,479.2 | 1,850.8 | 2.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,259.0 | 1,346.5 | 2.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,193.0 | 905.1 | 2.42× faster |
| Output reuse: maximum | 512 × 3, float64 | 896.0 | 369.8 | 2.42× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 766.8 | 316.4 | 2.42× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 668.4 | 275.8 | 2.42× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 677.3 | 279.3 | 2.43× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 340,281.7 | 140,279.2 | 2.43× faster |
| integer operator.negative | 1,024 elements, int64 | 457.2 | 188.5 | 2.43× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 12,263.6 | 5,054.5 | 2.43× faster |
| Array protocol: pickle | 3 int64 elements | 3,261.5 | 1,344.0 | 2.43× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 4,738.1 | 1,952.4 | 2.43× faster |
| Array protocol: unpickle | 3 int64 elements | 2,043.7 | 841.6 | 2.43× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 700.0 | 2.43× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 22,942.5 | 9,446.0 | 2.43× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 465.3 | 191.5 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 693.8 | 285.5 | 2.43× faster |
| result type | 1,024 elements | 155.1 | 63.8 | 2.43× faster |
| shape | 1,024 elements | 189.0 | 77.8 | 2.43× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 270,249.3 | 111,139.5 | 2.43× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 4,771.4 | 1,961.9 | 2.43× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 12,012.5 | 4,937.5 | 2.43× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, bool | 472.0 | 194.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 722.7 | 296.9 | 2.43× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 4,938.1 | 2,028.6 | 2.43× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 829.3 | 340.6 | 2.43× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 1,429.5 | 587.0 | 2.44× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 35,663.5 | 14,637.0 | 2.44× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 12,062.5 | 4,950.0 | 2.44× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 12,281.8 | 5,036.4 | 2.44× faster |
| integer operator.remainder | 3 elements, int64 | 296.6 | 121.6 | 2.44× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 12,012.5 | 4,925.0 | 2.44× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 4,914.3 | 2,014.3 | 2.44× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,454.3 | 1,825.2 | 2.44× faster |
| Output reuse: add | 512 × 3, float64 | 628.5 | 257.5 | 2.44× faster |
| integer multiply | 3 elements, int64 | 266.5 | 109.2 | 2.44× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 643.5 | 263.5 | 2.44× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 877.7 | 359.4 | 2.44× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 745.8 | 305.0 | 2.45× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 12,075.0 | 4,937.5 | 2.45× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 35,085.0 | 14,344.5 | 2.45× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 12,050.0 | 4,925.0 | 2.45× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 751.6 | 307.0 | 2.45× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 684.8 | 279.7 | 2.45× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,090.0 | 445.0 | 2.45× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,659.8 | 1,493.4 | 2.45× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 273,533.0 | 111,577.5 | 2.45× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 12,075.0 | 4,925.0 | 2.45× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 12,075.0 | 4,925.0 | 2.45× faster |
| Output reuse: minimum | 512 × 3, float64 | 896.7 | 365.7 | 2.45× faster |
| bitwise xor | 3 elements | 269.8 | 110.0 | 2.45× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 12,087.5 | 4,925.0 | 2.45× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 750.0 | 305.5 | 2.46× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 274,251.7 | 111,641.0 | 2.46× faster |
| reshape | 1,024 elements | 489.5 | 199.2 | 2.46× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 722.7 | 294.1 | 2.46× faster |
| operator.floordiv | 3 elements | 290.2 | 118.0 | 2.46× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 12,481.8 | 5,072.7 | 2.46× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,300.0 | 2.46× faster |
| Arguments: eye dtype | 512 × 3, int64 | 960.0 | 390.0 | 2.46× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 8,700.0 | 3,533.3 | 2.46× faster |
| left shift | 3 elements | 281.1 | 114.1 | 2.46× faster |
| Output reuse: take | 512 × 3, float64 | 3,470.3 | 1,408.2 | 2.46× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 685.9 | 278.1 | 2.47× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 822.7 | 333.2 | 2.47× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 12,481.8 | 5,054.5 | 2.47× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,528.9 | 1,834.0 | 2.47× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,034.8 | 1,228.5 | 2.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,092.6 | 846.9 | 2.47× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 871.1 | 352.3 | 2.47× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 725.0 | 293.0 | 2.47× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 730.9 | 295.3 | 2.47× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 69,478.5 | 28,064.0 | 2.48× faster |
| arange: float dtype | 576 elements | 525.5 | 212.3 | 2.48× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,090.0 | 440.0 | 2.48× faster |
| right shift | 3 elements | 284.3 | 114.7 | 2.48× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 13,436.0 | 5,418.2 | 2.48× faster |
| Column-major output: sqrt | 99 × 331, float64, transposed | 11,283.4 | 4,546.7 | 2.48× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,151,300.0 | 866,840.0 | 2.48× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 421,046.7 | 169,566.2 | 2.48× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 818.0 | 329.3 | 2.48× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,181.3 | 1,280.5 | 2.48× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 3, float64 | 131,238.0 | 52,820.0 | 2.48× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 734.0 | 295.3 | 2.49× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 697.3 | 280.5 | 2.49× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 438,599.8 | 176,248.5 | 2.49× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,322.0 | 4,146.5 | 2.49× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 3,153.8 | 1,266.2 | 2.49× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 871.9 | 350.0 | 2.49× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,032.0 | 1,216.8 | 2.49× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,029.2 | 1,215.3 | 2.49× faster |
| bitwise or | 1,024 elements | 611.9 | 245.4 | 2.49× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 764.1 | 306.2 | 2.49× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 875.4 | 350.8 | 2.50× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 3,161.5 | 1,266.2 | 2.50× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 2,981.5 | 1,193.8 | 2.50× faster |
| Arguments: argsort axis | 8 × 3, float64 | 928.0 | 371.5 | 2.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 744.5 | 298.0 | 2.50× faster |
| Arguments: take clip | 8 × 3, float64 | 707.3 | 283.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| vecdot | 1,024 elements | 955.0 | 382.0 | 2.50× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,088.5 | 2,034.2 | 2.50× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 1,666.5 | 666.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 801.6 | 320.3 | 2.50× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 2,828.1 | 1,129.8 | 2.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 780.9 | 311.7 | 2.51× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 3,019.3 | 1,205.3 | 2.51× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 2,986.2 | 1,190.8 | 2.51× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 680.9 | 271.5 | 2.51× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 689.8 | 275.0 | 2.51× faster |
| 3D vector component-wise division | pre-existing rows | 280.7 | 111.9 | 2.51× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 914.7 | 364.5 | 2.51× faster |
| invert | 3 elements | 257.2 | 102.5 | 2.51× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 802.7 | 319.5 | 2.51× faster |
| empty like | 1,024 elements | 253.8 | 101.0 | 2.51× faster |
| integer less equal | 3 elements, int64 | 268.3 | 106.8 | 2.51× faster |
| sign | 3 elements | 250.5 | 99.6 | 2.51× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 3, float64 | 134,634.0 | 53,536.0 | 2.51× faster |
| sqrt | 3 elements | 239.9 | 95.4 | 2.51× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,883.2 | 1,941.5 | 2.52× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 12,645.5 | 5,027.3 | 2.52× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 7,909.5 | 3,142.9 | 2.52× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 1,674.0 | 665.0 | 2.52× faster |
| Array method: prod | 3 elements | 483.7 | 192.0 | 2.52× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 687.1 | 272.7 | 2.52× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,708.6 | 1,469.5 | 2.52× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 7,871.4 | 3,119.0 | 2.52× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 703.9 | 278.9 | 2.52× faster |
| negative | 3 elements | 249.7 | 98.9 | 2.52× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,031.3 | 1,595.7 | 2.53× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 93,833.3 | 37,133.3 | 2.53× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 12,827.3 | 5,072.7 | 2.53× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,230.5 | 1,672.8 | 2.53× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 7,938.1 | 3,138.1 | 2.53× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 689.8 | 272.7 | 2.53× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 453.2 | 179.1 | 2.53× faster |
| Output reuse: subtract | 512 × 3, float64 | 660.0 | 260.5 | 2.53× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 3,052.3 | 1,204.6 | 2.53× faster |
| Arguments: transpose axes | 8 × 3, float64 | 365.0 | 144.0 | 2.53× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 707.0 | 278.9 | 2.54× faster |
| integer absolute | 3 elements, int64 | 245.4 | 96.8 | 2.54× faster |
| stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 2,281.8 | 900.0 | 2.54× faster |
| integer operator.invert | 1,024 elements, int64 | 480.1 | 189.1 | 2.54× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 12,954.5 | 5,100.0 | 2.54× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 3,240.0 | 1,275.4 | 2.54× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 12,800.0 | 5,036.4 | 2.54× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 309.5 | 121.7 | 2.54× faster |
| column stack | 3 elements | 1,348.0 | 530.2 | 2.54× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 8,123.8 | 3,195.2 | 2.54× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 729.3 | 286.7 | 2.54× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 7,947.6 | 3,123.8 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 8,000.0 | 3,142.9 | 2.55× faster |
| bitwise invert | 3 elements | 245.3 | 96.3 | 2.55× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 718.4 | 282.0 | 2.55× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 1,078.2 | 423.3 | 2.55× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 3,363.1 | 1,320.0 | 2.55× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 796.5 | 312.5 | 2.55× faster |
| logical xor | 3 elements | 280.1 | 109.8 | 2.55× faster |
| Arguments: index tuple | 512 × 3, float64 | 995.0 | 390.0 | 2.55× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 3,380.0 | 1,324.6 | 2.55× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 919.1 | 360.2 | 2.55× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 36,684.5 | 14,368.0 | 2.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,436.7 | 1,345.3 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 3,086.2 | 1,206.2 | 2.56× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 3,240.0 | 1,266.2 | 2.56× faster |
| integer negative | 3 elements, int64 | 260.5 | 101.8 | 2.56× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 454.3 | 177.5 | 2.56× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 13,922.0 | 5,439.0 | 2.56× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 273,540.0 | 106,860.0 | 2.56× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 8,133.3 | 3,176.2 | 2.56× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,501.2 | 1,757.7 | 2.56× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,233.7 | 2,042.0 | 2.56× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 8,009.5 | 3,123.8 | 2.56× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,000.0 | 390.0 | 2.56× faster |
| floor | 3 elements | 259.1 | 101.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 856.2 | 333.6 | 2.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 914.5 | 356.2 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 340.6 | 2.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,989.1 | 774.2 | 2.57× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 3,276.9 | 1,275.4 | 2.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,992.6 | 775.0 | 2.57× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 3,200.0 | 1,244.6 | 2.57× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 175,652.0 | 68,317.7 | 2.57× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 3,276.9 | 1,273.8 | 2.57× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 275,360.0 | 107,020.0 | 2.57× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 3,386.2 | 1,315.4 | 2.57× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 3,090.8 | 1,200.0 | 2.58× faster |
| around.decimals | 3 elements | 1,635.0 | 634.7 | 2.58× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,198.0 | 1,241.4 | 2.58× faster |
| Arguments: tile reps | 512 × 3, float64 | 9,030.0 | 3,505.0 | 2.58× faster |
| Arguments: index tuple | 8 × 3, float64 | 955.0 | 370.5 | 2.58× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 49,186.7 | 19,072.5 | 2.58× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 864.5 | 335.2 | 2.58× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 909.4 | 352.3 | 2.58× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,035.9 | 1,175.8 | 2.58× faster |
| abs | 3 elements | 262.4 | 101.6 | 2.58× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 6,598.0 | 2,553.0 | 2.58× faster |
| reshape | 3 elements | 484.0 | 187.2 | 2.58× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 3,098.5 | 1,198.5 | 2.59× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 587.2 | 227.0 | 2.59× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,010.0 | 390.0 | 2.59× faster |
| Arguments: take wrap | 8 × 3, float64 | 721.8 | 278.5 | 2.59× faster |
| absolute | 3 elements | 250.3 | 96.5 | 2.59× faster |
| Contour: readonly view | 12 × 2, float64 | 188.5 | 72.5 | 2.60× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 6,637.5 | 2,551.5 | 2.60× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 864.1 | 332.0 | 2.60× faster |
| 2D vector component-wise division | pre-existing rows | 279.8 | 107.5 | 2.60× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 57,466.7 | 22,066.7 | 2.60× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 4,080.0 | 1,565.0 | 2.61× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 757.8 | 290.6 | 2.61× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,998.0 | 765.0 | 2.61× faster |
| logical xor: rank 2, same shape, allocate | 2,048 × 3, bool | 512.0 | 196.0 | 2.61× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 19,562.5 | 7,487.5 | 2.61× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,639,980.0 | 1,775,440.0 | 2.61× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 703.9 | 269.1 | 2.62× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,260.3 | 8,511.0 | 2.62× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 56,766.7 | 21,700.0 | 2.62× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 739.1 | 282.4 | 2.62× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,018.8 | 389.3 | 2.62× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 7,766.7 | 2,966.7 | 2.62× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 284,760.0 | 108,680.0 | 2.62× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,675.7 | 639.5 | 2.62× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 661.3 | 252.3 | 2.62× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,020.5 | 1,534.0 | 2.62× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 719.5 | 274.5 | 2.62× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 20,675.0 | 7,887.5 | 2.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 730.1 | 278.5 | 2.62× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 697.7 | 266.0 | 2.62× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 659.8 | 251.6 | 2.62× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 19,637.5 | 7,487.5 | 2.62× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 56,766.7 | 21,633.3 | 2.62× faster |
| Output reuse: remainder | 8 × 3, float64 | 614.8 | 234.3 | 2.62× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 19,687.5 | 7,500.0 | 2.63× faster |
| 2D vector subtraction | pre-existing rows | 285.0 | 108.6 | 2.63× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 56,900.0 | 21,666.7 | 2.63× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 771.5 | 293.7 | 2.63× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 719.0 | 273.7 | 2.63× faster |
| 2D vector absolute value | pre-existing rows | 252.0 | 96.0 | 2.63× faster |
| round.decimals | 3 elements | 1,652.5 | 629.0 | 2.63× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,789.5 | 1,061.4 | 2.63× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,576.6 | 1,360.5 | 2.63× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 19,687.5 | 7,487.5 | 2.63× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 664.1 | 252.3 | 2.63× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,821.1 | 1,071.9 | 2.63× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 178,443.0 | 67,796.3 | 2.63× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 20,900.0 | 7,937.5 | 2.63× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 661.7 | 251.2 | 2.63× faster |
| Output reuse: right shift | 512 × 3, int64 | 717.5 | 272.2 | 2.64× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 20,887.5 | 7,925.0 | 2.64× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 57,033.3 | 21,633.3 | 2.64× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 19,712.5 | 7,475.0 | 2.64× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,378.5 | 1,280.9 | 2.64× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 56,833.3 | 21,533.3 | 2.64× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,219.1 | 1,219.1 | 2.64× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 56,866.7 | 21,533.3 | 2.64× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,369.0 | 2,033.0 | 2.64× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,200.2 | 1,968.5 | 2.64× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 9,383.3 | 3,550.0 | 2.64× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,132.7 | 2,313.0 | 2.65× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 57,033.3 | 21,500.0 | 2.65× faster |
| Contour: multiply row | 31 × 3, float64 | 646.0 | 243.5 | 2.65× faster |
| integer not equal | 3 elements, int64 | 268.9 | 101.2 | 2.66× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 512 × 128 | 33,466.7 | 12,600.0 | 2.66× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,651.8 | 8,527.5 | 2.66× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,038.0 | 1,520.0 | 2.66× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 699.6 | 263.3 | 2.66× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 731.0 | 275.0 | 2.66× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 7,890.5 | 2,966.7 | 2.66× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 330,438.7 | 124,236.3 | 2.66× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 2,145.0 | 806.0 | 2.66× faster |
| Contour: readonly view | 36 × 2, float64 | 193.0 | 72.5 | 2.66× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,580.0 | 1,720.0 | 2.66× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 19,241.5 | 7,223.5 | 2.66× faster |
| transpose | 16 × 64 | 315.8 | 118.5 | 2.66× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,059.0 | 1,523.0 | 2.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 300.0 | 2.67× faster |
| in-place add | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| in-place subtract | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| in-place bitwise and | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| in-place bitwise or | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| in-place bitwise xor | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| in-place left shift | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| in-place right shift | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 781.3 | 293.0 | 2.67× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 7,823.8 | 2,933.3 | 2.67× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 2,817.5 | 1,056.1 | 2.67× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 5,348.0 | 2,003.5 | 2.67× faster |
| repeat | 3 elements | 606.8 | 227.2 | 2.67× faster |
| Contour: multiply row | 32 × 3, float64 | 649.0 | 243.0 | 2.67× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 5,690.0 | 2,130.0 | 2.67× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 19,167.0 | 7,165.0 | 2.68× faster |
| Contour: readonly view | 100 × 2, float64 | 194.0 | 72.5 | 2.68× faster |
| atleast 1d | 3 elements | 249.0 | 93.0 | 2.68× faster |
| integer greater | 3 elements, int64 | 271.2 | 101.3 | 2.68× faster |
| Contour: multiply float tuple | 40 × 2, float64 | 891.0 | 332.5 | 2.68× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 1,465.5 | 546.3 | 2.68× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 698.4 | 260.2 | 2.68× faster |
| logical not | 3 elements | 257.3 | 95.8 | 2.68× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 8,081.0 | 3,009.5 | 2.69× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 7,890.5 | 2,938.1 | 2.69× faster |
| repeat | 1,024 elements | 1,741.0 | 648.2 | 2.69× faster |
| equal | 3 elements | 287.5 | 107.0 | 2.69× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 7,957.1 | 2,961.9 | 2.69× faster |
| bool | scalar 1,024 | 208.2 | 77.5 | 2.69× faster |
| 3D vector subtraction | pre-existing rows | 299.8 | 111.6 | 2.69× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,417.8 | 1,643.8 | 2.69× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 28,965.2 | 10,768.7 | 2.69× faster |
| not equal | 3 elements | 287.9 | 107.0 | 2.69× faster |
| atleast 1d | 1,024 elements | 249.0 | 92.5 | 2.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,221.1 | 1,196.5 | 2.69× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 333,147.5 | 123,708.5 | 2.69× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 8,085.7 | 3,000.0 | 2.70× faster |
| Contour: multiply float tuple | 36 × 2, float64 | 935.5 | 347.0 | 2.70× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 655.1 | 243.0 | 2.70× faster |
| column stack | 1,024 elements | 2,451.2 | 908.8 | 2.70× faster |
| Contour: multiply float tuple | 47 × 2, float64 | 866.0 | 321.0 | 2.70× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 733.6 | 271.9 | 2.70× faster |
| Contour: multiply row | 40 × 2, float64 | 658.5 | 244.0 | 2.70× faster |
| Array method: sum | 1,024 elements | 625.9 | 231.9 | 2.70× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 7,957.1 | 2,947.6 | 2.70× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,430.5 | 1,640.5 | 2.70× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 404.0 | 149.5 | 2.70× faster |
| Contour: readonly view | 1,000 × 2, float64 | 196.0 | 72.5 | 2.70× faster |
| Arguments: repeat counts | 512 × 3, float64 | 3,760.0 | 1,390.0 | 2.71× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 699.6 | 258.6 | 2.71× faster |
| 2D vector component-wise multiplication | pre-existing rows | 290.3 | 107.3 | 2.71× faster |
| frombuffer.offset | 1,024 elements | 378.0 | 139.5 | 2.71× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 2,337.5 | 862.5 | 2.71× faster |
| 3D vector absolute value | pre-existing rows | 262.6 | 96.9 | 2.71× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 402.5 | 148.5 | 2.71× faster |
| Contour: multiply row | 47 × 2, float64 | 678.0 | 250.0 | 2.71× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 5,120.0 | 1,887.5 | 2.71× faster |
| Arguments: full array fill | 8 × 3, float64 | 532.5 | 196.2 | 2.71× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,819.3 | 1,038.6 | 2.71× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 512 × 64 | 17,200.0 | 6,333.3 | 2.72× faster |
| Array method: min | 3 elements | 425.3 | 156.6 | 2.72× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 662.1 | 243.8 | 2.72× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 512 × 32 | 9,100.0 | 3,350.0 | 2.72× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 368,935.0 | 135,781.7 | 2.72× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 658.6 | 242.2 | 2.72× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 6,636.0 | 2,439.5 | 2.72× faster |
| Contour: multiply float tuple | 48 × 2, float64 | 929.0 | 341.5 | 2.72× faster |
| integer greater equal | 3 elements, int64 | 275.8 | 101.4 | 2.72× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 336,057.0 | 123,512.5 | 2.72× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 699.6 | 257.0 | 2.72× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 2,450.0 | 900.0 | 2.72× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 520.3 | 191.0 | 2.72× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,542.5 | 4,602.1 | 2.73× faster |
| Arguments: array dtype | 8 × 3, int64 | 1,782.0 | 653.7 | 2.73× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 512 × 9 | 4,647.6 | 1,704.8 | 2.73× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 2,157.0 | 791.0 | 2.73× faster |
| array equal | 1,024 elements | 1,391.3 | 510.0 | 2.73× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 512 × 128 | 33,466.7 | 12,266.7 | 2.73× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 2,857.9 | 1,047.4 | 2.73× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 512 × 9 | 4,652.4 | 1,704.8 | 2.73× faster |
| Arguments: take clip | 512 × 3, float64 | 3,930.0 | 1,440.0 | 2.73× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 20,575.0 | 7,537.5 | 2.73× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 3,247.4 | 1,189.5 | 2.73× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 19,612.5 | 7,175.0 | 2.73× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,840.4 | 1,038.6 | 2.73× faster |
| Contour: multiply row | 48 × 2, float64 | 722.0 | 264.0 | 2.73× faster |
| Contour: multiply row | 36 × 2, float64 | 707.0 | 258.5 | 2.74× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 512 × 9 | 4,419.0 | 1,614.3 | 2.74× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 512 × 9 | 4,419.0 | 1,614.3 | 2.74× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 44,199.5 | 16,144.0 | 2.74× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 19,787.5 | 7,225.0 | 2.74× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 2,050.0 | 748.0 | 2.74× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 2,045.0 | 746.0 | 2.74× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 20,700.0 | 7,550.0 | 2.74× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 747.7 | 272.7 | 2.74× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,580.5 | 5,317.2 | 2.74× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 20,537.5 | 7,487.5 | 2.74× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 789.1 | 287.5 | 2.74× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,922.0 | 1,064.5 | 2.74× faster |
| less | 3 elements | 293.7 | 106.9 | 2.75× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 20,637.5 | 7,512.5 | 2.75× faster |
| transpose | 1 × 3 | 318.7 | 116.0 | 2.75× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,868.0 | 679.5 | 2.75× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,200.0 | 2.75× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,984.7 | 1,812.5 | 2.75× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 4,927.3 | 1,790.9 | 2.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,947.3 | 707.0 | 2.75× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 128,721,366.7 | 46,693,433.3 | 2.76× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 2,490.2 | 903.1 | 2.76× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 20,687.5 | 7,500.0 | 2.76× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 14,118.2 | 5,118.2 | 2.76× faster |
| ceil | 3 elements | 260.8 | 94.5 | 2.76× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,972.7 | 715.0 | 2.76× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,853.2 | 671.5 | 2.76× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 14,154.5 | 5,127.3 | 2.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,383.2 | 1,225.4 | 2.76× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 342,199.0 | 123,900.0 | 2.76× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 19,787.5 | 7,162.5 | 2.76× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,020.8 | 1,816.7 | 2.76× faster |
| array equiv | 1,024 elements | 1,532.0 | 554.0 | 2.77× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 6,996.8 | 2,529.7 | 2.77× faster |
| integer less | 3 elements, int64 | 280.0 | 101.2 | 2.77× faster |
| where | 3 elements | 554.0 | 200.3 | 2.77× faster |
| integer equal | 3 elements, int64 | 281.0 | 101.6 | 2.77× faster |
| copy | 1,024 elements | 523.0 | 189.0 | 2.77× faster |
| operator.right shift | 3 elements | 292.4 | 105.7 | 2.77× faster |
| bool | scalar 3 | 200.0 | 72.2 | 2.77× faster |
| integer operator.multiply | 3 elements, int64 | 286.2 | 103.4 | 2.77× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 702.0 | 253.5 | 2.77× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,300.0 | 2.77× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 328,968.7 | 118,707.0 | 2.77× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 267,167.5 | 96,402.5 | 2.77× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 3,307.0 | 1,193.0 | 2.77× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 14,018.2 | 5,054.5 | 2.77× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 512 × 64 | 17,200.0 | 6,200.0 | 2.77× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 800.4 | 288.3 | 2.78× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 2,072.0 | 746.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 268,072.5 | 96,504.0 | 2.78× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 14,018.2 | 5,045.5 | 2.78× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 692.6 | 249.2 | 2.78× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,600.0 | 20,366.7 | 2.78× faster |
| remainder | 1,024 elements | 7,899.6 | 2,841.9 | 2.78× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 3,063.2 | 1,101.8 | 2.78× faster |
| 3D vector component-wise multiplication | pre-existing rows | 299.2 | 107.6 | 2.78× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,566.7 | 20,333.3 | 2.78× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,666.7 | 20,366.7 | 2.78× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 2,666.8 | 957.8 | 2.78× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 14,200.0 | 5,100.0 | 2.78× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,966.7 | 20,433.3 | 2.79× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 56,600.0 | 20,300.0 | 2.79× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,599.8 | 573.8 | 2.79× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,343.1 | 840.0 | 2.79× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 57,400.0 | 20,566.7 | 2.79× faster |
| Array method: astype | 1,024 elements | 655.2 | 234.7 | 2.79× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 56,700.0 | 20,300.0 | 2.79× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 56,800.0 | 20,333.3 | 2.79× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 8,683.3 | 3,108.3 | 2.79× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,130.5 | 5,058.2 | 2.79× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,576.2 | 921.9 | 2.79× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 334,126.8 | 119,562.2 | 2.79× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,370.0 | 490.0 | 2.80× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,340.0 | 836.9 | 2.80× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,330.1 | 5,121.1 | 2.80× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,577.7 | 921.1 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 703.1 | 251.2 | 2.80× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,340.3 | 1,549.2 | 2.80× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 395.8 | 141.2 | 2.80× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,057.8 | 1,448.3 | 2.80× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, bool | 572.0 | 204.0 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,390.2 | 852.3 | 2.80× faster |
| mod | 1,024 elements | 7,946.5 | 2,831.1 | 2.81× faster |
| Output reuse: argmax | 8 × 3, float64 | 633.0 | 225.5 | 2.81× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, int64 | 3,212.0 | 1,144.0 | 2.81× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 13,627.3 | 4,846.5 | 2.81× faster |
| stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 5,063.6 | 1,800.0 | 2.81× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 553.9 | 196.9 | 2.81× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 8,700.0 | 3,091.7 | 2.81× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 507,424.3 | 180,190.8 | 2.82× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,358.8 | 1,547.7 | 2.82× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,858.7 | 660.0 | 2.82× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,387.7 | 847.7 | 2.82× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 3,089.5 | 1,096.5 | 2.82× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,353.8 | 835.4 | 2.82× faster |
| integer operator.subtract | 3 elements, int64 | 298.9 | 106.1 | 2.82× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 239,960.0 | 85,100.0 | 2.82× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 728.1 | 258.2 | 2.82× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 14,384.8 | 5,100.4 | 2.82× faster |
| frombuffer.offset | 3 elements | 370.2 | 131.3 | 2.82× faster |
| Contour: bound column add | 40 × 2, float64 | 364.0 | 129.0 | 2.82× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,127.2 | 1,817.0 | 2.82× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 517.2 | 183.2 | 2.82× faster |
| integer operator.greater equal | 3 elements, int64 | 290.4 | 102.9 | 2.82× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,489.2 | 881.5 | 2.82× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 748.4 | 264.8 | 2.83× faster |
| greater equal | 3 elements | 287.7 | 101.8 | 2.83× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 2,047.0 | 724.0 | 2.83× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,501.5 | 884.6 | 2.83× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 4,355.0 | 1,540.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 694.9 | 245.7 | 2.83× faster |
| Contour: multiply float tuple | 31 × 3, float64 | 892.5 | 315.5 | 2.83× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,500.0 | 883.1 | 2.83× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 786.3 | 277.7 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.4 | 264.8 | 2.83× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 15,085.9 | 5,323.8 | 2.83× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,490,000.0 | 878,720.0 | 2.83× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 13,035.5 | 4,600.0 | 2.83× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 273,040.0 | 96,340.0 | 2.83× faster |
| greater | 3 elements | 288.5 | 101.8 | 2.84× faster |
| integer operator.add | 3 elements, int64 | 297.0 | 104.6 | 2.84× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 11,142.3 | 3,925.2 | 2.84× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 701.2 | 246.9 | 2.84× faster |
| 3D vector addition | pre-existing rows | 291.5 | 102.6 | 2.84× faster |
| ones like | 1,024 elements | 1,049.2 | 369.2 | 2.84× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 213,000.0 | 74,900.0 | 2.84× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,512.3 | 883.1 | 2.84× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 271,474.5 | 95,411.8 | 2.85× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 241,520.0 | 84,880.0 | 2.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 2,569.1 | 902.3 | 2.85× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 744.1 | 261.3 | 2.85× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,917.5 | 1,024.0 | 2.85× faster |
| Output reuse: prod | 512 × 3, float64 | 3,904.2 | 1,369.5 | 2.85× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,778.5 | 974.6 | 2.85× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 273,035.0 | 95,749.8 | 2.85× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 273,820.0 | 96,020.0 | 2.85× faster |
| less equal | 3 elements | 289.3 | 101.4 | 2.85× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,777.7 | 973.4 | 2.85× faster |
| Array method: readonly_view | 1,024 elements | 191.3 | 67.0 | 2.85× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 338,228.8 | 118,485.0 | 2.85× faster |
| Contour: multiply float tuple | 32 × 3, float64 | 865.5 | 303.0 | 2.86× faster |
| vstack | 1,024 elements | 2,164.2 | 757.2 | 2.86× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 212,280.0 | 74,240.0 | 2.86× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,167.3 | 408.0 | 2.86× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,121.8 | 1,790.3 | 2.86× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 2,086.0 | 729.0 | 2.86× faster |
| Contour: assign row | 40 × 2, float64 | 197.5 | 69.0 | 2.86× faster |
| floor divide | 1,024 elements | 7,540.2 | 2,632.4 | 2.86× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 2,098.0 | 732.0 | 2.87× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 785.0 | 273.7 | 2.87× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 272,870.3 | 95,094.0 | 2.87× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 212,920.0 | 74,180.0 | 2.87× faster |
| Array method: readonly_view | 3 elements | 192.5 | 67.0 | 2.87× faster |
| 2D vector addition | pre-existing rows | 296.9 | 103.3 | 2.87× faster |
| integer operator.bitwise or | 3 elements, int64 | 301.8 | 105.0 | 2.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,349.0 | 468.8 | 2.88× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,943.0 | 674.2 | 2.88× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,465.0 | 2,590.0 | 2.88× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,147.0 | 2,131.8 | 2.88× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,087.0 | 1,763.7 | 2.88× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 512 × 17 | 5,454.5 | 1,890.9 | 2.88× faster |
| Output reuse: argmin | 8 × 3, float64 | 655.7 | 227.3 | 2.89× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,936.7 | 671.1 | 2.89× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,210,220.0 | 419,280.0 | 2.89× faster |
| integer operator.bitwise and | 3 elements, int64 | 288.5 | 99.9 | 2.89× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,040.2 | 706.3 | 2.89× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 512 × 32 | 9,533.3 | 3,300.0 | 2.89× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 12,743.0 | 4,410.3 | 2.89× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,393.7 | 828.1 | 2.89× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 808.6 | 279.7 | 2.89× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,413.5 | 1,526.0 | 2.89× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 4,405.5 | 1,523.0 | 2.89× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, int64 | 3,200.0 | 1,106.0 | 2.89× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, int64 | 3,038.0 | 1,050.0 | 2.89× faster |
| fromiter | 1,024 elements | 19,202.0 | 6,636.0 | 2.89× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,879,500.0 | 649,380.0 | 2.89× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,928.5 | 666.0 | 2.90× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,385.5 | 823.4 | 2.90× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 239,440.0 | 82,640.0 | 2.90× faster |
| Arguments: searchsorted right | 8 elements | 636.0 | 219.5 | 2.90× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,271.9 | 784.0 | 2.90× faster |
| bitwise not | 3 elements | 295.3 | 101.8 | 2.90× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,264.8 | 781.2 | 2.90× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,390.6 | 824.6 | 2.90× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 123,991.0 | 42,763.0 | 2.90× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,190.0 | 755.0 | 2.90× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,783.3 | 958.3 | 2.90× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 244,380.0 | 84,140.0 | 2.90× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,383.5 | 1,853.0 | 2.91× faster |
| diag | 32 elements | 1,021.7 | 351.5 | 2.91× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,050.0 | 3,800.0 | 2.91× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,639.5 | 4,689.5 | 2.91× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 703.5 | 241.8 | 2.91× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 122,959.0 | 42,229.2 | 2.91× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,144.2 | 1,765.0 | 2.91× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,219.8 | 1,790.0 | 2.92× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,285.2 | 783.6 | 2.92× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 512 × 3 × 9 | 11,971.4 | 4,100.0 | 2.92× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,100.0 | 3,800.0 | 2.92× faster |
| stack: rank 2, bool, inner step, axis=0 | 4,097 × 3 | 23,350.0 | 7,987.5 | 2.92× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 1,943.0 | 664.0 | 2.93× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 1,933.5 | 660.5 | 2.93× faster |
| Output reuse: add | 8 × 3, float64 | 396.8 | 135.5 | 2.93× faster |
| Output reuse: divide | 8 × 3, float64 | 389.5 | 133.0 | 2.93× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,101.0 | 717.0 | 2.93× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 512 × 17 | 5,436.4 | 1,854.5 | 2.93× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 282,189.7 | 96,261.0 | 2.93× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 5,519.0 | 1,882.0 | 2.93× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 512 × 3 × 9 | 11,985.7 | 4,085.7 | 2.93× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 801.2 | 273.0 | 2.93× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 221.0 | 75.2 | 2.94× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 512 × 3 × 9 | 12,000.0 | 4,085.7 | 2.94× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 512 × 3 × 9 | 12,042.9 | 4,100.0 | 2.94× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,888.7 | 642.7 | 2.94× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,940.0 | 660.0 | 2.94× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,523.0 | 858.2 | 2.94× faster |
| operator.xor | 3 elements | 294.5 | 100.2 | 2.94× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,054.1 | 1,378.3 | 2.94× faster |
| fliplr | 1,024 elements | 302.2 | 102.7 | 2.94× faster |
| integer operator.negative | 3 elements, int64 | 261.3 | 88.7 | 2.95× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 3,071.4 | 1,042.9 | 2.95× faster |
| interp.unordered | 1,024 elements | 42,452.7 | 14,406.0 | 2.95× faster |
| Output reuse: floor divide | 8 × 3, float64 | 612.5 | 207.8 | 2.95× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,719.7 | 1,600.7 | 2.95× faster |
| integer operator.absolute | 3 elements, int64 | 273.2 | 92.6 | 2.95× faster |
| sign | 1,024 elements | 970.4 | 328.4 | 2.95× faster |
| Output reuse: fmin | 8 × 3, float64 | 401.2 | 135.7 | 2.96× faster |
| integer operator.invert | 3 elements, int64 | 276.7 | 93.6 | 2.96× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 289,960.0 | 98,060.0 | 2.96× faster |
| Arguments: array dtype | 512 × 3, int64 | 86,730.0 | 29,320.0 | 2.96× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,108.2 | 712.5 | 2.96× faster |
| atleast 2d | 1,024 elements | 435.0 | 147.0 | 2.96× faster |
| vstack | 3 elements | 1,504.3 | 508.2 | 2.96× faster |
| Output reuse: subtract | 8 × 3, float64 | 396.0 | 133.7 | 2.96× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,744.1 | 4,640.2 | 2.96× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 771.9 | 260.5 | 2.96× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,596.9 | 875.8 | 2.97× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 3,184.2 | 1,073.7 | 2.97× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,487.7 | 501.5 | 2.97× faster |
| intp | scalar 1,024 | 222.5 | 75.0 | 2.97× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,500,580.0 | 842,620.0 | 2.97× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 3,161.4 | 1,064.9 | 2.97× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 61,182.2 | 20,561.2 | 2.98× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,404.5 | 472.0 | 2.98× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 2,113.0 | 710.0 | 2.98× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,822.3 | 612.1 | 2.98× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 617.7 | 207.5 | 2.98× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,566.0 | 4,885.5 | 2.98× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,449.2 | 1,492.3 | 2.98× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,520.0 | 1,180.0 | 2.98× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,000.0 | 1,675.0 | 2.99× faster |
| Output reuse: maximum | 8 × 3, float64 | 399.5 | 133.7 | 2.99× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.2 | 134.0 | 2.99× faster |
| Contour: multiply integer tuple | 31 × 3, float64 | 1,081.5 | 361.5 | 2.99× faster |
| Contour: multiply integer tuple | 47 × 2, float64 | 1,034.0 | 345.5 | 2.99× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 24,812.5 | 8,287.5 | 2.99× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 24,925.0 | 8,325.0 | 2.99× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,069.1 | 357.0 | 2.99× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,232.0 | 411.3 | 3.00× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 3,180.7 | 1,061.4 | 3.00× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 44,819.0 | 14,955.5 | 3.00× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,231.2 | 1,411.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place add | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place subtract | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place multiply | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place bitwise and | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place bitwise xor | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place left shift | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place right shift | 3 elements | 600.0 | 200.0 | 3.00× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 4,097 × 9 | 31,100.0 | 10,366.7 | 3.00× faster |
| int64 | scalar 1,024 | 225.7 | 75.2 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 24,762.5 | 8,250.0 | 3.00× faster |
| operator.left shift | 3 elements | 303.1 | 100.7 | 3.01× faster |
| Output reuse: fmax | 8 × 3, float64 | 403.5 | 134.0 | 3.01× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 9 | 31,133.3 | 10,333.3 | 3.01× faster |
| Output reuse: minimum | 8 × 3, float64 | 403.8 | 134.0 | 3.01× faster |
| 3D vector negation | pre-existing rows | 266.9 | 88.5 | 3.01× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 8,100.5 | 2,685.0 | 3.02× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 418.0 | 138.5 | 3.02× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 26,525.0 | 8,787.5 | 3.02× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 9 | 31,000.0 | 10,266.7 | 3.02× faster |
| Output reuse: copysign | 8 × 3, float64 | 397.5 | 131.5 | 3.02× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,296.5 | 1,420.8 | 3.02× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 4,097 × 9 | 31,066.7 | 10,266.7 | 3.03× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 8,075.0 | 2,666.7 | 3.03× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,060.0 | 350.0 | 3.03× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,030.0 | 340.0 | 3.03× faster |
| Contour: multiply integer tuple | 32 × 3, float64 | 1,036.0 | 341.5 | 3.03× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 5,280.0 | 1,740.0 | 3.03× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,739.8 | 902.7 | 3.04× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 2,396.5 | 789.5 | 3.04× faster |
| Contour: multiply integer tuple | 40 × 2, float64 | 1,024.5 | 337.5 | 3.04× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,127.7 | 371.5 | 3.04× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 4,097 × 3 × 9 | 91,066.7 | 29,966.7 | 3.04× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,159.4 | 709.4 | 3.04× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,044.1 | 671.1 | 3.05× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,306.5 | 1,413.5 | 3.05× faster |
| Contour: multiply integer tuple | 36 × 2, float64 | 1,082.0 | 355.0 | 3.05× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 4,097 × 3 × 9 | 91,133.3 | 29,900.0 | 3.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,850.0 | 1,262.1 | 3.05× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 91,333.3 | 29,933.3 | 3.05× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,998.2 | 982.5 | 3.05× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,560.5 | 4,113.5 | 3.05× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 48,087.0 | 15,738.3 | 3.06× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 900.0 | 3.06× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,209.5 | 1,704.8 | 3.06× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 638,066.7 | 208,800.0 | 3.06× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 91,066.7 | 29,800.0 | 3.06× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 830.9 | 271.9 | 3.06× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 336,940.0 | 110,085.5 | 3.06× faster |
| Output reuse: take | 8 × 3, float64 | 1,056.0 | 345.0 | 3.06× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,250.5 | 408.2 | 3.06× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,209.5 | 1,700.0 | 3.06× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,162.0 | 705.0 | 3.07× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,091,660.0 | 355,800.0 | 3.07× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,552.4 | 1,809.5 | 3.07× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,982.5 | 971.9 | 3.07× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,538.1 | 1,804.8 | 3.07× faster |
| integer operator.less | 3 elements, int64 | 291.8 | 95.1 | 3.07× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,932.4 | 4,540.2 | 3.07× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,509.5 | 1,795.2 | 3.07× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 41,976.5 | 13,672.5 | 3.07× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,968.4 | 966.7 | 3.07× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 3,015.8 | 980.7 | 3.08× faster |
| Contour: multiply integer tuple | 48 × 2, float64 | 1,104.5 | 359.0 | 3.08× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 6,019.5 | 1,956.0 | 3.08× faster |
| logical and: int64 / float scalar first | 576 elements | 1,214.8 | 394.5 | 3.08× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 668.0 | 216.8 | 3.08× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 674.2 | 218.8 | 3.08× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,110.0 | 360.0 | 3.08× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,228.6 | 1,695.2 | 3.08× faster |
| around | 1,024 elements | 940.0 | 304.8 | 3.08× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 3,080.7 | 998.2 | 3.09× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,252.4 | 1,695.2 | 3.10× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,081.3 | 671.5 | 3.10× faster |
| intp | scalar 3 | 220.3 | 71.0 | 3.10× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,585.7 | 1,800.0 | 3.10× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 2,417.5 | 778.9 | 3.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,625.8 | 1,168.0 | 3.10× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 9,454.5 | 3,045.5 | 3.10× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 3,112.3 | 1,001.8 | 3.11× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,550.0 | 820.0 | 3.11× faster |
| Arguments: diag offset | 8 × 3, float64 | 692.0 | 222.5 | 3.11× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 9,472.7 | 3,045.5 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 14,239.1 | 4,575.8 | 3.11× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 512 × 17 | 9,454.5 | 3,036.4 | 3.11× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 512 × 17 | 9,454.5 | 3,036.4 | 3.11× faster |
| atleast 2d | 3 elements | 437.0 | 140.3 | 3.12× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 512 × 17 | 9,463.6 | 3,036.4 | 3.12× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 9,463.6 | 3,036.4 | 3.12× faster |
| normalize | 1,024 elements | 2,093.3 | 671.3 | 3.12× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 335,380.0 | 107,515.2 | 3.12× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 512 × 17 | 9,418.2 | 3,018.2 | 3.12× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 9,427.3 | 3,018.2 | 3.12× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 800.0 | 3.12× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,312.7 | 1,060.0 | 3.13× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,188.7 | 4,537.5 | 3.13× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 767.2 | 245.3 | 3.13× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 757.4 | 242.2 | 3.13× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 669.9 | 214.1 | 3.13× faster |
| trace | 32 × 32 | 780.2 | 249.3 | 3.13× faster |
| 2D vector negation | pre-existing rows | 274.3 | 87.6 | 3.13× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 16,750.0 | 5,350.0 | 3.13× faster |
| fliplr | 3 elements | 300.8 | 96.0 | 3.13× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 686.7 | 219.1 | 3.13× faster |
| int64 | scalar 3 | 222.5 | 71.0 | 3.13× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,304.5 | 1,054.2 | 3.13× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 332,267.5 | 105,968.0 | 3.14× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 233,560.0 | 74,460.0 | 3.14× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,418.5 | 770.8 | 3.14× faster |
| Output reuse: any | 512 × 3, float64 | 4,386.7 | 1,397.7 | 3.14× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 15,916.7 | 5,066.7 | 3.14× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,150.3 | 366.0 | 3.14× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 16,766.7 | 5,333.3 | 3.14× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 15,983.3 | 5,083.3 | 3.14× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 15,933.3 | 5,066.7 | 3.14× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,326.5 | 1,057.8 | 3.14× faster |
| integer operator.not equal | 3 elements, int64 | 298.6 | 94.9 | 3.14× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 234,060.0 | 74,420.0 | 3.15× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,550.0 | 810.0 | 3.15× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 352,347.5 | 111,889.5 | 3.15× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 332,227.3 | 105,452.2 | 3.15× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 24,112.5 | 7,650.0 | 3.15× faster |
| Arguments: diag offset | 512 × 3, float64 | 725.0 | 230.0 | 3.15× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 42,555.5 | 13,497.0 | 3.15× faster |
| unique: return counts | 512 elements | 8,170.0 | 2,590.0 | 3.15× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,242.1 | 710.5 | 3.16× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 413,000.0 | 130,800.0 | 3.16× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 25,437.5 | 8,050.0 | 3.16× faster |
| trace | 1 × 3 | 774.3 | 245.0 | 3.16× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 15,966.7 | 5,050.0 | 3.16× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 15,916.7 | 5,033.3 | 3.16× faster |
| random.rand | 3 elements | 458.0 | 144.8 | 3.16× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 684.8 | 216.4 | 3.16× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 265,938.0 | 84,020.8 | 3.17× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 332,198.3 | 104,954.0 | 3.17× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,121,420.0 | 354,240.0 | 3.17× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 745.7 | 235.5 | 3.17× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,179.5 | 1,004.3 | 3.17× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 864,840.0 | 273,160.0 | 3.17× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,700.0 | 1,800.0 | 3.17× faster |
| diag | 3 elements | 793.3 | 250.5 | 3.17× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,637.5 | 1,464.0 | 3.17× faster |
| integer operator.equal | 3 elements, int64 | 287.4 | 90.7 | 3.17× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,305.7 | 412.0 | 3.17× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,750.0 | 552.1 | 3.17× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 2,526.5 | 797.0 | 3.17× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 3,710.0 | 1,170.0 | 3.17× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 3,149.1 | 993.0 | 3.17× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 15,916.7 | 5,016.7 | 3.17× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,969.1 | 620.6 | 3.17× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 623,733.3 | 196,533.3 | 3.17× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,962.5 | 933.3 | 3.17× faster |
| Arguments: fromiter count | 512 Python integers | 9,110.0 | 2,870.0 | 3.17× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 335,851.7 | 105,785.0 | 3.17× faster |
| eye | 32 × 32 | 1,109.0 | 349.2 | 3.18× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,650.5 | 1,463.5 | 3.18× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 682.8 | 214.8 | 3.18× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 3,128.1 | 984.2 | 3.18× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 266,899.7 | 83,958.3 | 3.18× faster |
| Arguments: interp boundaries | 8 elements | 1,142.3 | 359.3 | 3.18× faster |
| diagonal | 1 × 3 | 484.3 | 152.2 | 3.18× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,160.5 | 364.8 | 3.18× faster |
| Arguments: reshape copy | 8 × 3, float64 | 706.2 | 222.0 | 3.18× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,670.5 | 1,467.7 | 3.18× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,683.5 | 1,471.5 | 3.18× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 8,075.0 | 2,533.3 | 3.19× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 685.2 | 214.8 | 3.19× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,158.6 | 676.6 | 3.19× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 679.3 | 212.9 | 3.19× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,309.3 | 410.2 | 3.19× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 14,130.5 | 4,425.0 | 3.19× faster |
| squeeze | 1 × 3 | 280.2 | 87.8 | 3.19× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,750.0 | 1,800.0 | 3.19× faster |
| integer operator.less equal | 3 elements, int64 | 288.6 | 90.3 | 3.19× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,390.0 | 4,190.0 | 3.20× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 32,749.5 | 10,241.0 | 3.20× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,560.0 | 800.0 | 3.20× faster |
| 3D vector addition | indexed row, tuple as left operand | 582.4 | 182.0 | 3.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 846.9 | 264.5 | 3.20× faster |
| integer operator.greater | 3 elements, int64 | 290.8 | 90.6 | 3.21× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 681.3 | 212.1 | 3.21× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 1,998.3 | 622.0 | 3.21× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,040,860.0 | 323,920.0 | 3.21× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,484.0 | 1,395.3 | 3.21× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,289.5 | 712.3 | 3.21× faster |
| searchsorted | 3 elements | 668.7 | 208.0 | 3.22× faster |
| arange | 3 elements | 330.8 | 102.7 | 3.22× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 7,385.5 | 2,293.0 | 3.22× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 734.8 | 228.1 | 3.22× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 8,083.3 | 2,508.3 | 3.22× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 267,798.0 | 83,061.0 | 3.22× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 2,280.1 | 707.0 | 3.22× faster |
| sort | 3 elements, non-monotonic | 641.8 | 199.0 | 3.22× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 21,784.0 | 6,750.5 | 3.23× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,900.0 | 588.7 | 3.23× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,169.9 | 672.3 | 3.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 15,160.9 | 4,695.3 | 3.23× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,172.3 | 672.7 | 3.23× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,938.5 | 1,219.5 | 3.23× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 21,738.0 | 6,730.5 | 3.23× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,330.0 | 5,055.0 | 3.23× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 2,503.0 | 774.8 | 3.23× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 270,343.3 | 83,646.2 | 3.23× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 575.6 | 178.0 | 3.23× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 603.2 | 186.4 | 3.24× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 678.9 | 209.8 | 3.24× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 2,482.3 | 766.8 | 3.24× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 14,382.8 | 4,442.2 | 3.24× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,484,180.0 | 1,076,060.0 | 3.24× faster |
| Contour: flatnonzero sparse | 16,384 elements | 3,833.3 | 1,183.3 | 3.24× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,511.7 | 1,392.7 | 3.24× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,209.0 | 681.8 | 3.24× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 266,581.2 | 82,268.0 | 3.24× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 36,117.0 | 11,143.5 | 3.24× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 944.2 | 291.3 | 3.24× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,747.0 | 1,154.5 | 3.25× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,241.2 | 998.5 | 3.25× faster |
| linalg.norm | 1,024 elements | 1,272.0 | 391.8 | 3.25× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 3,424.6 | 1,054.4 | 3.25× faster |
| Output reuse: clip | 512 × 3, float64 | 2,371.5 | 730.0 | 3.25× faster |
| Output reuse: round | 8 × 3, float64 | 623.0 | 191.8 | 3.25× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 800.0 | 3.25× faster |
| 2D reflected subtraction | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 800.0 | 3.25× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 2,182.4 | 671.1 | 3.25× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,380.7 | 731.6 | 3.25× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 13,659.8 | 4,196.5 | 3.26× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 590.6 | 181.4 | 3.26× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,182.8 | 976.7 | 3.26× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 205,815.0 | 63,152.3 | 3.26× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 3,830.0 | 1,175.0 | 3.26× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 593.2 | 181.5 | 3.27× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,638,560.0 | 1,113,120.0 | 3.27× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 2,115.2 | 647.0 | 3.27× faster |
| dot | 1,024 elements | 854.5 | 261.3 | 3.27× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 42,733.3 | 13,066.7 | 3.27× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,180.0 | 971.7 | 3.27× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 13,918.8 | 4,251.2 | 3.27× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 688,433.3 | 210,166.7 | 3.28× faster |
| logical and: int64 / float scalar | 576 elements | 1,224.0 | 373.3 | 3.28× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 14,072.7 | 4,290.9 | 3.28× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,560.0 | 1,390.0 | 3.28× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,446,800.0 | 1,049,940.0 | 3.28× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,760.0 | 840.0 | 3.29× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,497.2 | 1,063.3 | 3.29× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,016.7 | 1,525.0 | 3.29× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,783.3 | 845.8 | 3.29× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 2,245.5 | 681.8 | 3.29× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 17,260.0 | 5,240.5 | 3.29× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 739.8 | 224.6 | 3.29× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,410.5 | 731.6 | 3.29× faster |
| Output reuse: sum | 512 × 3, float64 | 4,127.0 | 1,252.3 | 3.30× faster |
| inner | 1,024 elements | 979.0 | 297.0 | 3.30× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,136.7 | 1,860.9 | 3.30× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 8,083.3 | 2,450.0 | 3.30× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 40,500.0 | 12,266.7 | 3.30× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 272,923.5 | 82,592.8 | 3.30× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,191.0 | 4,895.2 | 3.31× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 827.0 | 250.0 | 3.31× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,078,680.0 | 326,020.0 | 3.31× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,944.3 | 587.6 | 3.31× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,195.0 | 965.3 | 3.31× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,650.0 | 800.0 | 3.31× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,930.0 | 1,790.0 | 3.31× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 204,990.0 | 61,870.7 | 3.31× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 2,155.5 | 650.5 | 3.31× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 3,219.0 | 971.4 | 3.31× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,353.0 | 1,011.5 | 3.31× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 7,627.5 | 2,297.5 | 3.32× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 603.9 | 181.9 | 3.32× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 1,290,360.0 | 388,440.0 | 3.32× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 4,983.3 | 1,500.0 | 3.32× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,130.0 | 340.0 | 3.32× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 205,719.8 | 61,889.3 | 3.32× faster |
| Output reuse: not equal | 8 × 3, float64 | 407.2 | 122.5 | 3.32× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 613.8 | 184.6 | 3.33× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 74,500.0 | 22,400.0 | 3.33× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 74,300.0 | 22,333.3 | 3.33× faster |
| Arguments: astype dtype | 512 × 3, float64 | 965.0 | 290.0 | 3.33× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 78,433.3 | 23,566.7 | 3.33× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 2,118.2 | 636.4 | 3.33× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 750.0 | 3.33× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,753.0 | 1,125.2 | 3.34× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 19,513.0 | 5,846.0 | 3.34× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 78,333.3 | 23,466.7 | 3.34× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 74,333.3 | 22,266.7 | 3.34× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 74,566.7 | 22,333.3 | 3.34× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 2,261.5 | 677.2 | 3.34× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,761.0 | 1,126.2 | 3.34× faster |
| Output reuse: greater equal | 8 × 3, float64 | 410.3 | 122.7 | 3.34× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,370.0 | 1,007.5 | 3.34× faster |
| matmul | 1,024 elements | 930.1 | 277.9 | 3.35× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 7,646.5 | 2,284.5 | 3.35× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 88,433.3 | 26,400.0 | 3.35× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 658,766.7 | 196,566.7 | 3.35× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 4,737.5 | 1,412.5 | 3.35× faster |
| vecdot | 3 elements | 531.3 | 158.3 | 3.36× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 4,787.5 | 1,425.0 | 3.36× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 207,701.0 | 61,816.2 | 3.36× faster |
| Output reuse: greater | 8 × 3, float64 | 403.2 | 120.0 | 3.36× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 494.0 | 147.0 | 3.36× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 2,140.0 | 636.3 | 3.36× faster |
| 3D vector addition | indexed row, tuple as right operand | 614.5 | 182.7 | 3.36× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,857.7 | 551.5 | 3.37× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 42,700.0 | 12,666.7 | 3.37× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 4,779.2 | 1,416.7 | 3.37× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,339.2 | 989.7 | 3.37× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 512 × 8 | 4,766.7 | 1,412.5 | 3.37× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.37× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.37× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.37× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 800.0 | 3.37× faster |
| Output reuse: all | 512 × 3, float64 | 4,712.5 | 1,396.3 | 3.38× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 18,052.0 | 5,347.0 | 3.38× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,689,940.0 | 1,092,820.0 | 3.38× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,187.7 | 942.5 | 3.38× faster |
| Output reuse: equal | 8 × 3, float64 | 415.2 | 122.8 | 3.38× faster |
| squared distance | 1,024 elements | 1,496.4 | 442.3 | 3.38× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,084.5 | 911.0 | 3.39× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 202,820.0 | 59,880.0 | 3.39× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 478.8 | 141.2 | 3.39× faster |
| round | 1,024 elements | 881.9 | 260.1 | 3.39× faster |
| Output reuse: less | 8 × 3, float64 | 409.5 | 120.8 | 3.39× faster |
| eye | 2 × 2 | 799.2 | 235.5 | 3.39× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,450.0 | 1,900.0 | 3.39× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 15,319.8 | 4,512.5 | 3.39× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 15,130.1 | 4,456.3 | 3.40× faster |
| Contour: flatnonzero sparse | 10,000 elements | 2,700.0 | 795.0 | 3.40× faster |
| ptp | 3 elements | 1,603.2 | 472.0 | 3.40× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 23,787.5 | 7,000.0 | 3.40× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 4,870.8 | 1,433.3 | 3.40× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,604.3 | 1,060.3 | 3.40× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,816.7 | 1,416.7 | 3.40× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 42,733.3 | 12,566.7 | 3.40× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 3,094.0 | 909.7 | 3.40× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 25,100.0 | 7,375.0 | 3.40× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,850.0 | 1,425.0 | 3.40× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,279.8 | 963.5 | 3.40× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,112.2 | 914.0 | 3.41× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 615.1 | 180.6 | 3.41× faster |
| Output reuse: right shift | 8 × 3, int64 | 488.8 | 143.5 | 3.41× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 20,945.0 | 6,144.0 | 3.41× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,800.0 | 1,700.0 | 3.41× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,480.0 | 1,020.0 | 3.41× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 4,837.5 | 1,416.7 | 3.41× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 42,800.0 | 12,533.3 | 3.41× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,165.0 | 926.8 | 3.42× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 603.4 | 176.7 | 3.42× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 497.0 | 145.5 | 3.42× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,438.2 | 1,006.2 | 3.42× faster |
| 2D vector addition | indexed row, tuple as left operand | 584.1 | 170.7 | 3.42× faster |
| Array method: sum | 3 elements | 398.5 | 116.4 | 3.42× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 23,962.5 | 7,000.0 | 3.42× faster |
| flip | 1,024 elements | 393.8 | 115.0 | 3.42× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,158.0 | 922.0 | 3.43× faster |
| Array method: any | 3 elements | 819.7 | 239.3 | 3.43× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 40,433.3 | 11,800.0 | 3.43× faster |
| Output reuse: left shift | 8 × 3, int64 | 493.5 | 144.0 | 3.43× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 700.0 | 3.43× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 3,029.2 | 883.3 | 3.43× faster |
| Output reuse: less equal | 8 × 3, float64 | 413.3 | 120.5 | 3.43× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,124.2 | 910.5 | 3.43× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 5,288.0 | 1,541.0 | 3.43× faster |
| logical and: int64 / int scalar first | 576 elements | 1,292.5 | 376.5 | 3.43× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,858.8 | 541.2 | 3.43× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,640.0 | 477.5 | 3.43× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,807.0 | 4,891.0 | 3.44× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 28,723.5 | 8,356.5 | 3.44× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,068.0 | 892.2 | 3.44× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,910.4 | 845.8 | 3.44× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 752.7 | 218.8 | 3.44× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 25,337.5 | 7,362.5 | 3.44× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 20,315.5 | 5,902.5 | 3.44× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,593.0 | 4,239.1 | 3.44× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 40,400.0 | 11,733.3 | 3.44× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 40,400.0 | 11,733.3 | 3.44× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,509,480.0 | 438,340.0 | 3.44× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,641.5 | 476.5 | 3.44× faster |
| cumprod | 1,024 elements | 4,413.9 | 1,281.2 | 3.45× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,620.0 | 1,050.2 | 3.45× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,022,769.5 | 296,670.0 | 3.45× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 84,266.7 | 24,433.3 | 3.45× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 2,987.7 | 866.2 | 3.45× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 496.7 | 144.0 | 3.45× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 589.7 | 170.8 | 3.45× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,964.9 | 569.1 | 3.45× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,204.0 | 927.7 | 3.45× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,201.7 | 926.5 | 3.46× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,329.8 | 963.2 | 3.46× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,596,300.0 | 1,040,060.0 | 3.46× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 3,189.2 | 921.5 | 3.46× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,906.3 | 839.6 | 3.46× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,127.0 | 614.5 | 3.46× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,229.7 | 1,799.6 | 3.46× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,249.5 | 360.8 | 3.46× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,929.2 | 845.8 | 3.46× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,908.3 | 839.6 | 3.46× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,887.5 | 833.3 | 3.47× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 12,854.5 | 3,709.1 | 3.47× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,079.8 | 888.5 | 3.47× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,430.9 | 701.2 | 3.47× faster |
| copy | 3 elements | 350.3 | 101.0 | 3.47× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 7,586.0 | 2,185.5 | 3.47× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,808.3 | 520.8 | 3.47× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,089.5 | 889.8 | 3.47× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,902.1 | 835.4 | 3.47× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,900.0 | 4,000.0 | 3.47× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,244.5 | 933.3 | 3.48× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 3,204.6 | 921.5 | 3.48× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,095.2 | 890.0 | 3.48× faster |
| operator.matmul | 1,024 elements | 956.7 | 275.0 | 3.48× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 2,012.9 | 578.5 | 3.48× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 24,312.5 | 6,987.5 | 3.48× faster |
| flip | 3 elements | 394.3 | 113.2 | 3.48× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 3,070.8 | 881.3 | 3.48× faster |
| logical and: int64 / int scalar | 576 elements | 1,295.7 | 371.7 | 3.49× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,598.2 | 3,614.0 | 3.49× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 20,045.5 | 5,750.0 | 3.49× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 1,996.7 | 572.7 | 3.49× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 12,236.4 | 3,509.1 | 3.49× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 25,675.0 | 7,362.5 | 3.49× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,950.0 | 4,000.0 | 3.49× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,415.8 | 979.3 | 3.49× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 12,918.2 | 3,700.0 | 3.49× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 3,063.1 | 876.9 | 3.49× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 34,194.0 | 9,774.5 | 3.50× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 24,512.5 | 7,000.0 | 3.50× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 3,079.2 | 879.2 | 3.50× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,010.0 | 1,430.0 | 3.50× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,025.8 | 578.1 | 3.50× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,795.8 | 512.5 | 3.50× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 37,745.5 | 10,770.5 | 3.50× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 3,064.6 | 873.8 | 3.51× faster |
| 2D vector addition | indexed row, tuple as right operand | 599.8 | 170.8 | 3.51× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 584.8 | 166.5 | 3.51× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 25,825.0 | 7,350.0 | 3.51× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,540.0 | 721.5 | 3.52× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,382.0 | 960.0 | 3.52× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 3,090.8 | 876.9 | 3.52× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,618.7 | 4,147.7 | 3.52× faster |
| stack: rank 2, bool, column, axis=0 | 576 × 3 | 1,731.6 | 491.2 | 3.52× faster |
| flatnonzero | 3 elements | 816.5 | 231.5 | 3.53× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,354.3 | 949.3 | 3.53× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 3,101.5 | 876.9 | 3.54× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 193,551.7 | 54,723.0 | 3.54× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 2,154.0 | 609.0 | 3.54× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 2,031.0 | 574.0 | 3.54× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 2,017.0 | 570.0 | 3.54× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,092.2 | 590.6 | 3.54× faster |
| diagonal | 32 × 32 | 538.5 | 152.0 | 3.54× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 7,314.0 | 2,063.0 | 3.55× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,655,480.0 | 1,029,340.0 | 3.55× faster |
| coplanar: integer points | 10,000 elements | 66,874.0 | 18,822.3 | 3.55× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 194,900.0 | 54,820.0 | 3.56× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 113,321.7 | 31,846.0 | 3.56× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,111.7 | 874.2 | 3.56× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 868,400.0 | 243,866.7 | 3.56× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 614.7 | 172.4 | 3.57× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,644.0 | 740.7 | 3.57× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 3,252.3 | 910.8 | 3.57× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 700.0 | 3.57× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 8,158.3 | 2,283.3 | 3.57× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 3,290,860.0 | 920,580.0 | 3.57× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,600.0 | 3,800.0 | 3.58× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,800.0 | 1,900.0 | 3.58× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,356.8 | 937.8 | 3.58× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,148.8 | 879.3 | 3.58× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,341.0 | 932.2 | 3.58× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 3,145,160.0 | 877,420.0 | 3.58× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 192,030.5 | 53,550.3 | 3.59× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,189.0 | 889.0 | 3.59× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 14,000.0 | 3,900.0 | 3.59× faster |
| array equiv | 3 elements | 1,127.2 | 314.0 | 3.59× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 2,003.3 | 558.0 | 3.59× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 2,086.0 | 581.0 | 3.59× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 112,987.3 | 31,463.5 | 3.59× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 7,514.5 | 2,092.5 | 3.59× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 610,900.0 | 170,100.0 | 3.59× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 202,020.0 | 56,240.0 | 3.59× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 601.6 | 167.5 | 3.59× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 8,175.0 | 2,275.0 | 3.59× faster |
| Arguments: full like array fill | 8 × 3, float64 | 665.0 | 185.0 | 3.59× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 623.1 | 173.2 | 3.60× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 192,095.2 | 53,368.0 | 3.60× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,977.1 | 827.1 | 3.60× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 900.0 | 250.0 | 3.60× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,197.0 | 888.0 | 3.60× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 622.2 | 172.8 | 3.60× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 2,233.5 | 620.0 | 3.60× faster |
| array equal | 3 elements | 970.0 | 269.3 | 3.60× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 2,073.0 | 575.0 | 3.61× faster |
| squared length | 1,024 elements | 893.9 | 247.9 | 3.61× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 2,085.0 | 578.0 | 3.61× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 191,320.0 | 53,028.5 | 3.61× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 191,300.0 | 53,000.0 | 3.61× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,925.5 | 1,087.5 | 3.61× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 2,164.0 | 599.0 | 3.61× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,613,660.0 | 1,000,260.0 | 3.61× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 8,809.0 | 2,437.5 | 3.61× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 3,024.3 | 836.2 | 3.62× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 7,629.5 | 2,109.5 | 3.62× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,241.8 | 619.5 | 3.62× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,199.2 | 884.0 | 3.62× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,858.2 | 513.0 | 3.62× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,849.0 | 509.8 | 3.63× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,829.2 | 504.2 | 3.63× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 2,233.7 | 615.5 | 3.63× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,277.2 | 902.5 | 3.63× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,101.5 | 853.7 | 3.63× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,108.3 | 854.7 | 3.64× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,572.3 | 432.3 | 3.64× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 484.1 | 132.8 | 3.64× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 473.1 | 129.7 | 3.65× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,129.3 | 584.0 | 3.65× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 1,933.8 | 530.3 | 3.65× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 622,733.3 | 170,533.3 | 3.65× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 2,221.0 | 608.0 | 3.65× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,109.5 | 850.5 | 3.66× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,030.9 | 828.9 | 3.66× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,829.2 | 500.0 | 3.66× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,022.3 | 825.4 | 3.66× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,867.6 | 782.8 | 3.66× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 2,020.5 | 551.2 | 3.67× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,500.0 | 3.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 1,500.0 | 3.67× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,419.5 | 932.0 | 3.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,875.4 | 783.6 | 3.67× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 37,100.0 | 10,100.0 | 3.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,007.8 | 274.2 | 3.68× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 12,863.6 | 3,500.0 | 3.68× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,871.5 | 781.2 | 3.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,421.8 | 930.0 | 3.68× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 2,018.0 | 548.4 | 3.68× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,601.5 | 435.0 | 3.68× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 37,066.7 | 10,066.7 | 3.68× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 37,066.7 | 10,066.7 | 3.68× faster |
| 2D vector addition | existing row, tuple as left operand | 471.5 | 128.0 | 3.68× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 35,133.3 | 9,533.3 | 3.69× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 37,100.0 | 10,066.7 | 3.69× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,616.7 | 981.2 | 3.69× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,007.8 | 544.5 | 3.69× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,535.0 | 958.5 | 3.69× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 8,150.0 | 2,208.3 | 3.69× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,787.8 | 1,026.0 | 3.69× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 35,200.0 | 9,533.3 | 3.69× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 35,200.0 | 9,533.3 | 3.69× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,024.2 | 277.3 | 3.69× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,513.5 | 680.3 | 3.69× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 35,233.3 | 9,533.3 | 3.70× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 84,166.7 | 22,733.3 | 3.70× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 495.8 | 133.9 | 3.70× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 3,723.0 | 1,005.5 | 3.70× faster |
| clip | 1,024 elements | 2,086.3 | 563.0 | 3.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,895.7 | 781.3 | 3.71× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,373.8 | 640.0 | 3.71× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 3,912.0 | 1,054.0 | 3.71× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,613.5 | 973.3 | 3.71× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 8,200.0 | 2,208.3 | 3.71× faster |
| 2D vector cross product | pre-existing rows | 372.9 | 100.4 | 3.71× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,465.2 | 663.7 | 3.71× faster |
| 3D vector subtraction | existing row, tuple as left operand | 507.8 | 136.6 | 3.72× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 617,133.3 | 165,833.3 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,462.2 | 929.0 | 3.73× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,030.9 | 276.2 | 3.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,451.0 | 924.5 | 3.73× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 121,465.3 | 32,513.8 | 3.74× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,854.6 | 495.9 | 3.74× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,967.0 | 525.8 | 3.74× faster |
| diff | 1,024 elements | 1,609.8 | 430.3 | 3.74× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,435.0 | 650.0 | 3.75× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 87,433.3 | 23,333.3 | 3.75× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,792.5 | 1,008.2 | 3.76× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 2,037.5 | 541.4 | 3.76× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 15,668.5 | 4,160.5 | 3.77× faster |
| 2D vector subtraction | existing row, tuple as left operand | 476.3 | 126.4 | 3.77× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,518,220.0 | 932,600.0 | 3.77× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 3,933,960.0 | 1,042,360.0 | 3.77× faster |
| Output reuse: mean | 512 × 3, float64 | 5,398.5 | 1,429.5 | 3.78× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 6,351.0 | 1,681.5 | 3.78× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 534,300.0 | 141,420.0 | 3.78× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 79,466.7 | 21,033.3 | 3.78× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 511.7 | 135.4 | 3.78× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 6,354.0 | 1,680.0 | 3.78× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,852.1 | 489.6 | 3.78× faster |
| distance | 1,024 elements | 1,917.5 | 506.8 | 3.78× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,840.0 | 1,015.0 | 3.78× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 1,782.0 | 471.0 | 3.78× faster |
| Array method: all | 1,024 elements | 1,260.4 | 333.0 | 3.79× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,858.8 | 490.7 | 3.79× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,972.2 | 520.6 | 3.79× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 142,833.3 | 37,700.0 | 3.79× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,588.8 | 947.0 | 3.79× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 6,778.5 | 1,788.0 | 3.79× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,583.0 | 945.0 | 3.79× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,117.2 | 294.5 | 3.79× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 462.7 | 121.9 | 3.80× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 207,161.5 | 54,570.0 | 3.80× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 122,013.3 | 32,134.7 | 3.80× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 1,993.0 | 524.7 | 3.80× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 2,975.4 | 783.1 | 3.80× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,962.5 | 779.2 | 3.80× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 13,936.4 | 3,663.6 | 3.80× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,546.2 | 669.2 | 3.80× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,118.4 | 556.6 | 3.81× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,900.0 | 499.0 | 3.81× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 344,700.0 | 90,466.7 | 3.81× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 3,818.0 | 1,001.5 | 3.81× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 4,040.0 | 1,059.0 | 3.81× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 2,197.0 | 575.2 | 3.82× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 2,973.8 | 778.5 | 3.82× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 1,998.3 | 523.0 | 3.82× faster |
| Array protocol: iter | 3 int64 elements | 410.0 | 107.2 | 3.82× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,485.0 | 650.0 | 3.82× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,114.8 | 553.1 | 3.82× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 205,929.5 | 53,827.3 | 3.83× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 4,034.5 | 1,054.5 | 3.83× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,400.0 | 1,150.0 | 3.83× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 3,833.0 | 1,001.5 | 3.83× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,262.9 | 329.9 | 3.83× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 2,075.0 | 542.0 | 3.83× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,663.0 | 1,996.8 | 3.84× faster |
| 3D vector addition | existing row, tuple as left operand | 493.1 | 128.3 | 3.84× faster |
| rollaxis | 16 × 64 | 546.8 | 142.2 | 3.84× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,207.8 | 574.2 | 3.84× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,941.3 | 1,024.5 | 3.85× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 2,972.3 | 772.3 | 3.85× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,219.9 | 575.8 | 3.86× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 2,970.8 | 769.2 | 3.86× faster |
| interp | 3 elements | 715.0 | 185.0 | 3.86× faster |
| rollaxis | 1 × 3 | 550.0 | 142.2 | 3.87× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 2,122.0 | 548.0 | 3.87× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,147.5 | 554.5 | 3.87× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 202,561.0 | 52,264.2 | 3.88× faster |
| Arguments: full array fill | 512 × 3, float64 | 1,940.0 | 500.0 | 3.88× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 482.8 | 124.4 | 3.88× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 20,537.5 | 5,287.5 | 3.88× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 487.2 | 125.2 | 3.89× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 204,473.0 | 52,512.7 | 3.89× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 1,799.0 | 462.0 | 3.89× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 2,232.0 | 573.0 | 3.90× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 6,542.5 | 1,679.0 | 3.90× faster |
| take | 3 elements | 647.7 | 166.0 | 3.90× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,115.0 | 542.0 | 3.90× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 2,127.0 | 545.0 | 3.90× faster |
| nanmax | 1,024 elements, finite/NaN | 2,104.8 | 539.2 | 3.90× faster |
| interp.unordered | 3 elements | 715.2 | 183.3 | 3.90× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 86,666.7 | 22,200.0 | 3.90× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,051.2 | 269.1 | 3.91× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,346.2 | 599.7 | 3.91× faster |
| 2D vector subtraction | existing row, tuple as right operand | 481.3 | 123.0 | 3.91× faster |
| 3D vector addition | existing row, tuple as right operand | 489.6 | 125.1 | 3.92× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 1,931.8 | 493.2 | 3.92× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,908.0 | 487.0 | 3.92× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 2,063.8 | 526.7 | 3.92× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 2,097.0 | 535.0 | 3.92× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 7,881.0 | 2,009.5 | 3.92× faster |
| identity | 32 × 32 | 1,462.0 | 372.5 | 3.92× faster |
| 2D vector addition | existing row, tuple as right operand | 478.8 | 121.9 | 3.93× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 26,555.0 | 6,750.0 | 3.93× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 319,266.7 | 81,066.7 | 3.94× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,111.0 | 536.0 | 3.94× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,154.0 | 293.0 | 3.94× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 2,147.0 | 545.0 | 3.94× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,828.0 | 464.0 | 3.94× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,520.0 | 6,730.0 | 3.94× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 180,535.5 | 45,784.2 | 3.94× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 6,605.5 | 1,675.0 | 3.94× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,122.0 | 538.0 | 3.94× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,251.5 | 317.2 | 3.94× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,309.8 | 839.0 | 3.94× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 2,466.0 | 625.0 | 3.95× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 82,200.0 | 20,833.3 | 3.95× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,743.8 | 441.7 | 3.95× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 19,416.7 | 4,916.7 | 3.95× faster |
| nanmin | 1,024 elements, finite/NaN | 2,010.3 | 509.0 | 3.95× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 82,300.0 | 20,833.3 | 3.95× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,600.0 | 4,200.0 | 3.95× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 7,814.3 | 1,976.2 | 3.95× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,144.0 | 542.0 | 3.96× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 8,104.8 | 2,047.6 | 3.96× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,988.5 | 1,007.5 | 3.96× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 7,842.9 | 1,981.0 | 3.96× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 19,533.3 | 4,933.3 | 3.96× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,722.8 | 435.1 | 3.96× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,068.4 | 269.5 | 3.96× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 181,095.8 | 45,658.5 | 3.97× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 8,104.8 | 2,042.9 | 3.97× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 7,900.0 | 1,990.5 | 3.97× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 385,533.3 | 97,100.0 | 3.97× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 184,199.7 | 46,389.7 | 3.97× faster |
| unique: return index | 512 elements | 14,235.0 | 3,585.0 | 3.97× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 340,200.0 | 85,666.7 | 3.97× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 2,153.6 | 542.3 | 3.97× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,320.0 | 584.0 | 3.97× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,589.2 | 400.0 | 3.97× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 121,403.3 | 30,500.2 | 3.98× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 181,839.7 | 45,675.0 | 3.98× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 7,947.6 | 1,995.2 | 3.98× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 512 × 32 | 20,650.0 | 5,183.3 | 3.98× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 2,507.0 | 628.5 | 3.99× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 121,212.5 | 30,341.0 | 4.00× faster |
| 3D vector subtraction | existing row, tuple as right operand | 504.6 | 126.3 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,400.0 | 1,100.0 | 4.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,200.0 | 4.00× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 1,805.0 | 451.0 | 4.00× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 7,952.4 | 1,985.7 | 4.00× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 512 × 32 | 20,766.7 | 5,183.3 | 4.01× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 122,004.0 | 30,450.5 | 4.01× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,816.5 | 952.5 | 4.01× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 186,866.7 | 46,600.0 | 4.01× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 2,307.0 | 575.0 | 4.01× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,050.0 | 4,000.0 | 4.01× faster |
| nonzero | 1,024 elements | 2,990.7 | 745.0 | 4.01× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 19,816.7 | 4,933.3 | 4.02× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 19,683.3 | 4,900.0 | 4.02× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 7,125.0 | 1,772.0 | 4.02× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,918.0 | 477.0 | 4.02× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,700.0 | 3,900.0 | 4.03× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 191,580.5 | 47,582.0 | 4.03× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 193,039.0 | 47,940.5 | 4.03× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 512 × 32 | 20,883.3 | 5,183.3 | 4.03× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 122,160.0 | 30,320.3 | 4.03× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 512 × 32 | 19,966.7 | 4,950.0 | 4.03× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,710.0 | 1,415.0 | 4.04× faster |
| ix | 1,024 elements | 1,674.2 | 414.4 | 4.04× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 2,018.0 | 499.5 | 4.04× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 2,007.2 | 496.5 | 4.04× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 2,160.0 | 534.0 | 4.04× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,043.0 | 257.8 | 4.05× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,931.3 | 477.0 | 4.05× faster |
| Contour: flatnonzero sparse | 4,096 elements | 1,637.5 | 404.2 | 4.05× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,375.0 | 6,750.0 | 4.06× faster |
| hstack | 1,024 elements | 1,701.6 | 419.5 | 4.06× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,463.8 | 360.8 | 4.06× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 123,104.2 | 30,328.5 | 4.06× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 183,766.7 | 45,266.7 | 4.06× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,360.0 | 335.0 | 4.06× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,760.0 | 6,835.0 | 4.06× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,778.2 | 929.5 | 4.06× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 188,786.0 | 46,438.5 | 4.07× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,892.2 | 49,414.0 | 4.07× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 270,966.7 | 66,600.0 | 4.07× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 19,800.0 | 4,862.5 | 4.07× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 18,120.5 | 4,447.5 | 4.07× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 19,612.5 | 4,812.5 | 4.08× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,198.0 | 293.5 | 4.08× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 19,800.0 | 4,850.0 | 4.08× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 19,662.5 | 4,812.5 | 4.09× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,850.0 | 2,900.0 | 4.09× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 1,819.0 | 445.0 | 4.09× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,115.6 | 1,738.7 | 4.09× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 76,533.3 | 18,700.0 | 4.09× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,818.0 | 444.0 | 4.09× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 19,525.0 | 4,762.5 | 4.10× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 76,566.7 | 18,666.7 | 4.10× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 19,587.5 | 4,775.0 | 4.10× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,000.0 | 3,900.0 | 4.10× faster |
| stack | 1,024 elements | 2,040.1 | 497.2 | 4.10× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,782.0 | 921.5 | 4.10× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 17,800.0 | 4,333.3 | 4.11× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 19,825.0 | 4,825.0 | 4.11× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,260.0 | 550.0 | 4.11× faster |
| unique: return index | 8 elements | 3,165.0 | 770.0 | 4.11× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 517.1 | 125.7 | 4.11× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 19,650.0 | 4,775.0 | 4.12× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 76,833.3 | 18,666.7 | 4.12× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 584.5 | 142.0 | 4.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,000.0 | 1,700.0 | 4.12× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 76,600.0 | 18,600.0 | 4.12× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 205,175.3 | 49,789.5 | 4.12× faster |
| argsort | 3 elements, non-monotonic | 796.7 | 193.3 | 4.12× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 9,577.3 | 2,322.5 | 4.12× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 9,350.0 | 2,266.7 | 4.13× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 18,470.0 | 4,475.0 | 4.13× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,805.5 | 921.5 | 4.13× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 192,755.5 | 46,661.3 | 4.13× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 181,488.8 | 43,910.3 | 4.13× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,315.0 | 560.0 | 4.13× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,065.0 | 740.0 | 4.14× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,160.0 | 280.0 | 4.14× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 512 × 128 | 76,833.3 | 18,533.3 | 4.15× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 1,707.5 | 411.8 | 4.15× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,999.7 | 482.0 | 4.15× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 317,633.3 | 76,533.3 | 4.15× faster |
| Arguments: index range | 512 × 3, float64 | 18,760.0 | 4,520.0 | 4.15× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 2,329.5 | 561.2 | 4.15× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 206,131.0 | 49,582.2 | 4.16× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 512 × 128 | 76,966.7 | 18,500.0 | 4.16× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 1,984.0 | 476.5 | 4.16× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 171,833.3 | 41,266.7 | 4.16× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 76,900.0 | 18,466.7 | 4.16× faster |
| Arguments: full dtype | 8 × 3, int64 | 739.5 | 177.5 | 4.17× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 3,171,900.0 | 761,140.0 | 4.17× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 127,202.8 | 30,509.0 | 4.17× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,135.0 | 6,745.0 | 4.17× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 76,900.0 | 18,433.3 | 4.17× faster |
| Output reuse: std | 512 × 3, float64 | 13,958.5 | 3,345.3 | 4.17× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 190,369.5 | 45,614.7 | 4.17× faster |
| Arguments: index range | 8 × 3, float64 | 1,305.2 | 312.7 | 4.17× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,150.0 | 4.17× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 19,900.0 | 4,766.7 | 4.17× faster |
| broadcast arrays | 3 elements | 943.0 | 225.8 | 4.18× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,925.0 | 3,330.0 | 4.18× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,500.0 | 2,750.0 | 4.18× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 71,800.0 | 17,166.7 | 4.18× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 3,763.0 | 899.0 | 4.19× faster |
| Array protocol: repr | 1,024 int64 elements | 16,410.0 | 3,919.3 | 4.19× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,350.0 | 800.0 | 4.19× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,435.0 | 3,445.0 | 4.19× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 205,163.7 | 48,945.3 | 4.19× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 39,966.7 | 9,533.3 | 4.19× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 20,966.7 | 5,000.0 | 4.19× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,270.2 | 1,256.1 | 4.20× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,752.6 | 417.5 | 4.20× faster |
| broadcast arrays | 1,024 elements | 956.3 | 227.8 | 4.20× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,385.0 | 6,760.0 | 4.20× faster |
| ix | 3 elements | 1,670.8 | 397.8 | 4.20× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 56,600.0 | 13,466.7 | 4.20× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 2,623.0 | 624.0 | 4.20× faster |
| Arguments: full like array fill | 512 × 3, float64 | 2,060.0 | 490.0 | 4.20× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,430.0 | 340.0 | 4.21× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 40,100.0 | 9,533.3 | 4.21× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,270.2 | 1,252.6 | 4.21× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,496.9 | 355.4 | 4.21× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 450.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 450.0 | 4.22× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 270,733.3 | 64,100.0 | 4.22× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 9,366.7 | 2,216.7 | 4.23× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,926.0 | 928.0 | 4.23× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 40,066.7 | 9,466.7 | 4.23× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 38,666.7 | 9,133.3 | 4.23× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,256,300.0 | 296,720.0 | 4.23× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 56,933.3 | 13,433.3 | 4.24× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 56,800.0 | 13,400.0 | 4.24× faster |
| Output reuse: var | 512 × 3, float64 | 13,444.0 | 3,171.0 | 4.24× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 40,166.7 | 9,466.7 | 4.24× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 5,570.2 | 1,312.5 | 4.24× faster |
| argmin | 3 elements | 709.0 | 167.0 | 4.25× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,615.0 | 6,740.0 | 4.25× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 56,766.7 | 13,366.7 | 4.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected true division | 48 × 64 int64, reversed, scalar 17 | 3,400.0 | 800.0 | 4.25× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 32,140.0 | 7,560.0 | 4.25× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 28,835.0 | 6,770.0 | 4.26× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 167,552.5 | 39,325.5 | 4.26× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 189,499.0 | 44,458.3 | 4.26× faster |
| cumsum | 1,024 elements | 4,299.0 | 1,007.3 | 4.27× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 191,744.5 | 44,911.2 | 4.27× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,094.7 | 1,191.2 | 4.28× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 36,666.7 | 8,566.7 | 4.28× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 7,672.5 | 1,792.5 | 4.28× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 56,566.7 | 13,200.0 | 4.29× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,212.7 | 282.7 | 4.29× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,149.0 | 4,231.0 | 4.29× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,360.0 | 550.0 | 4.29× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 1,631.0 | 380.0 | 4.29× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 15,727.3 | 3,663.6 | 4.29× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 181,617.7 | 42,299.0 | 4.29× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 56,833.3 | 13,233.3 | 4.29× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 56,700.0 | 13,200.0 | 4.30× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 56,566.7 | 13,166.7 | 4.30× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 18,766.7 | 4,366.7 | 4.30× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,235.0 | 520.0 | 4.30× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 183,707.5 | 42,726.3 | 4.30× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 220,881.5 | 51,339.5 | 4.30× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 191,687.3 | 44,434.5 | 4.31× faster |
| full like | 3 elements | 728.5 | 168.7 | 4.32× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 2,509.2 | 581.0 | 4.32× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,373.7 | 1,243.9 | 4.32× faster |
| argmax | 3 elements | 704.8 | 163.0 | 4.32× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 19,149.5 | 4,422.5 | 4.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,747.7 | 634.4 | 4.33× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 173,433.3 | 40,033.3 | 4.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,755.0 | 405.0 | 4.33× faster |
| Arguments: eye dtype | 8 × 3, int64 | 1,142.8 | 263.5 | 4.34× faster |
| Output reuse: amin | 512 × 3, float64 | 9,348.3 | 2,154.0 | 4.34× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 106,760.0 | 24,580.0 | 4.34× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 637,180.0 | 146,660.0 | 4.34× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,847.9 | 425.0 | 4.35× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 163,333.3 | 37,500.0 | 4.36× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 1,307,560.0 | 300,080.0 | 4.36× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 110,852.0 | 25,403.0 | 4.36× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 135,700.0 | 31,066.7 | 4.37× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,692.7 | 616.0 | 4.37× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 112,345.0 | 25,675.0 | 4.38× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 23,912.5 | 5,462.5 | 4.38× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 183,840.5 | 41,966.0 | 4.38× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 495.0 | 4.38× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 2,483.0 | 566.0 | 4.39× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 4,771.9 | 1,087.7 | 4.39× faster |
| identity | 2 × 2 | 1,134.2 | 258.5 | 4.39× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,850.0 | 2,700.0 | 4.39× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,430.9 | 325.8 | 4.39× faster |
| Arguments: full like dtype | 8 × 3, int64 | 929.5 | 211.5 | 4.39× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 4,921.1 | 1,119.3 | 4.40× faster |
| flatnonzero | 1,024 elements | 3,382.8 | 769.0 | 4.40× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 203,429.0 | 46,216.5 | 4.40× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,302.0 | 522.5 | 4.41× faster |
| inner | 3 elements | 544.5 | 123.5 | 4.41× faster |
| Arguments: std correction | 512 × 3, float64 | 14,385.0 | 3,260.0 | 4.41× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 4,770.2 | 1,080.7 | 4.41× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 576 × 3 | 4,786.0 | 1,084.2 | 4.41× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 379,366.7 | 85,933.3 | 4.41× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 4,931.6 | 1,115.8 | 4.42× faster |
| around | 3 elements | 733.2 | 165.8 | 4.42× faster |
| integer operator.matmul | 3 elements, int64 | 499.7 | 112.9 | 4.43× faster |
| broadcast shapes | 1,024 elements | 925.0 | 209.0 | 4.43× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 205,769.3 | 46,474.2 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 576 × 3 | 4,757.9 | 1,073.7 | 4.43× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 204,706.5 | 46,186.5 | 4.43× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 4,940.4 | 1,114.0 | 4.43× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 180,536.5 | 40,676.5 | 4.44× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 163,366.7 | 36,800.0 | 4.44× faster |
| 2D vector dot product | pre-existing rows | 418.6 | 94.1 | 4.45× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,540.0 | 570.0 | 4.46× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 180,832.0 | 40,541.5 | 4.46× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 12,950.0 | 2,900.0 | 4.47× faster |
| 3D vector dot product | pre-existing rows | 418.8 | 93.8 | 4.47× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 4,929.8 | 1,103.5 | 4.47× faster |
| Arguments: var correction | 512 × 3, float64 | 13,815.0 | 3,090.0 | 4.47× faster |
| argmax | 1,024 elements | 1,402.7 | 313.7 | 4.47× faster |
| diff | 3 elements | 1,341.7 | 300.0 | 4.47× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 104,660.0 | 23,400.0 | 4.47× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 69,033.3 | 15,433.3 | 4.47× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 203,605.0 | 45,517.0 | 4.47× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 192,513.8 | 43,012.0 | 4.48× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 197,847.0 | 44,197.5 | 4.48× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 206,459.2 | 46,111.0 | 4.48× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,150.0 | 480.0 | 4.48× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 853.8 | 190.5 | 4.48× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 576 × 3 | 4,812.3 | 1,073.7 | 4.48× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 4,784.2 | 1,066.7 | 4.49× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 5,091.2 | 1,135.1 | 4.49× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 5,084.2 | 1,133.3 | 4.49× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 4,770.2 | 1,063.2 | 4.49× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 5,050.0 | 1,125.0 | 4.49× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,055.0 | 235.0 | 4.49× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 202,507.2 | 45,101.2 | 4.49× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 23,687.5 | 5,275.0 | 4.49× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 203,259.3 | 45,252.5 | 4.49× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 191,992.8 | 42,728.7 | 4.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,305.2 | 735.5 | 4.49× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 188,229.7 | 41,835.3 | 4.50× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,150.0 | 700.0 | 4.50× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 23,737.5 | 5,275.0 | 4.50× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 202,619.0 | 45,013.0 | 4.50× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 598,080.0 | 132,840.0 | 4.50× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,364.8 | 5,855.7 | 4.50× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 5,078.9 | 1,126.3 | 4.51× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 192,935.0 | 42,783.0 | 4.51× faster |
| Array method: all | 3 elements | 711.5 | 157.7 | 4.51× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 23,600.0 | 5,225.0 | 4.52× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 1,676.0 | 371.0 | 4.52× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 207,050.5 | 45,820.8 | 4.52× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 739,820.0 | 163,520.0 | 4.52× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 203,462.5 | 44,965.0 | 4.52× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 5,093.0 | 1,124.6 | 4.53× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,268.0 | 5,798.5 | 4.53× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 188,459.7 | 41,598.8 | 4.53× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 11,011.7 | 2,428.3 | 4.53× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 102,300.0 | 22,520.0 | 4.54× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 23,575.0 | 5,187.5 | 4.54× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 681,520.0 | 149,900.0 | 4.55× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,203,440.0 | 264,600.0 | 4.55× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 23,725.0 | 5,212.5 | 4.55× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,374.2 | 301.7 | 4.56× faster |
| Arguments: ones like shape | 8 × 3, float64 | 882.0 | 193.5 | 4.56× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 3,176,260.0 | 696,640.0 | 4.56× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 192,796.5 | 42,260.5 | 4.56× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 204,892.0 | 44,903.0 | 4.56× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,780.0 | 390.0 | 4.56× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| Output reuse: stack | 512 × 3, float64 | 4,558.5 | 996.0 | 4.58× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,200.0 | 4.58× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 190,987.7 | 41,649.3 | 4.59× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 269,733.3 | 58,800.0 | 4.59× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 1,263,460.0 | 274,700.0 | 4.60× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 214,443.2 | 46,580.0 | 4.60× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 115,944.0 | 25,170.3 | 4.61× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 13,182.3 | 2,860.8 | 4.61× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,799.6 | 607.4 | 4.61× faster |
| full | 3 elements | 560.3 | 121.5 | 4.61× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 110,840.0 | 24,020.0 | 4.61× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,620.3 | 350.5 | 4.62× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 18,033.3 | 3,900.0 | 4.62× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 117,384.5 | 25,327.3 | 4.63× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,020.0 | 220.0 | 4.64× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,801.6 | 603.9 | 4.64× faster |
| Contour: flatnonzero sparse | 2,048 elements | 1,262.9 | 272.2 | 4.64× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,189,680.0 | 256,300.0 | 4.64× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 9,366.7 | 2,016.7 | 4.64× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 9,533.3 | 2,050.0 | 4.65× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 4,621.5 | 993.0 | 4.65× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,749.6 | 590.6 | 4.66× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 7,275.0 | 1,562.5 | 4.66× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 44,266.7 | 9,500.0 | 4.66× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 43,966.7 | 9,433.3 | 4.66× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 185,657.7 | 39,822.2 | 4.66× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,414.5 | 38,473.8 | 4.66× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 35,480.0 | 7,600.0 | 4.67× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 4,427.5 | 948.0 | 4.67× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 576,060.0 | 123,240.0 | 4.67× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 359,433.3 | 76,766.7 | 4.68× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 1,264,280.0 | 270,000.0 | 4.68× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 182,337.2 | 38,937.7 | 4.68× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,734.0 | 583.2 | 4.69× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,884.8 | 615.2 | 4.69× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 115,130.5 | 24,547.0 | 4.69× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,245.0 | 3,250.0 | 4.69× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 4,502.0 | 959.5 | 4.69× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,645.3 | 350.5 | 4.69× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 512 × 64 | 44,133.3 | 9,400.0 | 4.70× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 44,500.0 | 9,466.7 | 4.70× faster |
| mean: empty rows | 576 elements | 4,239.7 | 901.7 | 4.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 973.7 | 206.5 | 4.72× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 10,680.2 | 2,264.2 | 4.72× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 5,075.0 | 1,075.0 | 4.72× faster |
| dot | 3 elements | 420.8 | 89.1 | 4.72× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 9,366.7 | 1,983.3 | 4.72× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 18,733.3 | 3,966.7 | 4.72× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 183,345.2 | 38,811.7 | 4.72× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 173,066.7 | 36,633.3 | 4.72× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,327.7 | 281.0 | 4.73× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 112,992.5 | 23,890.3 | 4.73× faster |
| meshgrid | two 32-element vectors | 8,244.2 | 1,742.5 | 4.73× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 173,033.3 | 36,566.7 | 4.73× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 17,200.0 | 3,633.3 | 4.73× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 3,223.8 | 681.0 | 4.73× faster |
| rad2deg | 1,024 elements | 1,225.0 | 258.6 | 4.74× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 17,266.7 | 3,633.3 | 4.75× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 7,250.0 | 1,525.0 | 4.75× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 115,509.7 | 24,293.0 | 4.75× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,701.0 | 568.0 | 4.76× faster |
| Output reuse: nanmax | 512 × 3, float64 | 10,038.0 | 2,110.8 | 4.76× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 107,980.0 | 22,700.0 | 4.76× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 4,582.0 | 963.0 | 4.76× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 180,434.0 | 37,894.2 | 4.76× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 4,484.5 | 940.0 | 4.77× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 19,900.0 | 4,166.7 | 4.78× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 112,741.5 | 23,581.7 | 4.78× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,886.7 | 37,389.0 | 4.78× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 20,933.3 | 4,366.7 | 4.79× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 10,500.0 | 2,190.0 | 4.79× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,775.0 | 370.0 | 4.80× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 33,433.3 | 6,966.7 | 4.80× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 713,940.0 | 148,700.0 | 4.80× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 181,241.8 | 37,747.7 | 4.80× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 113,891.7 | 23,709.8 | 4.80× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 10,290.0 | 2,140.0 | 4.81× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 106,777.8 | 22,153.5 | 4.82× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,119.5 | 2,513.0 | 4.82× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,110.0 | 230.0 | 4.83× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 182,692.8 | 37,829.5 | 4.83× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,535.9 | 731.6 | 4.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| Arguments: full like shape | 8 × 3, float64 | 928.0 | 192.0 | 4.83× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,800.0 | 579.2 | 4.83× faster |
| Output reuse: nanmin | 512 × 3, float64 | 10,154.2 | 2,100.2 | 4.83× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,804.2 | 579.2 | 4.84× faster |
| Array protocol: contains | 1,024 int64 elements | 1,273.4 | 262.7 | 4.85× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 4,922.8 | 1,014.0 | 4.85× faster |
| 2D reflected true division | 48 × 64 int64, contiguous, scalar 17 | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| Arguments: ones dtype | 8 × 3, int64 | 666.0 | 137.0 | 4.86× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 9,083.3 | 1,866.7 | 4.87× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 13,595.0 | 2,790.0 | 4.87× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 114,493.0 | 23,492.2 | 4.87× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 6,970.0 | 1,430.0 | 4.87× faster |
| argmin | 1,024 elements | 1,219.0 | 250.0 | 4.88× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,930.0 | 3,060.0 | 4.88× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 7,576.2 | 1,552.4 | 4.88× faster |
| broadcast shapes | 3 elements | 907.0 | 185.5 | 4.89× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 38,666.7 | 7,900.0 | 4.89× faster |
| round | 3 elements | 617.6 | 126.1 | 4.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,450.0 | 500.0 | 4.90× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,232.7 | 5,146.1 | 4.90× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 7,590.5 | 1,547.6 | 4.90× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,737.9 | 557.4 | 4.91× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 650.0 | 4.92× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 36,700.0 | 7,433.3 | 4.94× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 3,033.3 | 614.3 | 4.94× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,896,100.0 | 584,960.0 | 4.95× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 3,237,160.0 | 653,520.0 | 4.95× faster |
| Output reuse: stack | 8 × 3, float64 | 1,658.3 | 334.8 | 4.95× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 4,889.5 | 987.0 | 4.95× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,492.5 | 703.7 | 4.96× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,488.8 | 702.0 | 4.97× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 7,981.0 | 1,604.8 | 4.97× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 7,628.6 | 1,533.3 | 4.98× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 4,931.6 | 991.2 | 4.98× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 4,966.7 | 998.2 | 4.98× faster |
| deg2rad | 1,024 elements | 1,291.9 | 259.2 | 4.98× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 270,533.3 | 54,266.7 | 4.99× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 68,133.3 | 13,666.7 | 4.99× faster |
| outer | 1,024 elements | 6,962.5 | 1,396.5 | 4.99× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 135,500.0 | 27,133.3 | 4.99× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 400.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| operator.matmul | 3 elements | 525.2 | 104.8 | 5.01× faster |
| degrees | 1,024 elements | 1,294.4 | 258.1 | 5.02× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 135,833.3 | 27,066.7 | 5.02× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,475,560.0 | 891,620.0 | 5.02× faster |
| array | 1,024 elements | 21,047.0 | 4,188.7 | 5.02× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 5,436.4 | 1,081.8 | 5.03× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 71,766.7 | 14,266.7 | 5.03× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,431.6 | 1,077.2 | 5.04× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 33,466.7 | 6,633.3 | 5.05× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 3,025.0 | 599.0 | 5.05× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,920.0 | 380.0 | 5.05× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 999,300.7 | 197,667.2 | 5.06× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 4,964.9 | 980.7 | 5.06× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 5,003.5 | 987.7 | 5.07× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,770.0 | 743.0 | 5.07× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 7,250.0 | 1,425.0 | 5.09× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,368.0 | 858.0 | 5.09× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,845.5 | 362.5 | 5.09× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 5,003.5 | 980.7 | 5.10× faster |
| Output reuse: clip | 8 × 3, float64 | 1,357.8 | 265.7 | 5.11× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,300.0 | 450.0 | 5.11× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,300.0 | 450.0 | 5.11× faster |
| Arguments: isclose atol | 512 × 3, float64 | 11,965.0 | 2,340.0 | 5.11× faster |
| all | 1,024 elements | 1,714.6 | 334.5 | 5.13× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,607,680.0 | 313,400.0 | 5.13× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 5,463.6 | 1,063.6 | 5.14× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,845.7 | 358.2 | 5.15× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 3,801,360.0 | 735,640.0 | 5.17× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,466.7 | 1,057.9 | 5.17× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 12,205.0 | 2,360.0 | 5.17× faster |
| stack | 3 elements | 1,441.9 | 278.6 | 5.17× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,950.0 | 2,500.0 | 5.18× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,700.0 | 1,100.0 | 5.18× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 5,058.3 | 975.0 | 5.19× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 274,469.8 | 52,886.3 | 5.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,085.0 | 400.0 | 5.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,800.0 | 2,450.0 | 5.22× faster |
| radians | 1,024 elements | 1,288.4 | 246.6 | 5.23× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 1,841.5 | 351.5 | 5.24× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,701.8 | 706.0 | 5.24× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,810.0 | 345.0 | 5.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 400.0 | 5.25× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,373,400.0 | 642,280.0 | 5.25× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,728.5 | 709.5 | 5.26× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,375.0 | 832.0 | 5.26× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 5,050.0 | 958.3 | 5.27× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 14,966.0 | 2,833.0 | 5.28× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,754.5 | 706.0 | 5.32× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,726.8 | 700.7 | 5.32× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,300.0 | 2,500.0 | 5.32× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,300.0 | 2,500.0 | 5.32× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,607.3 | 302.0 | 5.32× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 7,262.5 | 1,362.5 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,400.0 | 450.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| Arguments: allclose atol | 512 × 3, float64 | 13,360.0 | 2,500.0 | 5.34× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 498,648.0 | 93,298.8 | 5.34× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 403,480.0 | 75,380.0 | 5.35× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 13,370.0 | 2,490.0 | 5.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,150.0 | 400.0 | 5.37× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,647.8 | 306.3 | 5.38× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 15,930.0 | 2,955.0 | 5.39× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,863.0 | 345.5 | 5.39× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,959,320.0 | 918,060.0 | 5.40× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 28,325.0 | 5,237.5 | 5.41× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 28,475.0 | 5,262.5 | 5.41× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,822.5 | 704.7 | 5.42× faster |
| integer divide | 3 elements, int64 | 639.7 | 117.8 | 5.43× faster |
| matmul | 3 elements | 501.7 | 92.3 | 5.43× faster |
| hstack | 3 elements | 1,112.9 | 204.7 | 5.44× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,005.3 | 1,286.2 | 5.45× faster |
| integer true divide | 3 elements, int64 | 646.1 | 118.6 | 5.45× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 594,303.2 | 109,031.0 | 5.45× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,018.8 | 370.3 | 5.45× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,363.5 | 249.2 | 5.47× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 184,900.0 | 33,780.0 | 5.47× faster |
| indices | 32 × 32 | 2,720.2 | 496.7 | 5.48× faster |
| Output reuse: amax | 512 × 3, float64 | 9,359.0 | 1,704.8 | 5.49× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 37,390.2 | 6,801.0 | 5.50× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 4,379.0 | 796.5 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 400.0 | 5.50× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 200.0 | 5.50× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 200.0 | 5.50× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,925.0 | 350.0 | 5.50× faster |
| zeros like: dtype=float | 512 elements | 990.0 | 180.0 | 5.50× faster |
| Array method: any | 1,024 elements | 1,319.3 | 239.7 | 5.50× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,930.0 | 350.0 | 5.51× faster |
| Output reuse: radians | 512 × 3, float64 | 1,637.5 | 295.7 | 5.54× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 185,760.0 | 33,540.0 | 5.54× faster |
| clip | 3 elements | 1,397.3 | 252.3 | 5.54× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,721.5 | 671.5 | 5.54× faster |
| Arguments: unique options | 512 elements | 21,355.0 | 3,850.0 | 5.55× faster |
| zeros like: dtype=int | 512 elements | 1,000.0 | 180.0 | 5.56× faster |
| Array method: mean | 1,024 elements | 1,688.3 | 303.5 | 5.56× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 115,260.0 | 20,660.0 | 5.58× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,540.5 | 276.0 | 5.58× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,340.0 | 240.0 | 5.58× faster |
| moveaxis | 16 × 64 | 1,807.5 | 323.2 | 5.59× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 284,788.0 | 50,901.7 | 5.59× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,040.2 | 363.7 | 5.61× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,545.7 | 275.2 | 5.62× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 738,084.2 | 131,254.8 | 5.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,250.0 | 400.0 | 5.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 3,943.0 | 700.7 | 5.63× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,827.0 | 676.5 | 5.66× faster |
| zeros like | 1,024 elements | 918.8 | 162.3 | 5.66× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 19,112.5 | 3,375.0 | 5.66× faster |
| moveaxis | 1 × 3 | 1,828.8 | 322.8 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 20,150.0 | 3,550.0 | 5.68× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 20,175.0 | 3,550.0 | 5.68× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 734,498.3 | 129,166.7 | 5.69× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 19,125.0 | 3,350.0 | 5.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 350.0 | 5.71× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 16,396.7 | 2,868.8 | 5.72× faster |
| sum | 1,024 elements | 1,235.0 | 215.8 | 5.72× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 2,976.9 | 516.9 | 5.76× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,834.8 | 318.5 | 5.76× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 310.0 | 5.77× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 310.0 | 5.77× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,845.3 | 319.5 | 5.78× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,462.1 | 425.4 | 5.79× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 11,000.0 | 1,900.0 | 5.79× faster |
| broadcast to | 1,024 elements | 1,604.5 | 277.0 | 5.79× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 2,967.7 | 512.3 | 5.79× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 245,033.5 | 42,211.5 | 5.80× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,878.3 | 666.2 | 5.82× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,432.0 | 761.2 | 5.82× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,750.0 | 300.0 | 5.83× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 1,800.0 | 5.83× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.0 | 1,800.0 | 5.83× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,900.0 | 2,200.0 | 5.86× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,622,680.0 | 446,500.0 | 5.87× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,175.3 | 705.5 | 5.92× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,348.8 | 227.0 | 5.94× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,405.5 | 236.3 | 5.95× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,950.0 | 1,000.0 | 5.95× faster |
| Output reuse: all | 8 × 3, float64 | 1,255.8 | 211.0 | 5.95× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 56,300.0 | 9,433.3 | 5.97× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 4,488,960.0 | 751,580.0 | 5.97× faster |
| Output reuse: amin | 8 × 3, float64 | 1,330.5 | 222.7 | 5.97× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,355,300.0 | 895,640.0 | 5.98× faster |
| Output reuse: any | 8 × 3, float64 | 1,260.5 | 210.8 | 5.98× faster |
| argwhere | 1,024 elements | 4,245.6 | 709.5 | 5.98× faster |
| squared length | 3 elements | 458.3 | 76.6 | 5.98× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,992.0 | 666.0 | 5.99× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,253.0 | 709.3 | 6.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| zeros like: dtype=bool | 8 elements | 840.0 | 140.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| zeros like: dtype=int | 8 elements | 840.0 | 140.0 | 6.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 600.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D vector squared length | pre-existing rows | 481.1 | 80.2 | 6.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,958.6 | 325.8 | 6.01× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 2,119.5 | 352.0 | 6.02× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,300.0 | 9,333.3 | 6.03× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,900.0 | 1,800.0 | 6.06× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,550.0 | 1,900.0 | 6.08× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 914,520.0 | 150,280.0 | 6.09× faster |
| 3D vector squared length | pre-existing rows | 466.7 | 76.6 | 6.09× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 1,235,580.0 | 202,780.0 | 6.09× faster |
| Output reuse: amax | 8 × 3, float64 | 1,328.5 | 218.0 | 6.09× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 4,021,840.0 | 659,500.0 | 6.10× faster |
| Arguments: split axis | 512 × 3, float64 | 3,995.0 | 655.0 | 6.10× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,413.3 | 231.6 | 6.10× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 57,600.0 | 9,433.3 | 6.11× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,419.9 | 232.4 | 6.11× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,271.2 | 696.2 | 6.13× faster |
| broadcast to | 3 elements | 1,649.7 | 268.8 | 6.14× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,630.0 | 590.0 | 6.15× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,970.0 | 320.0 | 6.16× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,850.0 | 300.0 | 6.17× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,850.0 | 300.0 | 6.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,550.0 | 900.0 | 6.17× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 161,357.2 | 26,153.0 | 6.17× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,000.0 | 2,100.0 | 6.19× faster |
| unique: return index, return counts, return inverse | 512 elements | 22,975.0 | 3,710.0 | 6.19× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,950.0 | 1,600.0 | 6.22× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,600.0 | 900.0 | 6.22× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,600.0 | 900.0 | 6.22× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,386.5 | 704.7 | 6.22× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,930.0 | 310.0 | 6.23× faster |
| integer true divide | 1,024 elements, int64 | 1,768.8 | 283.9 | 6.23× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 512 × 9 | 4,428.6 | 709.5 | 6.24× faster |
| tile | 1,024 elements | 2,354.5 | 377.0 | 6.25× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 64,566.7 | 10,333.3 | 6.25× faster |
| integer divide | 1,024 elements, int64 | 1,770.8 | 283.3 | 6.25× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,240.2 | 678.2 | 6.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,329.7 | 212.5 | 6.26× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 827,813.0 | 132,277.3 | 6.26× faster |
| split | 1,024 elements | 4,564.0 | 729.0 | 6.26× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 2,560.5 | 408.7 | 6.26× faster |
| Output reuse: isneginf | 8 × 3, float64 | 891.8 | 142.0 | 6.28× faster |
| integer operator.true divide | 3 elements, int64 | 652.1 | 103.8 | 6.28× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,545.0 | 880.0 | 6.30× faster |
| amin | 3 elements | 953.7 | 151.0 | 6.32× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 33,095.0 | 5,230.0 | 6.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 300.0 | 6.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 300.0 | 6.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 300.0 | 6.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 300.0 | 6.33× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,700.0 | 900.0 | 6.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 600.0 | 6.33× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,300.0 | 2,100.0 | 6.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 300.0 | 6.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 300.0 | 6.33× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 4,419.0 | 695.2 | 6.36× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 849.2 | 133.5 | 6.36× faster |
| outer | 3 elements | 1,198.7 | 188.3 | 6.37× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,200.0 | 1,600.0 | 6.37× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 250.0 | 6.40× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 417,046.7 | 65,088.0 | 6.41× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 14,100.0 | 2,200.0 | 6.41× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,891.7 | 295.0 | 6.41× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 14,712.0 | 2,293.2 | 6.42× faster |
| linspace: dtype=int64 | 512 samples | 4,685.0 | 730.0 | 6.42× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,100.0 | 950.0 | 6.42× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,975.5 | 774.0 | 6.43× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,470.0 | 5,200.0 | 6.44× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,979.5 | 927.0 | 6.45× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 41,172.7 | 6,379.8 | 6.45× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 544,814.0 | 84,347.2 | 6.46× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 102,944.2 | 15,919.7 | 6.47× faster |
| expand dims | 1,024 elements | 1,119.0 | 173.0 | 6.47× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 289,066.7 | 44,666.7 | 6.47× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,412.1 | 218.0 | 6.48× faster |
| isneginf | 1,024 elements | 1,342.8 | 207.3 | 6.48× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,434.5 | 993.0 | 6.48× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,419.2 | 681.0 | 6.49× faster |
| zeros like: dtype=bool | 512 elements | 910.0 | 140.0 | 6.50× faster |
| zeros like: dtype=float | 8 elements | 845.0 | 130.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,950.0 | 300.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,950.0 | 300.0 | 6.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,950.0 | 300.0 | 6.50× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,148.5 | 483.5 | 6.51× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,435.2 | 373.8 | 6.51× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,955.0 | 760.0 | 6.52× faster |
| array split | 1,024 elements | 4,231.8 | 648.5 | 6.53× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 5,053.0 | 772.5 | 6.54× faster |
| ones like | 3 elements | 839.7 | 128.3 | 6.55× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 104,360.3 | 15,885.5 | 6.57× faster |
| amax | 3 elements | 995.3 | 151.4 | 6.57× faster |
| cross | 1,024 × 3 | 16,754.5 | 2,547.1 | 6.58× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 332,880.3 | 50,477.2 | 6.59× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 1,500.0 | 6.60× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,850.0 | 2,400.0 | 6.60× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 445,722.8 | 67,430.0 | 6.61× faster |
| meshgrid | two 3-element vectors | 7,444.3 | 1,124.0 | 6.62× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 103,531.5 | 15,598.8 | 6.64× faster |
| linspace: dtype=bool | 512 samples | 4,250.0 | 640.0 | 6.64× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,608.7 | 693.2 | 6.65× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,565.0 | 4,440.0 | 6.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 300.0 | 6.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 300.0 | 6.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 16,000.0 | 2,400.0 | 6.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 300.0 | 6.67× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,185.3 | 927.5 | 6.67× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 105,188.0 | 15,772.2 | 6.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,608.6 | 240.2 | 6.70× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 105,879.2 | 15,811.7 | 6.70× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,737.8 | 259.5 | 6.70× faster |
| Arguments: split axis | 8 × 3, float64 | 4,168.0 | 621.0 | 6.71× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 104,392.2 | 15,524.5 | 6.72× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,790.0 | 860.0 | 6.73× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,400.0 | 800.0 | 6.75× faster |
| Arguments: flip axis | 512 × 3, float64 | 1,080.0 | 160.0 | 6.75× faster |
| expand dims | 3 elements | 1,121.5 | 166.0 | 6.76× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,307.0 | 193.3 | 6.76× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,712.5 | 695.7 | 6.77× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 6,281,900.0 | 926,040.0 | 6.78× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 443,222.8 | 65,296.2 | 6.79× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 500.0 | 6.80× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 104,605.5 | 15,381.5 | 6.80× faster |
| split | 3 elements | 3,950.2 | 580.2 | 6.81× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,539.1 | 372.3 | 6.82× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 106,334.8 | 15,587.5 | 6.82× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,778.9 | 260.7 | 6.82× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,845.0 | 270.0 | 6.83× faster |
| Output reuse: logical xor | 8 × 3, float64 | 913.0 | 133.5 | 6.84× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,266,880.0 | 185,200.0 | 6.84× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,205.0 | 4,410.0 | 6.85× faster |
| ones | 3 elements | 622.6 | 90.7 | 6.86× faster |
| array split | 3 elements | 3,479.0 | 506.5 | 6.87× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 334,492.5 | 48,669.0 | 6.87× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 3,504,980.0 | 506,780.0 | 6.92× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,502.3 | 217.2 | 6.92× faster |
| Output reuse: prod | 8 × 3, float64 | 1,196.2 | 172.8 | 6.92× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 232,860.0 | 33,620.0 | 6.93× faster |
| Output reuse: logical and | 8 × 3, float64 | 942.0 | 136.0 | 6.93× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,281.0 | 904.5 | 6.94× faster |
| fabs | 1,024 elements | 1,564.5 | 225.0 | 6.95× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,600.2 | 517.8 | 6.95× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,776.6 | 255.5 | 6.95× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 2,200.0 | 6.95× faster |
| isclose | 1,024 elements | 11,041.0 | 1,586.5 | 6.96× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 3,466,880.0 | 497,540.0 | 6.97× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 336,833.3 | 48,333.3 | 6.97× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,318.5 | 905.2 | 6.98× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 324,466.7 | 46,433.3 | 6.99× faster |
| linspace: subnormal scalar endpoints, retstep=True | 512 samples | 4,335.0 | 620.0 | 6.99× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,600.0 | 800.0 | 7.00× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,000.0 | 1,000.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 125,880.0 | 17,980.0 | 7.00× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 135,900.0 | 19,400.0 | 7.01× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 45,472.5 | 6,474.3 | 7.02× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 37,625.0 | 5,350.0 | 7.03× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,135.5 | 445.3 | 7.04× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,066.0 | 151.2 | 7.05× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,700.0 | 950.0 | 7.05× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 5,080.0 | 720.0 | 7.06× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,640.0 | 1,790.0 | 7.06× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 35,937 × 2 × 3 | 1,159,460.0 | 164,180.0 | 7.06× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,320.0 | 470.0 | 7.06× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 74,654.0 | 10,546.5 | 7.08× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,770.0 | 250.0 | 7.08× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 41,319.5 | 5,813.0 | 7.11× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 305,700.0 | 43,000.0 | 7.11× faster |
| cumsum | 3 elements | 920.5 | 129.0 | 7.14× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,700.0 | 2,200.0 | 7.14× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,700.0 | 2,200.0 | 7.14× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,750.0 | 2,200.0 | 7.16× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 16,139.3 | 2,249.5 | 7.17× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,227,020.0 | 310,260.0 | 7.18× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,520.0 | 350.0 | 7.20× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 118,780.0 | 16,480.0 | 7.21× faster |
| Array method: mean | 3 elements | 1,511.0 | 209.5 | 7.21× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,900.0 | 2,200.0 | 7.23× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,860.0 | 1,770.0 | 7.27× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 1,475,860.0 | 202,360.0 | 7.29× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 16,800.0 | 2,300.0 | 7.30× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,598.0 | 218.7 | 7.31× faster |
| allclose | 1,024 elements | 12,304.2 | 1,682.8 | 7.31× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,103.2 | 970.2 | 7.32× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 300.0 | 7.33× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 300.0 | 7.33× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 300.0 | 7.33× faster |
| isneginf | 3 elements | 930.5 | 126.8 | 7.34× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,450.0 | 2,100.0 | 7.36× faster |
| prod | 3 elements | 1,037.5 | 141.0 | 7.36× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,418.0 | 328.5 | 7.36× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,960.0 | 266.2 | 7.36× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 10,757.2 | 1,461.2 | 7.36× faster |
| random.uniform | 3 elements | 1,337.2 | 181.5 | 7.37× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 309,862.5 | 41,959.0 | 7.38× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,660.0 | 360.0 | 7.39× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 249,260.0 | 33,700.0 | 7.40× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,700.0 | 500.0 | 7.40× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,703.5 | 905.0 | 7.41× faster |
| any | 3 elements | 1,317.0 | 177.5 | 7.42× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,580.0 | 1,695.0 | 7.42× faster |
| linspace: dtype=int64 | 8 samples | 3,720.0 | 500.0 | 7.44× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,963.0 | 263.7 | 7.44× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,642,466.7 | 220,266.7 | 7.46× faster |
| all | 3 elements | 1,229.1 | 164.6 | 7.47× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 2,088.7 | 279.5 | 7.47× faster |
| Arguments: flip axis | 8 × 3, float64 | 1,101.0 | 147.0 | 7.49× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 16,500.0 | 2,200.0 | 7.50× faster |
| linspace: subnormal scalar endpoints | 512 samples | 4,280.0 | 570.0 | 7.51× faster |
| diagflat | 32 elements | 3,111.5 | 413.8 | 7.52× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,415,040.0 | 585,300.0 | 7.54× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 912,041.0 | 120,764.2 | 7.55× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,449.5 | 720.7 | 7.56× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,740.0 | 230.0 | 7.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,767.6 | 365.2 | 7.58× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 1,731.5 | 228.5 | 7.58× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,437,440.0 | 585,580.0 | 7.58× faster |
| Output reuse: sum | 8 × 3, float64 | 1,349.5 | 178.0 | 7.58× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,093.8 | 276.0 | 7.59× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 4,103,660.0 | 540,600.0 | 7.59× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,285.7 | 169.0 | 7.61× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 4,095,960.0 | 537,500.0 | 7.62× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,485,380.0 | 325,580.0 | 7.63× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,206,740.0 | 157,940.0 | 7.64× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,300.0 | 2,000.0 | 7.65× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,300.0 | 2,000.0 | 7.65× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,389.8 | 704.5 | 7.65× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 41,837.0 | 5,464.5 | 7.66× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 2,099.5 | 274.0 | 7.66× faster |
| Output reuse: logical or | 8 × 3, float64 | 935.0 | 122.0 | 7.66× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 300.0 | 7.67× faster |
| determinant | 3 × 3 | 1,564.3 | 203.4 | 7.69× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,850.0 | 500.0 | 7.70× faster |
| stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 278,900.0 | 35,866.7 | 7.78× faster |
| linalg.det | 3 × 3 | 1,596.1 | 205.1 | 7.78× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,269,740.0 | 676,220.0 | 7.79× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 80,740.5 | 10,360.0 | 7.79× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 700,580.0 | 89,260.0 | 7.85× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,330.0 | 3,590.0 | 7.89× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,387.5 | 682.0 | 7.90× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,366.0 | 678.8 | 7.91× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,118.8 | 141.5 | 7.91× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 118,820.0 | 15,020.0 | 7.91× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,231,280.0 | 660,360.0 | 7.92× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,546.5 | 195.0 | 7.93× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 350,800.0 | 44,200.0 | 7.94× faster |
| stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 270,233.3 | 33,966.7 | 7.96× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,685.0 | 3,590.0 | 7.99× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 1,210,140.0 | 151,380.0 | 7.99× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 123,720.0 | 15,460.0 | 8.00× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,310.0 | 3,530.0 | 8.02× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 352,100.0 | 43,766.7 | 8.04× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,501,920.0 | 308,040.0 | 8.12× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,680.0 | 3,530.0 | 8.12× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,740.0 | 460.0 | 8.13× faster |
| mean | 1,024 elements | 2,041.2 | 251.0 | 8.13× faster |
| linspace: dtype=bool | 8 samples | 3,430.0 | 420.0 | 8.17× faster |
| diagflat | 3 elements | 2,485.0 | 304.2 | 8.17× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 207,589.2 | 25,371.0 | 8.18× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 209,931.3 | 25,649.0 | 8.18× faster |
| stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 281,466.7 | 34,333.3 | 8.20× faster |
| isposinf | 1,024 elements | 1,695.0 | 206.8 | 8.20× faster |
| argwhere | 3 elements | 1,543.8 | 187.8 | 8.22× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,552,980.0 | 310,280.0 | 8.23× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,700.0 | 1,300.0 | 8.23× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,795.3 | 704.0 | 8.23× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 7,350.0 | 890.0 | 8.26× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 207,429.7 | 25,089.7 | 8.27× faster |
| 2D vector squared distance | pre-existing rows | 727.5 | 87.7 | 8.30× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,910.0 | 350.0 | 8.31× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,510.0 | 300.0 | 8.37× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 205,749.8 | 24,582.0 | 8.37× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,350.0 | 400.0 | 8.37× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,350.0 | 400.0 | 8.37× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,121.0 | 133.7 | 8.38× faster |
| roll | 1,024 elements | 4,170.5 | 497.0 | 8.39× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,100.0 | 1,200.0 | 8.42× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 206,353.0 | 24,503.0 | 8.42× faster |
| cumprod | 3 elements | 878.6 | 104.0 | 8.44× faster |
| linspace | 1,024 elements | 3,442.4 | 407.1 | 8.46× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,132.5 | 133.7 | 8.47× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 400.0 | 8.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 200.0 | 8.50× faster |
| isposinf | 3 elements | 1,149.5 | 135.0 | 8.51× faster |
| linspace: endpoint=False | 512 samples | 3,250.0 | 380.0 | 8.55× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 3,080.0 | 360.0 | 8.56× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,355.0 | 3,060.0 | 8.61× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,159.7 | 250.0 | 8.64× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,917.3 | 683.8 | 8.65× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 31,340.0 | 3,620.0 | 8.66× faster |
| sum | 3 elements | 965.8 | 111.1 | 8.69× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,886.7 | 217.0 | 8.69× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,330.8 | 153.0 | 8.70× faster |
| stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 295,266.7 | 33,800.0 | 8.74× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,300.0 | 3,010.0 | 8.74× faster |
| indices | 2 × 2 | 1,854.0 | 212.0 | 8.75× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 400.0 | 8.75× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,500.0 | 1,200.0 | 8.75× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,500.0 | 1,200.0 | 8.75× faster |
| zeros like | 3 elements | 775.8 | 88.5 | 8.77× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 226,250.3 | 25,764.5 | 8.78× faster |
| stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 302,866.7 | 34,333.3 | 8.82× faster |
| stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 300,466.7 | 34,033.3 | 8.83× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 856,033.3 | 96,866.7 | 8.84× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 828,059.5 | 93,660.5 | 8.84× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,195.0 | 3,070.0 | 8.86× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,980.0 | 3,610.0 | 8.86× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,550.0 | 400.0 | 8.87× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 2,027.5 | 226.5 | 8.95× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 228,084.5 | 25,467.0 | 8.96× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 223,213.5 | 24,898.7 | 8.96× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 200.0 | 9.00× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 223,840.0 | 24,816.5 | 9.02× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 512 × 3 × 9 | 11,985.7 | 1,328.6 | 9.02× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,815.7 | 1,642.2 | 9.02× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,333.5 | 147.7 | 9.03× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 512 × 3 × 9 | 12,014.3 | 1,328.6 | 9.04× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,225.0 | 3,010.0 | 9.04× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 225,916.7 | 24,884.5 | 9.08× faster |
| 3D vector squared distance | pre-existing rows | 765.1 | 83.8 | 9.13× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 350.0 | 9.14× faster |
| linspace: retstep=True | 512 samples | 3,480.0 | 380.0 | 9.16× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,500.0 | 600.0 | 9.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,750.0 | 300.0 | 9.17× faster |
| sum | 16,384 values, packed bool | 6,001.7 | 654.5 | 9.17× faster |
| tile | 3 elements | 1,803.2 | 196.5 | 9.18× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,760.0 | 950.0 | 9.22× faster |
| Arguments: interp period | 8 elements | 6,298.2 | 683.0 | 9.22× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,413.5 | 261.0 | 9.25× faster |
| Arguments: tile reps | 8 × 3, float64 | 2,379.8 | 256.0 | 9.30× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 239,510.8 | 25,735.7 | 9.31× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 6,551.0 | 703.0 | 9.32× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 6,563.0 | 703.5 | 9.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 300.0 | 9.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 300.0 | 9.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 300.0 | 9.33× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 2,061.7 | 220.3 | 9.36× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 1,388,560.0 | 147,940.0 | 9.39× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 230,502.0 | 24,554.7 | 9.39× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 237,303.2 | 25,243.7 | 9.40× faster |
| interp.periodic | 3 elements | 6,259.0 | 663.8 | 9.43× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,590.0 | 1,545.0 | 9.44× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 200.0 | 9.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 200.0 | 9.50× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,700.0 | 600.0 | 9.50× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,300.0 | 1,400.0 | 9.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 400.0 | 9.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 200.0 | 9.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 400.0 | 9.50× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 325,620.0 | 34,100.0 | 9.55× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,250.0 | 340.0 | 9.56× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 6,774.0 | 702.0 | 9.65× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 300.0 | 9.67× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 236,283.2 | 24,420.3 | 9.68× faster |
| nansum | 1,024 elements, finite/NaN | 4,713.5 | 487.0 | 9.68× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 35,215.0 | 3,630.0 | 9.70× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 7,131.0 | 735.0 | 9.70× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 7,581.0 | 781.0 | 9.71× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 237,420.8 | 24,338.3 | 9.76× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 7,576.2 | 776.2 | 9.76× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 521,000.0 | 53,240.0 | 9.79× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 329,620.0 | 33,660.0 | 9.79× faster |
| linspace: dtype=float64 | 512 samples | 3,740.0 | 380.0 | 9.84× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,560.0 | 260.0 | 9.85× faster |
| linspace: endpoint=False | 8 samples | 2,760.0 | 280.0 | 9.86× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 526,000.0 | 53,340.0 | 9.86× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 35,750.0 | 3,625.0 | 9.86× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 252,982.3 | 25,640.5 | 9.87× faster |
| 3D vector distance | pre-existing rows | 1,167.9 | 118.4 | 9.87× faster |
| squared distance | 3 elements | 733.2 | 74.0 | 9.91× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 405,164.5 | 40,844.7 | 9.92× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,000.0 | 500.0 | 10.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,000.0 | 500.0 | 10.00× faster |
| 2D vector distance | pre-existing rows | 1,157.0 | 115.7 | 10.00× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 401,442.7 | 40,023.5 | 10.03× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 819,628.0 | 81,620.7 | 10.04× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 529,500.0 | 52,640.0 | 10.06× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 31,294.8 | 3,110.5 | 10.06× faster |
| linspace: retstep=True | 8 samples | 2,980.0 | 295.0 | 10.10× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 14,150.0 | 1,400.0 | 10.11× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,940.0 | 290.0 | 10.14× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 608,340.0 | 59,940.0 | 10.15× faster |
| var | 1,024 elements | 5,941.3 | 585.3 | 10.15× faster |
| any | 1,024 elements | 1,809.5 | 177.5 | 10.19× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 350.0 | 10.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 300.0 | 10.33× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,500.0 | 1,300.0 | 10.38× faster |
| nanmax | 3 elements, finite/NaN | 1,830.0 | 175.5 | 10.43× faster |
| distance | 3 elements | 1,214.3 | 116.2 | 10.45× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 1,079,540.0 | 103,180.0 | 10.46× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 255,084.0 | 24,298.5 | 10.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,150.0 | 300.0 | 10.50× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 224,933.3 | 21,300.0 | 10.56× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 2,845.5 | 269.0 | 10.58× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 535,360.0 | 50,420.0 | 10.62× faster |
| Arguments: unique options | 8 elements | 8,796.5 | 828.0 | 10.62× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 14,900.0 | 1,400.0 | 10.64× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 300.0 | 10.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 300.0 | 10.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 300.0 | 10.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 300.0 | 10.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 300.0 | 10.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 300.0 | 10.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 300.0 | 10.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 300.0 | 10.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 300.0 | 10.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 300.0 | 10.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 300.0 | 10.67× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 4,097 × 9 | 31,033.3 | 2,900.0 | 10.70× faster |
| nanmin | 3 elements, finite/NaN | 1,848.0 | 172.0 | 10.74× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 56,089.3 | 5,197.7 | 10.79× faster |
| Arguments: unique equal nan | 8 elements | 5,335.8 | 493.2 | 10.82× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 587,660.0 | 54,280.0 | 10.83× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 31,066.7 | 2,866.7 | 10.84× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,690.0 | 340.0 | 10.85× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 440,549.0 | 40,481.8 | 10.88× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,694,780.0 | 247,200.0 | 10.90× faster |
| std | 1,024 elements | 6,334.2 | 580.2 | 10.92× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,909.5 | 356.8 | 10.96× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 300.0 | 11.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 300.0 | 11.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 300.0 | 11.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 300.0 | 11.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,400.0 | 400.0 | 11.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 300.0 | 11.00× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 5,266.3 | 478.0 | 11.02× faster |
| 3D vector length (norm) | pre-existing rows | 829.7 | 75.0 | 11.07× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 53,312.5 | 4,813.5 | 11.08× faster |
| 2D vector length (norm) | pre-existing rows | 828.3 | 74.5 | 11.11× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,133.2 | 460.3 | 11.15× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,350.0 | 300.0 | 11.17× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,380.0 | 840.0 | 11.17× faster |
| Output reuse: var | 8 × 3, float64 | 5,468.8 | 483.7 | 11.30× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 300.0 | 11.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,800.0 | 600.0 | 11.33× faster |
| stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 261,433.3 | 23,033.3 | 11.35× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 3,098.3 | 271.5 | 11.41× faster |
| Arguments: randint dtype | 8 Boolean elements | 2,934.0 | 257.0 | 11.42× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 350.0 | 11.43× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 99,727.0 | 8,681.5 | 11.49× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 4,097 × 3 × 9 | 91,600.0 | 7,966.7 | 11.50× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 91,066.7 | 7,900.0 | 11.53× faster |
| linalg.norm | 3 elements | 862.6 | 74.6 | 11.56× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 565,160.0 | 48,440.0 | 11.67× faster |
| linspace: dtype=float64 | 8 samples | 3,270.0 | 280.0 | 11.68× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 3,185.5 | 272.5 | 11.69× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 568,120.0 | 48,540.0 | 11.70× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,365.9 | 201.4 | 11.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,550.0 | 300.0 | 11.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,100.0 | 600.0 | 11.83× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,970.0 | 250.0 | 11.88× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 7,200.0 | 600.0 | 12.00× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,397.8 | 115.5 | 12.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 300.0 | 12.33× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 7,687,680.0 | 618,540.0 | 12.43× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 198,320.0 | 15,885.0 | 12.48× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,500.0 | 600.0 | 12.50× faster |
| mean | 3 elements | 1,835.5 | 146.0 | 12.57× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,550.0 | 600.0 | 12.58× faster |
| random.randint | 3 elements | 2,533.3 | 201.3 | 12.59× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 500.0 | 12.60× faster |
| sum | 128 values, packed bool | 1,366.0 | 108.0 | 12.65× faster |
| Output reuse: mean | 8 × 3, float64 | 2,334.5 | 184.5 | 12.65× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 3,690.0 | 290.0 | 12.72× faster |
| Output reuse: std | 8 × 3, float64 | 5,786.3 | 454.3 | 12.74× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 254,900.0 | 19,940.0 | 12.78× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 253,660.0 | 19,840.0 | 12.79× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 500.0 | 12.80× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 7,964,300.0 | 620,840.0 | 12.83× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,100.0 | 550.0 | 12.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| Arguments: size axis | 512 × 3, float64 | 1,560.0 | 120.0 | 13.00× faster |
| linspace | 3 elements | 2,807.5 | 214.3 | 13.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 30,116.5 | 2,279.5 | 13.21× faster |
| roll | 3 elements | 4,152.7 | 312.8 | 13.28× faster |
| Arguments: size axis | 8 × 3, float64 | 1,502.2 | 113.0 | 13.29× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 273,520.0 | 20,540.0 | 13.32× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 323,749.0 | 24,306.0 | 13.32× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,795.3 | 434.7 | 13.33× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 325,237.2 | 24,393.0 | 13.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,000.0 | 300.0 | 13.33× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 269,100.0 | 20,120.0 | 13.37× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 500.0 | 13.40× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,750.0 | 500.0 | 13.50× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,906.2 | 214.5 | 13.55× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,500.0 | 550.0 | 13.64× faster |
| 3D vector normalization | pre-existing rows | 1,377.7 | 100.4 | 13.72× faster |
| 2D vector normalization | pre-existing rows | 1,403.5 | 102.1 | 13.75× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 337,029.5 | 24,510.8 | 13.75× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 335,715.3 | 24,374.7 | 13.77× faster |
| Arguments: var correction | 8 × 3, float64 | 5,714.3 | 414.3 | 13.79× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 27,021.0 | 1,953.5 | 13.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,000.0 | 500.0 | 14.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,050.0 | 500.0 | 14.10× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 27,124.0 | 1,910.5 | 14.20× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,100.0 | 500.0 | 14.20× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 24,960.5 | 1,755.5 | 14.22× faster |
| normalize | 3 elements | 1,348.0 | 94.3 | 14.30× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,150.0 | 500.0 | 14.30× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,300.0 | 300.0 | 14.33× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 113,476.3 | 7,895.0 | 14.37× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 500.0 | 14.40× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,200.0 | 500.0 | 14.40× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 500.0 | 14.40× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,665.0 | 393.0 | 14.41× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 19,100.0 | 1,325.0 | 14.42× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 19,100.0 | 1,325.0 | 14.42× faster |
| unique: return counts | 8 elements | 5,500.0 | 380.0 | 14.47× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,934.7 | 271.7 | 14.48× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,813,840.0 | 125,220.0 | 14.49× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,151.0 | 423.5 | 14.52× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 362,842.3 | 24,804.5 | 14.63× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,600.0 | 450.0 | 14.67× faster |
| Arguments: std dtype | 8 × 3, float64 | 6,006.0 | 407.5 | 14.74× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,400.0 | 500.0 | 14.80× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,400.0 | 500.0 | 14.80× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,450.0 | 500.0 | 14.90× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,450.0 | 500.0 | 14.90× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 27,254.2 | 1,828.3 | 14.91× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 364,947.0 | 24,376.3 | 14.97× faster |
| nansum | 3 elements, finite/NaN | 2,589.8 | 172.8 | 14.99× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,500.0 | 500.0 | 15.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 500.0 | 15.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,500.0 | 500.0 | 15.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 500.0 | 15.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,500.0 | 500.0 | 15.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,550.0 | 500.0 | 15.10× faster |
| unique: axis=0, return counts | 512 × 2 | 137,235.0 | 9,015.0 | 15.22× faster |
| Arguments: std correction | 8 × 3, float64 | 6,230.8 | 407.7 | 15.28× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,900.0 | 450.0 | 15.33× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,700.0 | 500.0 | 15.40× faster |
| isclose | 16 × 16, strided int64, broadcast column | 12,091.5 | 780.2 | 15.50× faster |
| linspace: subnormal scalar endpoints | 8 samples | 3,605.0 | 230.0 | 15.67× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,100.0 | 450.0 | 15.78× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,100.0 | 450.0 | 15.78× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,900.0 | 500.0 | 15.80× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,900.0 | 500.0 | 15.80× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,350.0 | 400.0 | 15.87× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,150.0 | 450.0 | 15.89× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 162,610.0 | 10,205.0 | 15.93× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 8,000.0 | 500.0 | 16.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 8,000.0 | 500.0 | 16.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 400.0 | 16.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,500.0 | 400.0 | 16.25× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,500.0 | 400.0 | 16.25× faster |
| unique: axis=0, return index | 512 × 2 | 146,310.0 | 8,965.0 | 16.32× faster |
| allclose | 16 × 16, strided float64, broadcast column | 13,268.5 | 796.2 | 16.66× faster |
| Array protocol: contains | 3 int64 elements | 1,022.2 | 61.3 | 16.67× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,550.0 | 450.0 | 16.78× faster |
| coplanar: integer points | 576 elements | 18,972.3 | 1,129.5 | 16.80× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 56,300.0 | 3,333.3 | 16.89× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,951.3 | 696.0 | 17.17× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 56,200.0 | 3,200.0 | 17.56× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,215.0 | 750.0 | 17.62× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,075.0 | 450.0 | 17.94× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,500.0 | 400.0 | 18.75× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,523.3 | 130.5 | 19.34× faster |
| var | 3 elements | 5,009.5 | 242.8 | 20.64× faster |
| unique: axis=0, return index | 8 × 2 | 14,985.0 | 720.0 | 20.81× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 40,994.0 | 1,957.0 | 20.95× faster |
| unique: axis=0, return counts | 8 × 2 | 17,050.0 | 780.0 | 21.86× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 32,260.0 | 1,440.0 | 22.40× faster |
| std | 3 elements | 5,379.0 | 237.7 | 22.62× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 41,078.2 | 1,792.0 | 22.92× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 18,406.5 | 751.7 | 24.48× faster |
| unique | 3 elements | 3,900.0 | 156.5 | 24.93× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 35,560.0 | 1,420.0 | 25.04× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,845.0 | 825.0 | 25.27× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 102,560.0 | 3,880.0 | 26.43× faster |
| allclose | 3 elements | 9,708.8 | 353.0 | 27.50× faster |
| Arguments: allclose atol | 8 × 3, float64 | 9,783.7 | 348.5 | 28.07× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 9,841.0 | 347.2 | 28.34× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 11,362.5 | 390.5 | 29.10× faster |
| isclose | 3 elements | 8,499.5 | 258.0 | 32.94× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 10,150.2 | 273.5 | 37.11× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 8,588.7 | 231.3 | 37.14× faster |
| Arguments: isclose atol | 8 × 3, float64 | 9,040.8 | 230.3 | 39.26× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 72,244.5 | 1,563.0 | 46.22× faster |
| cross | 3 elements | 10,697.0 | 130.1 | 82.22× faster |
| 3D vector cross product | pre-existing rows | 10,789.0 | 130.0 | 82.99× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 23,029.5 | 214.8 | 107.24× faster |
| Array protocol: repr | 3 int64 elements | 11,637.0 | 84.1 | 138.42× faster |
| coplanar | 4 points | 13,681.0 | 87.5 | 156.35× faster |
| coplanar | 1,024 points | 844,814.0 | 1,171.7 | 720.98× faster |
| get vector math | Python setting | — | 55.5 | — |
| set vector math | Python setting | — | 51.8 | — |
| vector math | Python setting | — | 847.3 | — |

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

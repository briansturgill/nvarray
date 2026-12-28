# nvarray full benchmark (arm64, windows)

**Run started** 2026-12-28 14:04 Mountain Standard Time on **fred**

Transcendental math: **scalar default**

**10087 benchmark measurements** · **5042 NumPy comparisons**

nvarray faster than NumPy: **4775/5042**
Output reuse at or above 2.0× NumPy: **762/1372**
Median nvarray vs NumPy: **2.72× faster** · Average nvarray vs NumPy: **3.98× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Strided predicates: isfinite **NumPy wins** | 256 × 128, float64, fully reversed | 5,122.9 | 13,489.2 | 2.63× slower |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,184.5 | 3,117.7 | 2.63× slower |
| Strided predicates: isinf **NumPy wins** | 256 × 128, float64, fully reversed | 5,120.6 | 13,459.5 | 2.63× slower |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,197.0 | 3,115.8 | 2.60× slower |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,200.5 | 3,119.8 | 2.60× slower |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,209.7 | 3,118.3 | 2.58× slower |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,217.7 | 3,126.0 | 2.57× slower |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,225.5 | 3,127.0 | 2.55× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 13,072.5 | 32,900.0 | 2.52× slower |
| Strided predicates: isnan **NumPy wins** | 256 × 128, float64, fully reversed | 5,153.3 | 12,454.7 | 2.42× slower |
| linalg.norm **NumPy wins** | 24 × 18, float64, ord='nuc' | 25,762.5 | 59,482.2 | 2.31× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,260.0 | 26,100.0 | 2.13× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,320.0 | 25,680.0 | 2.08× slower |
| Strided predicates: signbit **NumPy wins** | 256 × 128, float64, fully reversed | 5,181.4 | 10,616.2 | 2.05× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,220.0 | 28,660.0 | 2.02× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,240.0 | 28,620.0 | 2.01× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,100.0 | 29,100.0 | 1.93× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,180.0 | 28,960.0 | 1.91× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,760.0 | 27,580.0 | 1.87× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,740.0 | 27,400.0 | 1.86× slower |
| interp **NumPy wins** | 1,024 elements | 4,809.0 | 8,771.5 | 1.82× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 319.0 | 564.0 | 1.77× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 340.0 | 580.0 | 1.71× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 1,472.2 | 2,366.8 | 1.61× slower |
| Strided predicates: signbit **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,833.5 | 5,825.2 | 1.52× slower |
| integer pow **NumPy wins** | 1,024 elements, int64 | 1,306.0 | 1,973.1 | 1.51× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 5,836.6 | 8,815.0 | 1.51× slower |
| integer power **NumPy wins** | 1,024 elements, int64 | 1,307.3 | 1,971.8 | 1.51× slower |
| integer operator.power **NumPy wins** | 1,024 elements, int64 | 1,322.7 | 1,965.1 | 1.49× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,000.0 | 18,600.0 | 1.43× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,340.0 | 20,260.0 | 1.41× slower |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,514.9 | 7,766.7 | 1.41× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,820.0 | 18,000.0 | 1.40× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,740.0 | 17,880.0 | 1.40× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,340.0 | 20,060.0 | 1.40× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,020.0 | 18,040.0 | 1.39× slower |
| Output reuse: not equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,285.2 | 11,284.8 | 1.36× slower |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,290.6 | 11,280.3 | 1.36× slower |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,294.9 | 11,285.5 | 1.36× slower |
| Output reuse: square **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,609.5 | 7,622.8 | 1.36× slower |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,307.4 | 11,284.9 | 1.36× slower |
| Output reuse: less equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,336.3 | 11,324.1 | 1.36× slower |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,299.8 | 11,269.3 | 1.36× slower |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,302.8 | 11,268.1 | 1.36× slower |
| Output reuse: greater **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,354.8 | 11,293.4 | 1.35× slower |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,319.3 | 11,223.7 | 1.35× slower |
| Output reuse: equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,364.0 | 11,270.1 | 1.35× slower |
| Output reuse: less **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,363.6 | 11,260.0 | 1.35× slower |
| Column-major output: less **NumPy wins** | 128 × 256, float64, transposed | 8,498.2 | 11,433.9 | 1.35× slower |
| Column-major output: greater **NumPy wins** | 128 × 256, float64, transposed | 8,486.7 | 11,417.3 | 1.35× slower |
| Output reuse: greater equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,384.4 | 11,273.2 | 1.34× slower |
| Column-major output: not equal **NumPy wins** | 128 × 256, float64, transposed | 8,522.1 | 11,440.2 | 1.34× slower |
| Column-major output: less equal **NumPy wins** | 128 × 256, float64, transposed | 8,519.9 | 11,430.8 | 1.34× slower |
| Column-major output: greater equal **NumPy wins** | 128 × 256, float64, transposed | 8,533.8 | 11,435.7 | 1.34× slower |
| Column-major output: equal **NumPy wins** | 128 × 256, float64, transposed | 8,533.7 | 11,418.9 | 1.34× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,460.0 | 19,300.0 | 1.33× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,580.0 | 19,380.0 | 1.33× slower |
| Column-major output: greater **NumPy wins** | 99 × 331, float64, transposed | 8,514.3 | 11,278.5 | 1.32× slower |
| Column-major output: equal **NumPy wins** | 99 × 331, float64, transposed | 8,520.7 | 11,284.5 | 1.32× slower |
| Column-major output: greater equal **NumPy wins** | 99 × 331, float64, transposed | 8,550.8 | 11,289.3 | 1.32× slower |
| Column-major output: not equal **NumPy wins** | 99 × 331, float64, transposed | 8,557.3 | 11,297.1 | 1.32× slower |
| Column-major output: less **NumPy wins** | 99 × 331, float64, transposed | 8,555.6 | 11,290.8 | 1.32× slower |
| Column-major output: less equal **NumPy wins** | 99 × 331, float64, transposed | 8,557.8 | 11,290.8 | 1.32× slower |
| Column-major output: square **NumPy wins** | 99 × 331, float64, transposed | 5,904.2 | 7,771.4 | 1.32× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,600.0 | 17,780.0 | 1.31× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,600.0 | 17,680.0 | 1.30× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,740.0 | 19,000.0 | 1.29× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,820.0 | 16,440.0 | 1.28× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,360.0 | 18,400.0 | 1.28× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,421.5 | 3,099.2 | 1.28× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,220.0 | 18,080.0 | 1.27× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,840.0 | 16,320.0 | 1.27× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 13,940.0 | 17,680.0 | 1.27× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,120.0 | 21,460.0 | 1.25× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 13,220.0 | 16,560.0 | 1.25× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,780.0 | 18,500.0 | 1.25× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,499.9 | 1.25× slower |
| left shift **NumPy wins** | 1,024 elements | 513.7 | 638.6 | 1.24× slower |
| 2D reflected divmod **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 6,200.0 | 1.24× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 20,133.3 | 24,933.3 | 1.24× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,340.0 | 21,440.0 | 1.24× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,840.0 | 18,320.0 | 1.23× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,840.0 | 18,260.0 | 1.23× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 13,200.0 | 16,220.0 | 1.23× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,220.0 | 19,920.0 | 1.23× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,200.0 | 21,120.0 | 1.23× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,860.0 | 18,180.0 | 1.22× slower |
| Typed indices: take **NumPy wins** | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,283.0 | 4,011.0 | 1.22× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,280.0 | 21,060.0 | 1.22× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,140.0 | 19,660.0 | 1.22× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,340.0 | 19,880.0 | 1.22× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,280.0 | 19,780.0 | 1.21× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 58,600.0 | 70,866.7 | 1.21× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,340.0 | 19,740.0 | 1.21× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,780.0 | 17,840.0 | 1.21× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,798.0 | 4,577.8 | 1.21× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 20,100.0 | 24,200.0 | 1.20× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,180.0 | 19,480.0 | 1.20× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 15,100.0 | 18,160.0 | 1.20× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 58,600.0 | 70,433.4 | 1.20× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 15,160.0 | 18,220.0 | 1.20× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 15,140.0 | 18,160.0 | 1.20× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 13,960.0 | 16,740.0 | 1.20× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, bool, reversed | 3,357.0 | 4,020.7 | 1.20× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 15,120.0 | 18,060.0 | 1.19× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,180.0 | 19,320.0 | 1.19× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,320.0 | 19,340.0 | 1.19× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 532.2 | 627.8 | 1.18× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 52,180.0 | 61,360.0 | 1.18× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 52,220.0 | 61,180.0 | 1.17× slower |
| Order queries: searchsorted **NumPy wins** | 4,096 int64 values, 32 × 32 queries, strided | 9,809.0 | 11,438.0 | 1.17× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,831.5 | 4,458.7 | 1.16× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 5,874.6 | 6,824.2 | 1.16× slower |
| Column-major output: absolute **NumPy wins** | 128 × 256, float64, transposed | 5,832.8 | 6,767.3 | 1.16× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 20,233.4 | 23,433.4 | 1.16× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 54,800.0 | 63,460.0 | 1.16× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,299.9 | 1,500.1 | 1.15× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 9 | 20,266.7 | 23,366.7 | 1.15× slower |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 | 7,237.5 | 8,337.5 | 1.15× slower |
| right shift **NumPy wins** | 1,024 elements | 538.0 | 617.2 | 1.15× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 49,760.0 | 56,980.0 | 1.15× slower |
| Column-major output: negative **NumPy wins** | 128 × 256, float64, transposed | 5,910.8 | 6,761.5 | 1.14× slower |
| Typed indices: repeat **NumPy wins** | 1,024 indices, int64 vector, strided int64 counts | 2,842.2 | 3,251.2 | 1.14× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 40,960.0 | 46,660.0 | 1.14× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 51.8 | 58.8 | 1.13× slower |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,490.2 | 6,226.2 | 1.13× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 40,620.0 | 45,820.0 | 1.13× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 58,460.0 | 65,880.0 | 1.13× slower |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,487.7 | 6,177.7 | 1.13× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 51.8 | 58.3 | 1.12× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 8,508.5 | 9,552.1 | 1.12× slower |
| tan **NumPy wins** | 1,024 elements | 3,738.5 | 4,190.0 | 1.12× slower |
| Output reuse: floor **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,598.1 | 6,267.2 | 1.12× slower |
| 2D reflected floor division **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 4,699.9 | 1.12× slower |
| Column-major output: subtract **NumPy wins** | 128 × 256, float64, transposed | 8,536.2 | 9,538.2 | 1.12× slower |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 | 7,250.0 | 8,087.5 | 1.12× slower |
| 2D repeat, axis 1 **NumPy wins** | 8 × 12, reversed bool, variable counts | 868.8 | 969.0 | 1.12× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 77.0 | 85.5 | 1.11× slower |
| Column-major output: multiply **NumPy wins** | 128 × 256, float64, transposed | 8,551.5 | 9,487.8 | 1.11× slower |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 5,601.0 | 6,205.6 | 1.11× slower |
| Output reuse: absolute **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,585.0 | 6,172.6 | 1.11× slower |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,578.7 | 6,145.7 | 1.10× slower |
| 2D reflected divmod **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 5,500.0 | 1.10× slower |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 12,135.3 | 13,347.9 | 1.10× slower |
| Output reuse: invert **Below 2.0×** | 99 × 331, int64, column-major input and output | 5,543.7 | 6,091.7 | 1.10× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 552.5 | 606.9 | 1.10× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 77.3 | 84.7 | 1.10× slower |
| asarray **NumPy wins** | 1,024 elements | 77.5 | 84.7 | 1.09× slower |
| Output reuse: negative **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,646.5 | 6,162.2 | 1.09× slower |
| asarray **NumPy wins** | 3 elements | 77.5 | 84.5 | 1.09× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 8,257.1 | 8,985.7 | 1.09× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 52,780.0 | 57,400.0 | 1.09× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 41,140.0 | 44,740.0 | 1.09× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 39,580.0 | 43,000.0 | 1.09× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 8,257.1 | 8,914.3 | 1.08× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 40,360.0 | 43,500.0 | 1.08× slower |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,224.6 | 8,828.5 | 1.07× slower |
| Output reuse: bitwise or **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,265.3 | 8,872.1 | 1.07× slower |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,248.3 | 8,850.5 | 1.07× slower |
| 2D reflected remainder **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 4,499.9 | 1.07× slower |
| integer divmod **NumPy wins** | 1,024 elements, int64 | 1,948.1 | 2,083.8 | 1.07× slower |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,272.8 | 8,845.8 | 1.07× slower |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,279.3 | 8,852.2 | 1.07× slower |
| Output reuse: add **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,310.0 | 8,884.3 | 1.07× slower |
| Output reuse: bitwise and **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,290.7 | 8,833.0 | 1.07× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,200.1 | 9,800.1 | 1.07× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, bool, transposed-strided | 2,639.8 | 2,809.4 | 1.06× slower |
| integer floor divide **NumPy wins** | 1,024 elements, int64 | 1,410.9 | 1,500.9 | 1.06× slower |
| operator.divmod **NumPy wins** | 1,024 elements | 1,969.3 | 2,094.1 | 1.06× slower |
| Output reuse: bitwise xor **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,343.5 | 8,858.7 | 1.06× slower |
| inner **NumPy wins** | 4,096 values per vector, 8 × 8 Boolean inner products | 820.8 | 869.0 | 1.06× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 3,176.2 | 3,357.1 | 1.06× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 3,176.2 | 3,347.6 | 1.05× slower |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 8,197.5 | 8,631.8 | 1.05× slower |
| Arguments: rollaxis start **NumPy wins** | 512 × 1 × 3, float64 | 570.0 | 600.0 | 1.05× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,500.0 | 10,000.0 | 1.05× slower |
| 2D reflected multiplication **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,900.0 | 2,000.0 | 1.05× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,781.9 | 3,980.7 | 1.05× slower |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 8,803.5 | 9,262.5 | 1.05× slower |
| 2D reflected remainder **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 3,899.9 | 4,099.9 | 1.05× slower |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 4,546.2 | 4,776.5 | 1.05× slower |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,438.9 | 8,856.6 | 1.05× slower |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,424.3 | 8,819.3 | 1.05× slower |
| Column-major output: invert **NumPy wins** | 128 × 256, int64, transposed | 5,832.3 | 6,105.8 | 1.05× slower |
| Output reuse: sqrt **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,631.2 | 11,124.3 | 1.05× slower |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,442.8 | 8,832.1 | 1.05× slower |
| Arguments: rollaxis start **NumPy wins** | 8 × 1 × 3, float64 | 559.5 | 585.0 | 1.05× slower |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,634.1 | 11,118.4 | 1.05× slower |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,429.4 | 8,804.7 | 1.04× slower |
| Output reuse: divide **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,432.2 | 8,805.4 | 1.04× slower |
| Output reuse: multiply **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,451.3 | 8,824.3 | 1.04× slower |
| bitwise and: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, int64 | 77,406.0 | 80,812.0 | 1.04× slower |
| Column-major output: floor **NumPy wins** | 99 × 331, float64, transposed | 5,968.8 | 6,230.8 | 1.04× slower |
| Column-major output: invert **NumPy wins** | 99 × 331, int64, transposed | 5,909.3 | 6,163.0 | 1.04× slower |
| Column-major output: add **NumPy wins** | 128 × 256, float64, transposed | 8,649.5 | 9,015.8 | 1.04× slower |
| Column-major output: absolute **NumPy wins** | 99 × 331, float64, transposed | 5,912.3 | 6,156.8 | 1.04× slower |
| Column-major output: bitwise or **NumPy wins** | 99 × 331, int64, transposed | 8,517.1 | 8,862.0 | 1.04× slower |
| divide: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,396.0 | 1,452.0 | 1.04× slower |
| Output reuse: subtract **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,431.6 | 8,757.0 | 1.04× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,400.1 | 13,900.0 | 1.04× slower |
| mean: empty rows **NumPy wins** | 10,000 elements | 7,058.5 | 7,314.8 | 1.04× slower |
| norm: rank 1, int64, reversed, axis=None, ord=1 **NumPy wins** | 35,937 elements | 27,400.0 | 28,380.0 | 1.04× slower |
| Output reuse: add **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,466.1 | 8,768.2 | 1.04× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, transposed-strided | 1,976.6 | 2,045.7 | 1.03× slower |
| add: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 60,726.0 | 62,834.0 | 1.03× slower |
| Output reuse: divide: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, float64 | 76,864.0 | 79,452.0 | 1.03× slower |
| Column-major output: bitwise and **NumPy wins** | 99 × 331, int64, transposed | 8,569.9 | 8,854.3 | 1.03× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,870.7 | 3,998.1 | 1.03× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 56,960.0 | 58,820.0 | 1.03× slower |
| operator.floordiv **NumPy wins** | 1,024 elements | 1,428.3 | 1,474.8 | 1.03× slower |
| Column-major output: bitwise xor **NumPy wins** | 99 × 331, int64, transposed | 8,571.7 | 8,849.0 | 1.03× slower |
| Column-major output: add **NumPy wins** | 99 × 331, int64, transposed | 8,583.9 | 8,857.7 | 1.03× slower |
| add: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,388.0 | 1,432.0 | 1.03× slower |
| Column-major output: negative **NumPy wins** | 99 × 331, float64, transposed | 5,973.1 | 6,159.9 | 1.03× slower |
| subtract: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 61,548.0 | 63,398.0 | 1.03× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 19,999.9 | 20,600.2 | 1.03× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 1,403.1 | 1,444.6 | 1.03× slower |
| Output reuse: divide: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, float64 | 59,730.0 | 61,404.0 | 1.03× slower |
| Column-major output: add **NumPy wins** | 128 × 256, int64, transposed | 8,608.5 | 8,842.2 | 1.03× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 1,407.7 | 1,444.3 | 1.03× slower |
| concatenate: rank 3, bool, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 | 127,900.0 | 131,120.0 | 1.03× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 20,199.9 | 20,700.0 | 1.02× slower |
| Output reuse: divide: rank 1, same shape, separate **Below 2.0×** | 300,000, float64 | 76,634.0 | 78,502.0 | 1.02× slower |
| Output reuse: divide: rank 1, same shape, right **Below 2.0×** | 300,000, float64 | 59,186.0 | 60,588.0 | 1.02× slower |
| multiply: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,402.0 | 1,434.0 | 1.02× slower |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, float64 | 59,218.0 | 60,554.0 | 1.02× slower |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 6,806.7 | 6,959.5 | 1.02× slower |
| Output reuse: sin **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 207,550.5 | 212,158.2 | 1.02× slower |
| Strided predicates: isneginf **NumPy wins** | 256 × 128, float64, fully reversed | 12,171.3 | 12,441.3 | 1.02× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 50.0 | 51.1 | 1.02× slower |
| Column-major output: bitwise xor **NumPy wins** | 128 × 256, int64, transposed | 8,620.4 | 8,799.3 | 1.02× slower |
| divide: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 60,812.0 | 62,072.0 | 1.02× slower |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 26,274.5 | 26,802.5 | 1.02× slower |
| multiply: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 61,594.0 | 62,768.0 | 1.02× slower |
| Column-major output: bitwise and **NumPy wins** | 128 × 256, int64, transposed | 8,642.7 | 8,798.4 | 1.02× slower |
| norm: rank 2, int64, reversed, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 88,200.0 | 89,720.0 | 1.02× slower |
| Column-major output: sqrt **NumPy wins** | 128 × 256, float64, transposed | 10,964.4 | 11,150.0 | 1.02× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 50.2 | 51.0 | 1.02× slower |
| divide: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, float64 | 61,502.0 | 62,486.0 | 1.02× slower |
| Column-major output: bitwise or **NumPy wins** | 128 × 256, int64, transposed | 8,621.7 | 8,755.9 | 1.02× slower |
| Column-major output: sqrt **NumPy wins** | 99 × 331, float64, transposed | 10,947.9 | 11,109.4 | 1.01× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 13,700.0 | 13,900.0 | 1.01× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 1,418.2 | 1,434.7 | 1.01× slower |
| subtract: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,412.0 | 1,428.0 | 1.01× slower |
| Temporary arrays: add **NumPy wins** | 35,937 × 3, float64, matrix/matrix | 26,500.0 | 26,799.0 | 1.01× slower |
| divide: rank 1, same shape, allocate **NumPy wins** | 300,000, float64 | 77,722.0 | 78,580.0 | 1.01× slower |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 9,829.2 | 9,926.5 | 1.01× slower |
| divide: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, float64 | 80,114.0 | 80,898.0 | 1.01× slower |
| Temporary arrays: multiply **NumPy wins** | 35,937 elements, float64, vector/vector | 9,163.5 | 9,251.0 | 1.01× slower |
| norm: rank 1, int64, contiguous, axis=None, ord=1 **NumPy wins** | 35,937 elements | 27,780.0 | 28,040.0 | 1.01× slower |
| Output reuse: nanmax across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 15,734.5 | 15,852.0 | 1.01× slower |
| Output reuse: divide: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, float64 | 60,662.0 | 61,102.0 | 1.01× slower |
| Output reuse: nanmin across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 15,763.7 | 15,856.2 | 1.01× slower |
| norm: rank 1, int64, reversed, axis=None, ord=2 **NumPy wins** | 35,937 elements | 30,720.0 | 30,900.0 | 1.01× slower |
| Column-major output: multiply **NumPy wins** | 99 × 331, float64, transposed | 8,787.3 | 8,834.7 | 1.01× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 53,340.0 | 53,620.0 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 6,841.5 | 6,871.0 | 1.00× slower |
| pow **NumPy wins** | 1,024 elements | 6,843.9 | 6,871.9 | 1.00× slower |
| Column-major output: subtract **NumPy wins** | 99 × 331, float64, transposed | 8,801.3 | 8,834.0 | 1.00× slower |
| Column-major output: add **NumPy wins** | 99 × 331, float64, transposed | 8,764.5 | 8,790.8 | 1.00× slower |
| log10 **NumPy wins** | 1,024 elements | 4,708.0 | 4,721.5 | 1.00× slower |
| Column-major output: divide **NumPy wins** | 99 × 331, float64, transposed | 8,777.2 | 8,802.1 | 1.00× slower |
| bitwise or: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, int64 | 79,750.0 | 79,928.0 | 1.00× slower |
| arcsinh **NumPy wins** | 1,024 elements | 6,710.2 | 6,715.2 | 1.00× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 23,100.0 | 23,100.0 | 1.00× slower |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 14,700.0 | same speed |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 499.9 | 499.9 | same speed |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.1 | 499.9 | 1.00× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 25,360.0 | 25,320.0 | 1.00× faster |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, float64 | 61,500.0 | 61,364.0 | 1.00× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 11,050.0 | 1.00× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 35,937 elements | 31,080.0 | 30,920.0 | 1.01× faster |
| divide: rank 1, same shape, in-place | 300,000, float64 | 61,858.0 | 61,444.0 | 1.01× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,114.7 | 5,079.7 | 1.01× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 78,096.0 | 77,510.0 | 1.01× faster |
| Output reuse: logical and: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 9,250.0 | 9,172.0 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,200.1 | 11,100.0 | 1.01× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 79,352.0 | 78,632.0 | 1.01× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, float64 | 79,530.0 | 78,722.0 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,950.0 | 13,800.1 | 1.01× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 78,556.0 | 77,700.0 | 1.01× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,178.5 | 3,142.2 | 1.01× faster |
| Output reuse: logical or: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 9,276.0 | 9,164.0 | 1.01× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,950.0 | 3,900.1 | 1.01× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,161.8 | 10,032.0 | 1.01× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, int64 | 78,824.0 | 77,696.0 | 1.01× faster |
| divide: rank 2, same shape, allocate | 100,000 × 3, float64 | 81,124.0 | 79,958.0 | 1.01× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 24,960.0 | 24,580.0 | 1.02× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 7,129.2 | 7,015.3 | 1.02× faster |
| arctan2 | 1,024 elements | 8,676.7 | 8,535.2 | 1.02× faster |
| random.uniform | 1,024 elements | 4,700.8 | 4,621.7 | 1.02× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 17,044.8 | 16,740.5 | 1.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 13,900.0 | 1.02× faster |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 425.0 | 416.0 | 1.02× faster |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 423.5 | 414.5 | 1.02× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 24,733.3 | 24,200.0 | 1.02× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.1 | 8,699.9 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,299.9 | 8,099.9 | 1.02× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 43,300.1 | 42,233.3 | 1.03× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, int64 | 77,272.0 | 75,322.0 | 1.03× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 3,161.9 | 3,081.0 | 1.03× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 7,044.7 | 6,863.0 | 1.03× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 6,989.5 | 6,805.0 | 1.03× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 14,999.9 | 14,600.1 | 1.03× faster |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 428.0 | 416.5 | 1.03× faster |
| Output reuse: logical and: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 9,262.0 | 9,010.0 | 1.03× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 23,680.0 | 23,020.0 | 1.03× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 23,400.0 | 22,740.0 | 1.03× faster |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 421.5 | 409.5 | 1.03× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 3,171.4 | 3,081.0 | 1.03× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 11,335.7 | 11,007.5 | 1.03× faster |
| Output reuse: divide: rank 1, same shape, left **Below 2.0×** | 300,000, float64 | 61,626.0 | 59,824.0 | 1.03× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 23,980.0 | 23,260.0 | 1.03× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 25,200.0 | 24,440.0 | 1.03× faster |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 425.0 | 412.0 | 1.03× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,154.0 | 5,964.7 | 1.03× faster |
| Output reuse: logical xor: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 9,458.0 | 9,166.0 | 1.03× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 9,288.0 | 9,000.0 | 1.03× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 7,866.0 | 7,622.0 | 1.03× faster |
| Output reuse: logical or: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 9,282.0 | 8,994.0 | 1.03× faster |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 425.0 | 411.5 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 5,471.0 | 5,295.5 | 1.03× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, int64 | 78,046.0 | 75,500.0 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 8,800.1 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 11,700.0 | 1.03× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 24,080.0 | 23,280.0 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 196.9 | 190.3 | 1.03× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 8,600.1 | 1.03× faster |
| sinh | 1,024 elements | 4,928.5 | 4,762.0 | 1.03× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,171.5 | 4,995.0 | 1.04× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 26,640.0 | 25,720.0 | 1.04× faster |
| Output reuse: logical and: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 7,856.0 | 7,584.0 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 11,100.0 | 1.04× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 4,139.5 | 3,995.2 | 1.04× faster |
| Output reuse: logical or: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 7,856.0 | 7,582.0 | 1.04× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 26,880.0 | 25,940.0 | 1.04× faster |
| logical or: rank 2, same shape, allocate | 100,000 × 3, bool | 9,524.0 | 9,188.0 | 1.04× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 7,862.0 | 7,584.0 | 1.04× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, bool | 7,830.0 | 7,550.0 | 1.04× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 7,848.0 | 7,564.0 | 1.04× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 19,240.0 | 18,540.0 | 1.04× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,279.5 | 5,086.5 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,199.8 | 7,899.9 | 1.04× faster |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 423.5 | 408.0 | 1.04× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, bool | 9,562.0 | 9,212.0 | 1.04× faster |
| logical and: rank 2, same shape, allocate | 100,000 × 3, bool | 9,558.0 | 9,206.0 | 1.04× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 4,334.0 | 4,173.0 | 1.04× faster |
| integer positive | 1,024 elements, int64 | 431.3 | 415.2 | 1.04× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 22,500.0 | 21,660.0 | 1.04× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 9,310.0 | 8,960.0 | 1.04× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, bool | 7,818.0 | 7,524.0 | 1.04× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,461.5 | 4,293.2 | 1.04× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 7,824.0 | 7,524.0 | 1.04× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 23,720.0 | 22,800.0 | 1.04× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 35,937 × 3 | 89,480.0 | 85,900.0 | 1.04× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 4,507.7 | 4,323.3 | 1.04× faster |
| logical and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,624.0 | 9,226.0 | 1.04× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 26,000.0 | 24,920.0 | 1.04× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 38,333.3 | 36,733.3 | 1.04× faster |
| sin | 1,024 elements | 4,110.7 | 3,938.6 | 1.04× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,338.5 | 7,030.0 | 1.04× faster |
| integer absolute | 1,024 elements, int64 | 432.1 | 413.9 | 1.04× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 38,433.4 | 36,800.0 | 1.04× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 38,333.3 | 36,700.0 | 1.04× faster |
| Contour: read-only buffer | 100 × 2, float64 | 348.5 | 333.5 | 1.04× faster |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 426.5 | 408.0 | 1.05× faster |
| log1p | 1,024 elements | 4,859.5 | 4,648.5 | 1.05× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 26,220.0 | 25,080.0 | 1.05× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, bool | 9,570.0 | 9,152.0 | 1.05× faster |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 431.5 | 412.5 | 1.05× faster |
| Output reuse: logical and: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 7,844.0 | 7,498.0 | 1.05× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 44,380.0 | 42,400.0 | 1.05× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,636.0 | 9,206.0 | 1.05× faster |
| Output reuse: logical and: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 7,910.0 | 7,554.0 | 1.05× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 23,000.0 | 21,960.0 | 1.05× faster |
| integer abs | 1,024 elements, int64 | 434.3 | 414.2 | 1.05× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,499.9 | 6,200.0 | 1.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,975.8 | 1,884.0 | 1.05× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,523.3 | 4,312.8 | 1.05× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, bool | 9,622.0 | 9,172.0 | 1.05× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 25,280.0 | 24,080.0 | 1.05× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 23,840.0 | 22,700.0 | 1.05× faster |
| ravel multi index | 3 elements | 674.2 | 642.0 | 1.05× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 23,780.0 | 22,640.0 | 1.05× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 3,197.5 | 3,043.5 | 1.05× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 26,160.0 | 24,900.0 | 1.05× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 23,200.0 | 22,080.0 | 1.05× faster |
| Output reuse: logical or: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 7,858.0 | 7,478.0 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.1 | 8,850.0 | 1.05× faster |
| arcsin | 1,024 elements | 4,237.2 | 4,032.0 | 1.05× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 11,700.0 | 1.05× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,277.3 | 3,116.4 | 1.05× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 9,448.0 | 8,984.0 | 1.05× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 25,860.0 | 24,580.0 | 1.05× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 25,980.0 | 24,660.0 | 1.05× faster |
| Output reuse: logical or: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 7,954.0 | 7,546.0 | 1.05× faster |
| Contour: read-only buffer | 1,000 × 2, float64 | 350.5 | 332.5 | 1.05× faster |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 425.0 | 403.0 | 1.05× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, bool | 7,938.0 | 7,526.0 | 1.05× faster |
| logical and: rank 1, same shape, allocate | 300,000, bool | 9,554.0 | 9,058.0 | 1.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.1 | 10,900.0 | 1.06× faster |
| Output reuse: logical xor: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 9,460.0 | 8,966.0 | 1.06× faster |
| Output reuse: logical and: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 7,974.0 | 7,556.0 | 1.06× faster |
| logical xor: rank 2, same shape, allocate | 100,000 × 3, bool | 9,716.0 | 9,204.0 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,450.0 | 7,999.9 | 1.06× faster |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 425.5 | 402.5 | 1.06× faster |
| arctan | 1,024 elements | 3,602.0 | 3,406.5 | 1.06× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.1 | 8,699.9 | 1.06× faster |
| Output reuse: logical or: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 7,994.0 | 7,556.0 | 1.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 8,600.1 | 1.06× faster |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 425.5 | 402.0 | 1.06× faster |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 424.5 | 401.0 | 1.06× faster |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 426.0 | 402.0 | 1.06× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,293.0 | 3,106.6 | 1.06× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 19,340.0 | 18,240.0 | 1.06× faster |
| logical xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,754.0 | 9,196.0 | 1.06× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 22,600.0 | 21,280.0 | 1.06× faster |
| sin out **Below 2.0×** | 512 elements | 2,730.0 | 2,570.0 | 1.06× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 26,500.0 | 24,940.0 | 1.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,021.1 | 1,901.6 | 1.06× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 1,009.0 | 948.0 | 1.06× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 7,964.0 | 7,482.0 | 1.06× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, bool | 7,916.0 | 7,434.0 | 1.06× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,792.0 | 9,194.0 | 1.07× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 22,900.0 | 21,500.0 | 1.07× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, bool | 9,552.0 | 8,966.0 | 1.07× faster |
| logical or: rank 1, same shape, allocate | 300,000, bool | 9,560.0 | 8,972.0 | 1.07× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 19,160.0 | 17,960.0 | 1.07× faster |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 429.5 | 402.5 | 1.07× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,614.0 | 9,000.0 | 1.07× faster |
| Arguments: unique equal nan | 512 elements | 7,865.0 | 7,360.0 | 1.07× faster |
| minimum | 35,937 × 1, float64 | 9,332.5 | 8,731.2 | 1.07× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 19,240.0 | 18,000.0 | 1.07× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 7,960.0 | 7,444.0 | 1.07× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, bool | 9,836.0 | 9,196.0 | 1.07× faster |
| log | 1,024 elements | 3,153.5 | 2,948.0 | 1.07× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 23,780.0 | 22,220.0 | 1.07× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,826.6 | 8,243.8 | 1.07× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 26,220.0 | 24,480.0 | 1.07× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 23,160.0 | 21,620.0 | 1.07× faster |
| log2 | 1,024 elements | 3,145.3 | 2,936.0 | 1.07× faster |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 428.0 | 399.5 | 1.07× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 19,180.0 | 17,900.0 | 1.07× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 23,300.0 | 21,740.0 | 1.07× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,307.4 | 3,085.9 | 1.07× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 25,960.0 | 24,200.0 | 1.07× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,648.5 | 2,467.5 | 1.07× faster |
| stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 23,833.3 | 22,200.0 | 1.07× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,366.2 | 12,440.8 | 1.07× faster |
| integer operator.positive | 1,024 elements, int64 | 443.0 | 412.1 | 1.07× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 44,433.3 | 41,300.0 | 1.08× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,499.9 | 7,899.9 | 1.08× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 26,280.0 | 24,420.0 | 1.08× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,360.0 | 17,060.0 | 1.08× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 44,566.7 | 41,400.0 | 1.08× faster |
| cos | 1,024 elements | 2,856.2 | 2,651.2 | 1.08× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 16,640.0 | 15,440.0 | 1.08× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,360.0 | 15,180.0 | 1.08× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 16,560.0 | 15,360.0 | 1.08× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 2,700.0 | 2,503.5 | 1.08× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 6,155.0 | 5,707.0 | 1.08× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 7,640.0 | 7,078.0 | 1.08× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.1 | 6,200.0 | 1.08× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 18,740.0 | 17,340.0 | 1.08× faster |
| integer less equal | 1,024 elements, int64 | 444.2 | 410.5 | 1.08× faster |
| expm1 | 1,024 elements | 3,005.3 | 2,776.0 | 1.08× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 9,012.5 | 8,321.9 | 1.08× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,380.0 | 15,120.0 | 1.08× faster |
| logical xor: rank 1, same shape, allocate | 300,000, bool | 9,724.0 | 8,976.0 | 1.08× faster |
| Array method: tolist | 3 elements | 95.5 | 88.1 | 1.08× faster |
| integer operator.absolute | 1,024 elements, int64 | 443.5 | 408.6 | 1.09× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 16,600.0 | 15,260.0 | 1.09× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 16,580.0 | 15,240.0 | 1.09× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 27,680.0 | 25,440.0 | 1.09× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 19,340.0 | 17,740.0 | 1.09× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 30,033.4 | 27,533.3 | 1.09× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,380.0 | 13,180.0 | 1.09× faster |
| squared length | 16,384 values, stepped bool | 5,089.0 | 4,660.5 | 1.09× faster |
| exp | 1,024 elements | 2,309.3 | 2,114.0 | 1.09× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,900.0 | 17,280.0 | 1.09× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 18,660.0 | 17,060.0 | 1.09× faster |
| Arguments: unravel index order | 512 coordinates, F order | 1,630.0 | 1,490.0 | 1.09× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,840.0 | 17,220.0 | 1.09× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,060.0 | 14,640.0 | 1.10× faster |
| integer greater | 1,024 elements, int64 | 442.8 | 403.4 | 1.10× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,520.0 | 15,020.0 | 1.10× faster |
| Arguments: asarray copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 19,500.0 | 17,720.0 | 1.10× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 19,640.0 | 17,840.0 | 1.10× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 54,433.3 | 49,433.4 | 1.10× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 19,500.0 | 17,700.0 | 1.10× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 15,380.0 | 13,960.0 | 1.10× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,223.0 | 6,553.0 | 1.10× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,226.5 | 6,552.5 | 1.10× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,660.0 | 15,100.0 | 1.10× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 19,660.0 | 17,800.0 | 1.10× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 95,666.7 | 86,600.0 | 1.10× faster |
| Contour: read-only buffer | 36 × 2, float64 | 348.0 | 315.0 | 1.10× faster |
| Contour: read-only buffer | 12 × 2, float64 | 346.0 | 313.0 | 1.11× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 63,160.0 | 57,120.0 | 1.11× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,480.0 | 13,080.0 | 1.11× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,940.0 | 14,380.0 | 1.11× faster |
| Contour: bound column add | 10,000 × 2, float64 | 2,500.0 | 2,255.0 | 1.11× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 16,980.0 | 15,300.0 | 1.11× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 368,033.3 | 331,500.0 | 1.11× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 92,633.3 | 83,433.3 | 1.11× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,840.0 | 13,360.0 | 1.11× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,040.0 | 14,440.0 | 1.11× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 19,640.0 | 17,680.0 | 1.11× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,960.0 | 14,360.0 | 1.11× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 16,920.0 | 15,220.0 | 1.11× faster |
| stack: rank 3, bool, inner step, axis=0 | 4,097 × 3 × 5 | 41,800.0 | 37,600.1 | 1.11× faster |
| arccos | 1,024 elements | 4,575.3 | 4,114.7 | 1.11× faster |
| Contour: column slice add | 10,000 × 2, float64 | 2,670.0 | 2,400.0 | 1.11× faster |
| fmax: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 16,100.0 | 14,460.0 | 1.11× faster |
| Array method: tobytes | 3 elements | 82.2 | 73.8 | 1.11× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 17,060.0 | 15,320.0 | 1.11× faster |
| Arguments: array copy | 8 × 3, float64 | 95.5 | 85.7 | 1.11× faster |
| minimum: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 16,300.0 | 14,620.0 | 1.11× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 92,800.0 | 83,199.9 | 1.12× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, bool | 10,028.0 | 8,990.0 | 1.12× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,789.5 | 2,500.4 | 1.12× faster |
| integer less | 1,024 elements, int64 | 451.4 | 404.6 | 1.12× faster |
| maximum: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 16,180.0 | 14,500.0 | 1.12× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 16,920.0 | 15,160.0 | 1.12× faster |
| fmin: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 16,120.0 | 14,440.0 | 1.12× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 29,233.3 | 26,166.7 | 1.12× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 93,700.0 | 83,866.6 | 1.12× faster |
| integer equal | 1,024 elements, int64 | 452.2 | 404.1 | 1.12× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,775.0 | 2,478.1 | 1.12× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 93,266.7 | 83,266.7 | 1.12× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 48,300.0 | 43,066.6 | 1.12× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,360.0 | 12,800.0 | 1.12× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 6,412.0 | 5,704.0 | 1.12× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,630.0 | 3,227.2 | 1.12× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 93,366.6 | 83,000.0 | 1.12× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.1 | 2,400.0 | 1.13× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.1 | 800.0 | 1.13× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 360.2 | 320.0 | 1.13× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 26,500.0 | 23,533.3 | 1.13× faster |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 450.0 | 399.5 | 1.13× faster |
| fmin.different | 1,024 elements | 528.7 | 469.2 | 1.13× faster |
| fmin | 1,024 elements | 557.0 | 493.5 | 1.13× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 15,524.2 | 13,752.0 | 1.13× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 16,780.0 | 14,820.0 | 1.13× faster |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 452.0 | 399.0 | 1.13× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,900.0 | 11,380.0 | 1.13× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,920.0 | 13,160.0 | 1.13× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,280.0 | 13,460.0 | 1.14× faster |
| integer greater equal | 1,024 elements, int64 | 456.3 | 401.9 | 1.14× faster |
| Contour: minimum identical | 16,384 elements | 3,841.7 | 3,383.3 | 1.14× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,980.0 | 13,180.0 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 207.5 | 182.5 | 1.14× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,025.0 | 7,937.5 | 1.14× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,125.0 | 8,025.0 | 1.14× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 383.5 | 337.0 | 1.14× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 376.7 | 330.5 | 1.14× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,820.0 | 13,000.0 | 1.14× faster |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 455.0 | 399.0 | 1.14× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 389.7 | 341.5 | 1.14× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 388.5 | 340.2 | 1.14× faster |
| argsort | 64 × 64, bool, strided axis 0 | 30,637.8 | 26,820.8 | 1.14× faster |
| in-place power | 1,024 elements | 800.0 | 700.0 | 1.14× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 15,320.0 | 13,400.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 47,420.5 | 41,237.7 | 1.15× faster |
| minimum: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 15,280.0 | 13,260.0 | 1.15× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,100.0 | 7,887.5 | 1.15× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 48,137.5 | 41,669.2 | 1.16× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 15,320.0 | 13,260.0 | 1.16× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 453.5 | 392.5 | 1.16× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 382.0 | 330.5 | 1.16× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 388.3 | 335.7 | 1.16× faster |
| Array method: transpose | 3 elements | 172.8 | 149.3 | 1.16× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 455.0 | 393.0 | 1.16× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 452.5 | 390.5 | 1.16× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 15,320.0 | 13,220.0 | 1.16× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 9,534.4 | 8,222.3 | 1.16× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 453.5 | 391.0 | 1.16× faster |
| Contour: minimum identical | 4,096 elements | 1,050.0 | 904.2 | 1.16× faster |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 456.0 | 392.5 | 1.16× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 57,966.6 | 49,800.0 | 1.16× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,280.0 | 11,400.0 | 1.16× faster |
| Arguments: asarray copy | 8 × 3, float64 | 98.5 | 84.5 | 1.17× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,838.0 | 2,434.0 | 1.17× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, float64 | 1,834.0 | 1,572.0 | 1.17× faster |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 455.0 | 390.0 | 1.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.1 | 600.0 | 1.17× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 336.7 | 288.0 | 1.17× faster |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 456.5 | 390.0 | 1.17× faster |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 459.0 | 392.0 | 1.17× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,577.0 | 8,175.0 | 1.17× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 460.0 | 392.5 | 1.17× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 459.0 | 391.5 | 1.17× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 9,074.2 | 7,732.8 | 1.17× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,272.8 | 9,599.5 | 1.17× faster |
| integer not equal | 1,024 elements, int64 | 475.0 | 404.1 | 1.18× faster |
| Array method: transpose | 1,024 elements | 174.0 | 148.0 | 1.18× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,609.0 | 8,171.0 | 1.18× faster |
| maximum: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 15,160.0 | 12,880.0 | 1.18× faster |
| fmax: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 15,120.0 | 12,840.0 | 1.18× faster |
| Contour: minimum identical | 10,000 elements | 2,485.0 | 2,110.0 | 1.18× faster |
| searchsorted | 1,024 elements | 9,508.7 | 8,063.3 | 1.18× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 56,100.0 | 47,566.6 | 1.18× faster |
| Arguments: sort axis | 512 × 3, float64 | 16,915.0 | 14,330.0 | 1.18× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 355.0 | 300.0 | 1.18× faster |
| integer operator.less equal | 1,024 elements, int64 | 466.7 | 394.0 | 1.18× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 9,016.4 | 7,603.9 | 1.19× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 193.0 | 162.5 | 1.19× faster |
| integer operator.equal | 1,024 elements, int64 | 467.7 | 393.8 | 1.19× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 302,980.0 | 255,040.0 | 1.19× faster |
| integer operator.less | 1,024 elements, int64 | 470.0 | 395.1 | 1.19× faster |
| integer operator.greater | 1,024 elements, int64 | 469.7 | 394.8 | 1.19× faster |
| fmin: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 15,180.0 | 12,740.0 | 1.19× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,237.5 | 7,750.0 | 1.19× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 458.5 | 383.5 | 1.20× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.1 | 1.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.1 | 1.20× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 499.9 | 1.20× faster |
| Array method: tolist.rows | 3 × 3 float64 | 137.5 | 114.5 | 1.20× faster |
| integer operator.greater equal | 1,024 elements, int64 | 474.5 | 394.8 | 1.20× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 466.5 | 387.5 | 1.20× faster |
| hypot | 1,024 elements | 3,044.5 | 2,527.2 | 1.20× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 43,894.5 | 36,384.5 | 1.21× faster |
| Contour: bound column add | 1,000 × 2, float64 | 569.0 | 471.5 | 1.21× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 460.0 | 381.0 | 1.21× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,755.0 | 4,766.5 | 1.21× faster |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 462.5 | 383.0 | 1.21× faster |
| Output reuse: hypot **Below 2.0×** | 512 × 3, float64 | 4,486.5 | 3,715.0 | 1.21× faster |
| Array method: reshape | 1,024 elements | 151.6 | 125.5 | 1.21× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 249,074.0 | 206,179.5 | 1.21× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 6,936.4 | 5,736.4 | 1.21× faster |
| integer minimum | 1,024 elements, int64 | 519.8 | 429.9 | 1.21× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 465.0 | 384.5 | 1.21× faster |
| Array method: tolist | 1,024 elements | 9,504.7 | 7,854.3 | 1.21× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,275.0 | 7,662.5 | 1.21× faster |
| Arguments: interp boundaries | 512 elements | 1,955.0 | 1,615.0 | 1.21× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 249,337.5 | 205,964.5 | 1.21× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 2,027.5 | 1,674.5 | 1.21× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,845.5 | 5,645.4 | 1.21× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 263,896.5 | 217,596.5 | 1.21× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 248,372.8 | 204,517.2 | 1.21× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 264,696.5 | 217,538.2 | 1.22× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,340.0 | 11,780.0 | 1.22× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 2,300.1 | 1.22× faster |
| integer maximum | 1,024 elements, int64 | 524.9 | 431.1 | 1.22× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,760.0 | 11,300.0 | 1.22× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,649.6 | 2,996.5 | 1.22× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 44,301.5 | 36,321.5 | 1.22× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 117.8 | 96.5 | 1.22× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 264,530.5 | 216,655.0 | 1.22× faster |
| unique | 1,024 elements | 12,487.0 | 10,224.0 | 1.22× faster |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,648.0 | 2,983.6 | 1.22× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 9,550.0 | 7,800.0 | 1.22× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 800.0 | 649.9 | 1.23× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 9,342.0 | 7,586.0 | 1.23× faster |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 9,360.0 | 7,596.0 | 1.23× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 295.3 | 239.1 | 1.24× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 9,714.8 | 7,858.2 | 1.24× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, bool | 9,328.0 | 7,544.0 | 1.24× faster |
| Arguments: identity dtype | 512 × 512, int64 | 20,435.0 | 16,525.0 | 1.24× faster |
| Output reuse: logical xor: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 9,350.0 | 7,560.0 | 1.24× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 3,058.5 | 2,471.5 | 1.24× faster |
| where | 1,024 elements | 1,128.5 | 911.4 | 1.24× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, bool | 9,348.0 | 7,548.0 | 1.24× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 9,512.5 | 7,675.0 | 1.24× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 464.0 | 374.0 | 1.24× faster |
| Output reuse: logical xor: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 9,414.0 | 7,572.0 | 1.24× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,628.9 | 1,309.0 | 1.24× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 465.5 | 374.0 | 1.24× faster |
| Output reuse: logical xor: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 9,344.0 | 7,506.0 | 1.24× faster |
| stack: rank 2, bool, inner step, axis=0 | 4,097 × 3 | 9,787.5 | 7,850.0 | 1.25× faster |
| Arguments: tobytes order | 8 × 3, float64 | 257.8 | 206.5 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 499.9 | 400.0 | 1.25× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.1 | 400.0 | 1.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,983.2 | 1,585.2 | 1.25× faster |
| Output reuse: logical xor: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 9,368.0 | 7,482.0 | 1.25× faster |
| integer operator.not equal | 1,024 elements, int64 | 494.8 | 393.6 | 1.26× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 9,402.0 | 7,460.0 | 1.26× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,900.0 | 5,472.7 | 1.26× faster |
| Arguments: ravel multi index modes | 512 elements | 2,270.0 | 1,800.0 | 1.26× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 301.6 | 239.1 | 1.26× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 301.6 | 239.1 | 1.26× faster |
| Array method: prod | 1,024 elements | 1,724.7 | 1,367.2 | 1.26× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,625.0 | 7,625.0 | 1.26× faster |
| stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 4,900.0 | 3,866.7 | 1.27× faster |
| determinant | 32 × 32 | 6,455.8 | 5,094.4 | 1.27× faster |
| Output reuse: nanmax across rows **Below 2.0×** | 512 × 64, float64 | 12,276.3 | 9,679.5 | 1.27× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,328.0 | 8,128.5 | 1.27× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,351.0 | 8,142.0 | 1.27× faster |
| Output reuse: nanmin across rows **Below 2.0×** | 512 × 64, float64 | 12,280.8 | 9,637.3 | 1.27× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 9,800.0 | 7,675.0 | 1.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,637.5 | 1,282.0 | 1.28× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,016.0 | 1,578.0 | 1.28× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,014.0 | 1,576.0 | 1.28× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 1,518.5 | 1,187.7 | 1.28× faster |
| Array method: ravel | 1,024 elements | 97.5 | 76.2 | 1.28× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,787.5 | 7,650.0 | 1.28× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,090.9 | 5,536.4 | 1.28× faster |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, float64 | 1,422.0 | 1,110.0 | 1.28× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 9,850.0 | 7,675.0 | 1.28× faster |
| Array method: ravel | 3 elements | 97.8 | 76.0 | 1.29× faster |
| linalg.det | 32 × 32 | 6,567.4 | 5,097.2 | 1.29× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 1,527.7 | 1,184.6 | 1.29× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 200,305.2 | 155,115.5 | 1.29× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,327.3 | 5,663.6 | 1.29× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,372.1 | 1,059.5 | 1.29× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,172.7 | 5,536.4 | 1.30× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, float64 | 1,428.0 | 1,102.0 | 1.30× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 353,833.3 | 272,899.9 | 1.30× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 3,205.5 | 2,472.0 | 1.30× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,008.0 | 1,546.0 | 1.30× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,886.3 | 2,987.8 | 1.30× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 1,166,366.7 | 896,200.1 | 1.30× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 54,200.0 | 41,500.0 | 1.31× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,327.3 | 5,600.0 | 1.31× faster |
| fmax | 1,024 elements | 550.0 | 419.2 | 1.31× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 255,380.0 | 194,400.0 | 1.31× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 60,700.0 | 46,200.0 | 1.31× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 6,542.0 | 4,974.7 | 1.32× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,307.8 | 2,512.9 | 1.32× faster |
| stack: rank 3, bool, inner step, axis=0 | 576 × 3 × 5 | 7,336.4 | 5,572.7 | 1.32× faster |
| Arguments: ravel multi index modes | 8 elements | 659.0 | 500.5 | 1.32× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,607.3 | 1,220.0 | 1.32× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,800.0 | 8,175.0 | 1.32× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 469,485.3 | 355,337.0 | 1.32× faster |
| logical and: int64 / float scalar first | 10,000 elements | 6,563.0 | 4,967.0 | 1.32× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 437,500.5 | 330,962.5 | 1.32× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 439,228.2 | 331,759.2 | 1.32× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,381.8 | 5,572.7 | 1.32× faster |
| Arguments: astype copy | 8 × 3, float64 | 106.0 | 80.0 | 1.33× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 288,689.3 | 217,843.5 | 1.33× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 437,795.5 | 330,311.7 | 1.33× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 6,300.0 | 4,750.0 | 1.33× faster |
| divide: rank 2, same shape, allocate | 2,048 × 3, float64 | 2,070.0 | 1,560.0 | 1.33× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 56,766.7 | 42,733.3 | 1.33× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 13,528.0 | 10,177.5 | 1.33× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 22,165.0 | 16,670.0 | 1.33× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 9,775.0 | 7,340.7 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,200.0 | 899.9 | 1.33× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 2,205.0 | 1,653.0 | 1.33× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 4,097 × 3 × 3 | 20,500.0 | 15,366.7 | 1.33× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,436.4 | 5,572.7 | 1.33× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,394.3 | 1,043.8 | 1.34× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 2,700.0 | 2,020.0 | 1.34× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 7,563.6 | 5,654.5 | 1.34× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 4,491.3 | 3,354.8 | 1.34× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,972.3 | 1,472.7 | 1.34× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 4,097 × 3 × 3 | 20,566.6 | 15,333.3 | 1.34× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,750.0 | 8,012.5 | 1.34× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 71,933.3 | 53,599.9 | 1.34× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 4,503.0 | 3,353.8 | 1.34× faster |
| Arguments: randint dtype | 512 Boolean elements | 3,210.0 | 2,390.0 | 1.34× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 740.3 | 551.0 | 1.34× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 11,200.0 | 8,325.0 | 1.35× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 4,520.5 | 3,357.7 | 1.35× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 4,097 × 3 × 3 | 20,733.3 | 15,400.0 | 1.35× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 6,262.5 | 4,650.0 | 1.35× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 4,097 × 3 × 9 | 58,966.7 | 43,733.4 | 1.35× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 4,097 × 3 × 9 | 58,900.0 | 43,633.3 | 1.35× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 4,097 × 3 × 9 | 59,133.3 | 43,733.4 | 1.35× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 4,097 × 3 × 9 | 59,233.3 | 43,800.0 | 1.35× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,410.2 | 2,517.2 | 1.35× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 10,925.0 | 8,062.5 | 1.36× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 490.0 | 361.5 | 1.36× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 482,854.5 | 355,745.3 | 1.36× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 346,033.4 | 254,866.7 | 1.36× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 83,800.0 | 61,666.7 | 1.36× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 45,300.0 | 33,333.4 | 1.36× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 491.5 | 361.5 | 1.36× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 4,097 × 3 × 3 | 20,533.3 | 15,100.0 | 1.36× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 13,859.0 | 10,176.5 | 1.36× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 45,033.3 | 33,066.7 | 1.36× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 63,033.3 | 46,200.0 | 1.36× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 486,419.7 | 356,306.7 | 1.37× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 7,736.4 | 5,663.6 | 1.37× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,029.3 | 1,485.2 | 1.37× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 4,097 × 3 × 9 | 58,900.0 | 43,033.4 | 1.37× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 4,097 × 3 × 9 | 59,000.0 | 42,999.9 | 1.37× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 56,733.3 | 41,333.3 | 1.37× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 4,097 × 3 × 9 | 58,966.7 | 42,933.3 | 1.37× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,099.9 | 800.0 | 1.37× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 498.5 | 362.5 | 1.38× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 59,133.4 | 43,000.0 | 1.38× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 491,040.8 | 356,718.2 | 1.38× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 49,247.2 | 35,715.5 | 1.38× faster |
| Array method: reshape | 3 elements | 151.4 | 109.7 | 1.38× faster |
| squared length | 16,384 values, packed bool | 785.8 | 569.3 | 1.38× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 7,358.2 | 5,316.5 | 1.38× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 6,437.5 | 4,650.0 | 1.38× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 338,533.3 | 244,466.7 | 1.38× faster |
| count nonzero | 16,384 values, packed bool | 785.5 | 566.7 | 1.39× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 45,433.3 | 32,733.3 | 1.39× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,543.5 | 6,155.0 | 1.39× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 45,000.0 | 32,400.0 | 1.39× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,903.7 | 4,249.5 | 1.39× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,018.2 | 1,451.8 | 1.39× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,538.5 | 6,141.5 | 1.39× faster |
| stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 6,500.0 | 4,675.0 | 1.39× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 900.8 | 646.7 | 1.39× faster |
| Contour: column slice add | 1,000 × 2, float64 | 813.5 | 584.0 | 1.39× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 403.2 | 289.0 | 1.40× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,945.5 | 4,251.8 | 1.40× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 71,550.0 | 51,158.5 | 1.40× faster |
| stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 6,512.5 | 4,650.0 | 1.40× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,509.9 | 1,078.0 | 1.40× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 47,100.0 | 33,599.9 | 1.40× faster |
| Contour: isfinite all | 16,384 elements | 2,900.0 | 2,066.7 | 1.40× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,145.5 | 5,800.0 | 1.40× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 367.0 | 261.2 | 1.40× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 47,600.0 | 33,833.3 | 1.41× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 408.0 | 289.8 | 1.41× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 71,133.3 | 50,433.3 | 1.41× faster |
| Output reuse: logical and **Below 2.0×** | 99 × 331, float64, column-major input and output | 16,577.7 | 11,753.1 | 1.41× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 407.2 | 288.5 | 1.41× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 360.0 | 255.0 | 1.41× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 4,045.8 | 2,862.5 | 1.41× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 498.5 | 352.5 | 1.41× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 8,309.1 | 5,872.7 | 1.41× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 4,097 × 9 | 20,566.7 | 14,533.3 | 1.42× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 4,097 × 9 | 20,633.3 | 14,566.7 | 1.42× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.1 | 1,899.9 | 1.42× faster |
| Output reuse: positive **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 15,525.5 | 10,923.0 | 1.42× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 7,058.7 | 4,965.3 | 1.42× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 410.5 | 288.7 | 1.42× faster |
| Column-major output: logical and | 99 × 331, float64, transposed | 16,731.1 | 11,767.1 | 1.42× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 4,097 × 9 | 20,666.7 | 14,533.4 | 1.42× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 8,390.9 | 5,890.9 | 1.42× faster |
| float64 | scalar 3 | 110.7 | 77.7 | 1.42× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 3,499.0 | 2,456.3 | 1.42× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 4,097 × 9 | 20,766.6 | 14,566.7 | 1.43× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 545.3 | 382.2 | 1.43× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 238,307.0 | 167,064.5 | 1.43× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,209.1 | 5,754.5 | 1.43× faster |
| float64 | scalar 1,024 | 111.0 | 77.7 | 1.43× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,309.0 | 32,415.0 | 1.43× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 699.9 | 1.43× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 37,135.0 | 25,970.0 | 1.43× faster |
| Output reuse: logical and **Below 2.0×** | 128 × 256, float64, column-major input and output | 16,801.7 | 11,746.0 | 1.43× faster |
| Arguments: argsort axis | 512 × 3, float64 | 20,330.0 | 14,195.0 | 1.43× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 4,097 × 9 | 20,500.0 | 14,300.0 | 1.43× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,387.5 | 2,362.9 | 1.43× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,391.0 | 2,364.1 | 1.43× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 4,558.5 | 3,176.7 | 1.43× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,066.7 | 2,833.3 | 1.44× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,725.0 | 6,775.0 | 1.44× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,725.0 | 6,775.0 | 1.44× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 4,062.5 | 2,829.2 | 1.44× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 230.0 | 160.0 | 1.44× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 6,725.0 | 4,675.0 | 1.44× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 17,021.9 | 11,826.6 | 1.44× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 4,097 × 9 | 20,600.0 | 14,300.0 | 1.44× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 4,097 × 3 × 3 | 20,566.6 | 14,266.6 | 1.44× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 4,097 × 3 × 3 | 20,433.4 | 14,166.7 | 1.44× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 4,097 × 3 × 3 | 20,533.3 | 14,233.3 | 1.44× faster |
| Arguments: add casting unsafe **Below 2.0×** | 8 × 3, float64 | 762.5 | 528.5 | 1.44× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 4,097 × 9 | 20,600.0 | 14,266.7 | 1.44× faster |
| stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 47,300.0 | 32,733.3 | 1.45× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 47,600.1 | 32,933.4 | 1.45× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 4,097 × 9 | 20,766.6 | 14,366.7 | 1.45× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 44,133.4 | 30,500.0 | 1.45× faster |
| Arguments: bincount minlength | 512 elements | 985.0 | 680.0 | 1.45× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 6,566.0 | 4,532.0 | 1.45× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 8,663.0 | 5,975.5 | 1.45× faster |
| stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 47,466.7 | 32,733.3 | 1.45× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 20,700.0 | 14,266.7 | 1.45× faster |
| bincount | 1,024 elements | 1,561.7 | 1,075.5 | 1.45× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 1,207,233.3 | 830,700.0 | 1.45× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,339.5 | 5,045.0 | 1.45× faster |
| Output reuse: logical and: int64 / int scalar first **Below 2.0×** | 10,000 elements | 6,601.0 | 4,536.2 | 1.46× faster |
| iterable | 1,024 elements | 107.8 | 74.0 | 1.46× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,083.3 | 2,804.2 | 1.46× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,351.0 | 5,044.5 | 1.46× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 4,538.7 | 3,112.0 | 1.46× faster |
| signbit | 1,024 elements | 425.2 | 291.5 | 1.46× faster |
| stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 47,566.7 | 32,600.0 | 1.46× faster |
| Arguments: bincount weights | 512 elements | 1,080.0 | 740.0 | 1.46× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 51,033.3 | 34,933.3 | 1.46× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 50,933.3 | 34,833.3 | 1.46× faster |
| iterable | 3 elements | 108.2 | 74.0 | 1.46× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,678.7 | 9,346.5 | 1.46× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 411.3 | 281.0 | 1.46× faster |
| Output reuse: logical and: int64 / int scalar **Below 2.0×** | 10,000 elements | 6,627.3 | 4,528.0 | 1.46× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 4,552.0 | 3,108.2 | 1.46× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 50,933.3 | 34,766.7 | 1.47× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 2,200.0 | 1,499.9 | 1.47× faster |
| logical and: int64 / float scalar | 10,000 elements | 6,626.0 | 4,515.0 | 1.47× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 51,100.0 | 34,800.0 | 1.47× faster |
| logical and: int64 / int scalar first | 10,000 elements | 6,639.0 | 4,521.2 | 1.47× faster |
| Output reuse: logical not **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,210.1 | 6,951.2 | 1.47× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 9,975.0 | 6,787.5 | 1.47× faster |
| Output reuse: logical not **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,203.7 | 6,941.7 | 1.47× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 14,305.5 | 9,710.0 | 1.47× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 96,766.7 | 65,666.7 | 1.47× faster |
| logical and: int64 / int scalar | 10,000 elements | 6,664.0 | 4,521.2 | 1.47× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 11,982.0 | 8,129.0 | 1.47× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 46,000.0 | 31,166.7 | 1.48× faster |
| zeros | 1,024 elements | 244.3 | 165.2 | 1.48× faster |
| where(condition): 2d | 8 × 2 | 460.0 | 310.0 | 1.48× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 10,100.0 | 6,800.0 | 1.49× faster |
| stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 4,900.0 | 3,290.9 | 1.49× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 10,372.6 | 6,964.2 | 1.49× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,118.2 | 6,790.9 | 1.49× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 322.2 | 216.0 | 1.49× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 7,403.3 | 4,960.5 | 1.49× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 7,428.2 | 4,969.3 | 1.49× faster |
| Arguments: empty dtype | 8 × 3, int64 | 190.0 | 127.0 | 1.50× faster |
| sort | 64 × 64, bool, strided axis 0 | 29,875.5 | 19,967.8 | 1.50× faster |
| unravel index | 1,024 elements | 1,970.0 | 1,316.5 | 1.50× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 1,565.0 | 1,045.0 | 1.50× faster |
| stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 4,972.7 | 3,318.2 | 1.50× faster |
| variable-count repeat | 8 elements, float64, contiguous | 899.9 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 899.9 | 600.0 | 1.50× faster |
| Column-major output: logical not | 99 × 331, float64, transposed | 10,436.2 | 6,958.1 | 1.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,699.9 | 1,800.0 | 1.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,699.9 | 1,800.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.1 | 1,800.0 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 900.1 | 599.9 | 1.50× faster |
| in-place power | 3 elements | 300.1 | 200.0 | 1.50× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 323.5 | 215.5 | 1.50× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 194.0 | 129.0 | 1.50× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 20,514.3 | 13,632.2 | 1.50× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,963.6 | 6,618.2 | 1.51× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 4,054.2 | 2,684.5 | 1.51× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 77,258.0 | 51,142.5 | 1.51× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 315.5 | 208.8 | 1.51× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,381.8 | 4,881.8 | 1.51× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,873.5 | 2,558.8 | 1.51× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 327.2 | 216.0 | 1.52× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 10,309.1 | 6,790.9 | 1.52× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,427.3 | 4,890.9 | 1.52× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,238.0 | 6,079.5 | 1.52× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 10,181.8 | 6,690.9 | 1.52× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 4,663.6 | 3,063.6 | 1.52× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 293.5 | 192.8 | 1.52× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 217.2 | 142.5 | 1.52× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,270.5 | 6,072.0 | 1.53× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 4,733.4 | 3,100.0 | 1.53× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 307.0 | 201.0 | 1.53× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 726.6 | 475.0 | 1.53× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 7,545.4 | 4,927.3 | 1.53× faster |
| isfinite | 3 elements | 284.5 | 185.8 | 1.53× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 14,318.2 | 9,345.5 | 1.53× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 815.5 | 530.5 | 1.54× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 10,437.5 | 6,787.5 | 1.54× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 10,587.5 | 6,875.0 | 1.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,191.4 | 1,421.9 | 1.54× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 4,736.4 | 3,072.7 | 1.54× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 10,462.5 | 6,787.5 | 1.54× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 14,336.4 | 9,263.6 | 1.55× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 14,281.8 | 9,227.3 | 1.55× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 1,440.0 | 930.0 | 1.55× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 14,880.4 | 9,607.6 | 1.55× faster |
| stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 10,662.5 | 6,875.0 | 1.55× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 4,866.7 | 3,133.4 | 1.55× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,554.6 | 4,863.6 | 1.55× faster |
| Array method: astype | 3 elements | 213.9 | 137.7 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,504.8 | 968.0 | 1.55× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 4,890.9 | 3,145.5 | 1.55× faster |
| stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 7,945.5 | 5,109.1 | 1.56× faster |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 296.7 | 190.7 | 1.56× faster |
| sqrt | 1,024 elements | 626.9 | 402.8 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,512.5 | 971.0 | 1.56× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 14,327.3 | 9,190.9 | 1.56× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 10,900.0 | 6,987.5 | 1.56× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 10,725.0 | 6,875.0 | 1.56× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 5,188.5 | 3,322.0 | 1.56× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,516.9 | 1,610.2 | 1.56× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,283.5 | 2,100.5 | 1.56× faster |
| Output reuse: 2D logical or with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 269,120.0 | 171,872.7 | 1.57× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 7,718.2 | 4,927.3 | 1.57× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 40,380.5 | 25,778.0 | 1.57× faster |
| Output reuse: prod **Below 2.0×** | 512 × 3, float64 | 3,824.5 | 2,441.3 | 1.57× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 730.9 | 466.4 | 1.57× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,333.3 | 2,762.5 | 1.57× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 10,787.5 | 6,875.0 | 1.57× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,369.9 | 1,509.4 | 1.57× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.1 | 700.0 | 1.57× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 397.8 | 252.7 | 1.57× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,354.2 | 2,766.7 | 1.57× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 307.0 | 195.0 | 1.57× faster |
| stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 10,825.0 | 6,875.0 | 1.57× faster |
| divmod | 1,024 elements | 7,896.5 | 5,009.8 | 1.58× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 8,054.5 | 5,109.1 | 1.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,202.3 | 1,396.1 | 1.58× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 38,333.3 | 24,300.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,899.9 | 1.58× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 8,209.1 | 5,190.9 | 1.58× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 378.1 | 239.1 | 1.58× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 8,081.8 | 5,109.1 | 1.58× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 4,936.4 | 3,118.2 | 1.58× faster |
| nvarray | 1,024 elements | 244.7 | 154.4 | 1.58× faster |
| Contour: minimum identical | 2,048 elements | 804.1 | 507.2 | 1.59× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 379.7 | 239.1 | 1.59× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,454.2 | 2,804.2 | 1.59× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,408.3 | 2,775.0 | 1.59× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 512 × 3 × 9 | 8,728.6 | 5,485.7 | 1.59× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 422.5 | 265.5 | 1.59× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 195,640.0 | 122,920.0 | 1.59× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 299.3 | 188.0 | 1.59× faster |
| take | 1,024 elements | 2,487.5 | 1,561.8 | 1.59× faster |
| integer pow | 3 elements, int64 | 262.6 | 164.8 | 1.59× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,345.5 | 5,863.6 | 1.59× faster |
| hstack: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,472.5 | 5,942.0 | 1.59× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 8,236.4 | 5,163.6 | 1.60× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 423.5 | 265.5 | 1.60× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 422.0 | 264.5 | 1.60× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 423.0 | 265.0 | 1.60× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,264.0 | 791.2 | 1.60× faster |
| maximum | 1,024 elements | 503.4 | 315.0 | 1.60× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,429.2 | 2,770.8 | 1.60× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 297.0 | 185.8 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 500.1 | 1.60× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,381.8 | 5,863.6 | 1.60× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 424.0 | 265.0 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 800.0 | 499.9 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 499.9 | 1.60× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 7,872.7 | 4,918.2 | 1.60× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,462.5 | 2,787.5 | 1.60× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 423.0 | 264.0 | 1.60× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,086.7 | 1,926.2 | 1.60× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 708.2 | 441.8 | 1.60× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 512 × 3 × 9 | 8,771.4 | 5,471.4 | 1.60× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,014.5 | 4,995.5 | 1.60× faster |
| integer power | 3 elements, int64 | 263.9 | 164.5 | 1.60× faster |
| minimum | 1,024 elements | 507.2 | 315.8 | 1.61× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 426.5 | 265.5 | 1.61× faster |
| stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 8,327.3 | 5,181.8 | 1.61× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 40,300.0 | 25,066.6 | 1.61× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 428.0 | 266.0 | 1.61× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 289.0 | 179.5 | 1.61× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,036.5 | 4,991.0 | 1.61× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,084.8 | 1,915.6 | 1.61× faster |
| where(condition): 1d | 8 elements | 290.0 | 180.0 | 1.61× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 4,520.8 | 2,804.2 | 1.61× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 259,260.0 | 160,780.0 | 1.61× faster |
| Output reuse: floor **Below 2.0×** | 15 × 9, float64, column-major input and output | 293.5 | 182.0 | 1.61× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 427.5 | 265.0 | 1.61× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 97,433.3 | 60,366.7 | 1.61× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 385.9 | 239.1 | 1.61× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 259,980.0 | 161,020.0 | 1.61× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 512 × 3 × 9 | 8,857.1 | 5,485.7 | 1.61× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,139.5 | 705.7 | 1.61× faster |
| stack: rank 3, bool, reversed, axis=3 | 4,097 × 3 × 5 | 39,233.3 | 24,266.7 | 1.62× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 9,554.5 | 5,909.1 | 1.62× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 428.5 | 265.0 | 1.62× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 9,600.0 | 5,936.4 | 1.62× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 260,700.0 | 161,080.0 | 1.62× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 7,945.5 | 4,909.1 | 1.62× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,890.9 | 4,872.7 | 1.62× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 287.3 | 177.0 | 1.62× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 309.2 | 190.5 | 1.62× faster |
| Output reuse: nanmax across strided rows **Below 2.0×** | 512 × 64, float64, step -1 | 15,703.5 | 9,669.5 | 1.62× faster |
| Output reuse: nanmin across strided rows **Below 2.0×** | 512 × 64, float64, step -1 | 15,648.0 | 9,633.5 | 1.62× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 512 × 3 × 9 | 8,957.1 | 5,514.3 | 1.62× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 224,993.5 | 138,340.7 | 1.63× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 512 × 3 × 9 | 8,714.3 | 5,357.2 | 1.63× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 39,600.0 | 24,333.3 | 1.63× faster |
| Output reuse: logical xor **Below 2.0×** | 128 × 256, float64, column-major input and output | 19,133.7 | 11,744.5 | 1.63× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 433.5 | 266.0 | 1.63× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,294.3 | 2,634.8 | 1.63× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 262,180.0 | 160,860.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,099.9 | 1,900.1 | 1.63× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 433.5 | 265.5 | 1.63× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 97,000.0 | 59,366.7 | 1.63× faster |
| Output reuse: logical xor **Below 2.0×** | 99 × 331, float64, column-major input and output | 19,296.3 | 11,801.5 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,988.7 | 1,214.8 | 1.64× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 839.5 | 512.8 | 1.64× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 4,558.3 | 2,783.3 | 1.64× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 272.3 | 166.0 | 1.64× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 512 × 3 × 9 | 8,771.4 | 5,342.9 | 1.64× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 19,392.4 | 11,807.7 | 1.64× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 95,366.7 | 58,066.7 | 1.64× faster |
| Arguments: empty dtype | 512 × 3, int64 | 230.0 | 140.0 | 1.64× faster |
| Contour: isfinite all | 10,000 elements | 1,965.0 | 1,195.0 | 1.64× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 512 × 3 × 9 | 8,814.3 | 5,357.2 | 1.65× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 1,419,533.3 | 861,033.3 | 1.65× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,306.3 | 1,397.3 | 1.65× faster |
| Column-major output: logical xor | 99 × 331, float64, transposed | 19,440.7 | 11,765.6 | 1.65× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 512 × 3 × 9 | 8,928.6 | 5,400.0 | 1.65× faster |
| sin out **Below 2.0×** | 8 elements | 290.0 | 175.0 | 1.66× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 283,671.5 | 170,972.0 | 1.66× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,330.4 | 1,401.5 | 1.66× faster |
| arange: integer step float dtype | 10,000 elements | 3,496.8 | 2,102.3 | 1.66× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,510.2 | 1,507.8 | 1.66× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 7,512.5 | 4,512.5 | 1.66× faster |
| Arguments: add output broadcast **Below 2.0×** | 8 × 3, float64 | 714.5 | 429.0 | 1.67× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 274.0 | 164.5 | 1.67× faster |
| stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 41,033.4 | 24,633.4 | 1.67× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,494.5 | 2,097.5 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 999.9 | 600.0 | 1.67× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 95,900.0 | 57,499.9 | 1.67× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 782.0 | 468.4 | 1.67× faster |
| nvarray | 3 elements | 134.5 | 80.5 | 1.67× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 93,300.0 | 55,766.7 | 1.67× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 777.0 | 464.1 | 1.67× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 40,366.7 | 24,066.7 | 1.68× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,254,000.0 | 1,343,260.0 | 1.68× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,609.1 | 5,127.3 | 1.68× faster |
| prod | 1,024 elements | 2,194.0 | 1,305.8 | 1.68× faster |
| empty | 3 elements | 132.6 | 78.9 | 1.68× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 7,562.5 | 4,500.0 | 1.68× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 2,624.0 | 1,560.0 | 1.68× faster |
| stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 41,500.0 | 24,633.3 | 1.68× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 1,581,566.6 | 938,333.3 | 1.69× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 8,727.3 | 5,172.7 | 1.69× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 701,040.0 | 415,460.0 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,006.6 | 1,188.7 | 1.69× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 701,620.0 | 415,500.0 | 1.69× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 94,700.0 | 56,066.7 | 1.69× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,663.6 | 5,127.3 | 1.69× faster |
| Output reuse: 2D logical and with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 4,496.3 | 2,660.8 | 1.69× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 232,500.0 | 137,560.0 | 1.69× faster |
| sqrt out **Below 2.0×** | 512 elements | 465.0 | 275.0 | 1.69× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 477.2 | 282.0 | 1.69× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,825.0 | 2,850.0 | 1.69× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 4,097 × 3 × 9 | 94,999.9 | 56,100.0 | 1.69× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 42,066.7 | 24,833.3 | 1.69× faster |
| frombuffer.writable | 1,024 elements | 170.2 | 100.5 | 1.69× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 7,625.0 | 4,500.0 | 1.69× faster |
| stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 41,766.7 | 24,633.3 | 1.70× faster |
| Output reuse: divmod **Below 2.0×** | 512 × 3, float64 | 12,774.7 | 7,531.0 | 1.70× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,858.3 | 2,862.5 | 1.70× faster |
| Output reuse: divide **Below 2.0×** | 15 × 9, float64, column-major input and output | 318.7 | 187.7 | 1.70× faster |
| rint | 1,024 elements | 454.8 | 267.8 | 1.70× faster |
| Contour: same column | 10,000 × 2, float64 | 170.0 | 100.0 | 1.70× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 849.9 | 499.9 | 1.70× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 297.3 | 174.7 | 1.70× faster |
| zeros | 3 elements | 134.4 | 79.0 | 1.70× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 315.7 | 185.5 | 1.70× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 7,750.0 | 4,550.0 | 1.70× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 234,737.5 | 137,721.5 | 1.70× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 8,818.2 | 5,172.7 | 1.70× faster |
| frombuffer.writable | 3 elements | 172.2 | 101.0 | 1.71× faster |
| stack: rank 3, bool, contiguous, axis=3 | 4,097 × 3 × 5 | 41,500.0 | 24,333.4 | 1.71× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,378.9 | 1,394.5 | 1.71× faster |
| arcsinh | 3 elements | 292.8 | 171.5 | 1.71× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 9,018.2 | 5,281.8 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,944.9 | 1,138.7 | 1.71× faster |
| less | 1,024 elements | 600.6 | 351.4 | 1.71× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 400.5 | 234.0 | 1.71× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 322.2 | 188.3 | 1.71× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 566.7 | 331.0 | 1.71× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 31,566.7 | 18,433.4 | 1.71× faster |
| arange: float stop | 10,000 elements | 3,518.3 | 2,053.3 | 1.71× faster |
| stack: rank 3, bool, inner step, axis=3 | 4,097 × 3 × 5 | 41,900.0 | 24,433.4 | 1.71× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 7,462.5 | 4,350.0 | 1.72× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 264.5 | 154.0 | 1.72× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 16,657.5 | 9,698.0 | 1.72× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 715.6 | 416.4 | 1.72× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 4,925.0 | 2,862.5 | 1.72× faster |
| less equal | 1,024 elements | 605.6 | 352.0 | 1.72× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 835.0 | 485.0 | 1.72× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 718.4 | 417.2 | 1.72× faster |
| equal | 1,024 elements | 604.1 | 350.7 | 1.72× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 399.2 | 231.7 | 1.72× faster |
| Column-major output: logical and | 15 × 9, float64, transposed | 402.5 | 233.5 | 1.72× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,340.6 | 1,937.9 | 1.72× faster |
| isfinite | 1,024 elements | 439.3 | 254.7 | 1.72× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 422.5 | 245.0 | 1.72× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 422.5 | 245.0 | 1.72× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,919.5 | 1,112.5 | 1.73× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 75,131.0 | 43,540.0 | 1.73× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 295.7 | 171.2 | 1.73× faster |
| Output reuse: invert **Below 2.0×** | 15 × 9, int64, column-major input and output | 297.5 | 172.2 | 1.73× faster |
| not equal | 1,024 elements | 605.8 | 350.7 | 1.73× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 422.0 | 244.0 | 1.73× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 709.4 | 410.2 | 1.73× faster |
| sinh | 3 elements | 285.5 | 165.0 | 1.73× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 22,775.0 | 13,159.5 | 1.73× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 4,097 × 9 | 31,566.7 | 18,233.4 | 1.73× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 422.5 | 244.0 | 1.73× faster |
| Output reuse: logical and **Below 2.0×** | 15 × 9, float64, column-major input and output | 379.3 | 219.0 | 1.73× faster |
| greater equal | 1,024 elements | 602.3 | 347.7 | 1.73× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 31,599.9 | 18,233.4 | 1.73× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 520.0 | 300.0 | 1.73× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 701.6 | 404.7 | 1.73× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 2,685.5 | 1,549.0 | 1.73× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 256.7 | 148.0 | 1.73× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 423.5 | 244.0 | 1.74× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 9,136.4 | 5,263.6 | 1.74× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,609.1 | 4,381.8 | 1.74× faster |
| arange: descending float | 10,000 elements | 3,569.0 | 2,054.5 | 1.74× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 4,097 × 9 | 31,733.3 | 18,266.7 | 1.74× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,573.8 | 2,632.7 | 1.74× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,581.8 | 4,363.6 | 1.74× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 424.0 | 244.0 | 1.74× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 7,537.5 | 4,337.5 | 1.74× faster |
| arange: bool | 1 elements | 213.8 | 123.0 | 1.74× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 425.0 | 244.5 | 1.74× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,621.1 | 1,507.8 | 1.74× faster |
| greater | 1,024 elements | 604.2 | 347.6 | 1.74× faster |
| frombuffer | 1,024 elements | 171.3 | 98.5 | 1.74× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 9,136.4 | 5,254.5 | 1.74× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 705.1 | 405.5 | 1.74× faster |
| Output reuse: logical or **Below 2.0×** | 16 × 8, float64, column-major input and output | 377.5 | 217.0 | 1.74× faster |
| arange: integer step float dtype | 576 elements | 503.3 | 289.3 | 1.74× faster |
| Output reuse: bitwise xor **Below 2.0×** | 15 × 9, int64, column-major input and output | 328.0 | 188.5 | 1.74× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 240,591.7 | 138,213.0 | 1.74× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,920.5 | 6,272.0 | 1.74× faster |
| square | 1,024 elements | 461.0 | 264.8 | 1.74× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 31,633.4 | 18,166.7 | 1.74× faster |
| Column-major output: logical or | 15 × 9, float64, transposed | 412.3 | 236.8 | 1.74× faster |
| Output reuse: logical and **Below 2.0×** | 16 × 8, float64, column-major input and output | 376.2 | 216.0 | 1.74× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 315.8 | 181.2 | 1.74× faster |
| arange: fractional step | 10,000 elements | 3,566.5 | 2,045.7 | 1.74× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 294.3 | 168.7 | 1.74× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 425.5 | 244.0 | 1.74× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 425.5 | 244.0 | 1.74× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,026.8 | 6,323.2 | 1.74× faster |
| trunc | 1,024 elements | 468.2 | 268.3 | 1.75× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 5, float64 | 120,252.0 | 68,888.0 | 1.75× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 4,975.0 | 2,850.0 | 1.75× faster |
| Output reuse: subtract **Below 2.0×** | 15 × 9, float64, column-major input and output | 329.5 | 188.7 | 1.75× faster |
| Output reuse: absolute **Below 2.0×** | 15 × 9, float64, column-major input and output | 300.7 | 172.3 | 1.75× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 9,190.9 | 5,263.6 | 1.75× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 7,600.0 | 4,350.0 | 1.75× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,936.5 | 6,258.5 | 1.75× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 464.0 | 265.5 | 1.75× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 31,866.7 | 18,233.4 | 1.75× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 427.5 | 244.5 | 1.75× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 3,855.5 | 2,205.0 | 1.75× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 31,833.3 | 18,200.0 | 1.75× faster |
| log1p | 3 elements | 291.3 | 166.5 | 1.75× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 40,300.0 | 23,033.3 | 1.75× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 326.7 | 186.8 | 1.75× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, float64, column-major input and output | 327.2 | 187.0 | 1.75× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 7,131.5 | 4,074.5 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.1 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,293.0 | 1,309.8 | 1.75× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 464.0 | 265.0 | 1.75× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 7,687.5 | 4,387.5 | 1.75× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 464.5 | 265.0 | 1.75× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 28,707.0 | 16,376.5 | 1.75× faster |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 782.5 | 446.2 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,346.1 | 1,908.2 | 1.75× faster |
| arctan | 3 elements | 283.3 | 161.5 | 1.75× faster |
| log10 | 3 elements | 287.8 | 164.0 | 1.75× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 328.2 | 187.0 | 1.76× faster |
| frombuffer | 3 elements | 172.5 | 98.2 | 1.76× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 464.5 | 264.5 | 1.76× faster |
| floor | 1,024 elements | 418.7 | 238.4 | 1.76× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 430.5 | 245.0 | 1.76× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 431.5 | 245.5 | 1.76× faster |
| pow | 3 elements | 282.7 | 160.8 | 1.76× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 5, float64 | 122,006.0 | 69,368.0 | 1.76× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 31,966.6 | 18,166.7 | 1.76× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 40,300.0 | 22,900.1 | 1.76× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 465.5 | 264.5 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,094.1 | 1,189.8 | 1.76× faster |
| Output reuse: negative **Below 2.0×** | 15 × 9, float64, column-major input and output | 301.0 | 171.0 | 1.76× faster |
| expm1 | 3 elements | 286.5 | 162.8 | 1.76× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 466.5 | 265.0 | 1.76× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 12,457.1 | 7,071.4 | 1.76× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 329.0 | 186.7 | 1.76× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 4,887.0 | 2,773.0 | 1.76× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 12,714.3 | 7,214.3 | 1.76× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 299.0 | 169.5 | 1.76× faster |
| Output reuse: bitwise and **Below 2.0×** | 15 × 9, int64, column-major input and output | 327.2 | 185.5 | 1.76× faster |
| Output reuse: multiply **Below 2.0×** | 15 × 9, float64, column-major input and output | 334.0 | 189.2 | 1.76× faster |
| arcsin | 3 elements | 287.0 | 162.5 | 1.77× faster |
| integer operator.power | 3 elements, int64 | 278.8 | 157.8 | 1.77× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 326.5 | 184.7 | 1.77× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 42,900.0 | 24,266.6 | 1.77× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 12,457.1 | 7,042.9 | 1.77× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 470.5 | 266.0 | 1.77× faster |
| power | 3 elements | 284.4 | 160.8 | 1.77× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 7,818.2 | 4,418.2 | 1.77× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 7,818.2 | 4,418.2 | 1.77× faster |
| Output reuse: 2D logical and with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 302,615.0 | 171,012.0 | 1.77× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 3,902.5 | 2,205.0 | 1.77× faster |
| ceil | 1,024 elements | 420.8 | 237.8 | 1.77× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 470.0 | 265.5 | 1.77× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, int64, column-major input and output | 330.2 | 186.5 | 1.77× faster |
| Contour: same column | 40 × 2, float64 | 158.5 | 89.5 | 1.77× faster |
| Contour: same column | 1,000 × 2, float64 | 158.5 | 89.5 | 1.77× faster |
| count nonzero | 3 elements | 228.5 | 129.0 | 1.77× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 469.5 | 265.0 | 1.77× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,513.8 | 1,982.5 | 1.77× faster |
| Column-major output: sqrt | 15 × 9, float64, transposed | 350.8 | 197.7 | 1.77× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 425.5 | 239.7 | 1.77× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 7,118.2 | 4,009.1 | 1.78× faster |
| log2 | 3 elements | 279.0 | 157.0 | 1.78× faster |
| exp | 3 elements | 280.3 | 157.5 | 1.78× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 512 × 3 × 9 | 12,585.7 | 7,071.4 | 1.78× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,276.2 | 2,961.9 | 1.78× faster |
| copysign | 1,024 elements | 734.7 | 412.2 | 1.78× faster |
| Output reuse: bitwise or **Below 2.0×** | 15 × 9, int64, column-major input and output | 330.7 | 185.5 | 1.78× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 473.5 | 265.5 | 1.78× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 425.0 | 238.3 | 1.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,247.7 | 1,820.3 | 1.78× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 12,671.4 | 7,100.0 | 1.78× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 334.3 | 187.2 | 1.79× faster |
| arange: float dtype | 10,000 elements | 3,500.5 | 1,959.3 | 1.79× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,542.5 | 1,982.5 | 1.79× faster |
| Column-major output: square | 15 × 9, float64, transposed | 340.0 | 190.3 | 1.79× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 231,560.0 | 129,540.0 | 1.79× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 12,771.4 | 7,142.8 | 1.79× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 426.5 | 238.5 | 1.79× faster |
| Arguments: full dtype | 512 × 3, int64 | 930.0 | 520.0 | 1.79× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 672.3 | 375.8 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,087.9 | 1,166.8 | 1.79× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 328.5 | 183.5 | 1.79× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 12,714.3 | 7,100.0 | 1.79× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 475.5 | 265.5 | 1.79× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 12,742.9 | 7,114.3 | 1.79× faster |
| ravel multi index | 1,024 elements | 3,717.8 | 2,073.7 | 1.79× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 478.0 | 266.5 | 1.79× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,319.0 | 2,961.9 | 1.80× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,319.0 | 2,957.1 | 1.80× faster |
| log | 3 elements | 284.3 | 158.0 | 1.80× faster |
| Arguments: unravel index order | 8 coordinates, F order | 678.3 | 377.0 | 1.80× faster |
| in-place true divide | 1,024 elements | 899.9 | 500.1 | 1.80× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 597.0 | 331.7 | 1.80× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 485.0 | 269.5 | 1.80× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,112.5 | 5,062.5 | 1.80× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,022.5 | 567.5 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 732.0 | 406.2 | 1.80× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,328.6 | 2,957.1 | 1.80× faster |
| Arguments: ones dtype | 512 × 3, int64 | 920.0 | 510.0 | 1.80× faster |
| Column-major output: multiply | 15 × 9, float64, transposed | 373.0 | 206.8 | 1.80× faster |
| Output reuse: logical or **Below 2.0×** | 15 × 9, float64, column-major input and output | 397.2 | 220.0 | 1.81× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 9,187.5 | 5,087.5 | 1.81× faster |
| arctan2 | 3 elements | 288.0 | 159.5 | 1.81× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 249.3 | 137.7 | 1.81× faster |
| Output reuse: less equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 349.0 | 192.8 | 1.81× faster |
| interp.periodic | 1,024 elements | 26,192.0 | 14,464.0 | 1.81× faster |
| Column-major output: subtract | 15 × 9, float64, transposed | 374.0 | 206.5 | 1.81× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,873,880.0 | 2,690,220.0 | 1.81× faster |
| empty | 1,024 elements | 154.4 | 85.2 | 1.81× faster |
| Column-major output: add | 15 × 9, float64, transposed | 379.8 | 209.5 | 1.81× faster |
| arange: bool | 2 elements | 224.0 | 123.5 | 1.81× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 601,445.2 | 330,909.3 | 1.82× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 349.0 | 192.0 | 1.82× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 536.7 | 295.2 | 1.82× faster |
| Output reuse: not equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 347.8 | 191.3 | 1.82× faster |
| Output reuse: not equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 343.2 | 188.8 | 1.82× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 7,290.9 | 4,009.1 | 1.82× faster |
| Output reuse: positive **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 582.0 | 320.0 | 1.82× faster |
| squared length | 128 values, stepped bool | 250.3 | 137.5 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,244.1 | 1,782.0 | 1.82× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 540.8 | 297.0 | 1.82× faster |
| Column-major output: divide | 15 × 9, float64, transposed | 370.2 | 203.2 | 1.82× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 1,023.5 | 561.5 | 1.82× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 16,509.0 | 9,056.5 | 1.82× faster |
| Output reuse: logical not **Below 2.0×** | 15 × 9, float64, column-major input and output | 344.8 | 189.0 | 1.82× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 9, float64 | 184,148.0 | 100,938.0 | 1.82× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 7,300.0 | 4,000.0 | 1.83× faster |
| isclose | 128 × 128, strided int64, broadcast column | 50,366.5 | 27,546.5 | 1.83× faster |
| stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 9,475.0 | 5,175.0 | 1.83× faster |
| Arguments: astype dtype | 8 × 3, float64 | 234.5 | 128.0 | 1.83× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 9,325.0 | 5,087.5 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 768.4 | 419.1 | 1.83× faster |
| Array protocol: unpickle | 3 int64 elements | 1,997.4 | 1,089.2 | 1.83× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 1,100.1 | 599.9 | 1.83× faster |
| Column-major output: square | 16 × 8, float64, transposed | 348.0 | 189.7 | 1.83× faster |
| Column-major output: logical xor | 15 × 9, float64, transposed | 420.0 | 229.0 | 1.83× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 373.3 | 203.5 | 1.83× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 675.0 | 368.0 | 1.83× faster |
| stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 9,525.0 | 5,187.5 | 1.84× faster |
| Output reuse: equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 350.3 | 190.7 | 1.84× faster |
| Column-major output: add | 16 × 8, float64, transposed | 375.5 | 204.5 | 1.84× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 417.7 | 227.5 | 1.84× faster |
| Output reuse: negative **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 556.3 | 302.8 | 1.84× faster |
| Output reuse: equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 346.5 | 188.5 | 1.84× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 523.0 | 284.5 | 1.84× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 41,035.0 | 22,313.0 | 1.84× faster |
| Output reuse: less **Below 2.0×** | 15 × 9, float64, column-major input and output | 353.8 | 192.3 | 1.84× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,553.1 | 1,386.7 | 1.84× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 537.5 | 291.5 | 1.84× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 502.5 | 272.5 | 1.84× faster |
| Output reuse: greater **Below 2.0×** | 16 × 8, float64, column-major input and output | 349.5 | 189.5 | 1.84× faster |
| Column-major output: less equal | 15 × 9, float64, transposed | 366.3 | 198.5 | 1.85× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 371.5 | 201.3 | 1.85× faster |
| Output reuse: less equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 348.5 | 188.7 | 1.85× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 24,792.5 | 13,427.0 | 1.85× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 221,020.0 | 119,560.0 | 1.85× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 751.2 | 406.2 | 1.85× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 448.5 | 242.5 | 1.85× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 24,855.5 | 13,437.5 | 1.85× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 376.5 | 203.5 | 1.85× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 343.2 | 185.5 | 1.85× faster |
| Column-major output: bitwise and | 15 × 9, int64, transposed | 374.0 | 202.0 | 1.85× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 499.0 | 269.2 | 1.85× faster |
| Column-major output: bitwise xor | 15 × 9, int64, transposed | 381.0 | 205.5 | 1.85× faster |
| Arguments: repeat counts | 512 × 3, float64 | 3,580.0 | 1,930.0 | 1.85× faster |
| Output reuse: logical xor **Below 2.0×** | 16 × 8, float64, column-major input and output | 397.2 | 214.0 | 1.86× faster |
| divide | 1,024 elements | 495.8 | 267.1 | 1.86× faster |
| Column-major output: add | 15 × 9, int64, transposed | 375.5 | 202.2 | 1.86× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 4,757.2 | 2,561.9 | 1.86× faster |
| Output reuse: less **Below 2.0×** | 16 × 8, float64, column-major input and output | 353.8 | 190.5 | 1.86× faster |
| Output reuse: greater **Below 2.0×** | 15 × 9, float64, column-major input and output | 356.0 | 191.5 | 1.86× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 9,437.5 | 5,075.0 | 1.86× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 574.6 | 309.0 | 1.86× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,643.5 | 1,958.0 | 1.86× faster |
| Output reuse: logical xor **Below 2.0×** | 15 × 9, float64, column-major input and output | 402.2 | 216.0 | 1.86× faster |
| true divide | 1,024 elements | 498.3 | 267.4 | 1.86× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 4,757.1 | 2,552.4 | 1.86× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 2,642.1 | 1,417.5 | 1.86× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 1,020.5 | 547.5 | 1.86× faster |
| Column-major output: floor | 15 × 9, float64, transposed | 345.0 | 185.0 | 1.86× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 363.3 | 194.5 | 1.87× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 92,333.3 | 49,299.9 | 1.87× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 449.5 | 240.0 | 1.87× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 450.5 | 240.5 | 1.87× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,384.0 | 1,272.3 | 1.87× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 92,133.3 | 49,166.7 | 1.87× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 231,213.0 | 123,353.3 | 1.87× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 546.0 | 291.2 | 1.87× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 450.0 | 240.0 | 1.88× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,392.2 | 1,275.4 | 1.88× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,388.3 | 1,272.7 | 1.88× faster |
| arccos | 3 elements | 249.4 | 132.9 | 1.88× faster |
| Output reuse: greater equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 358.0 | 190.8 | 1.88× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 450.5 | 240.0 | 1.88× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 450.5 | 240.0 | 1.88× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 271.8 | 144.8 | 1.88× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 450.0 | 239.5 | 1.88× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 9,512.5 | 5,062.5 | 1.88× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 451.0 | 240.0 | 1.88× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,393.8 | 1,273.4 | 1.88× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 16,020.0 | 8,520.0 | 1.88× faster |
| Output reuse: greater equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 356.0 | 189.2 | 1.88× faster |
| Output reuse: equal **Below 2.0×** | 512 × 3, float64 | 747.7 | 397.5 | 1.88× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 451.5 | 240.0 | 1.88× faster |
| Output reuse: greater equal **Below 2.0×** | 512 × 3, float64 | 747.3 | 397.0 | 1.88× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,396.1 | 1,272.7 | 1.88× faster |
| Column-major output: bitwise or | 15 × 9, int64, transposed | 379.0 | 201.3 | 1.88× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 4,842.9 | 2,571.4 | 1.88× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 452.0 | 240.0 | 1.88× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 452.0 | 240.0 | 1.88× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 388.0 | 206.0 | 1.88× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 410.2 | 217.7 | 1.88× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 455.0 | 241.5 | 1.88× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 382.5 | 203.0 | 1.88× faster |
| Output reuse: greater **Below 2.0×** | 512 × 3, float64 | 749.0 | 397.5 | 1.88× faster |
| isinf | 1,024 elements | 452.7 | 240.2 | 1.88× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 4,838.1 | 2,566.7 | 1.88× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,023.0 | 542.5 | 1.89× faster |
| Output reuse: not equal **Below 2.0×** | 512 × 3, float64 | 749.3 | 397.3 | 1.89× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,975,260.0 | 1,576,940.0 | 1.89× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 551.5 | 292.2 | 1.89× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,403.9 | 1,273.8 | 1.89× faster |
| Column-major output: equal | 15 × 9, float64, transposed | 368.0 | 195.0 | 1.89× faster |
| Output reuse: less **Below 2.0×** | 512 × 3, float64 | 751.3 | 398.0 | 1.89× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 455.0 | 241.0 | 1.89× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 456.0 | 241.5 | 1.89× faster |
| Column-major output: add | 16 × 8, int64, transposed | 380.5 | 201.5 | 1.89× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 378.7 | 200.5 | 1.89× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 456.5 | 241.5 | 1.89× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 456.5 | 241.5 | 1.89× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 456.5 | 241.5 | 1.89× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,679.0 | 1,416.7 | 1.89× faster |
| Output reuse: less equal **Below 2.0×** | 512 × 3, float64 | 751.5 | 397.2 | 1.89× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 464.5 | 245.5 | 1.89× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 465.5 | 246.0 | 1.89× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 93,166.6 | 49,233.4 | 1.89× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 458.0 | 242.0 | 1.89× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 390.0 | 206.0 | 1.89× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 465.0 | 245.5 | 1.89× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 465.0 | 245.5 | 1.89× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 362.8 | 191.5 | 1.89× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 457.5 | 241.5 | 1.89× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 364.8 | 192.5 | 1.89× faster |
| Column-major output: not equal | 15 × 9, float64, transposed | 368.8 | 194.5 | 1.90× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 458.0 | 241.5 | 1.90× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 459.0 | 242.0 | 1.90× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 92,600.0 | 48,800.0 | 1.90× faster |
| minimum | 512 × 1, float64 | 459.2 | 242.0 | 1.90× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 512 × 3 × 3 | 3,361.9 | 1,771.4 | 1.90× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 458.5 | 241.5 | 1.90× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 31,833.4 | 16,766.7 | 1.90× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 92,233.3 | 48,566.7 | 1.90× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 458.0 | 241.0 | 1.90× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 458.0 | 241.0 | 1.90× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,945.5 | 3,654.6 | 1.90× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 355.5 | 187.0 | 1.90× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 557.5 | 293.2 | 1.90× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 7,018.2 | 3,690.9 | 1.90× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 4,881.0 | 2,566.7 | 1.90× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 468.0 | 246.0 | 1.90× faster |
| Arguments: tobytes order | 512 × 3, float64 | 980.0 | 515.0 | 1.90× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,815.0 | 8,310.0 | 1.90× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 468.5 | 246.0 | 1.90× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 469.5 | 246.5 | 1.90× faster |
| tan | 3 elements | 247.5 | 129.9 | 1.91× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 4,890.5 | 2,566.7 | 1.91× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,017.8 | 2,633.2 | 1.91× faster |
| size | 1,024 elements | 183.0 | 96.0 | 1.91× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 522.5 | 274.0 | 1.91× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 461.5 | 242.0 | 1.91× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 31,533.3 | 16,533.3 | 1.91× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 198,000.0 | 103,800.0 | 1.91× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 235,270.3 | 123,330.0 | 1.91× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 5,000.0 | 2,619.0 | 1.91× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 413.5 | 216.5 | 1.91× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 2,650.9 | 1,387.7 | 1.91× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 470.0 | 246.0 | 1.91× faster |
| Column-major output: logical not | 15 × 9, float64, transposed | 359.2 | 188.0 | 1.91× faster |
| Column-major output: less | 15 × 9, float64, transposed | 376.5 | 197.0 | 1.91× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 4,097 × 3 × 9 | 91,800.0 | 48,033.3 | 1.91× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 552.0 | 288.8 | 1.91× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 390.0 | 204.0 | 1.91× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 390.0 | 204.0 | 1.91× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,742.0 | 1,956.8 | 1.91× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 470.5 | 246.0 | 1.91× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 4,097 × 3 × 9 | 91,933.3 | 48,033.3 | 1.91× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 88,633.3 | 46,300.0 | 1.91× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 517.0 | 270.0 | 1.91× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 5,072.2 | 2,648.8 | 1.91× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,000.0 | 3,654.5 | 1.92× faster |
| size | 3 elements | 183.5 | 95.7 | 1.92× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,837.5 | 6,698.5 | 1.92× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 382.0 | 199.3 | 1.92× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 31,700.0 | 16,533.3 | 1.92× faster |
| cos | 3 elements | 245.1 | 127.8 | 1.92× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 92,366.6 | 48,166.6 | 1.92× faster |
| Column-major output: greater | 15 × 9, float64, transposed | 374.5 | 195.3 | 1.92× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 31,400.0 | 16,366.7 | 1.92× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 472.0 | 246.0 | 1.92× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 369.2 | 192.3 | 1.92× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 371.3 | 193.3 | 1.92× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 5,014.3 | 2,609.5 | 1.92× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 31,400.0 | 16,333.4 | 1.92× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 31,500.0 | 16,366.7 | 1.92× faster |
| Column-major output: less | 16 × 8, float64, transposed | 372.5 | 193.5 | 1.93× faster |
| square | 3 elements | 276.2 | 143.5 | 1.93× faster |
| random.randint | 1,024 elements | 8,011.5 | 4,159.7 | 1.93× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 4,097 × 9 | 31,866.7 | 16,533.3 | 1.93× faster |
| sin | 3 elements | 249.8 | 129.5 | 1.93× faster |
| Column-major output: greater equal | 15 × 9, float64, transposed | 377.0 | 195.5 | 1.93× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 18,266.7 | 9,466.7 | 1.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 900.0 | 466.4 | 1.93× faster |
| Arguments: add output broadcast **Below 2.0×** | 512 × 3, float64 | 1,660.0 | 860.0 | 1.93× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 2,538.3 | 1,314.8 | 1.93× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 4,097 × 9 | 31,733.3 | 16,433.3 | 1.93× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 2,530.5 | 1,309.8 | 1.93× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 2,533.2 | 1,310.9 | 1.93× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,115.2 | 3,161.2 | 1.93× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 **Below 2.0×** | 576 × 3 | 2,654.4 | 1,371.9 | 1.93× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 477.0 | 246.5 | 1.94× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 556.7 | 287.5 | 1.94× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 2,541.0 | 1,311.7 | 1.94× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 478.5 | 247.0 | 1.94× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 379.8 | 196.0 | 1.94× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 12,428.6 | 6,414.3 | 1.94× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 12,428.6 | 6,414.3 | 1.94× faster |
| Output reuse: vecdot **Below 2.0×** | 8 × 3, float64 | 544.5 | 281.0 | 1.94× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 4,624.0 | 2,386.0 | 1.94× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,072.7 | 3,645.5 | 1.94× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 646.2 | 333.0 | 1.94× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 2,539.5 | 1,306.6 | 1.94× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 2,548.0 | 1,309.4 | 1.95× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 343.0 | 176.3 | 1.95× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 103,904.0 | 53,390.5 | 1.95× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 3, float64/float64 | 103,875.0 | 53,372.0 | 1.95× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,090.0 | 560.0 | 1.95× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 598.5 | 307.3 | 1.95× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 512 × 3 × 9 | 12,500.0 | 6,414.3 | 1.95× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 12,500.0 | 6,414.3 | 1.95× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 512 × 3 × 3 | 3,452.4 | 1,771.4 | 1.95× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/int64, contiguous | 566.8 | 290.6 | 1.95× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 394.0 | 202.0 | 1.95× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 3,390.5 | 1,738.1 | 1.95× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 3,287.0 | 1,683.5 | 1.95× faster |
| Arguments: fmax zero out **Below 2.0×** | 512 × 3, float64 | 830.0 | 425.0 | 1.95× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,339.8 | 1,197.7 | 1.95× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 709.5 | 363.0 | 1.95× faster |
| Column-major output: invert | 15 × 9, int64, transposed | 339.8 | 173.8 | 1.96× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 12,542.9 | 6,414.3 | 1.96× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 9,975.0 | 5,100.0 | 1.96× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 512 × 3 × 3 | 3,466.7 | 1,771.4 | 1.96× faster |
| Output reuse: invert **Below 2.0×** | 512 × 3, int64 | 422.8 | 216.0 | 1.96× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 402,400.0 | 205,560.0 | 1.96× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 12,557.2 | 6,414.3 | 1.96× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,780.0 | 8,050.0 | 1.96× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 335.2 | 171.0 | 1.96× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,343.4 | 1,194.9 | 1.96× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,420.8 | 2,254.2 | 1.96× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,346.1 | 1,195.7 | 1.96× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,341.0 | 1,193.0 | 1.96× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 18,250.0 | 9,300.0 | 1.96× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 7,227.3 | 3,681.8 | 1.96× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.2 | 5,450.0 | 1.96× faster |
| Arguments: bincount minlength | 8 elements | 332.0 | 169.0 | 1.96× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 2,240.0 | 1,140.0 | 1.96× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,351.2 | 1,195.7 | 1.97× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,053.0 | 535.5 | 1.97× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed bool input and stepped output | 644.0 | 327.5 | 1.97× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 12,728.6 | 6,471.4 | 1.97× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,200.1 | 6,200.0 | 1.97× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 40,433.3 | 20,533.3 | 1.97× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 398.0 | 202.0 | 1.97× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,351.2 | 1,193.0 | 1.97× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 512 × 3 × 3 | 3,585.7 | 1,819.1 | 1.97× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 4,709.0 | 2,385.0 | 1.97× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 45,233.3 | 22,900.1 | 1.98× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 3,341.7 | 1,691.7 | 1.98× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 512 × 3 × 3 | 3,500.0 | 1,771.4 | 1.98× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 481.5 | 243.5 | 1.98× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 338,244.0 | 170,970.0 | 1.98× faster |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,052.5 | 532.0 | 1.98× faster |
| Arguments: divmod partial out **Below 2.0×** | 8 × 3, float64 | 982.0 | 495.5 | 1.98× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 4,558.3 | 2,300.0 | 1.98× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 **Below 2.0×** | 4,097 elements | 3,295.8 | 1,662.5 | 1.98× faster |
| logical xor | 1,024 elements | 931.5 | 469.8 | 1.98× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 13,287.5 | 6,691.5 | 1.99× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 495.5 | 249.5 | 1.99× faster |
| Output reuse: isnan **Below 2.0×** | 512 × 3, float64 | 391.7 | 197.3 | 1.99× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 12,857.1 | 6,471.4 | 1.99× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 13,303.0 | 6,694.0 | 1.99× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 486.0 | 244.5 | 1.99× faster |
| Output reuse: logical not **Below 2.0×** | 512 × 3, float64 | 795.7 | 400.2 | 1.99× faster |
| Contour: isfinite all | 4,096 elements | 1,172.9 | 589.6 | 1.99× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 3,291.7 | 1,654.2 | 1.99× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 342.2 | 171.8 | 1.99× faster |
| Array method: flatten | 3 elements | 172.9 | 86.7 | 1.99× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 8, float64 | 150,400.0 | 75,410.0 | 1.99× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 3,476.2 | 1,742.9 | 1.99× faster |
| Column-major output: negative | 15 × 9, float64, transposed | 345.0 | 172.8 | 2.00× faster |
| fabs | 3 elements | 276.3 | 138.3 | 2.00× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.1 | 2.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 500.1 | 2.00× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 **Below 2.0×** | 4,097 elements | 3,300.0 | 1,650.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 3,476.2 | 1,738.1 | 2.00× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,260.0 | 1,130.0 | 2.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 499.9 | 2.00× faster |
| in-place multiply | 1,024 elements | 1,000.0 | 499.9 | 2.00× faster |
| Arguments: empty like shape | 8 × 3, float64 | 278.5 | 139.0 | 2.00× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 16,007.7 | 7,986.2 | 2.00× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 537.5 | 268.0 | 2.01× faster |
| Output reuse: fmax | 512 × 3, float64 | 779.5 | 388.5 | 2.01× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 3,429.2 | 1,708.3 | 2.01× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 3,395.8 | 1,691.7 | 2.01× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 4,433.3 | 2,208.3 | 2.01× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 4,529.2 | 2,254.2 | 2.01× faster |
| Column-major output: absolute | 15 × 9, float64, transposed | 349.8 | 174.0 | 2.01× faster |
| signbit | 3 elements | 278.8 | 138.5 | 2.01× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 344.3 | 171.0 | 2.01× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 343.2 | 170.5 | 2.01× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 512 × 3 × 3 | 3,566.7 | 1,771.4 | 2.01× faster |
| unravel index | 3 elements | 523.3 | 259.7 | 2.01× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 4,633.3 | 2,295.8 | 2.02× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 4,600.0 | 2,279.2 | 2.02× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 2,705.3 | 1,340.3 | 2.02× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 4,533.3 | 2,245.8 | 2.02× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,319.9 | 1,149.2 | 2.02× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 5,299.9 | 2.02× faster |
| Output reuse: fmin: paired column views, independent, separate | 512 rows, parent width 9, float64 | 498.0 | 246.5 | 2.02× faster |
| squeeze | 1 × 16 × 64 | 255.0 | 126.0 | 2.02× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,450.0 | 6,150.1 | 2.02× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 4,608.3 | 2,275.0 | 2.03× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 6, float64 | 132,266.0 | 65,294.0 | 2.03× faster |
| Contour: fill rows | 40 × 2, float64 | 454.0 | 224.0 | 2.03× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 7,500.0 | 3,700.0 | 2.03× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 3,387.5 | 1,670.8 | 2.03× faster |
| rint | 3 elements | 274.0 | 135.0 | 2.03× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 512 × 3 × 3 | 3,704.8 | 1,823.8 | 2.03× faster |
| ndim | 1,024 elements | 157.0 | 77.3 | 2.03× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 903.5 | 444.5 | 2.03× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 29,205.0 | 14,366.0 | 2.03× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 3,504.8 | 1,723.8 | 2.03× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 4,097 elements | 4,541.7 | 2,233.3 | 2.03× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,100.0 | 2,997.0 | 2.04× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 3,557.2 | 1,747.6 | 2.04× faster |
| ndim | 3 elements | 157.2 | 77.3 | 2.04× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 14,236.4 | 6,990.9 | 2.04× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,317.2 | 1,137.5 | 2.04× faster |
| logical and: rank 2, same shape, allocate | 2,048 × 3, bool | 436.0 | 214.0 | 2.04× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 3,619.0 | 1,776.2 | 2.04× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 488.0 | 239.5 | 2.04× faster |
| arange: integer step | 10,000 elements | 2,108.8 | 1,034.7 | 2.04× faster |
| isnan | 3 elements | 282.0 | 138.2 | 2.04× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 512 × 3 × 3 | 3,614.3 | 1,771.4 | 2.04× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 14,290.9 | 7,000.0 | 2.04× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,899.9 | 2,400.0 | 2.04× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 489.0 | 239.5 | 2.04× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 4,620.8 | 2,262.5 | 2.04× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 29,324.0 | 14,356.5 | 2.04× faster |
| arange: float stop | 576 elements | 532.7 | 260.7 | 2.04× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 491.5 | 240.0 | 2.05× faster |
| integer multiply | 1,024 elements, int64 | 775.3 | 378.4 | 2.05× faster |
| Output reuse: square | 8 × 3, float64 | 217.2 | 106.0 | 2.05× faster |
| empty like | 3 elements | 227.5 | 111.0 | 2.05× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 491.0 | 239.5 | 2.05× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,002.0 | 976.2 | 2.05× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 95,300.0 | 46,433.3 | 2.05× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,675.8 | 1,790.3 | 2.05× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 493.0 | 240.0 | 2.05× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 492.0 | 239.5 | 2.05× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 491.0 | 239.0 | 2.05× faster |
| isclose | 128 × 128, strided float64, broadcast column | 49,956.8 | 24,300.8 | 2.06× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 493.5 | 240.0 | 2.06× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 884.0 | 429.7 | 2.06× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 4,475.0 | 2,175.0 | 2.06× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 4,097 elements | 4,475.0 | 2,175.0 | 2.06× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 5,350.0 | 2,600.0 | 2.06× faster |
| Array method: copy | 3 elements | 170.5 | 82.8 | 2.06× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 494.5 | 240.0 | 2.06× faster |
| isinf | 3 elements | 281.2 | 136.5 | 2.06× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 45,200.0 | 21,933.3 | 2.06× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 496.0 | 240.5 | 2.06× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 3,412.5 | 1,654.2 | 2.06× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,323.8 | 1,126.2 | 2.06× faster |
| copysign | 3 elements | 308.5 | 149.5 | 2.06× faster |
| array | 3 elements | 235.5 | 114.1 | 2.06× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 281.8 | 136.5 | 2.06× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 94,366.6 | 45,700.0 | 2.06× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 3,600.0 | 1,742.8 | 2.07× faster |
| Arguments: bincount weights | 8 elements | 360.5 | 174.5 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.1 | 1,500.1 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,099.9 | 1,500.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.1 | 1,500.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,099.9 | 1,499.9 | 2.07× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 497.0 | 240.0 | 2.07× faster |
| squared length | 128 values, packed bool | 203.0 | 98.0 | 2.07× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 4,478.0 | 2,161.5 | 2.07× faster |
| Output reuse: maximum: paired column views, independent, separate | 512 rows, parent width 9, float64 | 518.0 | 250.0 | 2.07× faster |
| count nonzero | 1,024 elements | 585.5 | 282.5 | 2.07× faster |
| bincount | 3 elements | 285.5 | 137.7 | 2.07× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 957.0 | 461.7 | 2.07× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 45,400.0 | 21,900.0 | 2.07× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 45,400.0 | 21,900.0 | 2.07× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 498.0 | 240.0 | 2.08× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 497.0 | 239.5 | 2.08× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 499.5 | 240.5 | 2.08× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 497.5 | 239.5 | 2.08× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 18,283.3 | 8,800.0 | 2.08× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,511.8 | 1,689.7 | 2.08× faster |
| bitwise or | 1,024 elements | 479.0 | 230.4 | 2.08× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 499.0 | 240.0 | 2.08× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 485.5 | 233.5 | 2.08× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 3,742.9 | 1,800.0 | 2.08× faster |
| bitwise and | 1,024 elements | 482.1 | 231.8 | 2.08× faster |
| bitwise xor | 1,024 elements | 481.0 | 231.3 | 2.08× faster |
| integer add | 1,024 elements, int64 | 478.7 | 230.1 | 2.08× faster |
| trunc | 3 elements | 283.5 | 136.3 | 2.08× faster |
| integer subtract | 1,024 elements, int64 | 478.5 | 229.9 | 2.08× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 498.5 | 239.5 | 2.08× faster |
| sqrt out | 8 elements | 250.0 | 120.0 | 2.08× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 24,611.5 | 11,813.8 | 2.08× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 24,474.5 | 11,743.4 | 2.08× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,335.0 | 1,600.0 | 2.08× faster |
| Array method: flatten | 1,024 elements | 361.7 | 173.4 | 2.09× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,335.3 | 1,598.3 | 2.09× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 18,300.0 | 8,766.7 | 2.09× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 500.0 | 239.5 | 2.09× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 8, float64 | 156,736.0 | 75,056.0 | 2.09× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 501.5 | 240.0 | 2.09× faster |
| full | 1,024 elements | 739.8 | 354.0 | 2.09× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 500.5 | 239.5 | 2.09× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 39,500.0 | 18,899.9 | 2.09× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 501.0 | 239.5 | 2.09× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 131,528.8 | 62,846.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,350.0 | 1,600.0 | 2.09× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 585.5 | 279.5 | 2.09× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 371,936.8 | 177,407.5 | 2.10× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,056.6 | 980.9 | 2.10× faster |
| fmin | 3 elements | 319.2 | 152.3 | 2.10× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 131,878.5 | 62,867.2 | 2.10× faster |
| multiply | 1,024 elements | 491.3 | 234.2 | 2.10× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 503.5 | 240.0 | 2.10× faster |
| count nonzero | 128 values, packed bool | 203.0 | 96.8 | 2.10× faster |
| add | 1,024 elements | 491.7 | 234.3 | 2.10× faster |
| Array method: copy | 1,024 elements | 358.1 | 170.6 | 2.10× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,777.2 | 1,322.8 | 2.10× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 505.0 | 240.5 | 2.10× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,999.5 | 3,808.8 | 2.10× faster |
| Output reuse: minimum: paired column views, independent, separate | 512 rows, parent width 9, float64 | 512.5 | 244.0 | 2.10× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,351.7 | 1,594.8 | 2.10× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,143.3 | 2,921.3 | 2.10× faster |
| subtract | 1,024 elements | 492.7 | 234.3 | 2.10× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,150.0 | 5,299.9 | 2.10× faster |
| Output reuse: concatenate | 8 × 3, float64 | 528.3 | 251.0 | 2.10× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 131,883.5 | 62,640.0 | 2.11× faster |
| integer floor divide | 3 elements, int64 | 266.3 | 126.5 | 2.11× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,798.2 | 1,328.1 | 2.11× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 9, float64 | 212,916.0 | 101,044.0 | 2.11× faster |
| allclose | 128 × 128, strided float64, broadcast column | 51,422.7 | 24,394.0 | 2.11× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,328.9 | 1,104.7 | 2.11× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 505.0 | 239.5 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 678.9 | 321.9 | 2.11× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,498.8 | 1,658.0 | 2.11× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,056.2 | 974.2 | 2.11× faster |
| deg2rad | 3 elements | 239.9 | 113.6 | 2.11× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 39,433.3 | 18,666.7 | 2.11× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 364.8 | 172.7 | 2.11× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,339.8 | 1,106.2 | 2.12× faster |
| fmax | 3 elements | 318.8 | 150.5 | 2.12× faster |
| radians | 3 elements | 240.4 | 113.5 | 2.12× faster |
| integer mod | 3 elements, int64 | 264.2 | 124.7 | 2.12× faster |
| Arguments: sort axis | 8 × 3, float64 | 782.0 | 369.0 | 2.12× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 280.0 | 132.0 | 2.12× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 91,433.4 | 43,100.1 | 2.12× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 101,943.5 | 48,017.7 | 2.12× faster |
| arange: integer step | 576 elements | 480.5 | 226.3 | 2.12× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 101,999.0 | 48,001.7 | 2.12× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,050.0 | 5,200.0 | 2.12× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, bool | 366.0 | 172.0 | 2.13× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 13,225.0 | 6,212.5 | 2.13× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 280.0 | 131.5 | 2.13× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 363.3 | 170.3 | 2.13× faster |
| Arguments: empty like shape | 512 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 363.7 | 170.3 | 2.14× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 217,156.7 | 101,686.3 | 2.14× faster |
| integer remainder | 3 elements, int64 | 266.6 | 124.7 | 2.14× faster |
| Output reuse: logical or | 99 × 331, float64, column-major input and output | 25,234.3 | 11,795.4 | 2.14× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, bool | 368.0 | 172.0 | 2.14× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, int64 | 134,620.0 | 62,872.0 | 2.14× faster |
| Column-major output: logical or | 99 × 331, float64, transposed | 25,203.3 | 11,768.6 | 2.14× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 4,681.0 | 2,185.7 | 2.14× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 13,200.0 | 6,162.5 | 2.14× faster |
| degrees | 3 elements | 240.0 | 112.0 | 2.14× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 1,935.9 | 903.5 | 2.14× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 702.0 | 327.3 | 2.14× faster |
| hypot | 3 elements | 269.3 | 125.6 | 2.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 688.5 | 321.0 | 2.14× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 133,968.0 | 62,450.0 | 2.15× faster |
| logical or: rank 2, same shape, allocate | 2,048 × 3, bool | 442.0 | 206.0 | 2.15× faster |
| integer operator.multiply | 1,024 elements, int64 | 789.7 | 368.1 | 2.15× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 134,244.0 | 62,520.0 | 2.15× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 135,828.0 | 63,246.0 | 2.15× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 1,936.7 | 901.6 | 2.15× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,010,680.0 | 935,940.0 | 2.15× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, int64 | 134,512.0 | 62,574.0 | 2.15× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, int64 | 134,476.0 | 62,550.0 | 2.15× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 248.5 | 115.5 | 2.15× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 9,736.5 | 4,523.5 | 2.15× faster |
| around.decimals | 1,024 elements | 2,163.7 | 1,005.0 | 2.15× faster |
| logical or | 1,024 elements | 1,022.9 | 475.1 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,379.7 | 1,104.7 | 2.15× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 217,473.8 | 100,930.0 | 2.15× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 3,405,460.0 | 1,580,200.0 | 2.16× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 81,966.7 | 38,033.4 | 2.16× faster |
| rad2deg | 3 elements | 241.5 | 112.0 | 2.16× faster |
| Contour: readonly view | 36 × 2, float64 | 194.0 | 90.0 | 2.16× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 4,661.0 | 2,161.5 | 2.16× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, int64 | 135,180.0 | 62,592.0 | 2.16× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,080.0 | 500.0 | 2.16× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, int64 | 135,080.0 | 62,514.0 | 2.16× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, int64 | 134,944.0 | 62,370.0 | 2.16× faster |
| logical and | 1,024 elements | 1,027.2 | 474.7 | 2.16× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 4,761.9 | 2,200.0 | 2.16× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 4,681.0 | 2,161.9 | 2.17× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 568.7 | 262.5 | 2.17× faster |
| Contour: readonly view | 12 × 2, float64 | 195.0 | 90.0 | 2.17× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,497.3 | 1,152.3 | 2.17× faster |
| logical not | 1,024 elements | 677.7 | 312.5 | 2.17× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,385.2 | 1,099.6 | 2.17× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,131.3 | 1,443.0 | 2.17× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,041.7 | 1,862.5 | 2.17× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,934.2 | 890.7 | 2.17× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 90,933.3 | 41,866.7 | 2.17× faster |
| Contour: readonly view | 100 × 2, float64 | 195.5 | 90.0 | 2.17× faster |
| Contour: readonly view | 1,000 × 2, float64 | 195.5 | 90.0 | 2.17× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 851.0 | 391.7 | 2.17× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 223,417.5 | 102,810.0 | 2.17× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 567.2 | 260.9 | 2.17× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 66,916.0 | 30,781.5 | 2.17× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 4,814.3 | 2,214.3 | 2.17× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,081,200.0 | 1,876,980.0 | 2.17× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 90,200.0 | 41,433.4 | 2.18× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 540.0 | 248.0 | 2.18× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,104.2 | 1,883.3 | 2.18× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,505.5 | 1,608.5 | 2.18× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 82,766.6 | 37,966.7 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 950.4 | 435.9 | 2.18× faster |
| isscalar | 1,024 elements | 482.5 | 221.3 | 2.18× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 344,440.0 | 157,900.0 | 2.18× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,175.4 | 1,453.1 | 2.19× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,515.2 | 1,150.8 | 2.19× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,070.8 | 1,862.5 | 2.19× faster |
| round.decimals | 1,024 elements | 2,202.5 | 1,007.5 | 2.19× faster |
| where(condition): 1d | 512 elements | 1,160.0 | 530.0 | 2.19× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 4,785.7 | 2,185.7 | 2.19× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 302,003.7 | 137,901.7 | 2.19× faster |
| fromiter | 3 elements | 403.0 | 184.0 | 2.19× faster |
| divide: rank 2, column divisor, in-place | 2,048 × 3, float64 | 6,138.0 | 2,800.0 | 2.19× faster |
| Output reuse: sign | 512 × 3, float64 | 958.5 | 437.0 | 2.19× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,454.0 | 1,118.3 | 2.19× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,455.5 | 1,118.3 | 2.20× faster |
| arange: descending float | 576 elements | 562.7 | 256.3 | 2.20× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,083.3 | 1,858.3 | 2.20× faster |
| Output reuse: take | 512 × 3, float64 | 3,477.5 | 1,582.2 | 2.20× faster |
| Output reuse: left shift | 512 × 3, int64 | 666.7 | 303.3 | 2.20× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 1,099.9 | 500.1 | 2.20× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 568.8 | 258.6 | 2.20× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 2,882.5 | 1,310.5 | 2.20× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,100.1 | 500.1 | 2.20× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,299.9 | 1,500.1 | 2.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 708.6 | 321.9 | 2.20× faster |
| vecdot | 1,024 elements | 922.0 | 418.7 | 2.20× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,456.0 | 1,569.5 | 2.20× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 82,233.3 | 37,333.3 | 2.20× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 4,909.5 | 2,228.6 | 2.20× faster |
| arange: fractional step | 576 elements | 566.7 | 257.3 | 2.20× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,104.2 | 1,862.5 | 2.20× faster |
| isscalar | 3 elements | 483.7 | 219.5 | 2.20× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,068.0 | 937.7 | 2.21× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 640.0 | 290.0 | 2.21× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 1,964.1 | 889.8 | 2.21× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 15,763.5 | 7,137.5 | 2.21× faster |
| isnan | 1,024 elements | 454.5 | 205.8 | 2.21× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 735.8 | 333.0 | 2.21× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 81,866.7 | 37,033.3 | 2.21× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 4,952.4 | 2,238.1 | 2.21× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 233,929.5 | 105,676.7 | 2.21× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,074.5 | 936.7 | 2.21× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 95,900.0 | 43,300.0 | 2.21× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 34,616.0 | 15,629.5 | 2.21× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 2,889.5 | 1,303.5 | 2.22× faster |
| mod | 3 elements | 290.6 | 131.0 | 2.22× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 403.9 | 182.0 | 2.22× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 4,852.4 | 2,185.7 | 2.22× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 15,856.5 | 7,141.5 | 2.22× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,108.5 | 2,300.7 | 2.22× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,137.5 | 1,862.5 | 2.22× faster |
| floor divide | 3 elements | 287.6 | 129.4 | 2.22× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 465.7 | 209.5 | 2.22× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,141.7 | 1,862.5 | 2.22× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,953.3 | 878.2 | 2.22× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 139,508.5 | 62,701.8 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 702.3 | 315.6 | 2.23× faster |
| full like | 1,024 elements | 883.8 | 397.0 | 2.23× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 225,565.3 | 101,314.7 | 2.23× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,525.8 | 1,134.4 | 2.23× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 4,899.9 | 2,200.0 | 2.23× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,504.7 | 1,123.4 | 2.23× faster |
| remainder | 3 elements | 291.7 | 130.8 | 2.23× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,154.2 | 1,862.5 | 2.23× faster |
| shape | 1,024 elements | 173.0 | 77.5 | 2.23× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,848,740.0 | 828,060.0 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,521.9 | 1,129.3 | 2.23× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 139,788.5 | 62,582.0 | 2.23× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 89,733.3 | 40,133.3 | 2.24× faster |
| negative | 1,024 elements | 421.5 | 188.4 | 2.24× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, bool | 452.0 | 202.0 | 2.24× faster |
| sqrt | 3 elements | 237.7 | 106.2 | 2.24× faster |
| abs | 1,024 elements | 424.6 | 189.7 | 2.24× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 739.8 | 330.5 | 2.24× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 23,700.0 | 10,583.3 | 2.24× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 280.0 | 125.0 | 2.24× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 502.5 | 224.3 | 2.24× faster |
| Output reuse: assign int to bool | 576 elements | 333.5 | 148.7 | 2.24× faster |
| Arguments: transpose axes | 512 × 3, float64 | 370.0 | 165.0 | 2.24× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 700.8 | 312.5 | 2.24× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 605.2 | 269.8 | 2.24× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 232,324.8 | 103,507.7 | 2.24× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 541.0 | 241.0 | 2.24× faster |
| shape | 3 elements | 173.5 | 77.3 | 2.25× faster |
| ones | 1,024 elements | 774.1 | 344.6 | 2.25× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 23,700.0 | 10,550.0 | 2.25× faster |
| absolute | 1,024 elements | 426.6 | 189.9 | 2.25× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,545.0 | 1,577.3 | 2.25× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 187,900.0 | 83,600.0 | 2.25× faster |
| concatenate | 3 elements | 434.5 | 193.3 | 2.25× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 565.6 | 251.6 | 2.25× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 302,762.0 | 134,625.8 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 899.9 | 400.0 | 2.25× faster |
| integer operator.subtract | 1,024 elements, int64 | 496.3 | 220.6 | 2.25× faster |
| Arguments: array dtype | 8 × 3, int64 | 1,645.8 | 731.3 | 2.25× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 495.3 | 219.9 | 2.25× faster |
| Arguments: fromiter count | 8 Python integers | 492.3 | 218.5 | 2.25× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 232,958.0 | 103,383.2 | 2.25× faster |
| result type | 1,024 elements | 148.3 | 65.7 | 2.26× faster |
| integer negative | 1,024 elements, int64 | 427.1 | 189.2 | 2.26× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 76,366.7 | 33,833.3 | 2.26× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 13,218.2 | 5,854.5 | 2.26× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 675.8 | 299.2 | 2.26× faster |
| integer operator.add | 1,024 elements, int64 | 494.8 | 218.9 | 2.26× faster |
| Arguments: take clip | 512 × 3, float64 | 3,730.0 | 1,650.0 | 2.26× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,946.5 | 860.7 | 2.26× faster |
| result type | 3 elements | 148.4 | 65.6 | 2.26× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 404.7 | 178.9 | 2.26× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 13,081.8 | 5,781.8 | 2.26× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 571.1 | 252.3 | 2.26× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 684.3 | 302.2 | 2.26× faster |
| operator.xor | 1,024 elements | 498.3 | 220.0 | 2.27× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 406.2 | 179.3 | 2.27× faster |
| invert | 1,024 elements | 427.1 | 188.5 | 2.27× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,500.1 | 2.27× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 340.0 | 150.0 | 2.27× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 473.0 | 208.3 | 2.27× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 499.0 | 219.6 | 2.27× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,499.9 | 1,100.1 | 2.27× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,499.9 | 1,100.1 | 2.27× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.1 | 1,100.1 | 2.27× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 13,100.0 | 5,763.6 | 2.27× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 13,272.7 | 5,836.4 | 2.27× faster |
| Output reuse: copysign | 512 × 3, float64 | 934.5 | 410.7 | 2.28× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,962.7 | 862.5 | 2.28× faster |
| Output reuse: sqrt | 8 × 3, float64 | 212.3 | 93.2 | 2.28× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 5,322.5 | 2,337.5 | 2.28× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 24,337.5 | 10,687.5 | 2.28× faster |
| Contour: add tuple in-place | 47 × 2, float64 | 806.5 | 354.0 | 2.28× faster |
| bitwise invert | 1,024 elements | 429.3 | 188.4 | 2.28× faster |
| Output reuse: degrees | 8 × 3, float64 | 230.7 | 101.2 | 2.28× faster |
| Output reuse: positive | 512 × 3, float64 | 756.8 | 332.0 | 2.28× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 739.1 | 324.2 | 2.28× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 566.4 | 248.4 | 2.28× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 467.5 | 205.0 | 2.28× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 24,375.0 | 10,687.5 | 2.28× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 24,350.0 | 10,675.0 | 2.28× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 6, float64 | 150,432.0 | 65,924.0 | 2.28× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 187,066.7 | 81,933.3 | 2.28× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 24,375.0 | 10,675.0 | 2.28× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 4,282.5 | 1,875.5 | 2.28× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 704.7 | 308.6 | 2.28× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 715.6 | 313.3 | 2.28× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,594.0 | 1,572.2 | 2.29× faster |
| Output reuse: radians | 8 × 3, float64 | 231.5 | 101.2 | 2.29× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,485.3 | 1,085.7 | 2.29× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,023.4 | 1,320.7 | 2.29× faster |
| bitwise not | 1,024 elements | 431.4 | 188.4 | 2.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 517.5 | 226.0 | 2.29× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 84,199.9 | 36,766.7 | 2.29× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 23,450.0 | 10,233.3 | 2.29× faster |
| Array method: readonly_view | 1,024 elements | 192.5 | 84.0 | 2.29× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 1,530.8 | 667.7 | 2.29× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 84,066.7 | 36,666.6 | 2.29× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 232,502.8 | 101,394.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,053.7 | 459.5 | 2.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 520.7 | 227.0 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 684.8 | 298.4 | 2.29× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 84,100.0 | 36,633.3 | 2.30× faster |
| Array method: readonly_view | 3 elements | 194.0 | 84.5 | 2.30× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 74,933.3 | 32,633.4 | 2.30× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 1,526.2 | 664.6 | 2.30× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 4,422.0 | 1,925.0 | 2.30× faster |
| Arguments: index tuple | 512 × 3, float64 | 965.0 | 420.0 | 2.30× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 78,800.0 | 34,266.7 | 2.30× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 102,208.0 | 44,438.0 | 2.30× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, bool | 460.0 | 200.0 | 2.30× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 1,150.1 | 500.0 | 2.30× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 233,970.3 | 101,672.8 | 2.30× faster |
| Arguments: index tuple | 8 × 3, float64 | 935.0 | 406.2 | 2.30× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 101,872.8 | 44,252.7 | 2.30× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 739.8 | 321.1 | 2.30× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 78,700.0 | 34,133.4 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,020.7 | 1,309.8 | 2.31× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 78,133.4 | 33,866.7 | 2.31× faster |
| Contour: add row in-place | 48 × 2, float64 | 613.0 | 265.5 | 2.31× faster |
| divide: rank 3, column divisor, in-place | 1,000 × 100 × 3, float64 | 270,710.0 | 117,248.0 | 2.31× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 23,483.3 | 10,166.7 | 2.31× faster |
| ceil | 3 elements | 243.0 | 105.2 | 2.31× faster |
| Contour: add row in-place | 47 × 2, float64 | 611.5 | 264.5 | 2.31× faster |
| Output reuse: signbit | 8 × 3, float64 | 216.8 | 93.7 | 2.31× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,573.5 | 1,113.0 | 2.31× faster |
| floor | 3 elements | 246.2 | 106.4 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,031.6 | 1,310.2 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,038.7 | 1,312.9 | 2.31× faster |
| Output reuse: divide: rank 3, column divisor, left | 1,000 × 100 × 3, float64 | 270,378.0 | 116,818.0 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,030.9 | 1,309.4 | 2.31× faster |
| divide | 3 elements | 260.8 | 112.7 | 2.32× faster |
| Arguments: transpose axes | 8 × 3, float64 | 351.0 | 151.5 | 2.32× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,032.0 | 1,308.6 | 2.32× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 23,866.7 | 10,300.0 | 2.32× faster |
| Contour: add tuple in-place | 48 × 2, float64 | 814.5 | 351.5 | 2.32× faster |
| logical not | 3 elements | 244.1 | 105.3 | 2.32× faster |
| divide: rank 2, column divisor, in-place | 100,000 × 3, float64 | 270,212.0 | 116,584.0 | 2.32× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 5,382.0 | 2,321.5 | 2.32× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 13,187.5 | 5,687.5 | 2.32× faster |
| nonzero | 3 elements | 407.2 | 175.5 | 2.32× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 187,200.0 | 80,600.0 | 2.32× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 709.8 | 305.5 | 2.32× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 6,781.0 | 2,918.0 | 2.32× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,095.2 | 901.3 | 2.32× faster |
| Contour: add tuple in-place | 40 × 2, float64 | 797.5 | 343.0 | 2.33× faster |
| reshape | 1,024 elements | 469.3 | 201.8 | 2.33× faster |
| true divide | 3 elements | 262.1 | 112.6 | 2.33× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 3, float64 | 97,678.0 | 41,940.0 | 2.33× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 3, float64 | 97,980.0 | 42,042.0 | 2.33× faster |
| Output reuse: divide: rank 2, column divisor, left | 100,000 × 3, float64 | 272,282.0 | 116,798.0 | 2.33× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 27,745,350.0 | 11,900,233.3 | 2.33× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 699.9 | 300.1 | 2.33× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 699.9 | 300.0 | 2.33× faster |
| Output reuse: logical xor: rank 2, same shape, right | 2,048 × 3, bool | 476.0 | 204.0 | 2.33× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,370.7 | 1,444.5 | 2.33× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 13,275.0 | 5,687.5 | 2.33× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 6,824.5 | 2,922.0 | 2.34× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 413,262.5 | 176,926.0 | 2.34× faster |
| empty like | 1,024 elements | 251.5 | 107.5 | 2.34× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 565.0 | 241.5 | 2.34× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 5,575.0 | 2,382.0 | 2.34× faster |
| add | 3 elements | 265.9 | 113.4 | 2.34× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,083.8 | 2,167.7 | 2.35× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 9,436.7 | 4,023.1 | 2.35× faster |
| Contour: add row in-place | 36 × 2, float64 | 583.0 | 248.5 | 2.35× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 78,066.6 | 33,266.7 | 2.35× faster |
| integer maximum | 3 elements, int64 | 265.1 | 112.9 | 2.35× faster |
| Output reuse: assign float to bool | 576 elements | 334.5 | 142.5 | 2.35× faster |
| fmin.different | 3 elements | 297.0 | 126.5 | 2.35× faster |
| positive | 3 elements | 243.6 | 103.7 | 2.35× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,415.2 | 1,454.3 | 2.35× faster |
| Output reuse: assign bool to bool | 576 elements | 334.2 | 142.3 | 2.35× faster |
| multiply | 3 elements | 265.8 | 113.1 | 2.35× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 462.8 | 196.8 | 2.35× faster |
| subtract | 3 elements | 266.9 | 113.4 | 2.35× faster |
| Output reuse: logical xor: rank 2, same shape, left | 2,048 × 3, bool | 480.0 | 204.0 | 2.35× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 717.6 | 304.7 | 2.36× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 8, float64 | 191,724.0 | 81,364.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,299.9 | 1,400.0 | 2.36× faster |
| integer minimum | 3 elements, int64 | 266.3 | 112.7 | 2.36× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,099.9 | 2.36× faster |
| stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 24,033.3 | 10,166.6 | 2.36× faster |
| Output reuse: isinf | 8 × 3, float64 | 222.2 | 94.0 | 2.36× faster |
| transpose | 16 × 64 | 292.0 | 123.5 | 2.36× faster |
| transpose | 1 × 3 | 292.0 | 123.5 | 2.36× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 552.3 | 233.6 | 2.36× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 710.2 | 300.0 | 2.37× faster |
| sign | 3 elements | 248.0 | 104.8 | 2.37× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 557.0 | 235.2 | 2.37× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 730.1 | 308.2 | 2.37× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 564.5 | 238.3 | 2.37× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 565.6 | 238.3 | 2.37× faster |
| Arguments: full array fill | 8 × 3, float64 | 494.5 | 208.3 | 2.37× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 949.9 | 400.0 | 2.37× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,412.1 | 1,436.7 | 2.37× faster |
| Contour: add tuple in-place | 36 × 2, float64 | 788.5 | 332.0 | 2.37× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,407.7 | 1,013.3 | 2.38× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 592.0 | 249.0 | 2.38× faster |
| Output reuse: logical not | 8 × 3, float64 | 223.5 | 94.0 | 2.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 562.9 | 236.7 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 745.3 | 313.3 | 2.38× faster |
| Arguments: searchsorted right | 512 elements | 690.0 | 290.0 | 2.38× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,839.1 | 1,612.5 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 531.8 | 223.3 | 2.38× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 1,601.5 | 672.3 | 2.38× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,099.9 | 1,300.1 | 2.38× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,099.9 | 1,299.9 | 2.38× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.1 | 1,299.9 | 2.38× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 13,268.7 | 5,562.7 | 2.39× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 128,297.5 | 53,783.3 | 2.39× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 13,276.0 | 5,564.2 | 2.39× faster |
| integer positive | 3 elements, int64 | 246.1 | 103.1 | 2.39× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,050.0 | 440.0 | 2.39× faster |
| Output reuse: round | 512 × 3, float64 | 830.0 | 347.8 | 2.39× faster |
| Output reuse: isnan | 8 × 3, float64 | 222.2 | 93.0 | 2.39× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 1,603.1 | 670.8 | 2.39× faster |
| Output reuse: maximum: paired column views, reversed, left | 512 rows, parent width 2, float64 | 1,281.0 | 536.0 | 2.39× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 554.7 | 232.0 | 2.39× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 552.0 | 230.9 | 2.39× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,846.9 | 1,609.0 | 2.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 704.7 | 294.5 | 2.39× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 546.9 | 228.5 | 2.39× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 7, float64 | 172,874.0 | 72,232.0 | 2.39× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 561.7 | 234.4 | 2.40× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 7,573,860.0 | 3,159,940.0 | 2.40× faster |
| Contour: add row in-place | 40 × 2, float64 | 591.0 | 246.5 | 2.40× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,468.4 | 1,446.1 | 2.40× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 550.0 | 229.3 | 2.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,098.5 | 457.8 | 2.40× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,080.0 | 450.0 | 2.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 750.0 | 312.5 | 2.40× faster |
| logical and | 3 elements | 271.2 | 113.0 | 2.40× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 499.9 | 2.40× faster |
| maximum | 3 elements | 269.8 | 112.4 | 2.40× faster |
| Arguments: tile reps | 512 × 3, float64 | 8,500.0 | 3,540.0 | 2.40× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 547.3 | 227.7 | 2.40× faster |
| logical or | 3 elements | 272.0 | 113.1 | 2.41× faster |
| integer operator.remainder | 3 elements, int64 | 277.6 | 115.4 | 2.41× faster |
| Output reuse: logical xor: rank 2, same shape, separate | 2,048 × 3, bool | 486.0 | 202.0 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 539.0 | 224.0 | 2.41× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,604.3 | 1,082.0 | 2.41× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 337.0 | 140.0 | 2.41× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,921.0 | 797.7 | 2.41× faster |
| integer operator.negative | 1,024 elements, int64 | 440.2 | 182.8 | 2.41× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 721.1 | 299.2 | 2.41× faster |
| Output reuse: sign | 8 × 3, float64 | 229.0 | 95.0 | 2.41× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 7,030.5 | 2,916.0 | 2.41× faster |
| operator.floordiv | 3 elements | 282.4 | 117.1 | 2.41× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 732.8 | 303.9 | 2.41× faster |
| Output reuse: rint | 8 × 3, float64 | 213.5 | 88.5 | 2.41× faster |
| Output reuse: minimum: paired column views, reversed, left | 512 rows, parent width 2, float64 | 1,288.5 | 534.0 | 2.41× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 1,730.8 | 716.9 | 2.41× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,435.5 | 1,836.8 | 2.41× faster |
| minimum | 3 elements | 271.4 | 112.4 | 2.42× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 1,727.7 | 715.4 | 2.42× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 583.5 | 241.5 | 2.42× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 328,094.8 | 135,786.0 | 2.42× faster |
| Output reuse: minimum | 512 × 3, float64 | 876.2 | 362.5 | 2.42× faster |
| positive | 1,024 elements | 644.7 | 266.5 | 2.42× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 701.6 | 289.8 | 2.42× faster |
| divide: rank 3, column divisor, allocate | 1,000 × 100 × 3, float64 | 285,836.0 | 117,982.0 | 2.42× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 556.6 | 229.7 | 2.42× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,910.5 | 788.0 | 2.42× faster |
| Contour: add row in-place | 31 × 3, float64 | 579.5 | 239.0 | 2.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,225.0 | 1,329.7 | 2.43× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,206.2 | 2,146.5 | 2.43× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,386.5 | 42,207.5 | 2.43× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 102,010.5 | 42,044.5 | 2.43× faster |
| Output reuse: isfinite | 8 × 3, float64 | 223.3 | 92.0 | 2.43× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,325.0 | 3,430.0 | 2.43× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 7,068.5 | 2,911.5 | 2.43× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,400.0 | 2.43× faster |
| integer subtract | 3 elements, int64 | 264.4 | 108.8 | 2.43× faster |
| in-place mod | 1,024 elements | 1,700.0 | 699.9 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 561.7 | 231.2 | 2.43× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 102,023.0 | 41,997.0 | 2.43× faster |
| Output reuse: floor | 8 × 3, float64 | 217.5 | 89.5 | 2.43× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,291.8 | 1,353.9 | 2.43× faster |
| Contour: add row in-place | 32 × 3, float64 | 577.5 | 237.5 | 2.43× faster |
| Output reuse: positive | 8 × 3, float64 | 222.5 | 91.5 | 2.43× faster |
| vecdot | 3 elements | 487.0 | 200.3 | 2.43× faster |
| Output reuse: divide: rank 2, column divisor, left | 2,048 × 3, float64 | 6,184.0 | 2,542.0 | 2.43× faster |
| integer multiply | 3 elements, int64 | 264.4 | 108.6 | 2.43× faster |
| integer operator.invert | 1,024 elements, int64 | 444.1 | 182.4 | 2.43× faster |
| Array protocol: pickle | 3 int64 elements | 3,008.8 | 1,235.8 | 2.43× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 4,115.0 | 1,690.0 | 2.43× faster |
| divide: rank 2, column divisor, allocate | 100,000 × 3, float64 | 285,874.0 | 117,360.0 | 2.44× faster |
| integer add | 3 elements, int64 | 265.3 | 108.7 | 2.44× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 1,636.9 | 670.8 | 2.44× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,920.7 | 786.5 | 2.44× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 35,059.5 | 14,349.5 | 2.44× faster |
| Output reuse: maximum | 512 × 3, float64 | 877.2 | 359.0 | 2.44× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,211.0 | 904.8 | 2.44× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 696.9 | 285.2 | 2.44× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 900.1 | 2.44× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 735.2 | 300.8 | 2.44× faster |
| logical xor | 3 elements | 268.8 | 110.0 | 2.44× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 22,420.5 | 9,172.0 | 2.44× faster |
| negative | 3 elements | 245.6 | 100.4 | 2.45× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 591.0 | 241.5 | 2.45× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 35,169.0 | 14,358.5 | 2.45× faster |
| bitwise invert | 3 elements | 243.4 | 99.4 | 2.45× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 748.4 | 305.5 | 2.45× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 6,092.0 | 2,486.0 | 2.45× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 1,640.0 | 669.2 | 2.45× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 4, float64 | 107,512.0 | 43,864.0 | 2.45× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,274.0 | 2,151.5 | 2.45× faster |
| integer abs | 3 elements, int64 | 244.1 | 99.5 | 2.45× faster |
| invert | 3 elements | 244.1 | 99.5 | 2.45× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,569.5 | 1,047.3 | 2.45× faster |
| integer negative | 3 elements, int64 | 244.7 | 99.7 | 2.45× faster |
| Output reuse: divide: rank 2, column divisor, separate | 2,048 × 3, float64 | 6,692.0 | 2,726.0 | 2.45× faster |
| bitwise not | 3 elements | 244.3 | 99.5 | 2.46× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 564.1 | 229.7 | 2.46× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 546.9 | 222.7 | 2.46× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,567.0 | 1,045.0 | 2.46× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,473.0 | 1,819.0 | 2.46× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 192.2 | 78.1 | 2.46× faster |
| bitwise and | 3 elements | 270.7 | 110.1 | 2.46× faster |
| Contour: isfinite all | 2,048 elements | 979.4 | 397.9 | 2.46× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 332,115.2 | 134,874.7 | 2.46× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 2, float64 | 90,024.0 | 36,550.0 | 2.46× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,111.5 | 41,456.3 | 2.46× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 3, float64 | 104,260.0 | 42,324.0 | 2.46× faster |
| left shift | 3 elements | 269.4 | 109.3 | 2.47× faster |
| where(condition): 2d | 512 × 2 | 4,265.0 | 1,730.0 | 2.47× faster |
| Output reuse: invert | 8 × 3, int64 | 217.0 | 88.0 | 2.47× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 598.0 | 242.5 | 2.47× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 680.1 | 275.8 | 2.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,951.6 | 791.0 | 2.47× faster |
| absolute | 3 elements | 246.9 | 100.0 | 2.47× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 280,579.7 | 113,649.3 | 2.47× faster |
| 3D vector absolute value | pre-existing rows | 247.6 | 100.2 | 2.47× faster |
| abs | 3 elements | 247.2 | 100.1 | 2.47× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 717.2 | 290.2 | 2.47× faster |
| Output reuse: ceil | 8 × 3, float64 | 218.7 | 88.5 | 2.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,942.6 | 785.5 | 2.47× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 566.4 | 228.9 | 2.47× faster |
| divmod | 3 elements | 604.3 | 244.1 | 2.48× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,090.0 | 440.0 | 2.48× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,900.8 | 767.2 | 2.48× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 189.8 | 76.6 | 2.48× faster |
| Output reuse: trunc | 8 × 3, float64 | 218.3 | 88.0 | 2.48× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 8,600.0 | 3,466.7 | 2.48× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 7,854,520.0 | 3,165,100.0 | 2.48× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 556.6 | 224.2 | 2.48× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,913.3 | 770.5 | 2.48× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,903.5 | 41,435.2 | 2.48× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,259.0 | 41,161.0 | 2.48× faster |
| integer absolute | 3 elements, int64 | 246.8 | 99.3 | 2.48× faster |
| concatenate | 1,024 elements | 971.8 | 391.0 | 2.49× faster |
| Contour: add tuple in-place | 31 × 3, float64 | 793.0 | 319.0 | 2.49× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 2, float64 | 90,284.0 | 36,316.0 | 2.49× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 709.4 | 285.2 | 2.49× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 559.8 | 225.0 | 2.49× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 551.2 | 221.5 | 2.49× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,913.2 | 768.5 | 2.49× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 194.5 | 78.1 | 2.49× faster |
| Output reuse: negative | 8 × 3, float64 | 221.0 | 88.7 | 2.49× faster |
| right shift | 3 elements | 268.4 | 107.8 | 2.49× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 49,805.8 | 19,985.0 | 2.49× faster |
| Contour: add tuple in-place | 32 × 3, float64 | 795.0 | 319.0 | 2.49× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,155.0 | 40,972.8 | 2.49× faster |
| bitwise xor | 3 elements | 270.9 | 108.6 | 2.49× faster |
| bitwise or | 3 elements | 271.6 | 108.8 | 2.50× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 281,893.8 | 112,865.3 | 2.50× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,917.3 | 767.5 | 2.50× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,026.0 | 2,011.2 | 2.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 500.1 | 200.0 | 2.50× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,714.8 | 1,085.5 | 2.50× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,497.0 | 40,982.8 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 555.5 | 221.9 | 2.50× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 12,050.0 | 4,812.5 | 2.50× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,266.0 | 4,098.5 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 741.8 | 296.1 | 2.51× faster |
| 2D vector absolute value | pre-existing rows | 248.1 | 99.0 | 2.51× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 12,100.0 | 4,825.0 | 2.51× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 12,037.5 | 4,800.0 | 2.51× faster |
| Array method: prod | 3 elements | 470.0 | 187.3 | 2.51× faster |
| Arguments: eye dtype | 512 × 3, int64 | 980.0 | 390.0 | 2.51× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 12,062.5 | 4,800.0 | 2.51× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 930.0 | 370.0 | 2.51× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,831.6 | 1,524.2 | 2.51× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 555.9 | 221.1 | 2.51× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 12,037.5 | 4,787.5 | 2.51× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 12,037.5 | 4,787.5 | 2.51× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 1,330.5 | 529.0 | 2.52× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 725.8 | 288.3 | 2.52× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 297.7 | 118.3 | 2.52× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,965.3 | 779.7 | 2.52× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 189.1 | 75.0 | 2.52× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 12,075.0 | 4,787.5 | 2.52× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 271,620.0 | 107,660.0 | 2.52× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 1,655.0 | 655.5 | 2.52× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 195.3 | 77.3 | 2.53× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 562.5 | 222.7 | 2.53× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,102.5 | 2,019.5 | 2.53× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 559.4 | 221.1 | 2.53× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 12,190.9 | 4,818.2 | 2.53× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 4, float64 | 113,744.0 | 44,944.0 | 2.53× faster |
| frombuffer.offset | 1,024 elements | 349.7 | 138.0 | 2.53× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 728.9 | 287.5 | 2.54× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 12,218.2 | 4,818.2 | 2.54× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 560.2 | 220.7 | 2.54× faster |
| logical xor: rank 2, same shape, allocate | 2,048 × 3, bool | 528.0 | 208.0 | 2.54× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 571.5 | 225.0 | 2.54× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 198.4 | 78.1 | 2.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,426.2 | 1,348.8 | 2.54× faster |
| Output reuse: abs | 8 × 3, float64 | 223.0 | 87.7 | 2.54× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 558.2 | 219.5 | 2.54× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 273,700.0 | 107,620.0 | 2.54× faster |
| frombuffer.offset | 3 elements | 350.5 | 137.7 | 2.54× faster |
| operator.divmod | 3 elements | 618.7 | 243.1 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.1 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.1 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.1 | 2.55× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 378.0 | 148.5 | 2.55× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,099.9 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,099.9 | 2.55× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 717.6 | 281.6 | 2.55× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 5,430.0 | 2,130.0 | 2.55× faster |
| Output reuse: subtract | 512 × 3, float64 | 603.0 | 236.5 | 2.55× faster |
| arange | 1,024 elements | 500.0 | 196.1 | 2.55× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 8,550.0 | 3,350.0 | 2.55× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 2, float64 | 93,978.0 | 36,792.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,299.9 | 900.0 | 2.56× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 4,832.5 | 1,891.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.1 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,299.9 | 899.9 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,941.0 | 759.4 | 2.56× faster |
| Output reuse: multiply | 512 × 3, float64 | 604.3 | 236.3 | 2.56× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 1,668.0 | 652.0 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,957.8 | 764.8 | 2.56× faster |
| Arguments: array dtype | 512 × 3, int64 | 84,550.0 | 33,030.0 | 2.56× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 12,409.1 | 4,845.4 | 2.56× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 713.3 | 278.5 | 2.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 727.0 | 283.6 | 2.56× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 12,400.0 | 4,836.4 | 2.56× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 1,000.0 | 390.0 | 2.56× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 441,017.8 | 171,922.0 | 2.57× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,481.0 | 1,746.5 | 2.57× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,440.0 | 1,730.0 | 2.57× faster |
| Output reuse: add | 512 × 3, float64 | 608.2 | 236.7 | 2.57× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 699.9 | 2.57× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 4,739.0 | 1,840.5 | 2.57× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,966.8 | 1,152.0 | 2.58× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 174,619.5 | 67,762.0 | 2.58× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 739.1 | 286.7 | 2.58× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 175,573.5 | 68,105.0 | 2.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,899.9 | 1,900.1 | 2.58× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 6,531.5 | 2,532.5 | 2.58× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 560.9 | 217.2 | 2.58× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 567.2 | 219.5 | 2.58× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,957.2 | 757.0 | 2.59× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 2,731.6 | 1,056.1 | 2.59× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 1,069.7 | 413.5 | 2.59× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 363,996.0 | 140,663.7 | 2.59× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,434.4 | 1,325.4 | 2.59× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,005.0 | 1,158.5 | 2.59× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 748.0 | 288.3 | 2.59× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 6,583.5 | 2,536.5 | 2.60× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 512 × 64 | 17,566.7 | 6,766.7 | 2.60× faster |
| Arguments: argsort axis | 8 × 3, float64 | 916.7 | 353.0 | 2.60× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 2,749.1 | 1,057.9 | 2.60× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 497,400.0 | 191,396.8 | 2.60× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 12,572.7 | 4,836.4 | 2.60× faster |
| reshape | 3 elements | 471.3 | 181.2 | 2.60× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,151.2 | 1,595.5 | 2.60× faster |
| divide: rank 2, column divisor, allocate | 2,048 × 3, float64 | 6,774.0 | 2,602.0 | 2.60× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 12,572.7 | 4,827.3 | 2.60× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,007.0 | 1,153.5 | 2.61× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,219.5 | 8,522.0 | 2.61× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 719.1 | 275.8 | 2.61× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 10,451.7 | 4,007.5 | 2.61× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 609.8 | 233.6 | 2.61× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 321,609.2 | 123,199.3 | 2.61× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 44,250.8 | 16,946.0 | 2.61× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 752.0 | 287.9 | 2.61× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 759.4 | 290.6 | 2.61× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 559.4 | 214.1 | 2.61× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 324,065.0 | 123,959.8 | 2.61× faster |
| Arguments: interp boundaries | 8 elements | 1,032.0 | 394.7 | 2.61× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 6,243.0 | 2,383.0 | 2.62× faster |
| diagonal | 1 × 3 | 463.7 | 177.0 | 2.62× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 12,745.5 | 4,863.6 | 2.62× faster |
| stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 2,425.0 | 925.0 | 2.62× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 276,870.2 | 105,550.8 | 2.62× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 667.2 | 254.3 | 2.62× faster |
| Output reuse: fabs | 8 × 3, float64 | 245.0 | 93.2 | 2.63× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 451,011.7 | 171,647.3 | 2.63× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,452.3 | 8,533.5 | 2.63× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 742.2 | 282.0 | 2.63× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,643.3 | 1,764.0 | 2.63× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 170,533.3 | 64,766.7 | 2.63× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 12,818.2 | 4,863.6 | 2.64× faster |
| Output reuse: hypot | 8 × 3, float64 | 436.3 | 165.5 | 2.64× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 18,821.5 | 7,139.5 | 2.64× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,899.9 | 1,100.0 | 2.64× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 18,830.5 | 7,139.5 | 2.64× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,948.7 | 738.8 | 2.64× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 558.6 | 211.7 | 2.64× faster |
| Output reuse: divide: rank 2, column divisor, separate | 100,000 × 3, float64 | 315,868.0 | 119,704.0 | 2.64× faster |
| atleast 1d | 3 elements | 230.3 | 87.2 | 2.64× faster |
| bool | scalar 1,024 | 198.0 | 75.0 | 2.64× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 13,900.0 | 5,263.6 | 2.64× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 724.2 | 274.2 | 2.64× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,958.8 | 741.5 | 2.64× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 741.0 | 280.5 | 2.64× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 621.5 | 235.2 | 2.64× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,955.7 | 740.0 | 2.64× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,405.2 | 531.3 | 2.65× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 13,909.1 | 5,254.5 | 2.65× faster |
| fliplr | 3 elements | 278.0 | 105.0 | 2.65× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 475.8 | 179.7 | 2.65× faster |
| fliplr | 1,024 elements | 276.7 | 104.5 | 2.65× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 562.9 | 212.5 | 2.65× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 560.9 | 211.7 | 2.65× faster |
| Output reuse: divide: rank 3, column divisor, separate | 1,000 × 100 × 3, float64 | 316,534.0 | 119,428.0 | 2.65× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 557.8 | 210.2 | 2.65× faster |
| bool | scalar 3 | 197.8 | 74.5 | 2.65× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,982.0 | 1,123.4 | 2.65× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,953.0 | 735.7 | 2.65× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 328,298.0 | 123,665.2 | 2.65× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,985.9 | 1,124.2 | 2.66× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 555.1 | 209.0 | 2.66× faster |
| atleast 1d | 1,024 elements | 231.3 | 87.0 | 2.66× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 741.4 | 278.9 | 2.66× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 475.8 | 178.9 | 2.66× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 619.5 | 232.8 | 2.66× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 360,367.0 | 135,418.0 | 2.66× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,671.3 | 628.0 | 2.66× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, bool | 458.0 | 172.0 | 2.66× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 611.7 | 229.7 | 2.66× faster |
| around.decimals | 3 elements | 1,564.0 | 586.7 | 2.67× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,210.0 | 3,080.0 | 2.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 300.1 | 2.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 800.0 | 300.1 | 2.67× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 512 × 128 | 33,500.0 | 12,566.7 | 2.67× faster |
| in-place subtract | 1,024 elements | 800.0 | 299.9 | 2.67× faster |
| in-place left shift | 1,024 elements | 800.0 | 299.9 | 2.67× faster |
| in-place right shift | 1,024 elements | 800.0 | 299.9 | 2.67× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 327,309.3 | 122,589.8 | 2.67× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 7, float64 | 191,190.0 | 71,606.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 563.3 | 210.9 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 486.7 | 182.0 | 2.67× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,941.4 | 725.8 | 2.67× faster |
| Array method: sum | 1,024 elements | 603.3 | 225.5 | 2.68× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 1,943.7 | 726.6 | 2.68× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,939.8 | 725.0 | 2.68× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 566.8 | 211.7 | 2.68× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,132.4 | 1,168.7 | 2.68× faster |
| integer equal | 3 elements, int64 | 267.7 | 99.9 | 2.68× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,135.5 | 1,169.5 | 2.68× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 286,834.7 | 106,836.0 | 2.68× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 566.4 | 210.9 | 2.69× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 627.3 | 233.6 | 2.69× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 562.5 | 209.4 | 2.69× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 1,942.6 | 723.0 | 2.69× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,023.8 | 1,124.2 | 2.69× faster |
| ones like | 1,024 elements | 1,013.0 | 376.5 | 2.69× faster |
| Arguments: index memoryview | 8 × 3, float64 | 923.7 | 343.2 | 2.69× faster |
| arange: float dtype | 576 elements | 506.8 | 188.3 | 2.69× faster |
| array equal | 1,024 elements | 1,379.8 | 512.5 | 2.69× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 512 × 128 | 33,433.3 | 12,400.0 | 2.70× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 565.6 | 209.8 | 2.70× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,956.2 | 725.4 | 2.70× faster |
| integer less equal | 3 elements, int64 | 267.8 | 99.3 | 2.70× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 560.9 | 207.8 | 2.70× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 4,917.5 | 1,821.5 | 2.70× faster |
| integer less | 3 elements, int64 | 266.4 | 98.6 | 2.70× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 512 × 64 | 17,200.1 | 6,366.7 | 2.70× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 27,460.5 | 10,159.5 | 2.70× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 168,633.3 | 62,366.6 | 2.70× faster |
| round.decimals | 3 elements | 1,588.2 | 587.3 | 2.70× faster |
| integer divmod | 3 elements, int64 | 599.4 | 221.5 | 2.71× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 289,519.5 | 106,940.0 | 2.71× faster |
| integer greater | 3 elements, int64 | 268.2 | 99.0 | 2.71× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 241,460.0 | 89,060.0 | 2.71× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,239.2 | 1,562.2 | 2.71× faster |
| equal | 3 elements | 272.1 | 100.3 | 2.71× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, bool | 538.0 | 198.0 | 2.72× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,035.0 | 1,483.5 | 2.72× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,040.5 | 1,485.5 | 2.72× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 662.1 | 243.0 | 2.73× faster |
| integer not equal | 3 elements, int64 | 266.9 | 97.9 | 2.73× faster |
| less equal | 3 elements | 274.2 | 100.5 | 2.73× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 368,653.7 | 135,142.2 | 2.73× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 603.5 | 221.1 | 2.73× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 601.6 | 220.3 | 2.73× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 610.2 | 223.4 | 2.73× faster |
| atleast 2d | 1,024 elements | 399.0 | 146.0 | 2.73× faster |
| diagonal | 32 × 32 | 484.3 | 177.0 | 2.74× faster |
| less | 3 elements | 271.2 | 99.1 | 2.74× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 660.9 | 241.4 | 2.74× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 1,422.5 | 519.3 | 2.74× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.2 | 289.1 | 2.74× faster |
| stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 2,145.4 | 781.8 | 2.74× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 5,037.0 | 1,835.5 | 2.74× faster |
| integer greater equal | 3 elements, int64 | 268.5 | 97.8 | 2.74× faster |
| trace | 1 × 3 | 752.0 | 274.0 | 2.74× faster |
| 3D vector component-wise division | pre-existing rows | 277.4 | 100.9 | 2.75× faster |
| Arguments: reshape copy | 512 × 3, float64 | 990.0 | 360.0 | 2.75× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 550.1 | 200.0 | 2.75× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 550.1 | 200.0 | 2.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 560.9 | 203.9 | 2.75× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 512 × 32 | 9,033.3 | 3,283.3 | 2.75× faster |
| squeeze | 1 × 3 | 275.3 | 100.0 | 2.75× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,135.0 | 2,590.0 | 2.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,995.7 | 724.2 | 2.76× faster |
| trace | 32 × 32 | 764.2 | 277.0 | 2.76× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,270.0 | 460.0 | 2.76× faster |
| not equal | 3 elements | 274.6 | 99.4 | 2.76× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 455.7 | 165.1 | 2.76× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,315.0 | 1,562.5 | 2.76× faster |
| greater equal | 3 elements | 274.2 | 99.3 | 2.76× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,707.0 | 978.9 | 2.77× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 560.2 | 202.3 | 2.77× faster |
| Contour: assign row | 40 × 2, float64 | 192.5 | 69.5 | 2.77× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,712.3 | 978.9 | 2.77× faster |
| 3D vector component-wise multiplication | pre-existing rows | 282.7 | 102.0 | 2.77× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 3,810.0 | 1,375.0 | 2.77× faster |
| arange | 3 elements | 306.2 | 110.4 | 2.77× faster |
| 3D vector subtraction | pre-existing rows | 285.0 | 102.7 | 2.77× faster |
| atleast 2d | 3 elements | 405.3 | 146.0 | 2.78× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 619.1 | 223.0 | 2.78× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,755.0 | 4,592.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,499.9 | 899.9 | 2.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,499.9 | 899.9 | 2.78× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 10,908.8 | 3,926.5 | 2.78× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 555.9 | 200.0 | 2.78× faster |
| 3D vector unary plus | pre-existing rows | 260.1 | 93.6 | 2.78× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 702.7 | 252.5 | 2.78× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.8 | 287.5 | 2.79× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 670.3 | 240.6 | 2.79× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 660.5 | 237.1 | 2.79× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 564.1 | 202.3 | 2.79× faster |
| 2D vector subtraction | pre-existing rows | 281.8 | 101.1 | 2.79× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,603.9 | 933.6 | 2.79× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 798.8 | 286.3 | 2.79× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 560.2 | 200.8 | 2.79× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 2,707.0 | 970.2 | 2.79× faster |
| 2D vector component-wise division | pre-existing rows | 281.7 | 100.9 | 2.79× faster |
| 3D vector addition | pre-existing rows | 283.3 | 101.4 | 2.79× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 8,566.7 | 3,066.7 | 2.79× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 567.6 | 203.1 | 2.79× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 167,700.0 | 59,966.7 | 2.80× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 8,533.3 | 3,050.0 | 2.80× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 18,293.2 | 6,535.3 | 2.80× faster |
| in-place add | 1,024 elements | 700.1 | 249.9 | 2.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 651.2 | 232.4 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 559.4 | 199.6 | 2.80× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 899.7 | 321.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 561.7 | 200.4 | 2.80× faster |
| 2D vector addition | pre-existing rows | 281.5 | 100.4 | 2.80× faster |
| greater | 3 elements | 274.7 | 98.0 | 2.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 672.7 | 239.8 | 2.80× faster |
| integer operator.absolute | 3 elements, int64 | 259.8 | 92.6 | 2.81× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 565.6 | 201.6 | 2.81× faster |
| 2D vector component-wise multiplication | pre-existing rows | 283.8 | 101.1 | 2.81× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 674.6 | 240.2 | 2.81× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 561.7 | 200.0 | 2.81× faster |
| 2D vector unary plus | pre-existing rows | 260.0 | 92.6 | 2.81× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 13,281.8 | 4,727.3 | 2.81× faster |
| copy | 1,024 elements | 543.7 | 193.5 | 2.81× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 621.9 | 221.1 | 2.81× faster |
| interp.unordered | 1,024 elements | 42,271.0 | 15,025.5 | 2.81× faster |
| sign | 1,024 elements | 954.9 | 339.3 | 2.81× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 13,309.1 | 4,727.3 | 2.82× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 13,309.1 | 4,727.3 | 2.82× faster |
| Contour: multiply float tuple | 47 × 2, float64 | 866.5 | 307.5 | 2.82× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.1 | 1,100.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,099.9 | 1,099.9 | 2.82× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 654.7 | 232.0 | 2.82× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 43,927.0 | 15,562.7 | 2.82× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 566.8 | 200.8 | 2.82× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 849.9 | 2.82× faster |
| diag | 32 elements | 1,005.2 | 356.0 | 2.82× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,819.0 | 1,704.3 | 2.83× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 12,869.5 | 4,547.7 | 2.83× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 240,040.0 | 84,760.0 | 2.83× faster |
| Array method: astype | 1,024 elements | 645.4 | 227.9 | 2.83× faster |
| Contour: multiply float tuple | 40 × 2, float64 | 847.5 | 299.0 | 2.83× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 512 × 9 | 4,428.6 | 1,561.9 | 2.84× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 662.5 | 233.6 | 2.84× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,650.0 | 934.4 | 2.84× faster |
| Contour: multiply float tuple | 48 × 2, float64 | 868.0 | 306.0 | 2.84× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,398.0 | 1,550.0 | 2.84× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 512 × 9 | 4,433.3 | 1,561.9 | 2.84× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 512 × 9 | 4,433.3 | 1,561.9 | 2.84× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,827.7 | 1,700.8 | 2.84× faster |
| 3D vector negation | pre-existing rows | 263.2 | 92.7 | 2.84× faster |
| integer operator.positive | 3 elements, int64 | 264.0 | 93.0 | 2.84× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 212,500.0 | 74,800.0 | 2.84× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,699.9 | 950.1 | 2.84× faster |
| Contour: multiply float tuple | 36 × 2, float64 | 838.5 | 295.0 | 2.84× faster |
| Arguments: searchsorted right | 8 elements | 644.0 | 226.5 | 2.84× faster |
| Contour: column slice add | 40 × 2, float64 | 609.0 | 214.0 | 2.85× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 673.8 | 236.7 | 2.85× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 656.3 | 230.5 | 2.85× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 512 × 9 | 4,461.9 | 1,566.7 | 2.85× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 213,780.0 | 75,040.0 | 2.85× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 124,978,733.4 | 43,863,783.3 | 2.85× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 669.1 | 234.8 | 2.85× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 569.1 | 199.6 | 2.85× faster |
| integer operator.negative | 3 elements, int64 | 262.2 | 91.9 | 2.85× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,187,660.0 | 415,880.0 | 2.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 699.9 | 2.86× faster |
| integer operator.invert | 3 elements, int64 | 262.9 | 92.0 | 2.86× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,908.0 | 667.0 | 2.86× faster |
| Array method: min | 1,024 elements | 515.5 | 180.2 | 2.86× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,203.1 | 769.5 | 2.86× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 654.7 | 228.5 | 2.86× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,031.3 | 708.6 | 2.87× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,450.0 | 1,900.1 | 2.87× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 267.5 | 93.2 | 2.87× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 803.5 | 280.1 | 2.87× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 665.8 | 232.0 | 2.87× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,195,400.0 | 416,560.0 | 2.87× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 667.2 | 232.5 | 2.87× faster |
| 2D vector negation | pre-existing rows | 263.9 | 91.9 | 2.87× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,447.7 | 852.3 | 2.87× faster |
| Output reuse: right shift | 512 × 3, int64 | 663.0 | 230.7 | 2.87× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,520.8 | 1,572.8 | 2.87× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 263,432.2 | 91,642.3 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,299.9 | 800.0 | 2.87× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,366.2 | 475.2 | 2.87× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 265,024.5 | 92,174.8 | 2.88× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 667.2 | 232.0 | 2.88× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 240,960.0 | 83,700.0 | 2.88× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 666.5 | 231.5 | 2.88× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,715.8 | 942.1 | 2.88× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 799.6 | 277.3 | 2.88× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 2,429.7 | 842.6 | 2.88× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 654.7 | 227.0 | 2.88× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 802.7 | 278.1 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,599.8 | 900.1 | 2.89× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 677.0 | 234.4 | 2.89× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 899.9 | 2.89× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 899.9 | 2.89× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,722.8 | 942.1 | 2.89× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 264,634.2 | 91,549.3 | 2.89× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 4,809.1 | 1,663.6 | 2.89× faster |
| Array method: max | 1,024 elements | 520.4 | 180.0 | 2.89× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,934.0 | 669.0 | 2.89× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,569.9 | 887.5 | 2.90× faster |
| random.rand | 3 elements | 410.7 | 141.7 | 2.90× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,336.9 | 806.2 | 2.90× faster |
| Arguments: repeat counts | 8 × 3, float64 | 585.0 | 201.5 | 2.90× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,023.5 | 352.5 | 2.90× faster |
| sort | 3 elements, non-monotonic | 609.3 | 209.8 | 2.90× faster |
| integer operator.subtract | 3 elements, int64 | 281.8 | 97.0 | 2.91× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,333.8 | 803.1 | 2.91× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,340.0 | 804.6 | 2.91× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 960.0 | 330.0 | 2.91× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 625.0 | 214.8 | 2.91× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,567.2 | 881.6 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,236.3 | 767.6 | 2.91× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,335.4 | 801.5 | 2.91× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 844.5 | 289.8 | 2.91× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,758.6 | 603.5 | 2.91× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,780.0 | 1,640.0 | 2.91× faster |
| logical and: int64 / float scalar first | 576 elements | 1,112.3 | 381.5 | 2.92× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,341.5 | 803.1 | 2.92× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,346.2 | 804.6 | 2.92× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,334.2 | 457.5 | 2.92× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 240,620.0 | 82,460.0 | 2.92× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 512 × 32 | 9,050.0 | 3,100.0 | 2.92× faster |
| stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 4,936.4 | 1,690.9 | 2.92× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,056.5 | 1,388.2 | 2.92× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,233.2 | 764.1 | 2.92× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 625.8 | 214.1 | 2.92× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 989.8 | 338.3 | 2.93× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,346.2 | 801.5 | 2.93× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,227.7 | 760.9 | 2.93× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 846.9 | 289.1 | 2.93× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 121,541.0 | 41,482.5 | 2.93× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 121,153.0 | 41,348.0 | 2.93× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,353.8 | 803.1 | 2.93× faster |
| integer operator.multiply | 3 elements, int64 | 284.3 | 97.0 | 2.93× faster |
| operator.left shift | 3 elements | 284.7 | 97.1 | 2.93× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 659.4 | 224.6 | 2.94× faster |
| array equiv | 1,024 elements | 1,522.5 | 518.5 | 2.94× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 627.7 | 213.7 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,350.1 | 800.0 | 2.94× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,239.8 | 762.1 | 2.94× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 2,759.7 | 938.6 | 2.94× faster |
| flip | 3 elements | 356.5 | 121.2 | 2.94× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 848.8 | 288.7 | 2.94× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 287,980.0 | 97,920.0 | 2.94× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 4, float64 | 130,754.0 | 44,450.0 | 2.94× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 629.7 | 214.1 | 2.94× faster |
| integer operator.add | 3 elements, int64 | 284.0 | 96.5 | 2.94× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,049.5 | 356.5 | 2.94× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,599.8 | 3,600.0 | 2.94× faster |
| integer operator.bitwise and | 3 elements, int64 | 286.3 | 97.2 | 2.95× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 158,689.0 | 53,877.8 | 2.95× faster |
| flip | 1,024 elements | 357.3 | 121.3 | 2.95× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 625.0 | 212.1 | 2.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,599.8 | 1,900.1 | 2.95× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 1,905.5 | 645.5 | 2.95× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,242.6 | 759.4 | 2.95× faster |
| operator.xor | 3 elements | 287.2 | 97.2 | 2.95× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 1,909.5 | 646.5 | 2.95× faster |
| operator.right shift | 3 elements | 286.9 | 97.1 | 2.95× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 627.7 | 212.5 | 2.95× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 697.3 | 235.9 | 2.96× faster |
| integer operator.bitwise or | 3 elements, int64 | 287.4 | 97.2 | 2.96× faster |
| Arguments: diag offset | 512 × 3, float64 | 710.0 | 240.0 | 2.96× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.4 | 236.7 | 2.96× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,247.3 | 759.4 | 2.96× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, int64 | 3,050.0 | 1,030.0 | 2.96× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,718.2 | 580.3 | 2.96× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 51,034.0 | 17,227.0 | 2.96× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,985.0 | 670.0 | 2.96× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,591.4 | 874.6 | 2.96× faster |
| Output reuse: argmax | 8 × 3, float64 | 632.7 | 213.5 | 2.96× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 5,462.0 | 1,842.5 | 2.96× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 4,390.0 | 1,480.5 | 2.97× faster |
| remainder | 1,024 elements | 7,492.2 | 2,522.4 | 2.97× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 690.6 | 232.4 | 2.97× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,250.0 | 1,430.0 | 2.97× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,137.0 | 382.5 | 2.97× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,000.1 | 3,699.9 | 2.97× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 4,097 × 3 × 9 | 92,800.0 | 31,200.0 | 2.97× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 653.5 | 219.5 | 2.98× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 2,504.3 | 841.0 | 2.98× faster |
| Contour: multiply float tuple | 31 × 3, float64 | 857.0 | 287.5 | 2.98× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,355.0 | 790.0 | 2.98× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 512 × 3 × 9 | 12,014.3 | 4,028.6 | 2.98× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,001.6 | 335.5 | 2.98× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,602.0 | 871.1 | 2.99× faster |
| Contour: multiply float tuple | 32 × 3, float64 | 856.0 | 286.5 | 2.99× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,931.0 | 646.0 | 2.99× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,949.0 | 652.0 | 2.99× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,069.7 | 1,361.2 | 2.99× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,992.2 | 1,669.3 | 2.99× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 13,646.5 | 4,560.9 | 2.99× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 512 × 3 × 9 | 12,014.3 | 4,014.3 | 2.99× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, int64 | 3,036.0 | 1,014.0 | 2.99× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 512 × 3 × 9 | 12,028.6 | 4,014.3 | 3.00× faster |
| mod | 1,024 elements | 7,553.0 | 2,520.4 | 3.00× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,955.0 | 652.0 | 3.00× faster |
| where | 3 elements | 523.5 | 174.6 | 3.00× faster |
| Output reuse: argmin | 8 × 3, float64 | 636.5 | 212.3 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,699.9 | 900.1 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,699.9 | 900.1 | 3.00× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,920.0 | 640.0 | 3.00× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 512 × 3 × 9 | 12,042.9 | 4,014.3 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| in-place add | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place subtract | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place multiply | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place true divide | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place floor divide | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place mod | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place bitwise xor | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place left shift | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place right shift | 3 elements | 600.0 | 200.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 899.9 | 299.9 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 899.9 | 299.9 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 632.0 | 210.2 | 3.01× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 13,644.5 | 4,535.5 | 3.01× faster |
| Arguments: eye dtype | 8 × 3, int64 | 800.0 | 265.7 | 3.01× faster |
| diag | 3 elements | 763.5 | 253.5 | 3.01× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 35,287.0 | 11,714.5 | 3.01× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 668.4 | 221.9 | 3.01× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 404.5 | 134.2 | 3.01× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 7,661.0 | 2,542.5 | 3.01× faster |
| Arguments: diag offset | 8 × 3, float64 | 701.0 | 232.5 | 3.02× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 13,534.4 | 4,488.7 | 3.02× faster |
| around | 1,024 elements | 909.3 | 301.5 | 3.02× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,936.2 | 1,634.2 | 3.02× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 276,908.2 | 91,657.8 | 3.02× faster |
| squared distance | 1,024 elements | 1,398.9 | 463.0 | 3.02× faster |
| eye | 32 × 32 | 1,056.5 | 349.5 | 3.02× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 616.4 | 203.9 | 3.02× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,051.3 | 1,669.3 | 3.03× faster |
| int64 | scalar 1,024 | 222.5 | 73.5 | 3.03× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,953.0 | 645.0 | 3.03× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 35,489.0 | 11,717.5 | 3.03× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,528,460.0 | 1,164,840.0 | 3.03× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 400.0 | 132.0 | 3.03× faster |
| unique: return counts | 512 elements | 7,395.0 | 2,440.0 | 3.03× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 692.6 | 228.5 | 3.03× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 670.3 | 221.1 | 3.03× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 2,237.5 | 737.5 | 3.03× faster |
| floor divide | 1,024 elements | 7,538.3 | 2,483.8 | 3.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,356.5 | 446.7 | 3.04× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 685.9 | 225.8 | 3.04× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 844.1 | 277.7 | 3.04× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 627.0 | 206.2 | 3.04× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 900,000.0 | 296,060.0 | 3.04× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,922.3 | 961.3 | 3.04× faster |
| dot | 1,024 elements | 835.0 | 274.6 | 3.04× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 4,916.7 | 1,616.7 | 3.04× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 848.4 | 278.9 | 3.04× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 4,097 × 9 | 31,133.3 | 10,233.3 | 3.04× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 93,033.4 | 30,566.7 | 3.04× faster |
| int64 | scalar 3 | 223.7 | 73.5 | 3.04× faster |
| intp | scalar 3 | 222.3 | 73.0 | 3.04× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 9 | 31,066.7 | 10,200.0 | 3.05× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,908.2 | 626.5 | 3.05× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 618.7 | 203.1 | 3.05× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 794,780.0 | 260,860.0 | 3.05× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,536,020.0 | 1,159,900.0 | 3.05× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 4,097 × 9 | 31,100.0 | 10,200.0 | 3.05× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,714.8 | 4,495.3 | 3.05× faster |
| intp | scalar 1,024 | 223.5 | 73.3 | 3.05× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, int64 | 3,056.0 | 1,000.0 | 3.06× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,477.7 | 4,736.0 | 3.06× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 813.5 | 266.0 | 3.06× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,043.8 | 341.0 | 3.06× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 91,033.3 | 29,733.3 | 3.06× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 627.3 | 204.7 | 3.06× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 4,097 × 3 × 9 | 91,133.3 | 29,733.3 | 3.07× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 2,337.5 | 762.5 | 3.07× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 9 | 31,166.6 | 10,166.6 | 3.07× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,820,100.0 | 593,600.0 | 3.07× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,174.0 | 1,687.0 | 3.07× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 4,097 × 3 × 9 | 91,133.3 | 29,700.0 | 3.07× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 24,675.0 | 8,037.5 | 3.07× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 272,033.3 | 88,566.7 | 3.07× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,150.1 | 699.9 | 3.07× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 621.9 | 202.3 | 3.07× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 91,100.0 | 29,633.4 | 3.07× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,967.8 | 1,615.7 | 3.07× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,825.4 | 4,496.5 | 3.07× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,475.0 | 1,130.0 | 3.08× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,831.6 | 4,493.7 | 3.08× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 24,750.0 | 8,037.5 | 3.08× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 271,233.3 | 87,966.7 | 3.08× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 41,589.5 | 13,475.0 | 3.09× faster |
| Arguments: take clip | 8 × 3, float64 | 708.5 | 229.5 | 3.09× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 4,097 × 9 | 31,500.0 | 10,200.0 | 3.09× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 772.2 | 250.0 | 3.09× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 92,933.3 | 30,066.7 | 3.09× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 623.0 | 201.6 | 3.09× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,140.0 | 5,220.0 | 3.09× faster |
| Output reuse: clip | 512 × 3, float64 | 2,274.3 | 735.3 | 3.09× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 41,548.5 | 13,430.0 | 3.09× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 673,900.0 | 217,733.4 | 3.10× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 24,937.5 | 8,050.0 | 3.10× faster |
| Contour: multiply integer tuple | 47 × 2, float64 | 1,041.0 | 336.0 | 3.10× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,460,480.0 | 1,116,780.0 | 3.10× faster |
| Contour: multiply integer tuple | 32 × 3, float64 | 1,035.0 | 334.0 | 3.10× faster |
| Contour: multiply integer tuple | 31 × 3, float64 | 1,036.0 | 334.0 | 3.10× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 31,433.4 | 10,133.3 | 3.10× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 84,066.6 | 27,100.0 | 3.10× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,007.3 | 1,614.0 | 3.10× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 774.2 | 249.5 | 3.10× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 31,566.7 | 10,166.6 | 3.10× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,963.0 | 632.0 | 3.11× faster |
| round | 1,024 elements | 840.7 | 270.7 | 3.11× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,758.3 | 887.5 | 3.11× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 859.8 | 276.6 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 4,097 × 9 | 31,533.3 | 10,133.3 | 3.11× faster |
| searchsorted | 3 elements | 619.5 | 199.0 | 3.11× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 25,112.5 | 8,062.5 | 3.11× faster |
| Contour: multiply integer tuple | 36 × 2, float64 | 1,019.0 | 327.0 | 3.12× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,650.0 | 850.0 | 3.12× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 30,253.0 | 9,696.5 | 3.12× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,128.0 | 361.5 | 3.12× faster |
| logical and: int64 / float scalar | 576 elements | 1,124.0 | 360.0 | 3.12× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,061.5 | 1,621.0 | 3.12× faster |
| Arguments: full like array fill | 8 × 3, float64 | 612.2 | 196.0 | 3.12× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 30,319.0 | 9,702.0 | 3.13× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 317,012.5 | 101,436.0 | 3.13× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 4,097 × 3 × 9 | 92,233.4 | 29,500.0 | 3.13× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,116,760.0 | 357,160.0 | 3.13× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 3,023.8 | 966.7 | 3.13× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 57,092.5 | 18,237.3 | 3.13× faster |
| Contour: multiply integer tuple | 40 × 2, float64 | 1,028.5 | 328.5 | 3.13× faster |
| Contour: multiply integer tuple | 48 × 2, float64 | 1,052.0 | 336.0 | 3.13× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 234,160.0 | 74,780.0 | 3.13× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 92,533.3 | 29,533.3 | 3.13× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 4,097 × 9 | 31,666.7 | 10,100.0 | 3.14× faster |
| eye | 2 × 2 | 763.5 | 243.5 | 3.14× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,966.0 | 627.0 | 3.14× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,980.0 | 631.0 | 3.14× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 512 × 17 | 5,136.4 | 1,636.4 | 3.14× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,067.2 | 1,613.7 | 3.14× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 2,385.7 | 759.8 | 3.14× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 272,180.0 | 86,640.0 | 3.14× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 2,458.5 | 781.3 | 3.15× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 32,100.0 | 10,200.0 | 3.15× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 7,947.6 | 2,523.8 | 3.15× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,123,980.0 | 356,760.0 | 3.15× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 4,097 × 3 × 9 | 92,000.0 | 29,200.0 | 3.15× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 234,340.0 | 74,360.0 | 3.15× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,548,940.0 | 1,126,020.0 | 3.15× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 273,060.0 | 86,620.0 | 3.15× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 4,097 × 3 × 9 | 92,300.0 | 29,266.7 | 3.15× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 5,650.0 | 1,791.5 | 3.15× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 320,518.3 | 101,600.3 | 3.15× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 675.8 | 214.1 | 3.16× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 669.9 | 212.1 | 3.16× faster |
| repeat | 1,024 elements | 1,799.5 | 569.5 | 3.16× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,616,220.0 | 827,400.0 | 3.16× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 3,063.2 | 968.4 | 3.16× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 7,923.8 | 2,504.8 | 3.16× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 680.5 | 214.8 | 3.17× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 4,937.5 | 1,558.3 | 3.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,330.1 | 4,521.5 | 3.17× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 12,728.6 | 4,014.3 | 3.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,329.3 | 4,518.7 | 3.17× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 12,514.3 | 3,942.9 | 3.17× faster |
| Contour: multiply row | 32 × 3, float64 | 644.5 | 203.0 | 3.17× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 2,671.5 | 841.4 | 3.18× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 57,866.6 | 18,200.0 | 3.18× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 7,995.2 | 2,514.3 | 3.18× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,978.0 | 622.0 | 3.18× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 18,899.0 | 5,942.0 | 3.18× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 512 × 3 × 9 | 12,542.9 | 3,942.9 | 3.18× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 673.0 | 211.3 | 3.18× faster |
| copy | 3 elements | 339.2 | 106.5 | 3.19× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 92,700.0 | 29,099.9 | 3.19× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 58,833.4 | 18,466.7 | 3.19× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,117.7 | 1,605.5 | 3.19× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 12,614.3 | 3,957.2 | 3.19× faster |
| integer operator.less | 3 elements, int64 | 283.7 | 89.0 | 3.19× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 18,951.0 | 5,944.5 | 3.19× faster |
| Arguments: reshape copy | 8 × 3, float64 | 694.7 | 217.8 | 3.19× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 675.8 | 211.7 | 3.19× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 138,133.4 | 43,266.7 | 3.19× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 512 × 3 × 9 | 12,542.9 | 3,928.6 | 3.19× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 8,028.6 | 2,514.3 | 3.19× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 8,200.0 | 2,566.7 | 3.19× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 4,097 × 9 | 31,633.3 | 9,900.0 | 3.20× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 3,024.6 | 946.2 | 3.20× faster |
| Contour: multiply row | 48 × 2, float64 | 672.0 | 210.0 | 3.20× faster |
| Output reuse: any | 512 × 3, float64 | 4,303.0 | 1,344.5 | 3.20× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 8,108.3 | 2,533.3 | 3.20× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,259.0 | 4,453.9 | 3.20× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 3,004.6 | 938.5 | 3.20× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 3,024.6 | 944.6 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 678.1 | 211.7 | 3.20× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 8,209.5 | 2,561.9 | 3.20× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 701,566.7 | 218,933.3 | 3.20× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 12,728.6 | 3,971.4 | 3.21× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,340.0 | 730.0 | 3.21× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 57,933.3 | 18,066.7 | 3.21× faster |
| Contour: multiply row | 31 × 3, float64 | 649.5 | 202.5 | 3.21× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 3,010.8 | 938.5 | 3.21× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 19,612.5 | 6,112.5 | 3.21× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 8,071.4 | 2,514.3 | 3.21× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,152.4 | 1,604.8 | 3.21× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 2,993.0 | 931.6 | 3.21× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 336,600.0 | 104,700.0 | 3.21× faster |
| Contour: multiply row | 47 × 2, float64 | 678.5 | 211.0 | 3.22× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 733.6 | 228.1 | 3.22× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,161.9 | 1,604.8 | 3.22× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 12,514.3 | 3,885.7 | 3.22× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 19,687.5 | 6,112.5 | 3.22× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 19,700.0 | 6,112.5 | 3.22× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 720.3 | 223.4 | 3.22× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 720.3 | 223.4 | 3.22× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 57,933.3 | 17,966.7 | 3.22× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,221.3 | 688.8 | 3.23× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 19,512.5 | 6,050.0 | 3.23× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,000.0 | 310.0 | 3.23× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 19,887.5 | 6,162.5 | 3.23× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,166.7 | 1,600.0 | 3.23× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,476,220.0 | 1,076,440.0 | 3.23× faster |
| Contour: multiply row | 40 × 2, float64 | 657.5 | 203.5 | 3.23× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 6,794.5 | 2,102.5 | 3.23× faster |
| integer operator.equal | 3 elements, int64 | 284.8 | 88.1 | 3.23× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,171.4 | 1,600.0 | 3.23× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 19,637.5 | 6,075.0 | 3.23× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 736.3 | 227.7 | 3.23× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 8,114.3 | 2,509.5 | 3.23× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,204.8 | 1,609.5 | 3.23× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 734.0 | 227.0 | 3.23× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,195.2 | 1,604.8 | 3.24× faster |
| integer operator.less equal | 3 elements, int64 | 285.0 | 88.0 | 3.24× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,664.5 | 1,440.5 | 3.24× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 31,533.3 | 9,733.3 | 3.24× faster |
| Arguments: take wrap | 8 × 3, float64 | 721.5 | 222.5 | 3.24× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 512 × 3 × 9 | 12,785.7 | 3,942.9 | 3.24× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 206,633.5 | 63,704.2 | 3.24× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 56,766.7 | 17,500.0 | 3.24× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,665.0 | 1,437.5 | 3.25× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 15,850.0 | 4,883.3 | 3.25× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,209.5 | 1,604.8 | 3.25× faster |
| inner | 1,024 elements | 991.8 | 305.5 | 3.25× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 19,850.0 | 6,112.5 | 3.25× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 207,387.5 | 63,859.2 | 3.25× faster |
| integer operator.greater | 3 elements, int64 | 286.2 | 88.1 | 3.25× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,284.2 | 1,318.7 | 3.25× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 15,866.7 | 4,883.4 | 3.25× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 15,866.7 | 4,883.4 | 3.25× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,340.0 | 720.0 | 3.25× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,986.0 | 611.0 | 3.25× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 329,545.3 | 101,367.0 | 3.25× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 2,119.0 | 651.8 | 3.25× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 19,712.5 | 6,062.5 | 3.25× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 15,933.3 | 4,900.0 | 3.25× faster |
| integer operator.greater equal | 3 elements, int64 | 286.9 | 88.2 | 3.25× faster |
| Contour: multiply row | 36 × 2, float64 | 647.5 | 199.0 | 3.25× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 16,000.0 | 4,916.6 | 3.25× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 512 × 17 | 8,818.2 | 2,709.1 | 3.26× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 15,950.0 | 4,900.0 | 3.26× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 56,966.7 | 17,500.0 | 3.26× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 15,900.0 | 4,883.3 | 3.26× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 56,766.7 | 17,433.3 | 3.26× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 3,200.0 | 981.5 | 3.26× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 664.8 | 203.9 | 3.26× faster |
| integer operator.not equal | 3 elements, int64 | 287.1 | 88.0 | 3.26× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 512 × 17 | 8,809.1 | 2,700.0 | 3.26× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 3,084.6 | 944.6 | 3.27× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 3,215.4 | 984.6 | 3.27× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 15,950.0 | 4,883.4 | 3.27× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 56,833.3 | 17,400.1 | 3.27× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 3,090.8 | 946.2 | 3.27× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,242.9 | 1,604.8 | 3.27× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 3,207.7 | 981.5 | 3.27× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 31,600.0 | 9,666.7 | 3.27× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 3,216.9 | 983.1 | 3.27× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 8,872.7 | 2,709.1 | 3.28× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,758.0 | 1,147.0 | 3.28× faster |
| argsort | 16 × 64, bool, strided axis 0 | 16,131.2 | 4,921.0 | 3.28× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,998.2 | 914.0 | 3.28× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 3,089.2 | 941.5 | 3.28× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 512 × 17 | 8,890.9 | 2,709.1 | 3.28× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 611.5 | 186.2 | 3.28× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 669.5 | 203.9 | 3.28× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 21,972.0 | 6,689.5 | 3.28× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 8,900.0 | 2,709.1 | 3.29× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 8,900.0 | 2,709.1 | 3.29× faster |
| Arguments: astype dtype | 512 × 3, float64 | 920.0 | 280.0 | 3.29× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 8,881.8 | 2,700.0 | 3.29× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,353.7 | 1,323.0 | 3.29× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 512 × 17 | 8,918.2 | 2,709.1 | 3.29× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,339.5 | 4,654.3 | 3.30× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 672.7 | 203.9 | 3.30× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 3,116.9 | 944.6 | 3.30× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 3,112.3 | 943.1 | 3.30× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 665.2 | 201.6 | 3.30× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 3,112.3 | 941.5 | 3.31× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 3,138.5 | 949.2 | 3.31× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 3,670.0 | 1,110.0 | 3.31× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,900.0 | 3,899.9 | 3.31× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,340.2 | 1,614.1 | 3.31× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 3,300,420.0 | 997,300.0 | 3.31× faster |
| squared length | 1,024 elements | 868.2 | 262.3 | 3.31× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,324,020.0 | 1,004,060.0 | 3.31× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 16,383.0 | 4,947.0 | 3.31× faster |
| 2D vector cross product | pre-existing rows | 325.5 | 98.3 | 3.31× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 22,165.0 | 6,691.5 | 3.31× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,060.0 | 320.0 | 3.31× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,164.1 | 653.1 | 3.31× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,018.0 | 609.0 | 3.31× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 548.0 | 165.3 | 3.31× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,334.8 | 1,608.6 | 3.32× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 326,733.3 | 98,433.3 | 3.32× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 16,403.0 | 4,941.0 | 3.32× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 3,146.2 | 947.7 | 3.32× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,530.0 | 460.5 | 3.32× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 6,986.5 | 2,101.0 | 3.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 670.3 | 201.6 | 3.33× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 512 × 17 | 5,145.5 | 1,545.4 | 3.33× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,166.4 | 650.0 | 3.33× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,859.7 | 857.9 | 3.33× faster |
| normalize | 1,024 elements | 1,957.1 | 586.9 | 3.33× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,835.1 | 849.1 | 3.34× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 8,100.0 | 2,425.0 | 3.34× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,165.6 | 647.7 | 3.34× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,380.0 | 4,000.0 | 3.34× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 2,168.0 | 648.0 | 3.35× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 13,263.6 | 3,963.6 | 3.35× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 465.6 | 139.1 | 3.35× faster |
| column stack | 1,024 elements | 2,299.5 | 686.8 | 3.35× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 2,166.0 | 646.9 | 3.35× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,703.9 | 4,092.2 | 3.35× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,317.0 | 990.5 | 3.35× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 74,366.7 | 22,200.0 | 3.35× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,827.1 | 843.7 | 3.35× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 210,208.8 | 62,684.8 | 3.35× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 2,957.5 | 881.3 | 3.36× faster |
| logical and: int64 / int scalar first | 576 elements | 1,204.0 | 358.8 | 3.36× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 544.8 | 162.3 | 3.36× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,174.2 | 647.3 | 3.36× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 512 × 8 | 4,633.3 | 1,379.2 | 3.36× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 467.2 | 139.1 | 3.36× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 467.2 | 139.1 | 3.36× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 467.2 | 139.1 | 3.36× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 552.6 | 164.5 | 3.36× faster |
| logical and: int64 / int scalar | 576 elements | 1,205.5 | 358.8 | 3.36× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 74,833.3 | 22,266.7 | 3.36× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 13,627.3 | 4,054.7 | 3.36× faster |
| 2D vector addition | indexed row, tuple as right operand | 537.3 | 159.9 | 3.36× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,637.5 | 1,379.2 | 3.36× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 4,666.7 | 1,387.5 | 3.36× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,320.0 | 987.0 | 3.36× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,271.8 | 1,269.8 | 3.36× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,186.0 | 947.0 | 3.36× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 4,654.2 | 1,383.3 | 3.36× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 74,366.7 | 22,100.0 | 3.37× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,782,060.0 | 826,680.0 | 3.37× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 4,641.7 | 1,379.2 | 3.37× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 74,500.0 | 22,133.3 | 3.37× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,871.9 | 852.6 | 3.37× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 74,666.7 | 22,166.6 | 3.37× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,662.5 | 1,383.3 | 3.37× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 2,021.8 | 599.5 | 3.37× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 13,622.3 | 4,035.2 | 3.38× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 343,055.5 | 101,609.5 | 3.38× faster |
| clip | 1,024 elements | 1,978.4 | 586.0 | 3.38× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 552.9 | 163.7 | 3.38× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,417.5 | 1,307.2 | 3.38× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 2,264.5 | 670.0 | 3.38× faster |
| Output reuse: take | 8 × 3, float64 | 1,033.5 | 305.8 | 3.38× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 4,666.7 | 1,379.2 | 3.38× faster |
| cumprod | 1,024 elements | 4,303.0 | 1,271.5 | 3.38× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,791.5 | 1,120.3 | 3.38× faster |
| Contour: flatnonzero sparse | 16,384 elements | 3,725.0 | 1,100.0 | 3.39× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 75,066.7 | 22,166.6 | 3.39× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 680.1 | 200.8 | 3.39× faster |
| Array protocol: iter | 1,024 int64 elements | 18,285.0 | 5,396.8 | 3.39× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 329,427.5 | 97,227.8 | 3.39× faster |
| matmul | 1,024 elements | 934.1 | 275.6 | 3.39× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 326,508.3 | 96,272.0 | 3.39× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 102,300.0 | 30,160.0 | 3.39× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 204,694.8 | 60,341.5 | 3.39× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 325,521.2 | 95,956.2 | 3.39× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 748.3 | 220.5 | 3.39× faster |
| operator.matmul | 1,024 elements | 954.5 | 281.0 | 3.40× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,753.0 | 1,104.7 | 3.40× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 550.8 | 162.1 | 3.40× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,218.5 | 358.5 | 3.40× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,179.3 | 935.0 | 3.40× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,905.3 | 854.4 | 3.40× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,293.8 | 1,262.5 | 3.40× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 568.6 | 167.1 | 3.40× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,301.0 | 1,263.5 | 3.40× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,620.0 | 1,650.0 | 3.41× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 23,762.5 | 6,975.0 | 3.41× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 571.0 | 167.6 | 3.41× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 4,700.0 | 1,379.2 | 3.41× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,221.0 | 358.0 | 3.41× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 3,765,420.0 | 1,103,880.0 | 3.41× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 330,091.0 | 96,724.5 | 3.41× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 3,790.0 | 1,110.0 | 3.41× faster |
| ptp | 1,024 elements | 1,728.3 | 505.8 | 3.42× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 206,488.5 | 60,411.5 | 3.42× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 326,109.5 | 95,401.7 | 3.42× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,107.5 | 908.7 | 3.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,182.4 | 929.7 | 3.42× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 326,097.3 | 95,220.5 | 3.42× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 2,155.5 | 629.2 | 3.43× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 700.1 | 3.43× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 700.0 | 3.43× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 699.9 | 3.43× faster |
| 2D reflected subtraction | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 699.9 | 3.43× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 699.9 | 3.43× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,678.1 | 3,988.3 | 3.43× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,839.2 | 536.1 | 3.43× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,102.8 | 904.2 | 3.43× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 19,837.5 | 5,781.0 | 3.43× faster |
| Output reuse: all | 512 × 3, float64 | 4,617.5 | 1,345.5 | 3.43× faster |
| Array protocol: reversed | 1,024 int64 elements | 18,792.0 | 5,474.6 | 3.43× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 19,864.0 | 5,774.0 | 3.44× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 580.1 | 168.6 | 3.44× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,341.7 | 1,261.0 | 3.44× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,849.5 | 537.1 | 3.44× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 553.2 | 160.5 | 3.45× faster |
| rollaxis | 1 × 3 | 521.3 | 151.3 | 3.45× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 1,335,860.0 | 387,580.0 | 3.45× faster |
| rollaxis | 16 × 64 | 522.2 | 151.5 | 3.45× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,476.8 | 3,618.5 | 3.45× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 8,191.7 | 2,375.0 | 3.45× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 407.5 | 118.0 | 3.45× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 7,256.0 | 2,100.0 | 3.46× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 24,062.5 | 6,962.5 | 3.46× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,793.7 | 808.3 | 3.46× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,398.5 | 693.8 | 3.46× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,787.5 | 806.2 | 3.46× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,911.0 | 552.5 | 3.46× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 470.3 | 135.9 | 3.46× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 7,842.9 | 2,266.7 | 3.46× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 28,532.0 | 8,240.0 | 3.46× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,538.5 | 4,773.5 | 3.46× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 569.8 | 164.5 | 3.46× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 24,037.5 | 6,937.5 | 3.46× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 24,012.5 | 6,925.0 | 3.47× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,195.5 | 921.3 | 3.47× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 19,512.5 | 5,625.0 | 3.47× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 471.9 | 135.9 | 3.47× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,500.0 | 3,600.0 | 3.47× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 4,994.0 | 1,438.0 | 3.47× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 7,942.9 | 2,285.7 | 3.48× faster |
| 2D vector addition | indexed row, tuple as left operand | 573.2 | 164.9 | 3.48× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 35,460.0 | 10,200.0 | 3.48× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,825.8 | 524.7 | 3.48× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 4,958.3 | 1,425.0 | 3.48× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 575.3 | 165.3 | 3.48× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 7,976.2 | 2,290.5 | 3.48× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 4,920.8 | 1,412.5 | 3.48× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 19,512.5 | 5,600.0 | 3.48× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 333,047.5 | 95,536.7 | 3.49× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,804.2 | 804.2 | 3.49× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 571.9 | 164.0 | 3.49× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,000.1 | 4,299.9 | 3.49× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 19,587.5 | 5,612.5 | 3.49× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,808.3 | 804.2 | 3.49× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 5,240.0 | 1,500.0 | 3.49× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,232.0 | 352.6 | 3.49× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 8,138.1 | 2,328.6 | 3.49× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 487,440.0 | 139,460.0 | 3.50× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 19,662.5 | 5,625.0 | 3.50× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 19,925.0 | 5,700.0 | 3.50× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,182.8 | 910.5 | 3.50× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,496.5 | 3,574.0 | 3.50× faster |
| flatnonzero | 3 elements | 753.5 | 215.5 | 3.50× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 19,800.0 | 5,662.5 | 3.50× faster |
| Output reuse: minimum | 8 × 3, float64 | 374.2 | 107.0 | 3.50× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 7,881.0 | 2,252.4 | 3.50× faster |
| Output reuse: fmin | 8 × 3, float64 | 378.0 | 108.0 | 3.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.1 | 600.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,250.0 | 1,499.9 | 3.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,099.9 | 599.8 | 3.50× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 13,898.4 | 3,968.4 | 3.50× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 23,687.5 | 6,762.5 | 3.50× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 135,766.7 | 38,733.3 | 3.51× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,475.7 | 706.3 | 3.51× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,345.0 | 954.0 | 3.51× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,835.4 | 808.3 | 3.51× faster |
| Output reuse: divide | 8 × 3, float64 | 365.0 | 104.0 | 3.51× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,750.0 | 783.3 | 3.51× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 337,673.5 | 96,168.3 | 3.51× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,354.2 | 953.5 | 3.52× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 7,957.1 | 2,261.9 | 3.52× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 19,612.5 | 5,575.0 | 3.52× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 265,326.0 | 75,410.7 | 3.52× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 271,400.0 | 77,133.3 | 3.52× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,845.8 | 808.3 | 3.52× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 19,675.0 | 5,587.5 | 3.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,177.0 | 902.0 | 3.52× faster |
| 3D vector addition | indexed row, tuple as left operand | 589.2 | 167.3 | 3.52× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,850.0 | 808.3 | 3.53× faster |
| diff | 1,024 elements | 1,581.0 | 447.7 | 3.53× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,389.3 | 2,092.2 | 3.53× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 136,466.6 | 38,633.3 | 3.53× faster |
| ix | 1,024 elements | 1,479.8 | 418.8 | 3.53× faster |
| Contour: flatnonzero sparse | 10,000 elements | 2,615.0 | 740.0 | 3.53× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 8,161.9 | 2,309.5 | 3.53× faster |
| Array method: min | 3 elements | 399.8 | 113.1 | 3.53× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,850.0 | 806.2 | 3.53× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,221.7 | 911.2 | 3.54× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 621.5 | 175.8 | 3.54× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,480.0 | 418.5 | 3.54× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,629.7 | 460.2 | 3.54× faster |
| 3D vector addition | indexed row, tuple as right operand | 579.8 | 163.7 | 3.54× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,984.0 | 842.3 | 3.54× faster |
| interp.unordered | 3 elements | 667.3 | 188.2 | 3.54× faster |
| Output reuse: fmax | 8 × 3, float64 | 374.0 | 105.5 | 3.55× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 320,100.0 | 90,233.3 | 3.55× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 266,257.0 | 74,989.3 | 3.55× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,427.0 | 1,246.3 | 3.55× faster |
| Output reuse: subtract | 8 × 3, float64 | 373.0 | 105.0 | 3.55× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,245.7 | 632.0 | 3.55× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 13,955.5 | 3,926.6 | 3.55× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 56,866.6 | 16,000.0 | 3.55× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,216.7 | 905.0 | 3.55× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 56,666.6 | 15,933.3 | 3.56× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,446.5 | 1,250.0 | 3.56× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 56,700.0 | 15,933.3 | 3.56× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 8,085.7 | 2,271.4 | 3.56× faster |
| Output reuse: copysign | 8 × 3, float64 | 370.3 | 104.0 | 3.56× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 24,662.5 | 6,925.0 | 3.56× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 56,766.7 | 15,933.4 | 3.56× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 12,081.8 | 3,390.9 | 3.56× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,737.5 | 487.5 | 3.56× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,566.7 | 15,866.6 | 3.57× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,331.2 | 373.3 | 3.57× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,866.7 | 15,933.3 | 3.57× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 11,972.7 | 3,354.5 | 3.57× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,866.3 | 1,083.2 | 3.57× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,766.7 | 15,900.0 | 3.57× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,999.9 | 4,200.0 | 3.57× faster |
| Output reuse: floor divide | 8 × 3, float64 | 590.3 | 165.3 | 3.57× faster |
| Output reuse: maximum | 8 × 3, float64 | 376.0 | 105.2 | 3.57× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,700.0 | 15,866.6 | 3.57× faster |
| Output reuse: multiply | 8 × 3, float64 | 373.5 | 104.5 | 3.57× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 135,500.0 | 37,900.0 | 3.58× faster |
| Array method: max | 3 elements | 405.0 | 113.2 | 3.58× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 24,362.5 | 6,812.5 | 3.58× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 12,163.6 | 3,400.0 | 3.58× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,829.9 | 511.3 | 3.58× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 12,072.7 | 3,372.7 | 3.58× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 11,945.5 | 3,336.4 | 3.58× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,400.0 | 4,299.9 | 3.58× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 24,237.5 | 6,762.5 | 3.58× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,645.3 | 1,017.0 | 3.58× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,139.0 | 875.0 | 3.59× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,140.3 | 875.3 | 3.59× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 6,271.5 | 1,746.0 | 3.59× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,651.8 | 1,016.5 | 3.59× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,834.0 | 510.3 | 3.59× faster |
| Output reuse: remainder | 8 × 3, float64 | 593.5 | 165.0 | 3.60× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 632.4 | 175.8 | 3.60× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 12,072.7 | 3,354.6 | 3.60× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 3,439,660.0 | 955,700.0 | 3.60× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,399.9 | 1,500.1 | 3.60× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,599.9 | 3,500.1 | 3.60× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 112,396.3 | 31,203.0 | 3.60× faster |
| interp | 3 elements | 670.2 | 186.0 | 3.60× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 40,366.6 | 11,200.0 | 3.60× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 192,660.0 | 53,440.0 | 3.61× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 112,701.0 | 31,220.0 | 3.61× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 40,433.3 | 11,200.0 | 3.61× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 4,766.7 | 1,319.0 | 3.61× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 40,366.6 | 11,166.6 | 3.61× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 635.5 | 175.8 | 3.62× faster |
| linalg.norm | 1,024 elements | 1,242.8 | 343.5 | 3.62× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 24,475.0 | 6,762.5 | 3.62× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 24,437.5 | 6,750.0 | 3.62× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,452.3 | 677.3 | 3.62× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 40,433.3 | 11,166.7 | 3.62× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 40,433.4 | 11,166.6 | 3.62× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 6,321.5 | 1,745.5 | 3.62× faster |
| broadcast arrays | 3 elements | 858.0 | 236.8 | 3.62× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,832.0 | 505.2 | 3.63× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,314.5 | 3,944.9 | 3.63× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 40,400.0 | 11,133.3 | 3.63× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,113.0 | 4,991.5 | 3.63× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,526.7 | 1,247.0 | 3.63× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 4,685.7 | 1,290.5 | 3.63× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 40,433.4 | 11,133.3 | 3.63× faster |
| Output reuse: add | 8 × 3, float64 | 382.3 | 105.3 | 3.63× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 40,566.6 | 11,166.7 | 3.63× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,090.0 | 300.0 | 3.63× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,222.2 | 886.8 | 3.63× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 4,814.3 | 1,323.8 | 3.64× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,323.0 | 3,938.3 | 3.64× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 4,919.0 | 1,352.4 | 3.64× faster |
| ix | 3 elements | 1,470.0 | 403.6 | 3.64× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,300.0 | 4,199.9 | 3.64× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,650.0 | 1,550.1 | 3.64× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 4,952.4 | 1,357.1 | 3.65× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,382,340.0 | 926,660.0 | 3.65× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,982.8 | 2,734.5 | 3.65× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,960.0 | 2,728.0 | 3.65× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,209.5 | 879.0 | 3.65× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 716.4 | 196.1 | 3.65× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 716.4 | 196.1 | 3.65× faster |
| Contour: bound column add | 40 × 2, float64 | 365.5 | 100.0 | 3.65× faster |
| broadcast arrays | 1,024 elements | 867.2 | 237.3 | 3.66× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,800.1 | 3,500.1 | 3.66× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 14,886.0 | 4,069.5 | 3.66× faster |
| Array method: sum | 3 elements | 406.0 | 110.9 | 3.66× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 489,300.0 | 133,640.0 | 3.66× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 649.6 | 177.3 | 3.66× faster |
| array equal | 3 elements | 963.5 | 263.0 | 3.66× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,140.4 | 584.2 | 3.66× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,128.1 | 580.7 | 3.66× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 188,423.5 | 51,403.0 | 3.67× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 4,766.7 | 1,300.0 | 3.67× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 36,733.3 | 10,000.0 | 3.67× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 512 × 9 | 4,723.8 | 1,285.7 | 3.67× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,583.2 | 3,956.2 | 3.69× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 18,450.0 | 5,005.0 | 3.69× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,840.6 | 770.3 | 3.69× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,460.3 | 666.8 | 3.69× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 191,820.0 | 51,960.0 | 3.69× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 702.3 | 190.2 | 3.69× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 649.9 | 3.69× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 189,148.0 | 51,221.0 | 3.69× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,510.0 | 950.0 | 3.69× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,355.4 | 636.9 | 3.70× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 627.3 | 169.5 | 3.70× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,217.5 | 328.9 | 3.70× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 2,469.2 | 666.5 | 3.70× faster |
| Array protocol: iter | 3 int64 elements | 400.0 | 107.9 | 3.71× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,299.9 | 1,699.9 | 3.71× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 6,549.0 | 1,767.0 | 3.71× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 82,166.7 | 22,166.6 | 3.71× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 273,233.4 | 73,700.0 | 3.71× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 3,019.0 | 814.3 | 3.71× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 8,041.7 | 2,166.7 | 3.71× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 577.0 | 155.3 | 3.72× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 633.2 | 170.3 | 3.72× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 191,257.5 | 51,403.0 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,448.5 | 926.2 | 3.72× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,354.2 | 900.8 | 3.72× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 191,880.0 | 51,520.0 | 3.72× faster |
| identity | 32 × 32 | 1,377.5 | 369.8 | 3.73× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 35,166.7 | 9,433.4 | 3.73× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 35,166.7 | 9,433.4 | 3.73× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 35,166.7 | 9,433.3 | 3.73× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 35,166.7 | 9,433.3 | 3.73× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 191,665.5 | 51,378.2 | 3.73× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 6,569.5 | 1,761.0 | 3.73× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 7,991.7 | 2,141.7 | 3.73× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 627.0 | 168.0 | 3.73× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 264,494.3 | 70,860.3 | 3.73× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,189,820.0 | 318,540.0 | 3.74× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 35,133.4 | 9,400.0 | 3.74× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 8,008.3 | 2,141.7 | 3.74× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,442.5 | 920.5 | 3.74× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 631.3 | 168.8 | 3.74× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,846.9 | 760.9 | 3.74× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 632.0 | 168.7 | 3.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,857.0 | 762.5 | 3.75× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 36,733.3 | 9,800.0 | 3.75× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 319,533.3 | 85,200.0 | 3.75× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 263,900.5 | 70,352.2 | 3.75× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 35,400.0 | 9,433.4 | 3.75× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,885.4 | 768.7 | 3.75× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,846.5 | 758.2 | 3.75× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 120,002.7 | 31,964.0 | 3.75× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 264,517.0 | 70,453.5 | 3.75× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 264,418.2 | 70,419.5 | 3.75× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 35,433.3 | 9,433.3 | 3.76× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 2,128.0 | 566.5 | 3.76× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 119,624.5 | 31,843.0 | 3.76× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 639.8 | 170.3 | 3.76× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 8,982.0 | 2,388.0 | 3.76× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,103.0 | 824.8 | 3.76× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,085.2 | 820.0 | 3.76× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,862.9 | 760.2 | 3.77× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 198,727.0 | 52,766.0 | 3.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,851.2 | 757.0 | 3.77× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,002,764.5 | 266,239.7 | 3.77× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 35,533.3 | 9,433.3 | 3.77× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 3,663.5 | 972.5 | 3.77× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 1,954.5 | 518.2 | 3.77× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 5,463.2 | 1,447.7 | 3.77× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,206.8 | 849.5 | 3.77× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 7,221.5 | 1,912.5 | 3.78× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 199,268.8 | 52,736.0 | 3.78× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 3,677.0 | 973.0 | 3.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,506.5 | 926.8 | 3.78× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 199,563.3 | 52,739.5 | 3.78× faster |
| distance | 1,024 elements | 1,877.3 | 496.1 | 3.78× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,186.5 | 841.5 | 3.79× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 4,852.4 | 1,280.9 | 3.79× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 1,953.0 | 515.5 | 3.79× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 7,142.0 | 1,885.0 | 3.79× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 689.8 | 182.0 | 3.79× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,891.7 | 762.5 | 3.79× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 6,705.5 | 1,767.5 | 3.79× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,341,100.0 | 880,640.0 | 3.79× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,030.9 | 535.2 | 3.79× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,092.3 | 814.3 | 3.80× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,333.3 | 52,737.2 | 3.80× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,124.5 | 296.0 | 3.80× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,899.9 | 499.9 | 3.80× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,092.0 | 813.5 | 3.80× faster |
| argsort | 3 elements, non-monotonic | 795.0 | 209.0 | 3.80× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 3,735.0 | 981.5 | 3.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,493.8 | 918.0 | 3.81× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 269,335.2 | 70,710.5 | 3.81× faster |
| Output reuse: sum | 512 × 3, float64 | 4,126.5 | 1,082.7 | 3.81× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,090.0 | 808.8 | 3.82× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,820.6 | 476.3 | 3.82× faster |
| Arguments: full array fill | 512 × 3, float64 | 1,950.0 | 510.0 | 3.82× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,030.1 | 530.9 | 3.82× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,846.0 | 1,005.3 | 3.83× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 696.5 | 182.0 | 3.83× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 880.0 | 230.0 | 3.83× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,175.3 | 829.7 | 3.83× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,180.0 | 830.0 | 3.83× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,092.5 | 807.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.1 | 600.0 | 3.83× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,840.2 | 1,001.5 | 3.83× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 10,220.0 | 2,665.0 | 3.83× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,188.8 | 831.5 | 3.83× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,169.5 | 826.0 | 3.84× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 10,235.0 | 2,660.0 | 3.85× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,560,200.0 | 404,280.0 | 3.86× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 3,785.5 | 978.0 | 3.87× faster |
| diff | 3 elements | 1,276.0 | 329.5 | 3.87× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,099.9 | 800.0 | 3.87× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.1 | 800.0 | 3.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,568.4 | 920.7 | 3.88× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 2,012.5 | 518.8 | 3.88× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 2,030.0 | 523.2 | 3.88× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,847.9 | 733.3 | 3.88× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 3,813.0 | 978.5 | 3.90× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 3,799.5 | 975.0 | 3.90× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,737.5 | 445.8 | 3.90× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,941.0 | 1,523.8 | 3.90× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 2,200.0 | 563.6 | 3.90× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 459.0 | 117.5 | 3.90× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,824.7 | 467.0 | 3.91× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,299.9 | 1,100.1 | 3.91× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.2 | 1,200.0 | 3.92× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,120.0 | 796.5 | 3.92× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,470.8 | 375.4 | 3.92× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 16,197.0 | 4,132.5 | 3.92× faster |
| 2D vector addition | existing row, tuple as left operand | 463.5 | 118.1 | 3.92× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,750.0 | 445.8 | 3.93× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 195,020.0 | 49,660.0 | 3.93× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,376.9 | 604.6 | 3.93× faster |
| 2D reflected true division | 48 × 64 int64, reversed, scalar 17 | 2,950.0 | 749.9 | 3.93× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 119,303.5 | 30,303.7 | 3.94× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,116.3 | 537.2 | 3.94× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 857.0 | 217.5 | 3.94× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,699.9 | 1,700.0 | 3.94× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,046.1 | 518.8 | 3.94× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,396.9 | 607.7 | 3.94× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,838.1 | 466.0 | 3.94× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 19,733.3 | 5,000.0 | 3.95× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,464.6 | 370.8 | 3.95× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 1,202,120.0 | 304,240.0 | 3.95× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 6,992.0 | 1,769.0 | 3.95× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,217.5 | 814.0 | 3.95× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 19,700.0 | 4,983.3 | 3.95× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,215.0 | 813.3 | 3.95× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,835.1 | 463.9 | 3.96× faster |
| stack: rank 2, bool, column, axis=0 | 576 × 3 | 1,638.6 | 414.0 | 3.96× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,777,700.0 | 449,180.0 | 3.96× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,120.2 | 787.2 | 3.96× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,106.6 | 531.3 | 3.97× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 119,063.2 | 30,005.0 | 3.97× faster |
| coplanar: integer points | 10,000 elements | 66,431.0 | 16,732.0 | 3.97× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 119,762.0 | 30,107.7 | 3.98× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,117.5 | 783.2 | 3.98× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 79,633.4 | 20,000.0 | 3.98× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,117.8 | 783.0 | 3.98× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,390.0 | 600.0 | 3.98× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,844.3 | 462.9 | 3.98× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 2,107.8 | 528.8 | 3.99× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 119,343.7 | 29,924.7 | 3.99× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,825.8 | 457.7 | 3.99× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 119,586.2 | 29,976.7 | 3.99× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 80,066.7 | 20,066.7 | 3.99× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,953.0 | 489.0 | 3.99× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 119,682.0 | 29,963.3 | 3.99× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 2,235.2 | 559.5 | 4.00× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,416.2 | 44,906.5 | 4.00× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 479.6 | 120.0 | 4.00× faster |
| identity | 2 × 2 | 1,068.5 | 267.3 | 4.00× faster |
| 2D vector subtraction | existing row, tuple as left operand | 469.7 | 117.4 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,400.0 | 1,100.1 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 800.0 | 200.0 | 4.00× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise and | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise or | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise xor | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 19,733.4 | 4,933.3 | 4.00× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,202.7 | 800.0 | 4.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,112.9 | 527.3 | 4.01× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 2,017.5 | 503.5 | 4.01× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 17,766.7 | 4,433.3 | 4.01× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,359.0 | 44,664.2 | 4.02× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,217.0 | 801.0 | 4.02× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 1,936.0 | 482.0 | 4.02× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,119.0 | 776.5 | 4.02× faster |
| Output reuse: amin | 512 × 3, float64 | 9,301.2 | 2,315.5 | 4.02× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 1,993.0 | 496.1 | 4.02× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,194.7 | 794.2 | 4.02× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,124.0 | 776.3 | 4.02× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 80,666.7 | 20,033.4 | 4.03× faster |
| Output reuse: amax | 512 × 3, float64 | 9,315.5 | 2,312.0 | 4.03× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,340.0 | 580.0 | 4.03× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,619.5 | 896.9 | 4.04× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,950.0 | 483.0 | 4.04× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,206.8 | 794.2 | 4.04× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,965.0 | 486.0 | 4.04× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 472.5 | 116.8 | 4.04× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,246.0 | 46,298.7 | 4.04× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,462.0 | 46,352.0 | 4.04× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 23,525.0 | 5,812.5 | 4.05× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 19,833.4 | 4,900.0 | 4.05× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 714.8 | 176.6 | 4.05× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 68,066.6 | 16,800.1 | 4.05× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,148.2 | 283.3 | 4.05× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,096.9 | 517.2 | 4.05× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 19,866.7 | 4,900.0 | 4.05× faster |
| Arguments: interp period | 512 elements | 11,110.0 | 2,740.0 | 4.05× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 179,472.7 | 44,246.3 | 4.06× faster |
| 3D vector addition | existing row, tuple as left operand | 492.1 | 121.2 | 4.06× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 179,525.2 | 44,210.2 | 4.06× faster |
| 3D vector subtraction | existing row, tuple as left operand | 491.8 | 121.1 | 4.06× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 490.1 | 120.7 | 4.06× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,550.0 | 46,163.0 | 4.06× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 68,166.7 | 16,766.7 | 4.07× faster |
| Array protocol: contains | 1,024 int64 elements | 1,222.3 | 300.6 | 4.07× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,969.0 | 484.0 | 4.07× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 19,666.7 | 4,833.3 | 4.07× faster |
| Contour: flatnonzero sparse | 4,096 elements | 1,568.7 | 385.4 | 4.07× faster |
| nonzero | 1,024 elements | 2,979.5 | 732.0 | 4.07× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 6,740.0 | 1,655.5 | 4.07× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 512 × 32 | 19,883.3 | 4,883.3 | 4.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 1,996.9 | 490.2 | 4.07× faster |
| unique: return index | 512 elements | 13,330.0 | 3,270.0 | 4.08× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,750.0 | 429.2 | 4.08× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 60,088.2 | 14,726.7 | 4.08× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,489.5 | 45,947.2 | 4.08× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 9,333.3 | 2,283.3 | 4.09× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 607,500.0 | 148,520.0 | 4.09× faster |
| Array protocol: repr | 1,024 int64 elements | 15,877.0 | 3,878.3 | 4.09× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,103.0 | 757.5 | 4.10× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,641.0 | 888.8 | 4.10× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 3,056,940.0 | 746,080.0 | 4.10× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 17,766.7 | 4,333.4 | 4.10× faster |
| around | 3 elements | 700.0 | 170.5 | 4.11× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,963.0 | 478.0 | 4.11× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 889.1 | 216.4 | 4.11× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 2,699.9 | 4.11× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,970.0 | 479.0 | 4.11× faster |
| Array method: any | 3 elements | 777.0 | 188.7 | 4.12× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 2,984.6 | 724.6 | 4.12× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 36,800.0 | 8,933.3 | 4.12× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 936.7 | 227.3 | 4.12× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,750.0 | 910.0 | 4.12× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 7,232.5 | 1,755.0 | 4.12× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 2,993.8 | 726.2 | 4.12× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 2,987.7 | 724.6 | 4.12× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 82,233.3 | 19,933.3 | 4.13× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 82,233.4 | 19,933.3 | 4.13× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 912.5 | 221.1 | 4.13× faster |
| Output reuse: round | 8 × 3, float64 | 611.0 | 148.0 | 4.13× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,729.2 | 418.8 | 4.13× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,900.0 | 460.0 | 4.13× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,657.3 | 885.0 | 4.13× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,083.2 | 503.9 | 4.13× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 2,990.8 | 723.1 | 4.14× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 1,982.0 | 479.0 | 4.14× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 465.1 | 112.4 | 4.14× faster |
| Arguments: full like array fill | 512 × 3, float64 | 2,070.0 | 500.0 | 4.14× faster |
| ptp | 3 elements | 1,502.0 | 362.8 | 4.14× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,217.5 | 293.8 | 4.14× faster |
| 2D vector subtraction | existing row, tuple as right operand | 465.8 | 112.2 | 4.15× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 477.2 | 114.9 | 4.15× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,507.3 | 362.8 | 4.16× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 901.2 | 216.8 | 4.16× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 466.5 | 112.2 | 4.16× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,012.5 | 483.7 | 4.16× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 163,966.7 | 39,400.0 | 4.16× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 83,166.6 | 19,966.6 | 4.17× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,766.3 | 424.0 | 4.17× faster |
| 3D vector subtraction | existing row, tuple as right operand | 481.6 | 115.6 | 4.17× faster |
| array equiv | 3 elements | 1,117.0 | 268.0 | 4.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 938.7 | 225.0 | 4.17× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 83,533.3 | 20,000.0 | 4.18× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,550.0 | 849.9 | 4.18× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,096.5 | 501.6 | 4.18× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,625.5 | 867.0 | 4.18× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,610.5 | 863.0 | 4.18× faster |
| Output reuse: equal | 8 × 3, float64 | 379.8 | 90.7 | 4.18× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,735.4 | 414.6 | 4.19× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 9,350.0 | 2,233.4 | 4.19× faster |
| 2D vector addition | existing row, tuple as right operand | 468.4 | 111.8 | 4.19× faster |
| repeat | 3 elements | 619.0 | 147.7 | 4.19× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,369.0 | 326.8 | 4.19× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,796.5 | 428.8 | 4.19× faster |
| vstack | 1,024 elements | 1,985.2 | 473.7 | 4.19× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,769.2 | 422.0 | 4.19× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 2,021.1 | 482.0 | 4.19× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 2,881.0 | 686.5 | 4.20× faster |
| Output reuse: less | 8 × 3, float64 | 382.2 | 91.0 | 4.20× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 191,880.0 | 45,660.0 | 4.20× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,633.3 | 864.5 | 4.20× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 2,289.2 | 544.5 | 4.20× faster |
| hstack | 1,024 elements | 1,491.9 | 354.8 | 4.20× faster |
| Output reuse: mean | 512 × 3, float64 | 5,296.5 | 1,258.7 | 4.21× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 2,140.7 | 508.5 | 4.21× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 17,783.0 | 4,224.0 | 4.21× faster |
| Output reuse: not equal | 8 × 3, float64 | 381.2 | 90.5 | 4.21× faster |
| 3D vector addition | existing row, tuple as right operand | 487.4 | 115.7 | 4.21× faster |
| argmax | 3 elements | 690.3 | 163.7 | 4.22× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,758.3 | 416.7 | 4.22× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,257.8 | 771.1 | 4.22× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 937.5 | 221.9 | 4.23× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,691.0 | 873.5 | 4.23× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 491.5 | 116.2 | 4.23× faster |
| cumsum | 1,024 elements | 4,274.5 | 1,010.5 | 4.23× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 2,024.2 | 478.5 | 4.23× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 512 × 32 | 19,900.0 | 4,700.0 | 4.23× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 3,566.0 | 842.0 | 4.24× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,552.3 | 365.5 | 4.25× faster |
| Output reuse: less equal | 8 × 3, float64 | 384.5 | 90.5 | 4.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,699.9 | 400.0 | 4.25× faster |
| argmax | 1,024 elements | 1,224.0 | 288.0 | 4.25× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.1 | 400.0 | 4.25× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.1 | 400.0 | 4.25× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,236.1 | 290.7 | 4.25× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,793.2 | 421.5 | 4.25× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,500.0 | 2,699.9 | 4.26× faster |
| Output reuse: greater equal | 8 × 3, float64 | 385.5 | 90.5 | 4.26× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 512 × 32 | 19,816.7 | 4,650.0 | 4.26× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,605.0 | 1,315.0 | 4.26× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,171.0 | 41,793.5 | 4.26× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 76,600.0 | 17,966.7 | 4.26× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,966.0 | 461.0 | 4.26× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 76,666.6 | 17,966.7 | 4.27× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,100.0 | 2,600.0 | 4.27× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 177,917.8 | 41,670.7 | 4.27× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,350.0 | 550.0 | 4.27× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,972.0 | 461.0 | 4.28× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 2,006.5 | 469.0 | 4.28× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,549.8 | 41,734.3 | 4.28× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,294.3 | 41,672.0 | 4.28× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,062.0 | 949.2 | 4.28× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 512 × 32 | 19,900.0 | 4,650.0 | 4.28× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 76,633.3 | 17,900.0 | 4.28× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 192,400.0 | 44,940.0 | 4.28× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 76,700.0 | 17,899.9 | 4.28× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,992.0 | 464.0 | 4.29× faster |
| argmin | 3 elements | 700.5 | 163.0 | 4.30× faster |
| Output reuse: greater | 8 × 3, float64 | 389.0 | 90.5 | 4.30× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 1,974.0 | 459.0 | 4.30× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 2,491.2 | 579.0 | 4.30× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 1,940.0 | 450.5 | 4.31× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 512 × 128 | 77,000.0 | 17,866.6 | 4.31× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 512 × 128 | 76,933.3 | 17,833.4 | 4.31× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 77,033.3 | 17,833.3 | 4.32× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 77,033.3 | 17,800.0 | 4.33× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,983.0 | 458.0 | 4.33× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 7,644.5 | 1,764.0 | 4.33× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 1,998.0 | 461.0 | 4.33× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 17,200.1 | 3,966.7 | 4.34× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,013.0 | 464.0 | 4.34× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 111,360.8 | 25,666.3 | 4.34× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,986.0 | 457.0 | 4.35× faster |
| Arguments: full dtype | 8 × 3, int64 | 678.0 | 156.0 | 4.35× faster |
| full like | 3 elements | 692.2 | 159.0 | 4.35× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,847.2 | 883.3 | 4.36× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 111,710.5 | 25,629.5 | 4.36× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,011.0 | 461.0 | 4.36× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,992.0 | 456.0 | 4.37× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,499.9 | 800.0 | 4.37× faster |
| flatnonzero | 1,024 elements | 3,333.5 | 761.8 | 4.38× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 44,933.4 | 10,266.7 | 4.38× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 19,169.5 | 4,377.0 | 4.38× faster |
| Output reuse: left shift | 8 × 3, int64 | 455.5 | 104.0 | 4.38× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 2,073.2 | 473.2 | 4.38× faster |
| Array method: all | 1,024 elements | 1,184.1 | 270.2 | 4.38× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 1,989.0 | 453.0 | 4.39× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 454.5 | 103.5 | 4.39× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 2,003.0 | 456.0 | 4.39× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 452.5 | 103.0 | 4.39× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,845.5 | 875.0 | 4.39× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 204,672.0 | 46,561.0 | 4.40× faster |
| Arguments: full like dtype | 8 × 3, int64 | 829.8 | 188.5 | 4.40× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,012.0 | 457.0 | 4.40× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 40,066.7 | 9,100.0 | 4.40× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,950.0 | 670.0 | 4.40× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 9,033.3 | 2,050.0 | 4.41× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,160.0 | 490.0 | 4.41× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,299.9 | 1,200.0 | 4.42× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,299.9 | 1,200.0 | 4.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,500.0 | 2,600.0 | 4.42× faster |
| Contour: flatnonzero sparse | 2,048 elements | 1,185.6 | 268.0 | 4.42× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 2,215.2 | 500.8 | 4.42× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,037.0 | 5,881.7 | 4.43× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 2,010.0 | 454.0 | 4.43× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 839.0 | 189.5 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.1 | 699.9 | 4.43× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 40,033.4 | 9,033.4 | 4.43× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,550.1 | 800.0 | 4.44× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,420.0 | 545.0 | 4.44× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 40,133.3 | 9,033.4 | 4.44× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 3,067,500.0 | 690,380.0 | 4.44× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,000.0 | 225.0 | 4.44× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,090.0 | 245.0 | 4.45× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,938.0 | 435.5 | 4.45× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 40,200.0 | 9,033.4 | 4.45× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 205,597.5 | 46,163.8 | 4.45× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 7,237.5 | 1,625.0 | 4.45× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,023.0 | 454.0 | 4.46× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 1,938.0 | 434.8 | 4.46× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 17,833.3 | 4,000.0 | 4.46× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,481.5 | 332.3 | 4.46× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 458.5 | 102.7 | 4.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,699.9 | 1,500.1 | 4.47× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,190.0 | 5,630.0 | 4.47× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,290.0 | 5,650.0 | 4.48× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 2,028.0 | 453.0 | 4.48× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 17,166.7 | 3,833.4 | 4.48× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,240.0 | 500.0 | 4.48× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,048.0 | 457.0 | 4.48× faster |
| Output reuse: right shift | 8 × 3, int64 | 455.0 | 101.5 | 4.48× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 200,728.8 | 44,766.5 | 4.48× faster |
| column stack | 3 elements | 1,274.0 | 283.2 | 4.50× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,250.5 | 278.0 | 4.50× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 383,260.0 | 85,200.0 | 4.50× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 899.9 | 200.0 | 4.50× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 899.9 | 200.0 | 4.50× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 899.9 | 200.0 | 4.50× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 899.9 | 200.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,350.0 | 299.9 | 4.50× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,806.5 | 845.0 | 4.50× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,298.5 | 5,835.3 | 4.51× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 3,004.8 | 666.7 | 4.51× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,694.2 | 44,526.2 | 4.51× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,760.0 | 390.0 | 4.51× faster |
| meshgrid | two 32-element vectors | 7,288.2 | 1,614.5 | 4.51× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 377,933.3 | 83,666.7 | 4.52× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 375,866.7 | 83,166.6 | 4.52× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 604,140.0 | 133,640.0 | 4.52× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 480.0 | 4.52× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,705.0 | 377.0 | 4.52× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 17,800.1 | 3,933.4 | 4.53× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,839.7 | 848.0 | 4.53× faster |
| take | 3 elements | 651.0 | 143.8 | 4.53× faster |
| Output reuse: std | 512 × 3, float64 | 14,034.0 | 3,098.8 | 4.53× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,727.1 | 381.3 | 4.53× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 7,250.0 | 1,600.0 | 4.53× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,831.2 | 844.5 | 4.54× faster |
| inner | 3 elements | 555.7 | 122.5 | 4.54× faster |
| 2D reflected true division | 48 × 64 int64, contiguous, scalar 17 | 2,950.1 | 649.9 | 4.54× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,841.8 | 845.7 | 4.54× faster |
| Arguments: full like shape | 8 × 3, float64 | 863.5 | 190.0 | 4.54× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 19,866.7 | 4,366.7 | 4.55× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 19,866.7 | 4,366.7 | 4.55× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 201,803.5 | 44,334.5 | 4.55× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,999.5 | 439.0 | 4.55× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 200,650.8 | 44,053.5 | 4.55× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 1,996.0 | 438.0 | 4.56× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 9,350.0 | 2,050.0 | 4.56× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,650.0 | 800.0 | 4.56× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 23,500.0 | 5,150.0 | 4.56× faster |
| Arguments: ones like shape | 8 × 3, float64 | 865.0 | 189.5 | 4.56× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,985.5 | 653.1 | 4.57× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 699.9 | 4.57× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,215,200.0 | 265,640.0 | 4.57× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 23,575.0 | 5,150.0 | 4.58× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 33,433.3 | 7,300.0 | 4.58× faster |
| Output reuse: var | 512 × 3, float64 | 13,430.3 | 2,932.0 | 4.58× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 23,712.5 | 5,175.0 | 4.58× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,875.0 | 5,645.0 | 4.58× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,855.0 | 5,630.0 | 4.59× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 576 × 3 | 4,738.6 | 1,031.6 | 4.59× faster |
| round | 3 elements | 637.2 | 138.7 | 4.59× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 9,350.0 | 2,033.3 | 4.60× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 23,537.5 | 5,112.5 | 4.60× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 23,725.0 | 5,150.0 | 4.61× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 3,596,100.0 | 780,340.0 | 4.61× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 23,450.0 | 5,087.5 | 4.61× faster |
| Arguments: index range | 8 × 3, float64 | 1,250.5 | 271.0 | 4.61× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,175.0 | 3,070.0 | 4.62× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 36,633.3 | 7,933.3 | 4.62× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,000.0 | 3,030.0 | 4.62× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 1,188,800.0 | 257,000.0 | 4.63× faster |
| Arguments: std correction | 512 × 3, float64 | 14,120.0 | 3,050.0 | 4.63× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,637.3 | 40,502.3 | 4.63× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 111,417.7 | 24,021.2 | 4.64× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 110,365.2 | 23,784.7 | 4.64× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 68,066.7 | 14,666.7 | 4.64× faster |
| moveaxis | 1 × 3 | 1,695.5 | 365.2 | 4.64× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 603,220.0 | 129,860.0 | 4.65× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,070.0 | 230.0 | 4.65× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,477.0 | 532.3 | 4.65× faster |
| full | 3 elements | 549.0 | 117.8 | 4.66× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 2,477.2 | 531.3 | 4.66× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 44,933.3 | 9,633.3 | 4.66× faster |
| Arguments: var correction | 512 × 3, float64 | 13,480.0 | 2,890.0 | 4.66× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 300.1 | 4.66× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 299.9 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 299.9 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 299.9 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 299.9 | 4.67× faster |
| moveaxis | 16 × 64 | 1,702.2 | 364.5 | 4.67× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 9,033.4 | 1,933.3 | 4.67× faster |
| Arguments: ones dtype | 8 × 3, int64 | 661.5 | 141.5 | 4.67× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 4,337.5 | 927.5 | 4.68× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,380.0 | 295.0 | 4.68× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 68,166.7 | 14,566.7 | 4.68× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,625.0 | 2,910.0 | 4.68× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 563.5 | 120.3 | 4.69× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 33,433.4 | 7,133.3 | 4.69× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,250.0 | 480.0 | 4.69× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,774.7 | 378.5 | 4.69× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 111,456.8 | 23,762.0 | 4.69× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,759.2 | 40,021.3 | 4.69× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 188,020.8 | 40,052.5 | 4.69× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,647.4 | 350.9 | 4.70× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 111,819.8 | 23,807.2 | 4.70× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,105,820.0 | 448,340.0 | 4.70× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,450.0 | 2,860.0 | 4.70× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,135.5 | 666.5 | 4.70× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 4,361.0 | 926.5 | 4.71× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 111,792.5 | 23,701.5 | 4.72× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,005.0 | 425.0 | 4.72× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 10,271.0 | 2,173.5 | 4.73× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 187,955.5 | 39,753.5 | 4.73× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 971,693.2 | 205,327.0 | 4.73× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 111,043.5 | 23,463.3 | 4.73× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,695.0 | 5,640.0 | 4.73× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 199,115.3 | 42,059.2 | 4.73× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,781.5 | 376.2 | 4.73× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 4,393.0 | 927.5 | 4.74× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 199,845.0 | 42,186.8 | 4.74× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 111,687.2 | 23,570.2 | 4.74× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,318.2 | 700.3 | 4.74× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,280.0 | 270.0 | 4.74× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 3,195.4 | 673.8 | 4.74× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,780.2 | 375.3 | 4.74× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,010.7 | 42,135.3 | 4.75× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,792.5 | 377.5 | 4.75× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 199,824.2 | 42,081.0 | 4.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.1 | 400.0 | 4.75× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 199,603.5 | 41,997.0 | 4.75× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 4,687.7 | 986.0 | 4.75× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,840.0 | 5,645.0 | 4.75× faster |
| integer operator.matmul | 3 elements, int64 | 491.2 | 103.1 | 4.76× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 4,696.5 | 986.0 | 4.76× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 176,700.0 | 37,066.6 | 4.77× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 199,730.5 | 41,888.8 | 4.77× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,677.2 | 42,070.2 | 4.77× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,525.7 | 42,030.3 | 4.77× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 3,207.7 | 672.3 | 4.77× faster |
| Arguments: index range | 512 × 3, float64 | 17,050.0 | 3,570.0 | 4.78× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,254.0 | 262.5 | 4.78× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,030.0 | 5,640.0 | 4.79× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,155,240.0 | 449,400.0 | 4.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 500.0 | 4.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 499.9 | 4.80× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 576 × 3 | 4,696.5 | 977.2 | 4.81× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 723,840.0 | 150,520.0 | 4.81× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,359.5 | 37,055.0 | 4.81× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 174,133.3 | 36,166.7 | 4.81× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 5,016.7 | 1,041.7 | 4.82× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 3,009.2 | 624.6 | 4.82× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 4,778.9 | 991.2 | 4.82× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 4,452.5 | 923.0 | 4.82× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 4,796.5 | 993.0 | 4.83× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,565.5 | 324.0 | 4.83× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 175,466.6 | 36,300.0 | 4.83× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,310.3 | 37,086.0 | 4.83× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 4,487.0 | 928.0 | 4.84× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 576 × 3 | 4,700.0 | 971.9 | 4.84× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 173,900.0 | 35,933.3 | 4.84× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 3,076.9 | 635.4 | 4.84× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,355.0 | 5,645.0 | 4.85× faster |
| mean: empty rows | 576 elements | 4,119.0 | 848.8 | 4.85× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 4,812.3 | 991.2 | 4.85× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,699.9 | 350.1 | 4.86× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,757.4 | 567.2 | 4.86× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 187,630.5 | 38,594.0 | 4.86× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,905.8 | 38,643.8 | 4.86× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 179,210.2 | 36,835.0 | 4.87× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,758.3 | 566.7 | 4.87× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 3,080.0 | 632.3 | 4.87× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,515.5 | 38,468.5 | 4.87× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,534.8 | 38,429.8 | 4.88× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 4,994.7 | 1,022.8 | 4.88× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 4,817.5 | 986.0 | 4.89× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 4,836.8 | 989.5 | 4.89× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,295.5 | 468.8 | 4.90× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 5,025.0 | 1,025.0 | 4.90× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 4,812.3 | 980.7 | 4.91× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,585.0 | 322.8 | 4.91× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 10,705.2 | 2,179.7 | 4.91× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 3,110.8 | 632.3 | 4.92× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,576.0 | 38,086.0 | 4.93× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 16,508.0 | 3,351.3 | 4.93× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 188,019.5 | 38,165.8 | 4.93× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 4,677.2 | 949.1 | 4.93× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 4,989.5 | 1,010.5 | 4.94× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 188,234.7 | 38,117.5 | 4.94× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 187,566.0 | 37,979.0 | 4.94× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 3,115.4 | 630.8 | 4.94× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,285.2 | 5,118.6 | 4.94× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 4,584.5 | 928.0 | 4.94× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 103,480.5 | 20,943.8 | 4.94× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 180,768.8 | 36,568.7 | 4.94× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 44,666.7 | 9,033.4 | 4.94× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 512 × 64 | 44,866.7 | 9,066.7 | 4.95× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 474.7 | 95.7 | 4.96× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 1,758.0 | 354.0 | 4.97× faster |
| Arguments: fromiter count | 512 Python integers | 7,350.0 | 1,480.0 | 4.97× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 477.0 | 96.0 | 4.97× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 103,443.7 | 20,813.5 | 4.97× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 7,225.0 | 1,450.0 | 4.98× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 4,743.9 | 950.9 | 4.99× faster |
| vstack | 3 elements | 1,355.7 | 271.5 | 4.99× faster |
| integer divide | 3 elements, int64 | 563.9 | 112.9 | 4.99× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 3,150.8 | 630.8 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.1 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.1 | 300.1 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.1 | 300.1 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,499.9 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,499.9 | 300.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 400.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 400.0 | 5.00× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,770.8 | 554.2 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.1 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.1 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.1 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,499.9 | 299.9 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,499.9 | 299.9 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,499.9 | 299.9 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,499.9 | 299.9 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,499.9 | 299.9 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,499.9 | 299.9 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,499.9 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,499.9 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,499.9 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,499.9 | 299.9 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,499.9 | 299.9 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,499.9 | 299.9 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 299.9 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.1 | 299.9 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.1 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.1 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.1 | 299.9 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 310,965.8 | 62,078.2 | 5.01× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,332.5 | 35,582.3 | 5.01× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,213.5 | 35,495.8 | 5.02× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 3,014.3 | 600.0 | 5.02× faster |
| Output reuse: stack | 512 × 3, float64 | 4,455.8 | 886.7 | 5.02× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 268,709.3 | 53,469.2 | 5.03× faster |
| integer true divide | 3 elements, int64 | 568.5 | 112.6 | 5.05× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,920.0 | 380.0 | 5.05× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,440.5 | 35,256.5 | 5.06× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 7,225.0 | 1,425.0 | 5.07× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 179,084.0 | 35,304.3 | 5.07× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,241.0 | 35,136.8 | 5.07× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,577,260.0 | 310,840.0 | 5.07× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,437.5 | 35,156.3 | 5.08× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 5,127.3 | 1,009.1 | 5.08× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,200.0 | 2,399.9 | 5.08× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,352.2 | 35,063.2 | 5.09× faster |
| argmin | 1,024 elements | 1,219.0 | 239.5 | 5.09× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 179,059.8 | 35,174.5 | 5.09× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 7,604.8 | 1,490.5 | 5.10× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 5,025.0 | 983.3 | 5.11× faster |
| zeros like: dtype=float | 512 elements | 920.0 | 180.0 | 5.11× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 7,604.8 | 1,485.7 | 5.12× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 7,600.0 | 1,481.0 | 5.13× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,714.5 | 528.5 | 5.14× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 5,008.3 | 975.0 | 5.14× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 7,609.5 | 1,480.9 | 5.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,719.5 | 527.7 | 5.15× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,690.0 | 910.0 | 5.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,766.4 | 536.3 | 5.16× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,600.0 | 310.0 | 5.16× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.1 | 300.1 | 5.16× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,099.9 | 600.0 | 5.17× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,099.9 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.1 | 300.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,550.0 | 299.9 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,550.0 | 299.9 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,550.1 | 299.9 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,550.1 | 299.9 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,550.1 | 299.9 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,550.1 | 299.9 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,550.1 | 299.9 | 5.17× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 10,886.2 | 2,100.8 | 5.18× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,920.0 | 370.0 | 5.19× faster |
| array | 1,024 elements | 21,002.0 | 4,047.0 | 5.19× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,200.0 | 2,350.0 | 5.19× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,744.1 | 526.6 | 5.21× faster |
| stack | 1,024 elements | 1,954.7 | 375.1 | 5.21× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,730,160.0 | 907,460.0 | 5.21× faster |
| outer | 1,024 elements | 6,937.3 | 1,328.2 | 5.22× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 4,167.0 | 797.0 | 5.23× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 5,136.4 | 981.8 | 5.23× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 625,860.0 | 119,560.0 | 5.23× faster |
| sum | 1,024 elements | 1,135.3 | 216.4 | 5.25× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 1,049.9 | 200.0 | 5.25× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,351,040.0 | 828,700.0 | 5.25× faster |
| indices | 32 × 32 | 2,543.5 | 484.2 | 5.25× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 19,825.0 | 3,762.5 | 5.27× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,677.2 | 317.5 | 5.28× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,553.0 | 294.0 | 5.28× faster |
| operator.matmul | 3 elements | 515.5 | 97.5 | 5.29× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,505.0 | 662.5 | 5.29× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 6,945.0 | 1,310.0 | 5.30× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,650.0 | 310.0 | 5.32× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,548.7 | 666.3 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,599.9 | 300.1 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.1 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.1 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.1 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.1 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.1 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.1 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.1 | 5.33× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,588.7 | 1,235.7 | 5.33× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 13,170.0 | 2,470.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,599.9 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,599.9 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 19,537.5 | 3,662.5 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,599.9 | 299.9 | 5.34× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,599.9 | 299.9 | 5.34× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,599.9 | 299.9 | 5.34× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 299.9 | 5.34× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 299.9 | 5.34× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 299.9 | 5.34× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 299.9 | 5.34× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 299.9 | 5.34× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 19,637.5 | 3,675.0 | 5.34× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 417,500.0 | 77,980.0 | 5.35× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,507.5 | 655.0 | 5.35× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 19,687.5 | 3,675.0 | 5.36× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 14,621.5 | 2,728.5 | 5.36× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,615.5 | 861.0 | 5.36× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 1,566.0 | 292.0 | 5.36× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,038,600.0 | 566,440.0 | 5.36× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 19,850.0 | 3,700.0 | 5.36× faster |
| Array method: mean | 1,024 elements | 1,655.3 | 308.2 | 5.37× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 186,000.0 | 34,620.0 | 5.37× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,360.5 | 811.0 | 5.38× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 185,020.0 | 34,400.0 | 5.38× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,355.5 | 808.5 | 5.39× faster |
| matmul | 3 elements | 497.1 | 92.1 | 5.39× faster |
| fromiter | 1,024 elements | 14,187.7 | 2,628.7 | 5.40× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,720.7 | 503.9 | 5.40× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,400.0 | 1,000.0 | 5.40× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,112.5 | 206.0 | 5.40× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,706.6 | 501.2 | 5.40× faster |
| zeros like: dtype=int | 512 elements | 920.0 | 170.0 | 5.41× faster |
| zeros like | 1,024 elements | 900.1 | 166.2 | 5.42× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 36,602.8 | 6,756.7 | 5.42× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,664.3 | 860.2 | 5.42× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 1,694.0 | 312.0 | 5.43× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,708.0 | 314.0 | 5.44× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 19,700.0 | 3,612.5 | 5.45× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 412,840.0 | 75,700.0 | 5.45× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,693.0 | 310.0 | 5.46× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,955,880.0 | 357,740.0 | 5.47× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,599.9 | 2,300.1 | 5.48× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,260.0 | 230.0 | 5.48× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 19,562.5 | 3,562.5 | 5.49× faster |
| in-place bitwise or | 3 elements | 549.9 | 100.1 | 5.49× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 1,709.0 | 311.0 | 5.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,650.0 | 300.1 | 5.50× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,499.9 | 1,000.0 | 5.50× faster |
| zeros like: dtype=bool | 8 elements | 770.0 | 140.0 | 5.50× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,650.0 | 2,300.0 | 5.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 400.0 | 5.50× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 4,458,340.0 | 809,980.0 | 5.50× faster |
| clip | 3 elements | 1,263.3 | 229.2 | 5.51× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 56,766.7 | 10,300.0 | 5.51× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 388,903.2 | 70,516.2 | 5.52× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 28,212.5 | 5,112.5 | 5.52× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 28,375.0 | 5,137.5 | 5.52× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 292,600.0 | 52,966.6 | 5.52× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 19,687.5 | 3,562.5 | 5.53× faster |
| Output reuse: clip | 8 × 3, float64 | 1,267.2 | 229.3 | 5.53× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,359.7 | 968.4 | 5.53× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 4,859.6 | 877.2 | 5.54× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,994,980.0 | 359,380.0 | 5.55× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,471.5 | 263.3 | 5.59× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 249.9 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 249.9 | 5.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 249.9 | 5.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 3,952.0 | 705.0 | 5.61× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,321.0 | 770.2 | 5.61× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 14,645.0 | 2,610.0 | 5.61× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,473.5 | 262.5 | 5.61× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 4,018,200.0 | 715,780.0 | 5.61× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 8,109.5 | 1,442.9 | 5.62× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,541.0 | 629.5 | 5.63× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 56,633.3 | 10,066.7 | 5.63× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 56,833.3 | 10,100.0 | 5.63× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 4,840.4 | 859.7 | 5.63× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 4,910.5 | 871.9 | 5.63× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 1,997.5 | 354.5 | 5.63× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 8,019.1 | 1,419.0 | 5.65× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 1,701.0 | 301.0 | 5.65× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,515,840.0 | 444,820.0 | 5.66× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 56,766.7 | 10,033.4 | 5.66× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,527.0 | 623.3 | 5.66× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,356.1 | 945.6 | 5.66× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,699.9 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.1 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,699.9 | 299.9 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,699.9 | 299.9 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 299.9 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.1 | 299.9 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.1 | 299.9 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.1 | 299.9 | 5.67× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,734.0 | 658.0 | 5.67× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 4,868.4 | 857.9 | 5.67× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64, strided output | 30,170.3 | 5,315.5 | 5.68× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,176,880.0 | 911,120.0 | 5.68× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64, strided output | 30,242.2 | 5,315.3 | 5.69× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,764.0 | 661.5 | 5.69× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,273.4 | 223.4 | 5.70× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 30,516.0 | 5,345.2 | 5.71× faster |
| Arguments: isclose atol | 512 × 3, float64 | 11,590.0 | 2,030.0 | 5.71× faster |
| broadcast shapes | 1,024 elements | 848.5 | 148.5 | 5.71× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 11,600.0 | 2,030.0 | 5.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,285.9 | 224.6 | 5.73× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,560.0 | 621.8 | 5.73× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 163,892.5 | 28,620.0 | 5.73× faster |
| integer operator.true divide | 3 elements, int64 | 582.1 | 101.6 | 5.73× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 8,114.3 | 1,409.5 | 5.76× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 56,833.3 | 9,866.7 | 5.76× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,824.0 | 663.0 | 5.77× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 56,666.6 | 9,800.0 | 5.78× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 57,200.0 | 9,866.7 | 5.80× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,719.0 | 296.0 | 5.81× faster |
| argwhere | 1,024 elements | 4,034.5 | 693.9 | 5.81× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 1,721.0 | 296.0 | 5.81× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 7,947.6 | 1,366.7 | 5.82× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,572.0 | 270.0 | 5.82× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,276,700.0 | 905,660.0 | 5.83× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 57,500.0 | 9,866.7 | 5.83× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 600.0 | 5.83× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.1 | 600.0 | 5.83× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,750.0 | 299.9 | 5.84× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,732.4 | 296.9 | 5.84× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,750.1 | 299.9 | 5.84× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,750.1 | 299.9 | 5.84× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 7,895.2 | 1,352.4 | 5.84× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 1,578.0 | 270.0 | 5.84× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 19,362.5 | 3,312.5 | 5.85× faster |
| unique: return index | 8 elements | 2,865.0 | 490.0 | 5.85× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 19,237.5 | 3,287.5 | 5.85× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 8,000.0 | 1,366.7 | 5.85× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 606,345.2 | 103,426.7 | 5.86× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 19,287.5 | 3,287.5 | 5.87× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,820.0 | 310.0 | 5.87× faster |
| broadcast shapes | 3 elements | 856.5 | 145.7 | 5.88× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 19,325.0 | 3,287.5 | 5.88× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 7,952.4 | 1,352.4 | 5.88× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,825.0 | 310.0 | 5.89× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,733.0 | 294.0 | 5.89× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,779.3 | 301.0 | 5.91× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,765.3 | 298.5 | 5.91× faster |
| deg2rad | 1,024 elements | 1,210.0 | 204.6 | 5.91× faster |
| radians | 1,024 elements | 1,210.3 | 204.6 | 5.92× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,728.5 | 292.2 | 5.92× faster |
| zeros like: dtype=int | 8 elements | 770.0 | 130.0 | 5.92× faster |
| Arguments: unique options | 512 elements | 20,915.0 | 3,530.0 | 5.92× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 4,336,620.0 | 730,900.0 | 5.93× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,425.0 | 3,610.0 | 5.93× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,100.1 | 1,700.1 | 5.94× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,100.0 | 1,699.9 | 5.94× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 37,682.0 | 6,340.0 | 5.94× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,350.0 | 899.9 | 5.95× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 72,602.0 | 12,209.5 | 5.95× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 899,820.0 | 151,240.0 | 5.95× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 8,004.8 | 1,342.9 | 5.96× faster |
| zeros like: dtype=float | 8 elements | 775.0 | 130.0 | 5.96× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,739.8 | 291.8 | 5.96× faster |
| degrees | 1,024 elements | 1,212.6 | 203.2 | 5.97× faster |
| rad2deg | 1,024 elements | 1,215.2 | 203.6 | 5.97× faster |
| amin | 1,024 elements | 1,017.0 | 170.2 | 5.98× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,567,733.3 | 261,900.0 | 5.99× faster |
| in-place bitwise and | 3 elements | 600.0 | 100.1 | 5.99× faster |
| Arguments: allclose atol | 512 × 3, float64 | 13,005.0 | 2,170.0 | 5.99× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,800.0 | 300.1 | 6.00× faster |
| zeros like: dtype=bool | 512 elements | 840.0 | 140.0 | 6.00× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,860.0 | 310.0 | 6.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,399.9 | 899.9 | 6.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,499.9 | 249.9 | 6.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.1 | 249.9 | 6.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.1 | 249.9 | 6.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.1 | 249.9 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 299.9 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 299.9 | 6.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 299.9 | 6.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 299.9 | 6.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,285.2 | 214.1 | 6.00× faster |
| amax | 1,024 elements | 1,018.4 | 169.6 | 6.00× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 12,995.0 | 2,160.0 | 6.02× faster |
| ones like | 3 elements | 821.7 | 136.5 | 6.02× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,778.2 | 626.3 | 6.03× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,786,120.0 | 295,300.0 | 6.05× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 56,466.7 | 9,333.3 | 6.05× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,450.0 | 899.9 | 6.06× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,776.7 | 623.5 | 6.06× faster |
| Arguments: flip axis | 512 × 3, float64 | 1,030.0 | 170.0 | 6.06× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 56,400.0 | 9,300.0 | 6.06× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 56,300.0 | 9,266.7 | 6.08× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 324,733.3 | 53,300.0 | 6.09× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 818.7 | 134.2 | 6.10× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,499.9 | 900.1 | 6.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.2 | 899.9 | 6.11× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,276.2 | 208.6 | 6.12× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 382,899.9 | 62,533.3 | 6.12× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,450.0 | 890.0 | 6.12× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,366.7 | 9,200.0 | 6.13× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,292.6 | 210.9 | 6.13× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 161,785.7 | 26,393.0 | 6.13× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,550,133.3 | 252,600.0 | 6.14× faster |
| Arguments: flip axis | 8 × 3, float64 | 991.2 | 161.5 | 6.14× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,279.7 | 1,022.0 | 6.14× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,848.7 | 626.0 | 6.15× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,300.0 | 2,000.0 | 6.15× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,300.0 | 2,000.0 | 6.15× faster |
| tile | 1,024 elements | 2,254.5 | 366.5 | 6.15× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 3,357,860.0 | 545,720.0 | 6.15× faster |
| broadcast to | 3 elements | 1,508.7 | 244.8 | 6.16× faster |
| expand dims | 1,024 elements | 1,059.0 | 171.7 | 6.17× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,035.5 | 489.8 | 6.20× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,099.9 | 500.1 | 6.20× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,099.9 | 500.1 | 6.20× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.1 | 499.9 | 6.20× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,550.1 | 249.9 | 6.20× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,405.0 | 870.0 | 6.21× faster |
| isneginf | 1,024 elements | 1,303.5 | 209.7 | 6.21× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 323,800.1 | 52,033.3 | 6.22× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 299,448.5 | 48,114.5 | 6.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.1 | 1,700.1 | 6.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,599.8 | 1,699.9 | 6.24× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,277.0 | 204.3 | 6.25× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,636,940.0 | 901,680.0 | 6.25× faster |
| broadcast to | 1,024 elements | 1,510.3 | 241.5 | 6.25× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,578,633.4 | 252,433.3 | 6.25× faster |
| hstack | 3 elements | 989.8 | 158.2 | 6.26× faster |
| outer | 3 elements | 1,228.3 | 196.3 | 6.26× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,583,433.3 | 252,700.0 | 6.27× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,115.0 | 4,955.0 | 6.28× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 471,669.7 | 75,069.8 | 6.28× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 4,063,420.0 | 646,180.0 | 6.29× faster |
| all | 1,024 elements | 1,630.0 | 258.9 | 6.30× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,150.1 | 500.0 | 6.30× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,650.0 | 2,000.0 | 6.32× faster |
| Array method: all | 3 elements | 687.4 | 108.7 | 6.33× faster |
| ones | 3 elements | 595.5 | 94.1 | 6.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,899.9 | 300.1 | 6.33× faster |
| linspace: dtype=int64 | 512 samples | 4,210.0 | 665.0 | 6.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.1 | 300.1 | 6.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.1 | 300.1 | 6.33× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 102,712.0 | 16,218.8 | 6.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,899.9 | 300.0 | 6.33× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,500.0 | 1,499.9 | 6.33× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 1,499.9 | 6.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,899.9 | 299.9 | 6.34× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,899.9 | 299.9 | 6.34× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,337.9 | 368.7 | 6.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,700.0 | 2,000.0 | 6.35× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 2,983.1 | 469.2 | 6.36× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,540.0 | 4,950.0 | 6.37× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 77,641.0 | 12,184.5 | 6.37× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 2,992.3 | 469.2 | 6.38× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 40,241.5 | 6,310.0 | 6.38× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 102,734.3 | 16,082.8 | 6.39× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,188.0 | 655.3 | 6.39× faster |
| isneginf | 3 elements | 911.8 | 142.5 | 6.40× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,599.9 | 249.9 | 6.40× faster |
| integer true divide | 1,024 elements, int64 | 1,712.2 | 267.5 | 6.40× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 249.9 | 6.40× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 249.9 | 6.40× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 499.9 | 6.40× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 499.9 | 6.40× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,341.5 | 209.5 | 6.40× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,220.5 | 658.8 | 6.41× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,303.0 | 203.0 | 6.42× faster |
| cross | 1,024 × 3 | 16,714.0 | 2,598.1 | 6.43× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 40,984.8 | 6,370.0 | 6.43× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 17,111.7 | 2,659.3 | 6.43× faster |
| integer divide | 1,024 elements, int64 | 1,719.8 | 266.9 | 6.44× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 328,533.4 | 50,966.7 | 6.45× faster |
| meshgrid | two 3-element vectors | 6,686.7 | 1,036.0 | 6.45× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,950.0 | 763.5 | 6.48× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 100,560.0 | 15,460.0 | 6.50× faster |
| random.uniform | 3 elements | 1,201.8 | 184.7 | 6.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,382.4 | 212.5 | 6.51× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 5, float64 | 449,596.0 | 69,072.0 | 6.51× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,955.5 | 760.5 | 6.52× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.1 | 1,499.9 | 6.53× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 367,166.7 | 56,100.0 | 6.54× faster |
| cumsum | 3 elements | 895.5 | 136.8 | 6.55× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 807,254.2 | 123,233.5 | 6.55× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,234.8 | 340.6 | 6.56× faster |
| Output reuse: stack | 8 × 3, float64 | 1,584.5 | 240.7 | 6.58× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,211.5 | 638.8 | 6.59× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 1,499.9 | 6.60× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,885.0 | 4,220.0 | 6.61× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 101,060.0 | 15,240.0 | 6.63× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 909.5 | 136.8 | 6.65× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 300.1 | 6.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 300.1 | 6.66× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,259.8 | 638.5 | 6.67× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 102,548.2 | 15,371.0 | 6.67× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,700.0 | 2,200.0 | 6.68× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,433.0 | 662.0 | 6.70× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 826,708.0 | 123,401.8 | 6.70× faster |
| stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 288,700.0 | 43,066.7 | 6.70× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 1,147,060.0 | 170,820.0 | 6.72× faster |
| diagflat | 32 elements | 2,867.3 | 426.8 | 6.72× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,412.9 | 210.2 | 6.72× faster |
| Array method: any | 1,024 elements | 1,260.5 | 187.2 | 6.73× faster |
| Output reuse: prod | 8 × 3, float64 | 1,118.0 | 166.0 | 6.73× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 102,402.3 | 15,204.0 | 6.74× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,399.8 | 800.0 | 6.75× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 102,367.2 | 15,145.2 | 6.76× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,732.8 | 256.3 | 6.76× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 102,416.3 | 15,133.3 | 6.77× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 102,469.5 | 15,129.5 | 6.77× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,423.8 | 210.2 | 6.78× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 102,539.0 | 15,134.0 | 6.78× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,277.7 | 335.9 | 6.78× faster |
| 3D vector dot product | pre-existing rows | 402.0 | 59.3 | 6.78× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,092.7 | 161.0 | 6.79× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,282.8 | 336.3 | 6.79× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,515.0 | 4,200.0 | 6.79× faster |
| linspace: dtype=bool | 512 samples | 3,870.0 | 570.0 | 6.79× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 3,349,900.0 | 492,960.0 | 6.80× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,990.0 | 440.0 | 6.80× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 249.9 | 6.80× faster |
| dot | 3 elements | 404.7 | 59.4 | 6.82× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 5,055.0 | 740.0 | 6.83× faster |
| 2D vector dot product | pre-existing rows | 405.4 | 59.3 | 6.83× faster |
| expand dims | 3 elements | 1,051.8 | 153.8 | 6.84× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,050.1 | 2,199.9 | 6.84× faster |
| fabs | 1,024 elements | 1,553.7 | 226.7 | 6.85× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 512 × 9 | 4,442.9 | 647.6 | 6.86× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,100.0 | 2,200.0 | 6.86× faster |
| Arguments: split axis | 512 × 3, float64 | 3,920.0 | 570.0 | 6.88× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 332,288.5 | 48,239.8 | 6.89× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 328,500.0 | 47,666.7 | 6.89× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 106,000.0 | 15,360.0 | 6.90× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,093.8 | 881.0 | 6.92× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 2,634.0 | 379.7 | 6.94× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 4,438.1 | 638.1 | 6.96× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,618.0 | 232.5 | 6.96× faster |
| Output reuse: radians | 512 × 3, float64 | 1,620.7 | 232.2 | 6.98× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,467.0 | 639.0 | 6.99× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 300.1 | 7.00× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,700.0 | 2,100.1 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.1 | 300.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,750.1 | 249.9 | 7.00× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 1,712.2 | 244.5 | 7.00× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 233,660.0 | 33,300.0 | 7.02× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 14,961.5 | 2,124.0 | 7.04× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,219.0 | 882.0 | 7.05× faster |
| linspace: subnormal scalar endpoints, retstep=True | 512 samples | 3,960.0 | 560.0 | 7.07× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 43,728.3 | 6,182.8 | 7.07× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 233,580.0 | 33,000.0 | 7.08× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 232,820.0 | 32,880.0 | 7.08× faster |
| determinant | 3 × 3 | 1,458.3 | 205.5 | 7.10× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,710.0 | 240.0 | 7.12× faster |
| prod | 3 elements | 936.0 | 131.2 | 7.13× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,570.0 | 220.0 | 7.14× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 14,999.9 | 2,099.9 | 7.14× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 3,971,340.0 | 555,620.0 | 7.15× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,941.2 | 411.0 | 7.16× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,625.5 | 226.5 | 7.18× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,158.3 | 857.5 | 7.18× faster |
| linalg.det | 3 × 3 | 1,480.1 | 206.0 | 7.18× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 15,322.8 | 2,132.0 | 7.19× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 500.1 | 7.20× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 500.0 | 7.20× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 249.9 | 7.20× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,154,500.0 | 160,260.0 | 7.20× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,146,260.0 | 714,000.0 | 7.21× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 1,963.0 | 272.2 | 7.21× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,151,720.0 | 714,300.0 | 7.21× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 308,792.5 | 42,814.0 | 7.21× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,310.0 | 320.0 | 7.22× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 35,937 × 2 × 3 | 1,130,500.0 | 156,540.0 | 7.22× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,340.0 | 460.0 | 7.26× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,479.7 | 203.8 | 7.26× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,890.0 | 260.0 | 7.27× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 864,566.7 | 118,900.0 | 7.27× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,300.0 | 2,100.0 | 7.29× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 14,650.1 | 1,999.8 | 7.33× faster |
| split | 1,024 elements | 4,432.8 | 604.8 | 7.33× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 300.1 | 7.33× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 300.1 | 7.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 300.0 | 7.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 299.9 | 7.34× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 299.9 | 7.34× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 299.9 | 7.34× faster |
| Array method: mean | 3 elements | 1,423.5 | 194.0 | 7.34× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,500.0 | 2,100.0 | 7.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 14,799.9 | 2,000.0 | 7.40× faster |
| linspace: dtype=int64 | 8 samples | 3,410.0 | 460.0 | 7.41× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 528,965.3 | 71,210.0 | 7.43× faster |
| squared length | 3 elements | 439.8 | 58.9 | 7.47× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 1,966.5 | 263.0 | 7.48× faster |
| nanmin | 1,024 elements, finite/NaN | 1,863.2 | 249.0 | 7.48× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,835.0 | 1,715.0 | 7.48× faster |
| Output reuse: sum | 8 × 3, float64 | 1,171.2 | 156.5 | 7.48× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,520.0 | 470.0 | 7.49× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,499.9 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,499.9 | 200.0 | 7.50× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 14,999.9 | 2,000.0 | 7.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,000.1 | 1,999.9 | 7.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.1 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.1 | 200.0 | 7.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,750.1 | 499.9 | 7.50× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 336,233.4 | 44,800.0 | 7.51× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,590,766.6 | 211,900.0 | 7.51× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,573.2 | 209.5 | 7.51× faster |
| Output reuse: all | 8 × 3, float64 | 1,176.5 | 156.5 | 7.52× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,426,500.0 | 587,900.0 | 7.53× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 1,152,280.0 | 153,020.0 | 7.53× faster |
| array split | 1,024 elements | 3,972.8 | 527.0 | 7.54× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,100.0 | 2,000.0 | 7.55× faster |
| Output reuse: any | 8 × 3, float64 | 1,172.8 | 155.2 | 7.55× faster |
| Arguments: split axis | 8 × 3, float64 | 3,866.0 | 511.7 | 7.55× faster |
| mean | 1,024 elements | 1,864.2 | 246.5 | 7.56× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,441,060.0 | 587,020.0 | 7.57× faster |
| nanmax | 1,024 elements, finite/NaN | 1,856.3 | 245.0 | 7.58× faster |
| stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 285,133.3 | 37,600.0 | 7.58× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,520.0 | 1,650.0 | 7.59× faster |
| 3D vector squared length | pre-existing rows | 447.0 | 58.9 | 7.59× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,560.0 | 1,655.0 | 7.59× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,556,600.0 | 204,933.3 | 7.60× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 500.0 | 7.60× faster |
| isclose | 1,024 elements | 10,984.5 | 1,442.0 | 7.62× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 302,933.4 | 39,700.0 | 7.63× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,542.8 | 857.2 | 7.63× faster |
| stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 284,833.4 | 37,300.0 | 7.64× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 1,200,160.0 | 156,800.0 | 7.65× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 281,133.4 | 36,666.6 | 7.67× faster |
| Output reuse: amax | 8 × 3, float64 | 1,279.0 | 166.0 | 7.70× faster |
| 2D vector squared length | pre-existing rows | 446.4 | 57.9 | 7.71× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,149,640.0 | 148,820.0 | 7.73× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,550.0 | 200.0 | 7.75× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,480.0 | 320.0 | 7.75× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 10,708.8 | 1,380.7 | 7.76× faster |
| linspace: subnormal scalar endpoints | 512 samples | 3,895.0 | 500.0 | 7.79× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 1,858.7 | 238.5 | 7.79× faster |
| Output reuse: amin | 8 × 3, float64 | 1,298.0 | 166.5 | 7.80× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 1,142,040.0 | 146,280.0 | 7.81× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 93,260.0 | 11,940.0 | 7.81× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 6,880.0 | 880.0 | 7.82× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 11,049.1 | 1,412.3 | 7.82× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 9, float64 | 821,544.0 | 104,978.0 | 7.83× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 2,070,160.0 | 264,520.0 | 7.83× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 6, float64 | 535,898.0 | 68,438.0 | 7.83× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, int64 | 636,052.0 | 81,220.0 | 7.83× faster |
| zeros like | 3 elements | 707.7 | 90.1 | 7.85× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,745.0 | 3,400.0 | 7.87× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 1,143,920.0 | 145,060.0 | 7.89× faster |
| allclose | 1,024 elements | 12,156.8 | 1,539.5 | 7.90× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 855,500.0 | 107,933.3 | 7.93× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,665.0 | 210.0 | 7.93× faster |
| stack | 3 elements | 1,375.2 | 173.2 | 7.94× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 93,880.0 | 11,820.0 | 7.94× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 93,500.0 | 11,760.0 | 7.95× faster |
| indices | 2 × 2 | 1,653.5 | 207.8 | 7.96× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 330,630.5 | 41,460.3 | 7.97× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,110.0 | 3,395.0 | 7.99× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,705.0 | 3,340.0 | 8.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| split | 3 elements | 3,822.5 | 477.7 | 8.00× faster |
| Arguments: tile reps | 8 × 3, float64 | 2,203.3 | 274.3 | 8.03× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 11,145.6 | 1,378.9 | 8.08× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 1,200.0 | 8.08× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,926,220.0 | 362,000.0 | 8.08× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 200,983.0 | 24,813.5 | 8.10× faster |
| isposinf | 3 elements | 1,146.7 | 141.5 | 8.10× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,070.0 | 3,340.0 | 8.10× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,642.0 | 202.5 | 8.11× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 201,017.7 | 24,728.2 | 8.13× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 200,926.7 | 24,697.7 | 8.14× faster |
| diagflat | 3 elements | 2,505.3 | 307.8 | 8.14× faster |
| isposinf | 1,024 elements | 1,705.7 | 209.3 | 8.15× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 201,129.2 | 24,667.8 | 8.15× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 824,813.5 | 101,130.5 | 8.16× faster |
| cumprod | 3 elements | 843.2 | 103.2 | 8.17× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,408.5 | 660.8 | 8.19× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,390.3 | 658.5 | 8.19× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 203,068.7 | 24,775.5 | 8.20× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,796.7 | 219.0 | 8.20× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 203,191.5 | 24,759.5 | 8.21× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 320,500.0 | 38,933.3 | 8.23× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,299.9 | 400.0 | 8.25× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,299.9 | 400.0 | 8.25× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,299.9 | 400.0 | 8.25× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.1 | 400.0 | 8.25× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,722.3 | 208.5 | 8.26× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 11,449.1 | 1,377.2 | 8.31× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 7, float64 | 632,748.0 | 75,872.0 | 8.34× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,125.8 | 254.8 | 8.34× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 1,355,100.0 | 162,180.0 | 8.36× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,346.8 | 639.5 | 8.36× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,142.3 | 136.2 | 8.38× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,754.8 | 208.8 | 8.41× faster |
| array split | 3 elements | 3,390.2 | 402.2 | 8.43× faster |
| roll | 1,024 elements | 4,031.7 | 477.2 | 8.45× faster |
| Output reuse: logical and | 8 × 3, float64 | 925.2 | 109.5 | 8.45× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,499.9 | 649.9 | 8.46× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,416.5 | 638.5 | 8.48× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,699.9 | 200.0 | 8.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,699.9 | 200.0 | 8.50× faster |
| Arguments: interp period | 8 elements | 6,005.5 | 706.5 | 8.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.1 | 200.0 | 8.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.1 | 200.0 | 8.50× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 1,747.5 | 204.0 | 8.57× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,060.0 | 2,910.0 | 8.61× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,670.0 | 310.0 | 8.61× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,600.0 | 649.9 | 8.62× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,303.7 | 267.0 | 8.63× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,324.8 | 153.5 | 8.63× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 1,372,720.0 | 158,940.0 | 8.64× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,860.0 | 330.0 | 8.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 299.9 | 8.67× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 101,260.0 | 11,660.0 | 8.68× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,850.0 | 2,860.0 | 8.69× faster |
| linspace: dtype=bool | 8 samples | 3,130.0 | 360.0 | 8.69× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.1 | 1,150.1 | 8.70× faster |
| amax | 3 elements | 893.9 | 102.1 | 8.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.1 | 399.9 | 8.75× faster |
| logical or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 82,264.0 | 9,384.0 | 8.77× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,308.0 | 148.3 | 8.82× faster |
| amin | 3 elements | 896.3 | 101.5 | 8.83× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,670.0 | 3,360.0 | 8.83× faster |
| Output reuse: isneginf | 8 × 3, float64 | 861.2 | 97.5 | 8.83× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,363.8 | 1,623.0 | 8.85× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 220,230.2 | 24,883.8 | 8.85× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,900.7 | 440.3 | 8.86× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,740.0 | 2,905.0 | 8.86× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 220,151.5 | 24,827.8 | 8.87× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 355,466.7 | 40,066.7 | 8.87× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 1,100.0 | 8.91× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 221,114.0 | 24,813.7 | 8.91× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 220,959.5 | 24,776.8 | 8.92× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,545.0 | 2,855.0 | 8.95× faster |
| interp.periodic | 3 elements | 5,957.0 | 664.7 | 8.96× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 501,860.0 | 55,880.0 | 8.98× faster |
| sort | 16 × 64, bool, strided axis 0 | 14,990.5 | 1,668.2 | 8.99× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 44,175.0 | 4,912.5 | 8.99× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 889,380.0 | 98,860.0 | 9.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 600.0 | 9.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 400.0 | 9.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,699.9 | 299.9 | 9.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,699.9 | 299.9 | 9.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,699.9 | 299.9 | 9.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,699.9 | 299.9 | 9.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 299.9 | 9.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.1 | 299.9 | 9.00× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 224,420.8 | 24,882.5 | 9.02× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,310.0 | 3,360.0 | 9.02× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,469.2 | 384.3 | 9.03× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 224,719.5 | 24,761.7 | 9.08× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,360.0 | 260.0 | 9.08× faster |
| sum | 3 elements | 921.8 | 101.4 | 9.09× faster |
| stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 255,366.6 | 28,066.6 | 9.10× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,829.8 | 640.0 | 9.11× faster |
| Output reuse: logical xor | 8 × 3, float64 | 917.5 | 100.5 | 9.13× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 350.1 | 9.14× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 350.1 | 9.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 350.1 | 9.14× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,100.0 | 1,099.9 | 9.18× faster |
| any | 3 elements | 1,212.7 | 131.8 | 9.20× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 3,364,720.0 | 363,660.0 | 9.25× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 350,100.1 | 37,833.3 | 9.25× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,073.0 | 223.5 | 9.28× faster |
| linspace | 1,024 elements | 3,368.0 | 361.8 | 9.31× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,101.7 | 118.0 | 9.34× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,550.1 | 699.9 | 9.36× faster |
| linspace: endpoint=False | 512 samples | 2,995.0 | 320.0 | 9.36× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,106.7 | 118.0 | 9.38× faster |
| linspace: retstep=True | 512 samples | 3,200.0 | 340.0 | 9.41× faster |
| tile | 3 elements | 1,746.0 | 185.5 | 9.41× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,172,560.0 | 124,260.0 | 9.44× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 233,773.0 | 24,761.7 | 9.44× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 512 × 3 × 9 | 12,014.3 | 1,271.4 | 9.45× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 233,178.7 | 24,650.0 | 9.46× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 233,725.5 | 24,703.5 | 9.46× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 234,417.8 | 24,599.5 | 9.53× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 503,000.0 | 52,620.0 | 9.56× faster |
| nanmin | 3 elements, finite/NaN | 1,730.3 | 180.7 | 9.57× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 555,820.0 | 57,700.0 | 9.63× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 543,000.0 | 56,320.0 | 9.64× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 512 × 3 × 9 | 12,000.0 | 1,242.8 | 9.66× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 502,600.0 | 51,880.0 | 9.69× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,299.9 | 649.9 | 9.69× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,599.9 | 1,299.9 | 9.69× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 30,683.5 | 3,154.5 | 9.73× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 1,986.0 | 204.0 | 9.74× faster |
| squared distance | 3 elements | 716.1 | 73.4 | 9.76× faster |
| 3D vector squared distance | pre-existing rows | 717.2 | 73.5 | 9.76× faster |
| nanmax | 3 elements, finite/NaN | 1,716.5 | 175.2 | 9.79× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 393,345.2 | 40,004.2 | 9.83× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,360.0 | 240.0 | 9.83× faster |
| Output reuse: logical or | 8 × 3, float64 | 923.2 | 93.7 | 9.85× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,244.7 | 126.2 | 9.86× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,300.0 | 3,360.0 | 9.91× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 397,920.2 | 40,052.2 | 9.94× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 556,500.0 | 55,820.0 | 9.97× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 400,512.5 | 40,160.5 | 9.97× faster |
| argwhere | 3 elements | 1,403.9 | 140.7 | 9.98× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 334,380.0 | 33,460.0 | 9.99× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,000.1 | 1,299.9 | 10.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 299.9 | 10.00× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 6,444.5 | 642.5 | 10.03× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 248,393.2 | 24,760.2 | 10.03× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,715.0 | 3,360.0 | 10.03× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 402,378.8 | 40,096.7 | 10.04× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 6,508.0 | 648.0 | 10.04× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 50,542.0 | 5,018.3 | 10.07× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,798.8 | 178.5 | 10.08× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 249,382.5 | 24,738.0 | 10.08× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 7,609.5 | 752.4 | 10.11× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,475.0 | 1,330.0 | 10.13× faster |
| 2D vector squared distance | pre-existing rows | 715.4 | 70.4 | 10.16× faster |
| distance | 3 elements | 1,143.2 | 112.3 | 10.18× faster |
| 3D vector distance | pre-existing rows | 1,138.5 | 111.0 | 10.26× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 7,604.8 | 738.1 | 10.30× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,680.0 | 260.0 | 10.31× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,099.9 | 300.1 | 10.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,099.9 | 300.1 | 10.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 300.1 | 10.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.1 | 300.1 | 10.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.1 | 300.1 | 10.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.1 | 300.0 | 10.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.1 | 300.0 | 10.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.1 | 300.0 | 10.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,099.9 | 299.9 | 10.34× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,099.9 | 299.9 | 10.34× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,099.9 | 299.9 | 10.34× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,099.9 | 299.9 | 10.34× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,099.9 | 299.9 | 10.34× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,099.9 | 299.9 | 10.34× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 299.9 | 10.34× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 299.9 | 10.34× faster |
| nansum | 1,024 elements, finite/NaN | 4,577.0 | 442.8 | 10.34× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.1 | 299.9 | 10.34× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.1 | 299.9 | 10.34× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.1 | 299.9 | 10.34× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 7,558,100.0 | 728,060.0 | 10.38× faster |
| 2D vector distance | pre-existing rows | 1,137.1 | 109.5 | 10.38× faster |
| linspace: dtype=float64 | 512 samples | 3,430.0 | 330.0 | 10.39× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 6,693.0 | 642.5 | 10.42× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 6,759.5 | 644.5 | 10.49× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 10,254.4 | 977.2 | 10.49× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,600.1 | 1,200.0 | 10.50× faster |
| sum | 16,384 values, packed bool | 6,034.0 | 573.5 | 10.52× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 55,036.5 | 5,229.5 | 10.52× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,299.9 | 500.1 | 10.60× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,037.8 | 474.7 | 10.61× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 300.1 | 10.66× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 300.1 | 10.66× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,199.9 | 300.0 | 10.67× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 299.9 | 10.67× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,347.5 | 219.3 | 10.71× faster |
| linspace: endpoint=False | 8 samples | 2,570.0 | 240.0 | 10.71× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,000.0 | 280.0 | 10.71× faster |
| var | 1,024 elements | 5,767.0 | 533.0 | 10.82× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,250.0 | 300.1 | 10.83× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,999.9 | 1,200.0 | 10.83× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 438,019.5 | 40,177.3 | 10.90× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,090.0 | 740.0 | 10.93× faster |
| Arguments: randint dtype | 8 Boolean elements | 2,934.7 | 268.3 | 10.94× faster |
| linspace: retstep=True | 8 samples | 2,745.0 | 250.0 | 10.98× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 438,256.7 | 39,907.5 | 10.98× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,299.9 | 300.1 | 11.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,299.9 | 300.1 | 11.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,299.9 | 300.0 | 11.00× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 10,633.3 | 959.6 | 11.08× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,088.8 | 98.2 | 11.08× faster |
| Arguments: unique equal nan | 8 elements | 4,768.0 | 429.0 | 11.11× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 10,847.4 | 973.7 | 11.14× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 350.1 | 11.14× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 4,097 × 9 | 31,033.3 | 2,766.6 | 11.22× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 4,980.0 | 443.5 | 11.23× faster |
| random.randint | 3 elements | 2,371.8 | 210.8 | 11.25× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 10,877.2 | 964.9 | 11.27× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,720.0 | 240.0 | 11.33× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 31,066.7 | 2,733.3 | 11.37× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 8,201,400.0 | 720,260.0 | 11.39× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 863,174.0 | 75,778.5 | 11.39× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 4,097 × 3 × 9 | 91,633.3 | 8,000.1 | 11.45× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 10,445.6 | 910.5 | 11.47× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,599.9 | 400.0 | 11.50× faster |
| all | 3 elements | 1,117.8 | 97.1 | 11.52× faster |
| std | 1,024 elements | 6,186.0 | 536.3 | 11.54× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 2,850.5 | 247.0 | 11.54× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,248.6 | 194.8 | 11.55× faster |
| 3D vector length (norm) | pre-existing rows | 813.3 | 70.0 | 11.61× faster |
| linalg.norm | 3 elements | 815.6 | 70.0 | 11.65× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,499.9 | 300.1 | 11.66× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 29,366.7 | 2,516.7 | 11.67× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 99,683.5 | 8,532.8 | 11.68× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,699.9 | 400.0 | 11.75× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 832,365.0 | 70,519.3 | 11.80× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 24,285.3 | 2,051.5 | 11.84× faster |
| 2D vector length (norm) | pre-existing rows | 815.5 | 68.9 | 11.84× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 10,642.1 | 898.2 | 11.85× faster |
| Arguments: size axis | 512 × 3, float64 | 1,430.0 | 120.0 | 11.92× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 91,100.0 | 7,633.3 | 11.93× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 11,263.2 | 940.3 | 11.98× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 300.1 | 12.00× faster |
| roll | 3 elements | 3,691.8 | 306.2 | 12.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 499.9 | 12.20× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,615.0 | 705.0 | 12.22× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 11,264.9 | 919.3 | 12.25× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,893.5 | 235.3 | 12.30× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 13,236.8 | 1,075.4 | 12.31× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,699.9 | 300.1 | 12.33× faster |
| mean | 3 elements | 1,646.5 | 133.2 | 12.36× faster |
| linspace: dtype=float64 | 8 samples | 2,975.0 | 240.0 | 12.40× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,199.9 | 500.0 | 12.40× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 13,012.3 | 1,049.1 | 12.40× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,390.0 | 270.0 | 12.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,300.2 | 500.0 | 12.60× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,299.9 | 499.9 | 12.60× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.2 | 499.9 | 12.60× faster |
| Arguments: size axis | 8 × 3, float64 | 1,414.5 | 112.0 | 12.63× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 12,978.9 | 1,026.3 | 12.65× faster |
| sum | 128 values, packed bool | 1,289.0 | 101.7 | 12.67× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,412.7 | 111.5 | 12.67× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 13,349.1 | 1,049.1 | 12.72× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 317,002.0 | 24,823.5 | 12.77× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,399.8 | 499.9 | 12.80× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 12,678.9 | 984.2 | 12.88× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 318,288.7 | 24,678.0 | 12.90× faster |
| any | 1,024 elements | 1,684.0 | 129.8 | 12.98× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 254,200.0 | 19,260.0 | 13.20× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 14,235.1 | 1,077.2 | 13.21× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 330,436.3 | 24,988.5 | 13.22× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 254,720.0 | 19,260.0 | 13.23× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 253,640.0 | 19,160.0 | 13.24× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 254,080.0 | 19,180.0 | 13.25× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 28,766.7 | 2,166.7 | 13.28× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 13,754.4 | 1,029.8 | 13.36× faster |
| unique: return counts | 8 elements | 4,955.0 | 370.0 | 13.39× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 3,360.0 | 250.0 | 13.44× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,750.0 | 500.1 | 13.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,750.1 | 500.1 | 13.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,699.9 | 200.0 | 13.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.1 | 499.9 | 13.60× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,100.0 | 300.1 | 13.66× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,850.0 | 499.9 | 13.70× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 2,913.5 | 211.5 | 13.78× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,899.9 | 499.9 | 13.80× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 9,633.3 | 696.5 | 13.83× faster |
| linspace | 3 elements | 2,644.8 | 190.3 | 13.90× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 30,288.3 | 2,177.0 | 13.91× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 300.1 | 13.99× faster |
| Output reuse: mean | 8 × 3, float64 | 2,249.7 | 160.8 | 14.00× faster |
| Output reuse: var | 8 × 3, float64 | 5,477.3 | 389.3 | 14.07× faster |
| normalize | 3 elements | 1,264.9 | 88.1 | 14.35× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,199.9 | 500.1 | 14.40× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,200.1 | 500.1 | 14.40× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.1 | 499.9 | 14.40× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.1 | 499.9 | 14.40× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,605,840.0 | 249,780.0 | 14.44× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 357,112.8 | 24,737.0 | 14.44× faster |
| Arguments: unique options | 8 elements | 8,321.8 | 575.3 | 14.47× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,299.9 | 500.1 | 14.60× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,546.0 | 379.8 | 14.60× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 9,331.6 | 638.6 | 14.61× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 188,935.0 | 12,900.0 | 14.65× faster |
| 3D vector normalization | pre-existing rows | 1,298.6 | 88.2 | 14.72× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 107,131.2 | 7,219.0 | 14.84× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 19,362.5 | 1,287.5 | 15.04× faster |
| 2D vector normalization | pre-existing rows | 1,291.0 | 85.5 | 15.09× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 19,300.0 | 1,275.0 | 15.14× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,099.9 | 400.0 | 15.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,099.9 | 400.0 | 15.25× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.2 | 400.0 | 15.25× faster |
| Output reuse: std | 8 × 3, float64 | 5,749.8 | 373.5 | 15.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 400.0 | 15.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,200.0 | 400.0 | 15.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,200.0 | 400.0 | 15.50× faster |
| Arguments: var correction | 8 × 3, float64 | 5,526.5 | 351.0 | 15.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,299.9 | 400.0 | 15.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,299.9 | 400.0 | 15.75× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,299.9 | 400.0 | 15.75× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,300.2 | 400.0 | 15.75× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 10,889.5 | 686.0 | 15.87× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,150.0 | 449.9 | 15.89× faster |
| unique: axis=0, return counts | 512 × 2 | 135,980.0 | 8,475.0 | 16.04× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,513.5 | 337.5 | 16.34× faster |
| linspace: subnormal scalar endpoints | 8 samples | 3,290.0 | 200.0 | 16.45× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,914.7 | 358.0 | 16.52× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 8,604.0 | 518.3 | 16.60× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 27,922.0 | 1,674.8 | 16.67× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.1 | 400.0 | 16.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.1 | 400.0 | 16.75× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.2 | 400.0 | 16.75× faster |
| Arguments: std correction | 8 × 3, float64 | 5,855.0 | 348.5 | 16.80× faster |
| Array protocol: contains | 3 int64 elements | 974.9 | 58.0 | 16.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,750.1 | 400.0 | 16.88× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 8,634.0 | 511.5 | 16.88× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,712.7 | 160.0 | 16.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,799.9 | 400.0 | 17.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,799.9 | 400.0 | 17.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.1 | 400.0 | 17.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.1 | 400.0 | 17.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.1 | 400.0 | 17.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.1 | 400.0 | 17.00× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 27,402.7 | 1,592.5 | 17.21× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,899.9 | 400.0 | 17.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,899.9 | 400.0 | 17.25× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,815.3 | 335.0 | 17.36× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 11,136.8 | 640.4 | 17.39× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 428,295.3 | 24,622.7 | 17.39× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,355.3 | 649.5 | 17.48× faster |
| nansum | 3 elements, finite/NaN | 2,384.2 | 136.0 | 17.53× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,552.3 | 714.5 | 17.57× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 56,200.0 | 3,166.7 | 17.75× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,099.9 | 400.0 | 17.75× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,150.1 | 400.0 | 17.88× faster |
| unique: axis=0, return index | 512 × 2 | 144,175.0 | 8,060.0 | 17.89× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,199.8 | 400.0 | 18.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.1 | 400.0 | 18.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.1 | 400.0 | 18.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.1 | 400.0 | 18.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.1 | 400.0 | 18.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.1 | 400.0 | 18.00× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 152,780.0 | 8,430.0 | 18.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,299.9 | 400.0 | 18.25× faster |
| coplanar: integer points | 576 elements | 18,830.3 | 1,027.0 | 18.34× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 56,266.6 | 3,066.6 | 18.35× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,940.0 | 650.0 | 18.37× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,300.5 | 604.8 | 18.69× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 469,697.5 | 24,688.8 | 19.02× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,500.0 | 390.0 | 19.23× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 41,394.3 | 2,031.5 | 20.38× faster |
| random.seed | seed value | 1,434.8 | 69.8 | 20.57× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 41,730.5 | 2,025.5 | 20.60× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 4,270.3 | 198.8 | 21.49× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,515.8 | 102.2 | 24.60× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 40,190.3 | 1,616.7 | 24.86× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 40,421.0 | 1,612.0 | 25.08× faster |
| unique | 3 elements | 3,899.9 | 155.0 | 25.15× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 44,018.0 | 1,698.2 | 25.92× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 32,180.0 | 1,240.0 | 25.95× faster |
| var | 3 elements | 4,987.0 | 188.5 | 26.46× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 10,477.8 | 388.0 | 27.00× faster |
| allclose | 3 elements | 9,471.0 | 335.7 | 28.21× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 35,580.0 | 1,260.0 | 28.24× faster |
| std | 3 elements | 5,319.3 | 188.2 | 28.26× faster |
| Arguments: allclose atol | 8 × 3, float64 | 9,479.7 | 332.0 | 28.55× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 9,465.8 | 331.3 | 28.58× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 36,354.8 | 1,270.3 | 28.62× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 40,576.2 | 1,330.5 | 30.50× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 102,560.0 | 3,340.0 | 30.71× faster |
| unique: axis=0, return index | 8 × 2 | 14,355.0 | 450.0 | 31.90× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,377.7 | 542.3 | 32.05× faster |
| unique: axis=0, return counts | 8 × 2 | 16,210.0 | 505.0 | 32.10× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,145.0 | 580.0 | 34.73× faster |
| isclose | 3 elements | 8,377.0 | 241.0 | 34.76× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 9,295.8 | 266.7 | 34.85× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 31,746.3 | 893.3 | 35.54× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 31,721.8 | 871.0 | 36.42× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 8,345.8 | 215.5 | 38.73× faster |
| Arguments: isclose atol | 8 × 3, float64 | 8,290.5 | 213.5 | 38.83× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 27,541.0 | 674.5 | 40.83× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 66,912.0 | 1,359.3 | 49.23× faster |
| cross | 3 elements | 10,031.0 | 93.4 | 107.36× faster |
| 3D vector cross product | pre-existing rows | 9,992.5 | 92.8 | 107.62× faster |
| Array protocol: repr | 3 int64 elements | 11,264.0 | 88.8 | 126.79× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 22,423.2 | 176.0 | 127.41× faster |
| coplanar | 4 points | 12,753.2 | 88.3 | 144.51× faster |
| coplanar | 1,024 points | 796,175.0 | 1,167.7 | 681.80× faster |
| get vector math | Python setting | — | 51.9 | — |
| set vector math | Python setting | — | 46.4 | — |
| vector math | Python setting | — | 802.7 | — |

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

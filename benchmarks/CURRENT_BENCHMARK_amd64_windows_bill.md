# nvarray full benchmark (amd64, windows)

**Run started** 2026-12-26 15:08 Mountain Standard Time on **bill**

Transcendental math: **scalar default**

**10087 benchmark measurements** · **5042 NumPy comparisons**

nvarray faster than NumPy: **4708/5042**
Output reuse at or above 2.0× NumPy: **745/1372**
Median nvarray vs NumPy: **2.62× faster** · Average nvarray vs NumPy: **4.14× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 28,220.0 | 51,920.0 | 1.84× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 28,780.0 | 52,660.0 | 1.83× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 25,540.0 | 46,460.0 | 1.82× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 47,366.6 | 85,766.7 | 1.81× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 47,766.7 | 86,033.3 | 1.80× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 25,900.0 | 46,200.0 | 1.78× slower |
| Output reuse: not equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,442.2 | 16,516.8 | 1.75× slower |
| Output reuse: equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,485.1 | 16,555.7 | 1.75× slower |
| Output reuse: less **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,472.0 | 16,439.0 | 1.74× slower |
| Output reuse: less equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,418.9 | 16,276.3 | 1.73× slower |
| Output reuse: greater equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,466.1 | 16,353.7 | 1.73× slower |
| Output reuse: greater **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,471.7 | 16,331.4 | 1.72× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 26,840.0 | 45,980.0 | 1.71× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,847.7 | 3,147.3 | 1.70× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,843.7 | 3,093.0 | 1.68× slower |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 150,300.0 | 251,500.0 | 1.67× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,900.0 | 36,360.0 | 1.66× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,782.8 | 2,959.8 | 1.66× slower |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 152,266.7 | 249,833.3 | 1.64× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,753.5 | 2,868.0 | 1.64× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,180.0 | 34,640.0 | 1.64× slower |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 156,033.3 | 253,833.3 | 1.63× slower |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 151,566.6 | 244,433.3 | 1.61× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,200.0 | 34,100.0 | 1.61× slower |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 151,266.7 | 243,000.0 | 1.61× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 24,480.0 | 38,640.0 | 1.58× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 22,540.0 | 35,200.0 | 1.56× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 22,140.0 | 34,460.0 | 1.56× slower |
| linalg.norm **NumPy wins** | 24 × 18, float64, ord='nuc' | 41,329.8 | 64,303.2 | 1.56× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,500.0 | 36,380.0 | 1.55× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 70.2 | 108.3 | 1.54× slower |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 157,233.3 | 242,299.9 | 1.54× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,380.0 | 35,760.0 | 1.53× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,320.0 | 35,600.0 | 1.53× slower |
| concatenate: rank 3, bool, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 | 156,160.0 | 238,300.0 | 1.53× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 70.2 | 106.9 | 1.52× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 24,580.0 | 36,840.0 | 1.50× slower |
| argsort **NumPy wins** | 16 × 64, int64, 13 distinct keys, strided axis 0 | 7,113.5 | 10,622.5 | 1.49× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 22,320.0 | 33,240.0 | 1.49× slower |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 12,300.0 | 18,250.0 | 1.48× slower |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,178.1 | 12,074.9 | 1.48× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 25,620.0 | 37,820.0 | 1.48× slower |
| linspace: subnormal scalar endpoints, retstep=True **NumPy wins** | 512 samples | 11,920.0 | 17,560.0 | 1.47× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,520.0 | 30,220.0 | 1.47× slower |
| linspace: subnormal scalar endpoints **NumPy wins** | 512 samples | 11,890.0 | 17,410.0 | 1.46× slower |
| Output reuse: logical or **Below 2.0×** | 99 × 331, float64, column-major input and output | 26,918.7 | 39,412.8 | 1.46× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 24,600.0 | 35,980.0 | 1.46× slower |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,336.1 | 12,190.1 | 1.46× slower |
| argsort **NumPy wins** | 16 × 64, int64, wide range, strided axis 0 | 7,040.0 | 10,280.2 | 1.46× slower |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,320.6 | 12,146.9 | 1.46× slower |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,353.1 | 12,159.7 | 1.46× slower |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,357.3 | 12,145.3 | 1.45× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 24,900.0 | 36,160.0 | 1.45× slower |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,314.0 | 12,059.6 | 1.45× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 500.0 | 720.0 | 1.44× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,300.0 | 33,440.0 | 1.44× slower |
| Output reuse: stack: rank 3, bool, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 47,666.7 | 68,266.6 | 1.43× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,800.0 | 31,060.0 | 1.42× slower |
| stack: rank 2, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 | 12,937.5 | 18,350.0 | 1.42× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,780.0 | 30,800.0 | 1.41× slower |
| stack: rank 3, bool, reversed, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 48,466.7 | 68,500.0 | 1.41× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,980.0 | 32,400.0 | 1.41× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 26,300.0 | 37,080.0 | 1.41× slower |
| Output reuse: logical or **Below 2.0×** | 128 × 256, float64, column-major input and output | 26,799.6 | 37,588.8 | 1.40× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 22,020.0 | 30,700.0 | 1.39× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,840.0 | 30,440.0 | 1.39× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 25,680.0 | 35,560.0 | 1.38× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,640.0 | 36,840.0 | 1.38× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 24,740.0 | 34,160.0 | 1.38× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,800.0 | 30,060.0 | 1.38× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 110,366.7 | 151,866.7 | 1.38× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 114,800.0 | 156,866.6 | 1.37× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 113,233.4 | 154,466.7 | 1.36× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 27,920.0 | 38,020.0 | 1.36× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 111,833.3 | 151,000.0 | 1.35× slower |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 19,690.3 | 26,563.2 | 1.35× slower |
| Row scatter **NumPy wins** | 64 × 48 × 8, int64 to float64, reversed row indices | 11,093.2 | 14,944.5 | 1.35× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 496.7 | 668.5 | 1.35× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 9,745.4 | 13,081.8 | 1.34× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 69,333.4 | 92,966.6 | 1.34× slower |
| concatenate: rank 4, bool, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 × 3 | 8,824.5 | 11,783.5 | 1.34× slower |
| Output reuse: stack: rank 3, float64, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 153,366.6 | 203,566.7 | 1.33× slower |
| Output reuse: stack: rank 3, int64, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 150,000.0 | 198,733.3 | 1.32× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 16,300.0 | 21,557.1 | 1.32× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 28,620.0 | 37,820.0 | 1.32× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 16,328.6 | 21,557.1 | 1.32× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 16,371.4 | 21,600.0 | 1.32× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 16,471.4 | 21,600.0 | 1.31× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 28,740.0 | 37,620.0 | 1.31× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 576 × 3 × 5 | 10,336.4 | 13,463.6 | 1.30× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 17,880.0 | 23,140.0 | 1.29× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,860.0 | 24,220.0 | 1.28× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 25,520.0 | 32,640.0 | 1.28× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 71,000.0 | 90,766.7 | 1.28× slower |
| Column-major output: logical or **NumPy wins** | 99 × 331, float64, transposed | 26,428.1 | 33,701.8 | 1.28× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 39,733.3 | 50,666.7 | 1.28× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 39,300.0 | 49,966.6 | 1.27× slower |
| Column-major output: logical or **NumPy wins** | 128 × 256, float64, transposed | 26,119.3 | 33,107.7 | 1.27× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 27,960.0 | 35,360.0 | 1.26× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 39,400.0 | 49,800.0 | 1.26× slower |
| sort **NumPy wins** | 16 × 64, int64, 13 distinct keys, strided axis 0 | 7,224.3 | 9,109.3 | 1.26× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 512 × 9 | 5,942.9 | 7,490.5 | 1.26× slower |
| interp **NumPy wins** | 1,024 elements | 8,379.5 | 10,558.5 | 1.26× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 25,500.0 | 32,080.0 | 1.26× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 24,266.7 | 30,433.4 | 1.25× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 512 × 9 | 6,004.8 | 7,528.6 | 1.25× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 40,600.0 | 50,900.0 | 1.25× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 26,880.0 | 33,680.0 | 1.25× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 24,300.0 | 30,333.3 | 1.25× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 9 | 24,433.3 | 30,466.7 | 1.25× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 28,280.0 | 35,100.0 | 1.24× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 24,466.6 | 30,366.7 | 1.24× slower |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,497.5 | 11,774.4 | 1.24× slower |
| Output reuse: floor **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,992.7 | 12,354.6 | 1.24× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 27,600.0 | 34,020.0 | 1.23× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 27,400.0 | 33,680.0 | 1.23× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,520.0 | 32,580.0 | 1.23× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 512 × 9 | 5,738.1 | 7,042.9 | 1.23× slower |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,480.0 | 22,620.0 | 1.22× slower |
| Output reuse: logical and **Below 2.0×** | 99 × 331, float64, column-major input and output | 31,355.3 | 38,337.8 | 1.22× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 19,600.0 | 23,960.0 | 1.22× slower |
| Column-major output: greater equal **NumPy wins** | 16 × 8, float64, transposed | 542.3 | 661.0 | 1.22× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 26,860.0 | 32,680.0 | 1.22× slower |
| sort **NumPy wins** | 16 × 64, int64, wide range, strided axis 0 | 6,984.8 | 8,491.0 | 1.22× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 512 × 9 | 6,185.7 | 7,500.0 | 1.21× slower |
| Output reuse: negative **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,766.5 | 11,783.1 | 1.21× slower |
| Output reuse: logical and **Below 2.0×** | 128 × 256, float64, column-major input and output | 30,682.6 | 36,766.6 | 1.20× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 25,820.0 | 30,560.0 | 1.18× slower |
| Contour: column slice add **NumPy wins** | 10,000 × 2, float64 | 3,625.0 | 4,290.0 | 1.18× slower |
| fmax: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 19,020.0 | 22,500.0 | 1.18× slower |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 **NumPy wins** | 576 × 2 × 3 × 3 | 143,433.5 | 168,264.0 | 1.17× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,220.0 | 23,700.0 | 1.17× slower |
| fmax: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,120.0 | 25,800.0 | 1.17× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 637.2 | 742.5 | 1.17× slower |
| Output reuse: stack: rank 2, bool, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 12,200.0 | 14,212.5 | 1.16× slower |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 | 8,800.0 | 10,225.0 | 1.16× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 21,000.0 | 24,400.0 | 1.16× slower |
| Contour: bound column add **NumPy wins** | 10,000 × 2, float64 | 3,035.0 | 3,520.0 | 1.16× slower |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 | 8,800.0 | 10,187.5 | 1.16× slower |
| interp **NumPy wins** | 128 × 128, strided float64 queries, 2 samples | 91,949.5 | 106,382.5 | 1.16× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 34,020.0 | 39,360.0 | 1.16× slower |
| Column-major output: less equal **NumPy wins** | 16 × 8, float64, transposed | 539.7 | 621.8 | 1.15× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,020.0 | 26,500.0 | 1.15× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 23,520.0 | 27,020.0 | 1.15× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,400.0 | 24,520.0 | 1.15× slower |
| concatenate: rank 3, bool, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 | 3,766.5 | 4,311.5 | 1.14× slower |
| Column-major output: logical or **NumPy wins** | 15 × 9, float64, transposed | 642.7 | 731.8 | 1.14× slower |
| sort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 9,997.2 | 11,370.3 | 1.14× slower |
| Contour: read-only buffer **NumPy wins** | 1,000 × 2, float64 | 644.0 | 731.0 | 1.14× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 19,820.0 | 22,460.0 | 1.13× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,520.0 | 25,480.0 | 1.13× slower |
| Output reuse: absolute **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,929.9 | 11,229.4 | 1.13× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 11,314.3 | 12,771.4 | 1.13× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 23,920.0 | 27,000.0 | 1.13× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 20,080.0 | 22,640.0 | 1.13× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 11,342.8 | 12,785.7 | 1.13× slower |
| Contour: read-only buffer **NumPy wins** | 12 × 2, float64 | 636.0 | 715.0 | 1.12× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,880.0 | 24,580.0 | 1.12× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 21,780.0 | 24,420.0 | 1.12× slower |
| stack: rank 2, bool, reversed, axis=0 **NumPy wins** | 4,097 × 3 | 12,787.5 | 14,325.0 | 1.12× slower |
| Contour: read-only buffer **NumPy wins** | 100 × 2, float64 | 639.0 | 714.0 | 1.12× slower |
| Column-major output: logical and **NumPy wins** | 15 × 9, float64, transposed | 627.3 | 700.7 | 1.12× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 678.7 | 758.2 | 1.12× slower |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 **NumPy wins** | 576 × 3 × 3 | 75,914.5 | 84,670.0 | 1.12× slower |
| Output reuse: square **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,028.5 | 11,109.8 | 1.11× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,560.0 | 24,960.0 | 1.11× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,420.0 | 22,560.0 | 1.10× slower |
| Contour: read-only buffer **NumPy wins** | 36 × 2, float64 | 643.5 | 709.5 | 1.10× slower |
| integer power **NumPy wins** | 1,024 elements, int64 | 2,118.9 | 2,335.5 | 1.10× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 23,380.0 | 25,740.0 | 1.10× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 28,080.0 | 30,900.0 | 1.10× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 19,380.0 | 21,320.0 | 1.10× slower |
| Column-major output: equal **NumPy wins** | 15 × 9, float64, transposed | 538.8 | 591.5 | 1.10× slower |
| Slice assignment **NumPy wins** | 4 × 4 × 8, int64 to float64, reversed middle axis | 535.8 | 588.0 | 1.10× slower |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,363.7 | 10,264.2 | 1.10× slower |
| bincount **NumPy wins** | 1,024 elements | 1,462.5 | 1,600.7 | 1.09× slower |
| integer pow **NumPy wins** | 1,024 elements, int64 | 2,117.0 | 2,316.7 | 1.09× slower |
| Column-major output: less equal **NumPy wins** | 15 × 9, float64, transposed | 635.3 | 695.0 | 1.09× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 68,066.6 | 74,366.7 | 1.09× slower |
| Column-major output: greater **NumPy wins** | 15 × 9, float64, transposed | 591.5 | 645.5 | 1.09× slower |
| concatenate: rank 4, bool, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 × 3 | 651,760.0 | 710,120.0 | 1.09× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 23,880.0 | 26,000.0 | 1.09× slower |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,351.1 | 10,178.2 | 1.09× slower |
| isclose **NumPy wins** | 128 × 128, strided int64, broadcast column | 70,448.8 | 76,565.8 | 1.09× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 28,860.0 | 31,360.0 | 1.09× slower |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 54,866.6 | 59,600.0 | 1.09× slower |
| Order queries: argmin **NumPy wins** | 256 × 128 float64, reversed | 22,044.7 | 23,936.5 | 1.09× slower |
| Column-major output: not equal **NumPy wins** | 15 × 9, float64, transposed | 599.0 | 650.2 | 1.09× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 24,180.0 | 26,220.0 | 1.08× slower |
| Column-major output: equal **NumPy wins** | 16 × 8, float64, transposed | 588.0 | 637.5 | 1.08× slower |
| Column-major output: less **NumPy wins** | 15 × 9, float64, transposed | 594.5 | 644.5 | 1.08× slower |
| Column-major output: logical and **NumPy wins** | 99 × 331, float64, transposed | 30,600.7 | 33,158.5 | 1.08× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 24,860.0 | 26,880.0 | 1.08× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 26,640.0 | 28,800.0 | 1.08× slower |
| Column-major output: greater equal **NumPy wins** | 15 × 9, float64, transposed | 595.8 | 644.0 | 1.08× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 24,200.0 | 26,140.0 | 1.08× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 73,420.0 | 79,240.0 | 1.08× slower |
| Column-major output: greater **NumPy wins** | 16 × 8, float64, transposed | 589.8 | 636.0 | 1.08× slower |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 **NumPy wins** | 576 × 2 × 3 × 3 | 156,456.5 | 168,668.0 | 1.08× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 26,540.0 | 28,600.0 | 1.08× slower |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,680.0 | 20,120.0 | 1.08× slower |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,460.0 | 23,100.0 | 1.08× slower |
| Column-major output: logical and **NumPy wins** | 128 × 256, float64, transposed | 29,932.7 | 32,207.4 | 1.08× slower |
| minimum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 21,140.0 | 22,720.0 | 1.07× slower |
| Output reuse: sqrt **Below 2.0×** | 99 × 331, float64, column-major input and output | 21,977.7 | 23,607.3 | 1.07× slower |
| minimum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 19,260.0 | 20,680.0 | 1.07× slower |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,480.0 | 24,100.0 | 1.07× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 34,220.0 | 36,680.0 | 1.07× slower |
| Output reuse: divide **Below 2.0×** | 99 × 331, float64, column-major input and output | 15,393.9 | 16,498.4 | 1.07× slower |
| maximum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 21,580.0 | 23,120.0 | 1.07× slower |
| Order queries: searchsorted **NumPy wins** | 4,096 int64 values, 32 × 32 queries, strided | 14,280.5 | 15,285.8 | 1.07× slower |
| Column-major output: not equal **NumPy wins** | 16 × 8, float64, transposed | 594.0 | 635.0 | 1.07× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 36,000.0 | 38,480.0 | 1.07× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 40,280.0 | 43,020.0 | 1.07× slower |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 12,107.4 | 12,908.3 | 1.07× slower |
| Column-major output: less **NumPy wins** | 16 × 8, float64, transposed | 594.0 | 633.3 | 1.07× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 26,640.0 | 28,400.0 | 1.07× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 113,866.7 | 121,366.6 | 1.07× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 27,940.0 | 29,760.0 | 1.07× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 28,840.0 | 30,640.0 | 1.06× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 26,660.0 | 28,320.0 | 1.06× slower |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 12,099.3 | 12,846.5 | 1.06× slower |
| Output reuse: stack: rank 3, bool, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 9,672.7 | 10,236.4 | 1.06× slower |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 12,110.4 | 12,810.8 | 1.06× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 416,170.7 | 439,880.2 | 1.06× slower |
| Output reuse: absolute **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 21,125.5 | 22,311.3 | 1.06× slower |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 6,294.2 | 6,644.3 | 1.06× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 791.5 | 835.5 | 1.06× slower |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 8,574.5 | 9,046.8 | 1.06× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 69,033.3 | 72,800.0 | 1.05× slower |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 6,187.5 | 6,525.0 | 1.05× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 26,560.0 | 28,000.0 | 1.05× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 69,500.0 | 73,233.4 | 1.05× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 40,980.0 | 43,180.0 | 1.05× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 69,200.0 | 72,900.0 | 1.05× slower |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 486.7 | 512.8 | 1.05× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,860.0 | 23,020.0 | 1.05× slower |
| arctan **NumPy wins** | 1,024 elements | 5,599.0 | 5,895.7 | 1.05× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 37,860.0 | 39,860.0 | 1.05× slower |
| stack: rank 3, int64, reversed, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 56,200.0 | 59,166.7 | 1.05× slower |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 8,440.7 | 8,881.0 | 1.05× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 72,460.0 | 76,140.0 | 1.05× slower |
| maximum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 20,200.0 | 21,220.0 | 1.05× slower |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 9,279.0 | 9,736.7 | 1.05× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 39,260.0 | 41,180.0 | 1.05× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 16,599.9 | 17,399.9 | 1.05× slower |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 56,133.4 | 58,800.0 | 1.05× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 67,366.7 | 70,566.6 | 1.05× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 24,300.0 | 25,420.0 | 1.05× slower |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,384.4 | 9,809.6 | 1.05× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 34,240.0 | 35,780.0 | 1.04× slower |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 7,438.2 | 7,766.0 | 1.04× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 65,520.0 | 68,160.0 | 1.04× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 35,460.0 | 36,880.0 | 1.04× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 68,333.3 | 71,033.3 | 1.04× slower |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 **NumPy wins** | 576 × 3 × 3 | 81,406.5 | 84,614.5 | 1.04× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 812.0 | 843.5 | 1.04× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 114,300.0 | 118,733.3 | 1.04× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 839.0 | 871.0 | 1.04× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 69,633.3 | 72,200.0 | 1.04× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 68,366.6 | 70,833.4 | 1.04× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 48,550.0 | 50,300.0 | 1.04× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 66,000.0 | 68,300.0 | 1.03× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 11,700.0 | 12,100.0 | 1.03× slower |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 14,400.0 | 14,892.0 | 1.03× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 404,221.2 | 418,003.5 | 1.03× slower |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 5,165.7 | 5,341.0 | 1.03× slower |
| Column-major output: add **NumPy wins** | 15 × 9, float64, transposed | 607.0 | 627.2 | 1.03× slower |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 507.5 | 524.0 | 1.03× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 411,694.5 | 424,983.8 | 1.03× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,100.0 | 17,650.1 | 1.03× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 48,850.0 | 50,400.2 | 1.03× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 35,800.0 | 36,920.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 104.2 | 107.5 | 1.03× slower |
| Output reuse: sin **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 168,892.7 | 174,101.3 | 1.03× slower |
| Column-major output: logical xor **NumPy wins** | 16 × 8, float64, transposed | 733.8 | 756.0 | 1.03× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,596.3 | 6,790.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 105.0 | 108.0 | 1.03× slower |
| Output reuse: subtract **Below 2.0×** | 99 × 331, float64, column-major input and output | 12,106.7 | 12,450.7 | 1.03× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, float64, reversed | 5,759.0 | 5,919.5 | 1.03× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 76,160.0 | 78,280.0 | 1.03× slower |
| stack: rank 1, bool, inner step, axis=0 **NumPy wins** | 4,097 elements | 6,379.2 | 6,554.2 | 1.03× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 846,415.0 | 869,193.2 | 1.03× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 66,040.0 | 67,760.0 | 1.03× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 24,220.0 | 24,840.0 | 1.03× slower |
| Output reuse: add **Below 2.0×** | 99 × 331, float64, column-major input and output | 12,050.3 | 12,358.6 | 1.03× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 874,495.3 | 896,424.8 | 1.03× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 848,589.2 | 869,333.8 | 1.02× slower |
| stack: rank 3, float64, reversed, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 54,766.7 | 56,100.0 | 1.02× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 65,020.0 | 66,580.0 | 1.02× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 14,571.4 | 14,914.3 | 1.02× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 777.0 | 795.0 | 1.02× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,500.0 | 13,800.1 | 1.02× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 856,482.0 | 875,301.5 | 1.02× slower |
| Output reuse: logical not **Below 2.0×** | 99 × 331, float64, column-major input and output | 20,732.0 | 21,176.1 | 1.02× slower |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 29,334.0 | 29,961.5 | 1.02× slower |
| Output reuse: multiply **Below 2.0×** | 99 × 331, float64, column-major input and output | 12,933.1 | 13,207.0 | 1.02× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 41,840.0 | 42,720.0 | 1.02× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 14,657.2 | 14,957.1 | 1.02× slower |
| stack: rank 3, bool, reversed, axis=0 **NumPy wins** | 576 × 3 × 5 | 10,218.2 | 10,418.2 | 1.02× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 41,400.0 | 42,120.0 | 1.02× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 75,440.0 | 76,680.0 | 1.02× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 78,380.0 | 79,640.0 | 1.02× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,199.9 | 17,450.0 | 1.01× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 35,660.0 | 36,140.0 | 1.01× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 35,560.0 | 36,020.0 | 1.01× slower |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 7,772.5 | 7,872.7 | 1.01× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 32,780.0 | 33,200.0 | 1.01× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 796.0 | 806.0 | 1.01× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 814.0 | 824.0 | 1.01× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 778.5 | 788.0 | 1.01× slower |
| inner **NumPy wins** | 4,096 values per vector, 8 × 8 Boolean inner products | 1,456.3 | 1,473.8 | 1.01× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 39,620.0 | 40,080.0 | 1.01× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 8,900.0 | 9,000.1 | 1.01× slower |
| minimum **NumPy wins** | 35,937 × 1, float64 | 13,843.5 | 13,978.0 | 1.01× slower |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 8,679.0 | 8,762.0 | 1.01× slower |
| Column-major output: square **NumPy wins** | 16 × 8, float64, transposed | 596.5 | 602.0 | 1.01× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 34,800.0 | 35,120.0 | 1.01× slower |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 10,550.2 | 10,641.5 | 1.01× slower |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 13,012.3 | 13,117.3 | 1.01× slower |
| concatenate: rank 4, float64, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 × 3 | 10,352.0 | 10,432.5 | 1.01× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 4,376.2 | 4,404.8 | 1.01× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 427,281.5 | 429,388.0 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 66.2 | 66.5 | 1.00× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 25,700.0 | 25,800.0 | 1.00× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 804.0 | 807.0 | 1.00× slower |
| concatenate: rank 4, int64, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 × 3 | 10,402.0 | 10,433.5 | 1.00× slower |
| asarray **NumPy wins** | 3 elements | 104.5 | 104.7 | 1.00× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 27,840.0 | 27,900.0 | 1.00× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 28,060.0 | 28,120.0 | 1.00× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 43,360.0 | 43,400.0 | 1.00× slower |
| Column-major output: square **NumPy wins** | 15 × 9, float64, transposed | 604.0 | 604.5 | 1.00× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 75,660.0 | 75,680.0 | 1.00× slower |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 17,700.0 | 17,700.0 | same speed |
| asarray | 1,024 elements | 105.3 | 105.2 | 1.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.1 | 899.9 | 1.00× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,500.0 | 20,480.0 | 1.00× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 1,635.0 | 1,633.2 | 1.00× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 122,521.3 | 122,294.0 | 1.00× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 464.3 | 463.3 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 73.6 | 73.4 | 1.00× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 22,300.0 | 22,240.0 | 1.00× faster |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 853.0 | 850.5 | 1.00× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 39,860.0 | 39,740.0 | 1.00× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 35,460.0 | 35,340.0 | 1.00× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 26,160.0 | 26,060.0 | 1.00× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 39,680.0 | 39,520.0 | 1.00× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 25,100.0 | 24,980.0 | 1.00× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 18,800.1 | 18,700.0 | 1.01× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 4,338.1 | 4,314.3 | 1.01× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 7,424.3 | 7,380.5 | 1.01× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,112.9 | 4,087.5 | 1.01× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 68,900.0 | 68,460.0 | 1.01× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 512 × 3 × 3 | 4,285.7 | 4,257.1 | 1.01× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 14,800.1 | 14,700.0 | 1.01× faster |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 802.0 | 796.5 | 1.01× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 22,060.0 | 21,880.0 | 1.01× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 70,880.0 | 70,300.0 | 1.01× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 34,040.0 | 33,720.0 | 1.01× faster |
| Output reuse: positive **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 19,611.7 | 19,417.2 | 1.01× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,506.2 | 4,458.2 | 1.01× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 18,505.5 | 18,307.5 | 1.01× faster |
| pow | 1,024 elements | 16,466.0 | 16,289.0 | 1.01× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 15,280.3 | 15,105.8 | 1.01× faster |
| arcsinh | 1,024 elements | 18,238.8 | 18,026.7 | 1.01× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 41,080.0 | 40,600.0 | 1.01× faster |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 849.0 | 839.0 | 1.01× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 28,760.0 | 28,420.0 | 1.01× faster |
| power | 1,024 elements | 16,500.0 | 16,304.0 | 1.01× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 14,776.0 | 14,598.5 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 16,300.0 | 16,100.0 | 1.01× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 25,194.2 | 24,865.5 | 1.01× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 68,240.0 | 67,300.0 | 1.01× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 41,400.0 | 40,820.0 | 1.01× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 27,000.0 | 26,620.0 | 1.01× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 618.2 | 609.5 | 1.01× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 11,449.5 | 11,283.5 | 1.01× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 4,242.9 | 4,181.0 | 1.01× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 35,880.0 | 35,340.0 | 1.02× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 512 × 128 | 22,133.3 | 21,800.0 | 1.02× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 34,440.0 | 33,920.0 | 1.02× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 24,260.0 | 23,860.0 | 1.02× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 72,780.0 | 71,560.0 | 1.02× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,147.3 | 4,077.3 | 1.02× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 21,419.5 | 21,058.2 | 1.02× faster |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 810.5 | 796.5 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 22,999.9 | 22,600.1 | 1.02× faster |
| Contour: minimum identical | 10,000 elements | 2,580.0 | 2,535.0 | 1.02× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 23,620.0 | 23,200.0 | 1.02× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 68,440.0 | 67,220.0 | 1.02× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,882.4 | 3,811.0 | 1.02× faster |
| divide: rank 2, same shape, in-place | 2,048 × 3, float64 | 3,132.0 | 3,072.0 | 1.02× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,632,040.0 | 10,426,400.0 | 1.02× faster |
| arccos | 1,024 elements | 5,953.2 | 5,835.8 | 1.02× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 22,087.0 | 21,646.6 | 1.02× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,280,140.0 | 5,168,800.0 | 1.02× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 25,520.0 | 24,980.0 | 1.02× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 4,097 × 9 | 44,033.3 | 43,100.0 | 1.02× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,100.0 | 13,800.1 | 1.02× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 34,660.0 | 33,920.0 | 1.02× faster |
| integer operator.power | 1,024 elements, int64 | 2,694.8 | 2,637.0 | 1.02× faster |
| arctan2 | 1,024 elements | 12,444.0 | 12,176.0 | 1.02× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 25,380.0 | 24,820.0 | 1.02× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,400.1 | 12,100.0 | 1.02× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 24,700.0 | 24,099.8 | 1.02× faster |
| Array method: tobytes | 3 elements | 122.5 | 119.3 | 1.03× faster |
| Column-major output: logical not | 15 × 9, float64, transposed | 636.2 | 619.3 | 1.03× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 39,880.0 | 38,800.0 | 1.03× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 646.5 | 628.7 | 1.03× faster |
| Output reuse: logical and: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 13,320.0 | 12,952.0 | 1.03× faster |
| Arguments: rollaxis start | 8 × 1 × 3, float64 | 837.5 | 813.0 | 1.03× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 6,000.0 | 5,823.8 | 1.03× faster |
| random.rand | 1,024 elements | 7,266.0 | 7,047.0 | 1.03× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 20,780.0 | 20,140.0 | 1.03× faster |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 1,359.0 | 1,316.7 | 1.03× faster |
| argsort | 64 × 64, bool, strided axis 0 | 27,348.5 | 26,488.5 | 1.03× faster |
| Output reuse: logical xor: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 13,348.0 | 12,918.0 | 1.03× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 4,943.8 | 4,784.0 | 1.03× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 126,051.7 | 121,950.5 | 1.03× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 37,600.0 | 36,320.0 | 1.04× faster |
| log | 1,024 elements | 5,565.0 | 5,372.7 | 1.04× faster |
| Column-major output: add | 16 × 8, float64, transposed | 595.3 | 574.3 | 1.04× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 19,568.0 | 18,876.6 | 1.04× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 39,100.0 | 37,700.0 | 1.04× faster |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 821.0 | 791.5 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 25,000.0 | 24,100.1 | 1.04× faster |
| tan | 1,024 elements | 5,746.6 | 5,539.2 | 1.04× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 79,920.0 | 76,980.0 | 1.04× faster |
| Output reuse: logical or: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 13,878.0 | 13,364.0 | 1.04× faster |
| log2 | 1,024 elements | 9,008.7 | 8,655.8 | 1.04× faster |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 814.0 | 782.0 | 1.04× faster |
| Output reuse: logical not **Below 2.0×** | 128 × 256, float64, column-major input and output | 20,737.9 | 19,921.8 | 1.04× faster |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 872.5 | 837.5 | 1.04× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 13,876.0 | 13,316.0 | 1.04× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 485.5 | 465.7 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,100.0 | 16,399.9 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 19,500.0 | 18,700.0 | 1.04× faster |
| Output reuse: logical or: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 13,200.0 | 12,650.0 | 1.04× faster |
| log1p | 1,024 elements | 7,521.2 | 7,207.5 | 1.04× faster |
| Output reuse: logical or: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 10,420.0 | 9,982.0 | 1.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 23,599.9 | 22,600.1 | 1.04× faster |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 814.0 | 779.5 | 1.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,250.1 | 14,599.9 | 1.04× faster |
| logical and: rank 1, same shape, allocate | 300,000, bool | 13,072.0 | 12,512.0 | 1.04× faster |
| Output reuse: logical and: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 10,456.0 | 10,004.0 | 1.05× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 4,097 × 9 | 25,200.0 | 24,100.0 | 1.05× faster |
| unique | 1,024 elements | 14,048.0 | 13,430.5 | 1.05× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 38,620.0 | 36,920.0 | 1.05× faster |
| sinh | 1,024 elements | 8,444.5 | 8,069.3 | 1.05× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,660.0 | 22,600.0 | 1.05× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 476.7 | 455.0 | 1.05× faster |
| Output reuse: logical or: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 10,890.0 | 10,392.0 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 252.7 | 241.0 | 1.05× faster |
| Column-major output: divide | 15 × 9, float64, transposed | 697.7 | 664.8 | 1.05× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 40,600.0 | 38,660.0 | 1.05× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,600.1 | 13,900.0 | 1.05× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 5,067.7 | 4,822.5 | 1.05× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 42,380.0 | 40,320.0 | 1.05× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 35,900.0 | 34,140.0 | 1.05× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,000.0 | 1,899.9 | 1.05× faster |
| Output reuse: logical and: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 10,886.0 | 10,334.0 | 1.05× faster |
| Column-major output: logical xor | 15 × 9, float64, transposed | 774.0 | 734.5 | 1.05× faster |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 806.0 | 764.5 | 1.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 15,500.0 | 14,700.0 | 1.05× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 438.5 | 415.5 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,500.0 | 9,000.0 | 1.06× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 16,231.7 | 15,365.7 | 1.06× faster |
| sin out **Below 2.0×** | 512 elements | 2,895.0 | 2,740.0 | 1.06× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 656.2 | 621.0 | 1.06× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,489,700.0 | 5,189,400.0 | 1.06× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 11,167.5 | 10,556.5 | 1.06× faster |
| expm1 | 1,024 elements | 6,215.0 | 5,873.3 | 1.06× faster |
| random.seed | seed value | 1,577.5 | 1,490.2 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,699.9 | 8,200.1 | 1.06× faster |
| Output reuse: logical xor: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 11,024.0 | 10,386.0 | 1.06× faster |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 837.0 | 788.5 | 1.06× faster |
| subtract: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,336.0 | 1,258.0 | 1.06× faster |
| Output reuse: logical and: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 10,546.0 | 9,930.0 | 1.06× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 64,933.3 | 61,100.0 | 1.06× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 12,233.0 | 11,506.5 | 1.06× faster |
| Contour: minimum identical | 16,384 elements | 4,758.3 | 4,475.0 | 1.06× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 40,581.3 | 38,139.7 | 1.06× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 84,046.0 | 78,968.5 | 1.06× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 9,630.5 | 9,046.0 | 1.06× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 14,799.9 | 13,900.0 | 1.06× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 820.0 | 769.0 | 1.07× faster |
| Output reuse: logical and: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 14,108.0 | 13,228.0 | 1.07× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 704.5 | 660.5 | 1.07× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 13,128.0 | 12,308.0 | 1.07× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 75,500.0 | 70,766.6 | 1.07× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 119,533.3 | 112,033.3 | 1.07× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 20,012.5 | 18,754.7 | 1.07× faster |
| Column-major output: subtract | 15 × 9, float64, transposed | 613.5 | 574.5 | 1.07× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 13,242.0 | 12,400.0 | 1.07× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 15,599.9 | 14,599.9 | 1.07× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 10,542.0 | 9,866.0 | 1.07× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 10,038.0 | 9,388.0 | 1.07× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, bool | 13,294.0 | 12,426.0 | 1.07× faster |
| Output reuse: logical and: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 10,314.0 | 9,640.0 | 1.07× faster |
| logical or: rank 2, same shape, allocate | 100,000 × 3, bool | 14,196.0 | 13,262.0 | 1.07× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 22,320.0 | 20,840.0 | 1.07× faster |
| logical and: rank 2, same shape, allocate | 100,000 × 3, bool | 14,250.0 | 13,296.0 | 1.07× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 16,529.5 | 15,422.5 | 1.07× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, bool | 10,214.0 | 9,526.0 | 1.07× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 614.2 | 572.7 | 1.07× faster |
| stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 66,533.3 | 62,000.0 | 1.07× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 20,477.3 | 19,070.7 | 1.07× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 512 × 9 | 6,261.9 | 5,828.6 | 1.07× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 10,888.0 | 10,128.0 | 1.08× faster |
| logical xor: rank 2, same shape, allocate | 100,000 × 3, bool | 13,290.0 | 12,360.0 | 1.08× faster |
| Output reuse: logical or: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 10,364.0 | 9,636.0 | 1.08× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 62,999.9 | 58,566.7 | 1.08× faster |
| stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 66,533.4 | 61,800.0 | 1.08× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 90,154.5 | 83,729.7 | 1.08× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, bool | 12,318.0 | 11,438.0 | 1.08× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 65,666.6 | 60,933.3 | 1.08× faster |
| sin | 1,024 elements | 3,804.6 | 3,527.7 | 1.08× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 579.5 | 537.0 | 1.08× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 14,160.0 | 13,097.0 | 1.08× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 882.5 | 816.0 | 1.08× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 68,800.0 | 63,599.9 | 1.08× faster |
| Arguments: rollaxis start | 512 × 1 × 3, float64 | 860.0 | 795.0 | 1.08× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,624,760.0 | 10,745,120.0 | 1.08× faster |
| Array method: tolist | 3 elements | 155.6 | 143.8 | 1.08× faster |
| logical or: rank 1, same shape, allocate | 300,000, bool | 13,568.0 | 12,538.0 | 1.08× faster |
| hypot | 1,024 elements | 4,872.5 | 4,502.6 | 1.08× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,340.0 | 21,560.0 | 1.08× faster |
| logical and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 14,306.0 | 13,214.0 | 1.08× faster |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 907.5 | 837.5 | 1.08× faster |
| Output reuse: logical or: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 10,766.0 | 9,934.0 | 1.08× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, bool | 10,170.0 | 9,376.0 | 1.08× faster |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 914.0 | 842.5 | 1.08× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 14,290.0 | 13,170.0 | 1.09× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 33,066.7 | 30,466.7 | 1.09× faster |
| Column-major output: sqrt | 15 × 9, float64, transposed | 667.8 | 615.0 | 1.09× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 851.5 | 784.0 | 1.09× faster |
| stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 67,100.0 | 61,766.6 | 1.09× faster |
| exp | 1,024 elements | 5,713.8 | 5,256.5 | 1.09× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 24,660.0 | 22,680.0 | 1.09× faster |
| stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 65,400.0 | 60,133.3 | 1.09× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 12,146.5 | 11,159.5 | 1.09× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 10,254.0 | 9,420.0 | 1.09× faster |
| logical xor: rank 1, same shape, allocate | 300,000, bool | 13,688.0 | 12,560.0 | 1.09× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 4,097 × 9 | 25,566.7 | 23,433.3 | 1.09× faster |
| log10 | 1,024 elements | 5,969.5 | 5,470.8 | 1.09× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, bool | 13,722.0 | 12,570.0 | 1.09× faster |
| logical or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 14,426.0 | 13,214.0 | 1.09× faster |
| Output reuse: hypot **Below 2.0×** | 512 × 3, float64 | 7,339.2 | 6,716.2 | 1.09× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 4,097 × 9 | 24,733.4 | 22,633.3 | 1.09× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 4,097 × 9 | 24,900.0 | 22,766.7 | 1.09× faster |
| multiply: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,376.0 | 1,258.0 | 1.09× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 11,248.0 | 10,280.0 | 1.09× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, bool | 14,508.0 | 13,256.0 | 1.09× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 30,311.8 | 27,685.7 | 1.09× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 696.5 | 635.3 | 1.10× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, bool | 13,798.0 | 12,576.0 | 1.10× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 64,233.3 | 58,533.3 | 1.10× faster |
| Output reuse: logical xor **Below 2.0×** | 99 × 331, float64, column-major input and output | 42,090.2 | 38,353.0 | 1.10× faster |
| Column-major output: add | 16 × 8, int64, transposed | 683.3 | 622.5 | 1.10× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 4,097 × 9 | 25,033.3 | 22,800.0 | 1.10× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, float64, column-major input and output | 530.0 | 482.5 | 1.10× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 853.5 | 777.0 | 1.10× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 11,082.0 | 10,082.0 | 1.10× faster |
| cos | 1,024 elements | 3,840.6 | 3,493.7 | 1.10× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, bool | 16,584.0 | 15,084.0 | 1.10× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 666.7 | 606.3 | 1.10× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, bool | 9,680.0 | 8,800.0 | 1.10× faster |
| Output reuse: logical or **Below 2.0×** | 16 × 8, float64, column-major input and output | 663.3 | 602.2 | 1.10× faster |
| Output reuse: logical xor: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 14,536.0 | 13,196.0 | 1.10× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,730.1 | 5,196.1 | 1.10× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, bool | 15,942.0 | 14,432.0 | 1.10× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 14,598.0 | 13,214.0 | 1.10× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,299.9 | 5,700.2 | 1.11× faster |
| Output reuse: logical xor: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 11,042.0 | 9,984.0 | 1.11× faster |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 10,342.0 | 9,344.0 | 1.11× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, float64 | 3,160.0 | 2,854.0 | 1.11× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 4,097 × 9 | 24,933.4 | 22,500.0 | 1.11× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 47,166.7 | 42,533.3 | 1.11× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 92,629.5 | 83,494.0 | 1.11× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 15,674.0 | 14,110.0 | 1.11× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 10,510.0 | 9,458.0 | 1.11× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 62,133.3 | 55,900.0 | 1.11× faster |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 861.5 | 775.0 | 1.11× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 19,815.2 | 17,822.7 | 1.11× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 14,273.5 | 12,837.0 | 1.11× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 77,500.0 | 69,699.9 | 1.11× faster |
| Column-major output: bitwise and | 15 × 9, int64, transposed | 702.3 | 631.5 | 1.11× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 535.5 | 481.5 | 1.11× faster |
| stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 34,166.7 | 30,700.0 | 1.11× faster |
| Column-major output: floor | 15 × 9, float64, transposed | 609.5 | 547.0 | 1.11× faster |
| Column-major output: bitwise xor | 15 × 9, int64, transposed | 708.5 | 634.7 | 1.12× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 151,613.0 | 135,780.0 | 1.12× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, bool | 12,234.0 | 10,952.0 | 1.12× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 76,866.7 | 68,766.6 | 1.12× faster |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 873.0 | 781.0 | 1.12× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 20,569.5 | 18,400.0 | 1.12× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 512 × 64 | 10,733.3 | 9,600.0 | 1.12× faster |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 848.5 | 758.5 | 1.12× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 47,300.0 | 42,266.6 | 1.12× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 42,280.0 | 37,780.0 | 1.12× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, bool | 11,230.0 | 10,028.0 | 1.12× faster |
| logical xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 14,752.0 | 13,172.0 | 1.12× faster |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, float64 | 3,204.0 | 2,860.0 | 1.12× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 19,782.4 | 17,651.6 | 1.12× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, float64 | 3,210.0 | 2,864.0 | 1.12× faster |
| add: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,428.0 | 1,274.0 | 1.12× faster |
| stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 48,966.7 | 43,666.7 | 1.12× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 684.0 | 609.5 | 1.12× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 4,097 × 3 × 3 | 25,633.3 | 22,833.3 | 1.12× faster |
| Output reuse: logical and **Below 2.0×** | 16 × 8, float64, column-major input and output | 688.8 | 613.5 | 1.12× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 5,700.2 | 1.12× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,399.8 | 5,699.9 | 1.12× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 46,933.3 | 41,800.0 | 1.12× faster |
| Output reuse: divide **Below 2.0×** | 15 × 9, float64, column-major input and output | 591.0 | 526.3 | 1.12× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 11,996.0 | 10,676.0 | 1.12× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 886.0 | 788.5 | 1.12× faster |
| stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 49,633.4 | 44,133.4 | 1.12× faster |
| Output reuse: logical or **Below 2.0×** | 15 × 9, float64, column-major input and output | 685.3 | 609.3 | 1.12× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.1 | 800.0 | 1.13× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 4,097 × 9 | 25,466.6 | 22,633.3 | 1.13× faster |
| Column-major output: multiply | 15 × 9, float64, transposed | 707.5 | 628.7 | 1.13× faster |
| stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 48,800.1 | 43,366.7 | 1.13× faster |
| Output reuse: logical xor: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 10,780.0 | 9,570.0 | 1.13× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 69,066.7 | 61,300.0 | 1.13× faster |
| Column-major output: absolute | 15 × 9, float64, transposed | 580.3 | 514.7 | 1.13× faster |
| Output reuse: logical xor: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 10,400.0 | 9,226.0 | 1.13× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 4,097 × 3 × 3 | 25,566.7 | 22,666.6 | 1.13× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 4,359.5 | 3,863.0 | 1.13× faster |
| stack: rank 3, bool, contiguous, axis=3 | 4,097 × 3 × 5 | 48,766.7 | 43,200.0 | 1.13× faster |
| stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 35,000.0 | 31,000.0 | 1.13× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 512 × 128 | 22,133.3 | 19,600.0 | 1.13× faster |
| stack: rank 3, bool, inner step, axis=3 | 4,097 × 3 × 5 | 48,200.0 | 42,633.4 | 1.13× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 65,433.3 | 57,866.7 | 1.13× faster |
| Arguments: array copy | 8 × 3, float64 | 152.5 | 134.8 | 1.13× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 14,712.5 | 12,987.5 | 1.13× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 579.7 | 511.8 | 1.13× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 65,333.4 | 57,666.6 | 1.13× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 117,833.3 | 104,000.0 | 1.13× faster |
| stack: rank 3, bool, reversed, axis=3 | 4,097 × 3 × 5 | 49,266.7 | 43,466.6 | 1.13× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 66,200.0 | 58,400.0 | 1.13× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 80,200.0 | 70,733.3 | 1.13× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,300.0 | 8,200.1 | 1.13× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 67,633.3 | 59,633.3 | 1.13× faster |
| Output reuse: logical xor **Below 2.0×** | 128 × 256, float64, column-major input and output | 41,509.1 | 36,597.9 | 1.13× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 14,337.5 | 12,637.5 | 1.13× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 4,097 × 3 × 3 | 26,100.0 | 23,000.0 | 1.13× faster |
| stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 66,699.9 | 58,766.7 | 1.13× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 878.5 | 774.0 | 1.14× faster |
| Output reuse: subtract **Below 2.0×** | 15 × 9, float64, column-major input and output | 566.5 | 499.0 | 1.14× faster |
| Column-major output: negative | 15 × 9, float64, transposed | 601.8 | 530.0 | 1.14× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 561.7 | 494.2 | 1.14× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 32,366.6 | 28,466.7 | 1.14× faster |
| Arguments: tobytes order | 8 × 3, float64 | 394.5 | 346.8 | 1.14× faster |
| stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 68,233.3 | 59,900.0 | 1.14× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 549.5 | 482.2 | 1.14× faster |
| ravel multi index | 3 elements | 1,215.8 | 1,066.5 | 1.14× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 12,115.2 | 10,616.0 | 1.14× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 870.0 | 762.0 | 1.14× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 4,097 × 3 × 3 | 25,233.3 | 22,100.0 | 1.14× faster |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 850.0 | 744.0 | 1.14× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 565.0 | 494.5 | 1.14× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.1 | 1.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.1 | 1.14× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 699.9 | 1.14× faster |
| Contour: column slice add | 1,000 × 2, float64 | 1,277.0 | 1,116.0 | 1.14× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 10,275.0 | 8,973.2 | 1.15× faster |
| Array method: tolist | 1,024 elements | 15,859.0 | 13,840.0 | 1.15× faster |
| Output reuse: logical and **Below 2.0×** | 15 × 9, float64, column-major input and output | 677.0 | 590.8 | 1.15× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 12,298.5 | 10,731.2 | 1.15× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 9,690.5 | 8,452.4 | 1.15× faster |
| Contour: bound column add | 1,000 × 2, float64 | 899.5 | 784.5 | 1.15× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 609.7 | 531.2 | 1.15× faster |
| Array method: transpose | 3 elements | 289.5 | 252.0 | 1.15× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 4,097 × 9 | 25,066.6 | 21,799.9 | 1.15× faster |
| Output reuse: multiply **Below 2.0×** | 15 × 9, float64, column-major input and output | 552.7 | 480.3 | 1.15× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 120,700.0 | 104,733.4 | 1.15× faster |
| Column-major output: add | 15 × 9, int64, transposed | 661.5 | 573.8 | 1.15× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 39,040.0 | 33,860.0 | 1.15× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 889.0 | 771.0 | 1.15× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 12,636.3 | 10,955.2 | 1.15× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 66,766.7 | 57,866.6 | 1.15× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 512 × 64 | 11,233.3 | 9,733.3 | 1.15× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 14,487.5 | 12,537.5 | 1.16× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 119,066.6 | 103,033.3 | 1.16× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 118,700.0 | 102,566.6 | 1.16× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 7,560.5 | 6,532.0 | 1.16× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 10,561.5 | 9,119.8 | 1.16× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 117,500.0 | 101,366.6 | 1.16× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 115,033.3 | 99,133.4 | 1.16× faster |
| Arguments: asarray copy | 8 × 3, float64 | 155.5 | 134.0 | 1.16× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 79,685.0 | 68,610.0 | 1.16× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 4,097 × 3 × 3 | 25,133.3 | 21,633.3 | 1.16× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 35,900.0 | 30,900.0 | 1.16× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 12,442.5 | 10,702.3 | 1.16× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 4,425.5 | 3,806.5 | 1.16× faster |
| sort | 64 × 64, bool, strided axis 0 | 24,012.0 | 20,633.2 | 1.16× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 491.4 | 421.9 | 1.16× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 12,451.2 | 10,689.0 | 1.16× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 149,466.6 | 128,300.0 | 1.16× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 17,327.3 | 14,868.5 | 1.17× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 6,614.5 | 5,675.2 | 1.17× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 699.9 | 600.0 | 1.17× faster |
| Array protocol: reversed | 3 int64 elements | 334.1 | 286.4 | 1.17× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.1 | 600.0 | 1.17× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 92,133.3 | 78,933.3 | 1.17× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 120,299.9 | 103,000.0 | 1.17× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 7,578.8 | 6,485.8 | 1.17× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 4,097 × 3 × 3 | 24,466.6 | 20,933.3 | 1.17× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 12,836.0 | 10,981.6 | 1.17× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 **Below 2.0×** | 576 × 3 × 5 | 21,690.9 | 18,536.4 | 1.17× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 284.7 | 243.3 | 1.17× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 10,268.5 | 8,771.3 | 1.17× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 10,738.5 | 9,170.7 | 1.17× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 492.2 | 420.3 | 1.17× faster |
| Arguments: array copy | 512 × 3, float64 | 170.0 | 145.0 | 1.17× faster |
| Arguments: asarray copy | 512 × 3, float64 | 170.0 | 145.0 | 1.17× faster |
| logical and | 1,024 elements | 1,442.7 | 1,230.0 | 1.17× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 115,266.7 | 98,133.3 | 1.17× faster |
| Column-major output: bitwise or | 15 × 9, int64, transposed | 673.2 | 573.0 | 1.17× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 4,097 × 3 × 3 | 25,266.7 | 21,466.7 | 1.18× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 575.5 | 488.5 | 1.18× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 68,633.4 | 58,233.3 | 1.18× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 159,700.0 | 135,500.0 | 1.18× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 22,172.7 | 18,809.1 | 1.18× faster |
| Output reuse: dot **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 1,107.2 | 938.0 | 1.18× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 4,097 × 3 × 9 | 119,966.7 | 101,600.0 | 1.18× faster |
| Array method: transpose | 1,024 elements | 291.0 | 246.2 | 1.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,148.4 | 2,664.1 | 1.18× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 15,187.5 | 12,850.0 | 1.18× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 6,885.5 | 5,820.3 | 1.18× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 126,566.7 | 106,966.7 | 1.18× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 **Below 2.0×** | 576 × 3 × 5 | 21,790.9 | 18,400.0 | 1.18× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 77,266.6 | 65,233.3 | 1.18× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 25,166.7 | 21,200.0 | 1.19× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 123,366.6 | 103,900.1 | 1.19× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 950.1 | 800.0 | 1.19× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 6,998.2 | 5,888.3 | 1.19× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 4,097 × 3 × 9 | 120,166.7 | 101,033.4 | 1.19× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 4,097 × 3 × 9 | 125,133.4 | 105,200.0 | 1.19× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,352.5 | 2,817.8 | 1.19× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 12,091.5 | 10,162.5 | 1.19× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 122,333.3 | 102,766.6 | 1.19× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 567.2 | 476.5 | 1.19× faster |
| Output reuse: bitwise or **Below 2.0×** | 15 × 9, int64, column-major input and output | 569.7 | 478.2 | 1.19× faster |
| Array method: reshape | 1,024 elements | 232.6 | 194.8 | 1.19× faster |
| Output reuse: bitwise and **Below 2.0×** | 15 × 9, int64, column-major input and output | 604.5 | 505.7 | 1.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,079.7 | 2,576.6 | 1.20× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 22,427.3 | 18,754.6 | 1.20× faster |
| Output reuse: 2D logical or with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 552,814.3 | 461,350.0 | 1.20× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,014,420.0 | 4,181,460.0 | 1.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,199.9 | 1,000.0 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 116,633.3 | 97,166.7 | 1.20× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 70,798.5 | 58,974.5 | 1.20× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 33,666.7 | 28,000.0 | 1.20× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 7,117.3 | 5,914.0 | 1.20× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,639.6 | 2,192.0 | 1.20× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 19,731.0 | 16,383.0 | 1.20× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 15,450.0 | 12,812.5 | 1.21× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 43,399.9 | 35,933.3 | 1.21× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 10,576.2 | 8,752.4 | 1.21× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 7,835.7 | 6,483.5 | 1.21× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 318.0 | 262.5 | 1.21× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 7,910.2 | 6,516.5 | 1.21× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 **Below 2.0×** | 4,097 elements | 6,266.7 | 5,162.5 | 1.21× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 140.0 | 1.21× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 553,068.5 | 455,111.3 | 1.22× faster |
| Column-major output: invert | 15 × 9, int64, transposed | 595.8 | 490.0 | 1.22× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 34,633.3 | 28,466.7 | 1.22× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, int64, column-major input and output | 608.7 | 500.3 | 1.22× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 93,033.3 | 76,433.3 | 1.22× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 4,097 × 9 | 41,033.4 | 33,700.0 | 1.22× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 647.0 | 531.0 | 1.22× faster |
| Output reuse: bitwise xor **Below 2.0×** | 15 × 9, int64, column-major input and output | 582.0 | 477.5 | 1.22× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,874.5 | 1,537.7 | 1.22× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,180,280.0 | 8,350,560.0 | 1.22× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 35,466.7 | 29,066.7 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,099.9 | 900.1 | 1.22× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,887.5 | 1,544.2 | 1.22× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 325.0 | 265.6 | 1.22× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 43,133.3 | 35,233.4 | 1.22× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 11,609.1 | 9,481.8 | 1.22× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 54,000.0 | 44,066.7 | 1.23× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 6,512.5 | 5,304.2 | 1.23× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 322.7 | 262.5 | 1.23× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 11,081.0 | 9,009.5 | 1.23× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 41,766.7 | 33,933.3 | 1.23× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 1,694.5 | 1,375.3 | 1.23× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 616.8 | 500.3 | 1.23× faster |
| arange: integer step float dtype | 576 elements | 744.3 | 603.0 | 1.23× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 328.1 | 265.6 | 1.24× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,896.3 | 1,534.7 | 1.24× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,457.4 | 3,607.4 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 234.5 | 189.5 | 1.24× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 11,209.1 | 9,054.5 | 1.24× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 43,333.4 | 35,000.0 | 1.24× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 18,242.8 | 14,728.6 | 1.24× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 25,963.5 | 20,941.5 | 1.24× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 18,600.0 | 14,985.7 | 1.24× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 895.0 | 721.0 | 1.24× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 2,870.0 | 2,310.0 | 1.24× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 18,428.6 | 14,828.6 | 1.24× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 44,900.0 | 36,100.0 | 1.24× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 43,100.1 | 34,633.3 | 1.24× faster |
| arange: integer step float dtype | 10,000 elements | 5,404.0 | 4,341.7 | 1.24× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 1,843.8 | 1,480.5 | 1.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,099.9 | 5,700.0 | 1.25× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 53,800.0 | 43,133.4 | 1.25× faster |
| Column-major output: logical not | 99 × 331, float64, transposed | 21,225.2 | 16,998.7 | 1.25× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 4,097 × 9 | 42,633.4 | 34,133.4 | 1.25× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 590.5 | 472.5 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 703.1 | 562.5 | 1.25× faster |
| Column-major output: logical xor | 99 × 331, float64, transposed | 40,942.8 | 32,693.3 | 1.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 709.4 | 566.4 | 1.25× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 20,476.7 | 16,345.0 | 1.25× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 18,771.4 | 14,971.4 | 1.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 705.5 | 562.5 | 1.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 707.8 | 564.1 | 1.25× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,760.0 | 10,155.0 | 1.26× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,212.5 | 2,556.6 | 1.26× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 85,666.7 | 68,166.7 | 1.26× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 12,701.5 | 10,094.0 | 1.26× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 334.4 | 265.6 | 1.26× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,201.6 | 2,541.8 | 1.26× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 17,942.8 | 14,242.8 | 1.26× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 19,266.7 | 15,266.7 | 1.26× faster |
| squared length | 16,384 values, packed bool | 858.0 | 679.8 | 1.26× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 20,718.7 | 16,410.0 | 1.26× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 712.5 | 564.1 | 1.26× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,400.0 | 1,899.9 | 1.26× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 43,166.7 | 34,166.7 | 1.26× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 19,085.7 | 15,100.0 | 1.26× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 40,516.9 | 32,035.8 | 1.26× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 18,142.9 | 14,342.9 | 1.26× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 23,563.6 | 18,627.3 | 1.27× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 88,000.0 | 69,533.4 | 1.27× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 714.1 | 564.1 | 1.27× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 5,212.9 | 4,112.1 | 1.27× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 4,099.9 | 1.27× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 512 × 3 × 9 | 18,600.0 | 14,657.2 | 1.27× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 15,786.5 | 12,437.5 | 1.27× faster |
| count nonzero | 16,384 values, packed bool | 839.0 | 661.0 | 1.27× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 337.5 | 265.6 | 1.27× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 86,933.3 | 68,400.0 | 1.27× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 43,366.7 | 34,100.0 | 1.27× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 27,423.5 | 21,560.5 | 1.27× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,548.0 | 3,574.6 | 1.27× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 12,633.0 | 9,928.0 | 1.27× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 11,790.9 | 9,263.7 | 1.27× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 17,971.4 | 14,071.4 | 1.28× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 43,700.0 | 34,166.7 | 1.28× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 18,757.1 | 14,657.2 | 1.28× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,250.0 | 4,100.1 | 1.28× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 56,266.6 | 43,933.4 | 1.28× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 15,915.0 | 12,424.5 | 1.28× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 18,342.9 | 14,300.0 | 1.28× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 43,166.6 | 33,633.4 | 1.28× faster |
| divide: rank 2, same shape, allocate | 2,048 × 3, float64 | 3,594.0 | 2,796.0 | 1.29× faster |
| Arguments: astype copy | 8 × 3, float64 | 165.5 | 128.8 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.1 | 700.1 | 1.29× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 19,633.4 | 15,266.6 | 1.29× faster |
| random.uniform | 1,024 elements | 9,409.5 | 7,312.8 | 1.29× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 56,233.3 | 43,700.0 | 1.29× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 23,690.9 | 18,409.1 | 1.29× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 44,300.0 | 34,400.0 | 1.29× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,576.2 | 3,552.0 | 1.29× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,564.5 | 3,541.8 | 1.29× faster |
| searchsorted | 1,024 elements | 14,524.2 | 11,269.2 | 1.29× faster |
| isclose | 128 × 128, strided float64, broadcast column | 69,564.0 | 53,958.0 | 1.29× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,991.3 | 1,544.2 | 1.29× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 19,214.3 | 14,885.7 | 1.29× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 11,827.3 | 9,154.5 | 1.29× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,302.3 | 2,555.9 | 1.29× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 75,500.0 | 58,400.1 | 1.29× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 70,466.7 | 54,500.0 | 1.29× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 18,242.8 | 14,100.0 | 1.29× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 11,680.9 | 9,023.8 | 1.29× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 61,400.0 | 47,400.0 | 1.30× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 545.3 | 420.3 | 1.30× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 545.3 | 420.3 | 1.30× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 4,097 × 9 | 43,900.0 | 33,833.3 | 1.30× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 4,097 × 9 | 43,666.6 | 33,633.3 | 1.30× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,183.2 | 2,451.6 | 1.30× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 512 × 3 × 9 | 18,342.9 | 14,114.3 | 1.30× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 18,714.3 | 14,400.0 | 1.30× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 43,733.4 | 33,633.3 | 1.30× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 18,600.0 | 14,300.0 | 1.30× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 9,986.7 | 7,677.6 | 1.30× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,992.0 | 1,530.0 | 1.30× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,995.7 | 1,532.2 | 1.30× faster |
| Output reuse: logical xor **Below 2.0×** | 15 × 9, float64, column-major input and output | 780.0 | 598.8 | 1.30× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 63,933.3 | 49,066.7 | 1.30× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 63,833.3 | 48,966.7 | 1.30× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 832.0 | 638.0 | 1.30× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,944.1 | 3,024.2 | 1.30× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 861.0 | 660.0 | 1.30× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 63,900.0 | 48,966.6 | 1.30× faster |
| Output reuse: 2D logical or with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 9,453.8 | 7,231.8 | 1.31× faster |
| integer maximum | 1,024 elements, int64 | 781.1 | 597.4 | 1.31× faster |
| logical or | 1,024 elements | 1,453.2 | 1,111.3 | 1.31× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 10,352.1 | 7,904.9 | 1.31× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 558.5 | 426.3 | 1.31× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 97,366.7 | 74,199.9 | 1.31× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 1,669.5 | 1,272.2 | 1.31× faster |
| Output reuse: logical xor **Below 2.0×** | 16 × 8, float64, column-major input and output | 775.3 | 590.8 | 1.31× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 813.0 | 619.5 | 1.31× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 16,162.5 | 12,312.5 | 1.31× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 826.5 | 629.0 | 1.31× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 845.0 | 643.0 | 1.31× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 63,000.0 | 47,933.3 | 1.31× faster |
| Arguments: bincount weights | 512 elements | 1,250.0 | 950.0 | 1.32× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 18,600.0 | 14,125.0 | 1.32× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 198.0 | 150.3 | 1.32× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 18,742.8 | 14,200.0 | 1.32× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 75,300.0 | 57,033.3 | 1.32× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,220.0 | 920.0 | 1.33× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 27,620.5 | 20,822.5 | 1.33× faster |
| Array method: reshape | 3 elements | 232.3 | 175.1 | 1.33× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 19,237.5 | 14,500.0 | 1.33× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 822.0 | 619.5 | 1.33× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 286.5 | 215.7 | 1.33× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 17,487.5 | 13,162.5 | 1.33× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 870.5 | 653.5 | 1.33× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 554.5 | 416.0 | 1.33× faster |
| in-place power | 1,024 elements | 1,200.0 | 900.1 | 1.33× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 90,866.7 | 68,033.3 | 1.34× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 72,466.7 | 54,233.3 | 1.34× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 82,072.0 | 61,387.7 | 1.34× faster |
| allclose | 128 × 128, strided float64, broadcast column | 72,104.0 | 53,916.8 | 1.34× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 482.8 | 360.9 | 1.34× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,673.4 | 2,744.5 | 1.34× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 100,833.4 | 75,333.4 | 1.34× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 35,937 × 3 | 179,120.0 | 133,760.0 | 1.34× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 12,187.5 | 9,100.0 | 1.34× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,176.0 | 9,830.3 | 1.34× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,168.7 | 9,821.2 | 1.34× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,499.9 | 4,100.1 | 1.34× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,499.9 | 4,100.1 | 1.34× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 994.0 | 741.0 | 1.34× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 3,223.5 | 2,402.0 | 1.34× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,400.8 | 1,043.0 | 1.34× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 512 × 3 × 9 | 12,742.9 | 9,485.7 | 1.34× faster |
| integer minimum | 1,024 elements, int64 | 800.0 | 595.5 | 1.34× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 33,633.3 | 25,033.3 | 1.34× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 512 × 3 × 9 | 10,942.9 | 8,142.9 | 1.34× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 16,262.5 | 12,100.0 | 1.34× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 6,471.4 | 4,814.3 | 1.34× faster |
| Arguments: ravel multi index modes | 8 elements | 1,128.8 | 839.3 | 1.34× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 512 × 3 × 9 | 12,914.3 | 9,585.7 | 1.35× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 512 × 3 × 9 | 10,914.3 | 8,100.0 | 1.35× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 20,550.0 | 15,250.0 | 1.35× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 24,881.8 | 18,463.6 | 1.35× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 978.5 | 726.0 | 1.35× faster |
| Array method: max | 1,024 elements | 924.4 | 685.6 | 1.35× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,847.7 | 2,853.5 | 1.35× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 3,847.7 | 2,852.0 | 1.35× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,424.6 | 1,055.9 | 1.35× faster |
| float64 | scalar 1,024 | 159.2 | 118.0 | 1.35× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 24,709.1 | 18,254.6 | 1.35× faster |
| float64 | scalar 3 | 160.7 | 118.8 | 1.35× faster |
| arange: float stop | 10,000 elements | 5,425.5 | 4,002.7 | 1.36× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 5,877.0 | 4,335.8 | 1.36× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 3,967.7 | 2,924.6 | 1.36× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 12,312.5 | 9,075.0 | 1.36× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,477.5 | 6,974.7 | 1.36× faster |
| Output reuse: greater equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 585.5 | 430.8 | 1.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,099.2 | 3,747.7 | 1.36× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 23,362.5 | 17,150.0 | 1.36× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 23,012.5 | 16,887.5 | 1.36× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 150,100.0 | 110,133.4 | 1.36× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 512 × 3 × 9 | 10,885.7 | 7,985.7 | 1.36× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 6,728.6 | 4,933.3 | 1.36× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 138,264.0 | 101,284.5 | 1.37× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 4,150.8 | 3,040.0 | 1.37× faster |
| Output reuse: greater **Below 2.0×** | 15 × 9, float64, column-major input and output | 598.8 | 438.5 | 1.37× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 6,742.9 | 4,938.1 | 1.37× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 11,950.0 | 8,750.0 | 1.37× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 512 × 3 × 9 | 11,142.9 | 8,157.2 | 1.37× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 16,000.0 | 11,712.5 | 1.37× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 512 × 3 × 9 | 11,400.0 | 8,342.9 | 1.37× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 6,766.7 | 4,947.6 | 1.37× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 512 × 3 × 9 | 12,585.7 | 9,200.0 | 1.37× faster |
| Array method: min | 1,024 elements | 934.0 | 682.8 | 1.37× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 798.5 | 583.5 | 1.37× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 2,278.5 | 1,664.6 | 1.37× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 23,137.5 | 16,900.0 | 1.37× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 23,100.0 | 16,862.5 | 1.37× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 34,266.7 | 25,000.0 | 1.37× faster |
| Output reuse: less equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 580.0 | 423.0 | 1.37× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 2,298.5 | 1,673.8 | 1.37× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 982.0 | 713.0 | 1.38× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 637.5 | 462.8 | 1.38× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 75,133.4 | 54,500.0 | 1.38× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 6,766.7 | 4,895.2 | 1.38× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 6,790.5 | 4,904.8 | 1.38× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 19,200.0 | 13,866.7 | 1.38× faster |
| Output reuse: not equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 589.3 | 425.5 | 1.38× faster |
| arange: float dtype | 10,000 elements | 5,456.0 | 3,937.5 | 1.39× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 4,110.8 | 2,966.2 | 1.39× faster |
| stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 16,250.0 | 11,725.0 | 1.39× faster |
| arange: descending float | 10,000 elements | 5,512.2 | 3,977.0 | 1.39× faster |
| Output reuse: bitwise xor **Below 2.0×** | 99 × 331, int64, column-major input and output | 18,803.7 | 13,565.7 | 1.39× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 3,902.3 | 2,815.2 | 1.39× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 6,981.0 | 5,033.3 | 1.39× faster |
| arange: fractional step | 10,000 elements | 5,507.5 | 3,969.2 | 1.39× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 6,885.7 | 4,961.9 | 1.39× faster |
| Output reuse: less **Below 2.0×** | 15 × 9, float64, column-major input and output | 549.3 | 395.5 | 1.39× faster |
| Output reuse: 2D logical and with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 635,058.3 | 456,914.7 | 1.39× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 16,837.5 | 12,112.5 | 1.39× faster |
| Output reuse: positive **Below 2.0×** | 512 × 3, float64 | 1,046.3 | 752.5 | 1.39× faster |
| Output reuse: equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 605.3 | 435.0 | 1.39× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 559.0 | 401.5 | 1.39× faster |
| Output reuse: greater **Below 2.0×** | 16 × 8, float64, column-major input and output | 594.5 | 426.8 | 1.39× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 9,372.7 | 6,727.3 | 1.39× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 512 × 32 | 5,783.4 | 4,150.0 | 1.39× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 6,909.5 | 4,957.2 | 1.39× faster |
| Output reuse: bitwise and **Below 2.0×** | 99 × 331, int64, column-major input and output | 18,448.2 | 13,214.2 | 1.40× faster |
| Output reuse: bitwise or **Below 2.0×** | 99 × 331, int64, column-major input and output | 18,940.8 | 13,559.7 | 1.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,100.0 | 3,647.3 | 1.40× faster |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 3,956.6 | 2,827.0 | 1.40× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 873.5 | 624.0 | 1.40× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 490.0 | 350.0 | 1.40× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 15,487.5 | 11,062.5 | 1.40× faster |
| Output reuse: equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 603.3 | 430.8 | 1.40× faster |
| Output reuse: floor **Below 2.0×** | 15 × 9, float64, column-major input and output | 485.7 | 346.5 | 1.40× faster |
| Output reuse: greater equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 597.0 | 425.8 | 1.40× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 4,203.1 | 2,996.9 | 1.40× faster |
| power | 3 elements | 465.0 | 331.5 | 1.40× faster |
| stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 13,400.0 | 9,550.0 | 1.40× faster |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 3,946.9 | 2,810.5 | 1.40× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 158,200.0 | 112,566.6 | 1.41× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 6,942.9 | 4,938.1 | 1.41× faster |
| arange: integer step | 10,000 elements | 3,831.0 | 2,724.7 | 1.41× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 635,861.3 | 452,180.8 | 1.41× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 12,024.5 | 8,542.5 | 1.41× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 542.7 | 385.5 | 1.41× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 6,552.4 | 4,652.4 | 1.41× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 16,200.0 | 11,500.0 | 1.41× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 11,976.0 | 8,497.5 | 1.41× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 13,337.5 | 9,462.5 | 1.41× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 72,520.0 | 51,439.0 | 1.41× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 13,062.5 | 9,250.0 | 1.41× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 6,900.0 | 4,885.7 | 1.41× faster |
| Output reuse: negative **Below 2.0×** | 15 × 9, float64, column-major input and output | 499.5 | 353.5 | 1.41× faster |
| Contour: add row in-place | 32 × 3, float64 | 1,133.0 | 801.5 | 1.41× faster |
| stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 13,400.0 | 9,475.0 | 1.41× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 19,733.3 | 13,933.4 | 1.42× faster |
| Contour: add row in-place | 31 × 3, float64 | 1,138.5 | 803.0 | 1.42× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,590.2 | 2,530.9 | 1.42× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 16,887.5 | 11,900.0 | 1.42× faster |
| pow | 3 elements | 469.1 | 330.4 | 1.42× faster |
| Output reuse: less **Below 2.0×** | 16 × 8, float64, column-major input and output | 541.7 | 381.5 | 1.42× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 19,266.7 | 13,566.7 | 1.42× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 5,096.1 | 3,588.3 | 1.42× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 7,281.0 | 5,123.8 | 1.42× faster |
| Output reuse: less equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 593.5 | 417.5 | 1.42× faster |
| stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 16,475.0 | 11,587.5 | 1.42× faster |
| Contour: minimum identical | 4,096 elements | 1,620.8 | 1,139.6 | 1.42× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 13,450.0 | 9,450.0 | 1.42× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 513.0 | 360.3 | 1.42× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 6,852.4 | 4,809.5 | 1.42× faster |
| Contour: same column | 10,000 × 2, float64 | 285.0 | 200.0 | 1.42× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 13,318.2 | 9,345.5 | 1.43× faster |
| Output reuse: not equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 598.0 | 419.5 | 1.43× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 540.0 | 378.7 | 1.43× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 9,463.6 | 6,636.4 | 1.43× faster |
| Output reuse: add **Below 2.0×** | 99 × 331, int64, column-major input and output | 19,481.3 | 13,654.3 | 1.43× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 19,600.0 | 13,733.4 | 1.43× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 11,466.7 | 8,033.3 | 1.43× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 1,793.2 | 1,256.0 | 1.43× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 4,736.8 | 3,315.8 | 1.43× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 17,725.0 | 12,400.0 | 1.43× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 5,082.4 | 3,553.1 | 1.43× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 9,509.1 | 6,645.5 | 1.43× faster |
| Arguments: empty dtype | 8 × 3, int64 | 293.5 | 205.0 | 1.43× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 16,712.5 | 11,662.5 | 1.43× faster |
| where(condition): 1d | 8 elements | 430.0 | 300.0 | 1.43× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 13,218.2 | 9,218.2 | 1.43× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 523.3 | 364.5 | 1.44× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 515.5 | 359.0 | 1.44× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 13,263.6 | 9,236.4 | 1.44× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 7,114.3 | 4,947.6 | 1.44× faster |
| Output reuse: greater equal **Below 2.0×** | 512 × 3, float64 | 886.0 | 615.2 | 1.44× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 512 × 32 | 5,883.3 | 4,083.3 | 1.44× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 13,272.7 | 9,209.1 | 1.44× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 498.8 | 346.0 | 1.44× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 1,017.5 | 705.0 | 1.44× faster |
| Contour: add row in-place | 48 × 2, float64 | 1,164.0 | 806.5 | 1.44× faster |
| Output reuse: absolute **Below 2.0×** | 15 × 9, float64, column-major input and output | 518.0 | 358.8 | 1.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,047.3 | 2,109.0 | 1.44× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 4,545.6 | 3,145.6 | 1.45× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 11,133.3 | 7,700.0 | 1.45× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,519.1 | 1,050.4 | 1.45× faster |
| sqrt | 1,024 elements | 1,147.2 | 792.1 | 1.45× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 17,150.0 | 11,825.0 | 1.45× faster |
| Output reuse: logical not **Below 2.0×** | 15 × 9, float64, column-major input and output | 580.5 | 400.3 | 1.45× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 576.8 | 397.3 | 1.45× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 991.0 | 682.5 | 1.45× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 483.5 | 332.7 | 1.45× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 880.0 | 605.5 | 1.45× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,072.3 | 2,801.2 | 1.45× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 558.8 | 384.0 | 1.46× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 13,754.6 | 9,445.5 | 1.46× faster |
| fmin | 1,024 elements | 951.5 | 653.3 | 1.46× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 3,031.5 | 2,080.2 | 1.46× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,162.5 | 2,168.4 | 1.46× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 523.5 | 358.8 | 1.46× faster |
| Output reuse: 2D logical and with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 10,646.7 | 7,294.5 | 1.46× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 1,009.5 | 691.5 | 1.46× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 7,442.9 | 5,095.2 | 1.46× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 10,418.2 | 7,127.3 | 1.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,193.8 | 1,500.5 | 1.46× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,530.1 | 1,046.5 | 1.46× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 10,423.8 | 7,127.7 | 1.46× faster |
| Contour: add row in-place | 40 × 2, float64 | 1,179.5 | 806.0 | 1.46× faster |
| Contour: same column | 1,000 × 2, float64 | 266.5 | 182.0 | 1.46× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 10,572.7 | 7,218.2 | 1.46× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 573.5 | 391.5 | 1.46× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 13,957.5 | 9,527.0 | 1.47× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 17,750.0 | 12,112.5 | 1.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,196.8 | 1,499.0 | 1.47× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 3,435.0 | 2,342.5 | 1.47× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,218.0 | 2,193.4 | 1.47× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 895.0 | 610.0 | 1.47× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 511.5 | 348.5 | 1.47× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 10,554.6 | 7,172.7 | 1.47× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,262.1 | 2,893.8 | 1.47× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 12,785.5 | 8,670.5 | 1.47× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 1,026.5 | 696.0 | 1.47× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 926.0 | 627.5 | 1.48× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,301.6 | 881.6 | 1.48× faster |
| Contour: add row in-place | 36 × 2, float64 | 1,144.0 | 774.5 | 1.48× faster |
| Output reuse: greater **Below 2.0×** | 512 × 3, float64 | 865.0 | 585.5 | 1.48× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 531.3 | 359.5 | 1.48× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,280.5 | 2,895.3 | 1.48× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 17,809.2 | 12,032.9 | 1.48× faster |
| Contour: same column | 40 × 2, float64 | 258.5 | 174.5 | 1.48× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 9,781.8 | 6,600.0 | 1.48× faster |
| argsort | 16 × 64, bool, strided axis 0 | 14,102.5 | 9,513.0 | 1.48× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 17,724.6 | 11,949.5 | 1.48× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 4,600,580.0 | 3,100,640.0 | 1.48× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 5,301.6 | 3,572.3 | 1.48× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 893.5 | 602.0 | 1.48× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 6,670.8 | 4,491.7 | 1.49× faster |
| Array method: ravel | 3 elements | 168.5 | 113.4 | 1.49× faster |
| integer power | 3 elements, int64 | 440.9 | 296.4 | 1.49× faster |
| Array method: ravel | 1,024 elements | 168.9 | 113.4 | 1.49× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 9,890.9 | 6,636.4 | 1.49× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 9,681.8 | 6,490.9 | 1.49× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 17,882.2 | 11,985.2 | 1.49× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 536.7 | 359.4 | 1.49× faster |
| Output reuse: invert **Below 2.0×** | 99 × 331, int64, column-major input and output | 17,715.9 | 11,857.4 | 1.49× faster |
| arange: float stop | 576 elements | 774.5 | 518.0 | 1.50× faster |
| integer pow | 3 elements, int64 | 441.8 | 295.4 | 1.50× faster |
| Output reuse: nanmin across rows **Below 2.0×** | 512 × 64, float64 | 59,852.0 | 39,970.7 | 1.50× faster |
| Contour: minimum identical | 2,048 elements | 981.4 | 654.6 | 1.50× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 16,945.5 | 11,300.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| integer operator.power | 3 elements, int64 | 484.6 | 323.0 | 1.50× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 740.0 | 493.0 | 1.50× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 913.5 | 608.5 | 1.50× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 737.5 | 491.0 | 1.50× faster |
| Output reuse: nanmax across rows **Below 2.0×** | 512 × 64, float64 | 59,809.5 | 39,801.8 | 1.50× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 873.5 | 581.0 | 1.50× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 5,596.5 | 3,722.3 | 1.50× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 916.0 | 609.0 | 1.50× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 528.8 | 351.5 | 1.50× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,000.0 | 6,645.5 | 1.50× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 18,037.5 | 11,975.0 | 1.51× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 5,356.6 | 3,556.3 | 1.51× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 16,209.1 | 10,745.5 | 1.51× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,400.0 | 8,210.0 | 1.51× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 16,918.2 | 11,200.0 | 1.51× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 750.0 | 496.5 | 1.51× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 16,536.4 | 10,945.5 | 1.51× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 14,209.5 | 9,403.0 | 1.51× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 743.5 | 492.0 | 1.51× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 10,445.5 | 6,906.5 | 1.51× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 6,929.2 | 4,579.2 | 1.51× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 18,124.8 | 11,976.6 | 1.51× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 884.0 | 584.0 | 1.51× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 883.5 | 583.0 | 1.52× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 9,460,840.0 | 6,232,700.0 | 1.52× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 10,590.9 | 6,963.6 | 1.52× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 1,056.2 | 693.8 | 1.52× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 14,736.4 | 9,654.6 | 1.53× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 14,681.8 | 9,618.2 | 1.53× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 10,390.9 | 6,800.0 | 1.53× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 10,390.9 | 6,800.0 | 1.53× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 17,024.5 | 11,137.5 | 1.53× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 672.5 | 439.8 | 1.53× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 860.0 | 562.0 | 1.53× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 346.5 | 226.0 | 1.53× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 917.0 | 596.0 | 1.54× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 14,036.4 | 9,118.2 | 1.54× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 370.0 | 240.0 | 1.54× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 11,409.1 | 7,400.0 | 1.54× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 10,033.3 | 6,499.9 | 1.54× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 824.5 | 533.5 | 1.55× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 3,593.5 | 2,322.5 | 1.55× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 530.0 | 342.5 | 1.55× faster |
| Output reuse: not equal **Below 2.0×** | 512 × 3, float64 | 845.8 | 546.0 | 1.55× faster |
| Output reuse: left shift **Below 2.0×** | 512 × 3, int64 | 1,401.7 | 904.2 | 1.55× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 524.7 | 338.5 | 1.55× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 847.5 | 546.5 | 1.55× faster |
| arctan2 | 3 elements | 446.9 | 287.8 | 1.55× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 12,536.4 | 8,072.7 | 1.55× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,400.0 | 900.1 | 1.56× faster |
| Output reuse: less equal **Below 2.0×** | 512 × 3, float64 | 885.5 | 569.2 | 1.56× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 4,478.1 | 2,878.5 | 1.56× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,400.0 | 899.9 | 1.56× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 899.9 | 1.56× faster |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,605.1 | 2,316.8 | 1.56× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 12,363.6 | 7,945.5 | 1.56× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 11,100.0 | 7,133.4 | 1.56× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 821.0 | 527.5 | 1.56× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,045.5 | 671.5 | 1.56× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 11,709.1 | 7,509.1 | 1.56× faster |
| Contour: add row in-place | 47 × 2, float64 | 1,260.5 | 808.0 | 1.56× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 12,354.5 | 7,918.2 | 1.56× faster |
| Output reuse: invert **Below 2.0×** | 15 × 9, int64, column-major input and output | 549.0 | 351.8 | 1.56× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 892.0 | 571.5 | 1.56× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 10,933.3 | 7,000.1 | 1.56× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 12,263.7 | 7,845.4 | 1.56× faster |
| Array method: prod | 1,024 elements | 1,967.2 | 1,258.2 | 1.56× faster |
| arange: bool | 1 elements | 335.0 | 214.3 | 1.56× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 9,800.0 | 6,266.6 | 1.56× faster |
| Arguments: add casting unsafe **Below 2.0×** | 8 × 3, float64 | 1,502.8 | 960.5 | 1.56× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,938.3 | 2,515.2 | 1.57× faster |
| Output reuse: degrees **Below 2.0×** | 8 × 3, float64 | 414.0 | 264.2 | 1.57× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,461.3 | 2,846.9 | 1.57× faster |
| stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 8,466.7 | 5,400.0 | 1.57× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,102.5 | 703.0 | 1.57× faster |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 4,475.0 | 2,852.0 | 1.57× faster |
| stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 12,436.4 | 7,918.2 | 1.57× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 872.5 | 555.0 | 1.57× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 1,045.5 | 664.5 | 1.57× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 3,672.3 | 2,333.6 | 1.57× faster |
| Output reuse: radians **Below 2.0×** | 8 × 3, float64 | 414.7 | 263.5 | 1.57× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 808.5 | 513.5 | 1.57× faster |
| stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 12,472.7 | 7,918.2 | 1.58× faster |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 4,480.1 | 2,843.7 | 1.58× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 423.8 | 269.0 | 1.58× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 505.0 | 320.0 | 1.58× faster |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 3,655.5 | 2,315.6 | 1.58× faster |
| sort | 16 × 64, bool, strided axis 0 | 13,777.5 | 8,717.2 | 1.58× faster |
| arange: integer step | 576 elements | 700.5 | 442.5 | 1.58× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 727.5 | 459.5 | 1.58× faster |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 3,649.6 | 2,303.1 | 1.58× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 729.0 | 460.0 | 1.58× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 3,614.5 | 2,280.5 | 1.58× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 4,030.8 | 2,543.1 | 1.58× faster |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,655.1 | 2,305.1 | 1.59× faster |
| Output reuse: nanmax across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 80,523.5 | 50,724.5 | 1.59× faster |
| logical not | 1,024 elements | 1,096.6 | 690.5 | 1.59× faster |
| sqrt out **Below 2.0×** | 512 elements | 810.0 | 510.0 | 1.59× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 6,380.9 | 4,009.5 | 1.59× faster |
| Contour: isfinite all | 16,384 elements | 4,550.0 | 2,858.3 | 1.59× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 35,937 × 3 | 193,300.0 | 121,260.0 | 1.59× faster |
| deg2rad | 3 elements | 380.8 | 238.8 | 1.59× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 15,100.0 | 9,463.6 | 1.60× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,320.7 | 827.0 | 1.60× faster |
| degrees | 3 elements | 378.3 | 236.8 | 1.60× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 723,339.0 | 452,333.8 | 1.60× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,583.0 | 989.5 | 1.60× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,000.0 | 1.60× faster |
| arange: bool | 2 elements | 346.5 | 216.5 | 1.60× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 984.5 | 615.0 | 1.60× faster |
| rad2deg | 3 elements | 377.8 | 236.0 | 1.60× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 1,381.2 | 862.0 | 1.60× faster |
| where | 1,024 elements | 1,808.5 | 1,128.0 | 1.60× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 84,766.7 | 52,833.3 | 1.60× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 6,304.8 | 3,928.6 | 1.60× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 786.5 | 490.0 | 1.61× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 15,136.4 | 9,427.3 | 1.61× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 4,030.8 | 2,509.2 | 1.61× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 7,466.7 | 4,641.7 | 1.61× faster |
| Arguments: empty dtype | 512 × 3, int64 | 370.0 | 230.0 | 1.61× faster |
| where(condition): 2d | 8 × 2 | 740.0 | 460.0 | 1.61× faster |
| iterable | 3 elements | 165.7 | 103.0 | 1.61× faster |
| iterable | 1,024 elements | 163.0 | 101.2 | 1.61× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,200.0 | 3,850.0 | 1.61× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 7,304.2 | 4,533.3 | 1.61× faster |
| Output reuse: logical not **Below 2.0×** | 512 × 3, float64 | 1,278.0 | 793.0 | 1.61× faster |
| less | 1,024 elements | 689.9 | 428.1 | 1.61× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 722,577.0 | 447,852.7 | 1.61× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 6,471.4 | 4,009.5 | 1.61× faster |
| radians | 3 elements | 381.3 | 236.2 | 1.61× faster |
| Arguments: ravel multi index modes | 512 elements | 6,450.0 | 3,995.0 | 1.61× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 715.5 | 443.0 | 1.62× faster |
| Output reuse: equal **Below 2.0×** | 512 × 3, float64 | 896.5 | 554.7 | 1.62× faster |
| fmax | 1,024 elements | 965.2 | 597.0 | 1.62× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 6,352.4 | 3,928.6 | 1.62× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 770.0 | 476.0 | 1.62× faster |
| stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 10,137.5 | 6,262.5 | 1.62× faster |
| in-place true divide | 1,024 elements | 1,699.9 | 1,049.9 | 1.62× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 20,950.0 | 12,933.3 | 1.62× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 4,885.7 | 3,014.3 | 1.62× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 799.5 | 493.0 | 1.62× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 800.0 | 493.0 | 1.62× faster |
| Output reuse: less **Below 2.0×** | 512 × 3, float64 | 887.3 | 546.8 | 1.62× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 795.5 | 490.0 | 1.62× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 798.0 | 491.5 | 1.62× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 19,916.6 | 12,266.6 | 1.62× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 10,575.0 | 6,512.5 | 1.62× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 791.0 | 487.0 | 1.62× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 2,400.0 | 1.62× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 8,116.7 | 4,991.7 | 1.63× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 13,330.0 | 8,192.5 | 1.63× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 9,695.2 | 5,957.1 | 1.63× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,792.5 | 1,715.0 | 1.63× faster |
| less equal | 1,024 elements | 695.4 | 426.6 | 1.63× faster |
| fmin.different | 1,024 elements | 952.0 | 584.0 | 1.63× faster |
| greater equal | 1,024 elements | 695.6 | 426.7 | 1.63× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 807.5 | 495.0 | 1.63× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 933.0 | 571.5 | 1.63× faster |
| square | 3 elements | 444.3 | 271.8 | 1.63× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed bool input and stepped output | 18,183.0 | 11,115.3 | 1.64× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 12,754.5 | 7,781.8 | 1.64× faster |
| arange: fractional step | 576 elements | 798.7 | 487.3 | 1.64× faster |
| greater | 1,024 elements | 706.6 | 430.9 | 1.64× faster |
| true divide | 1,024 elements | 982.7 | 599.2 | 1.64× faster |
| Contour: add tuple in-place | 31 × 3, float64 | 1,561.5 | 952.0 | 1.64× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 7,600.0 | 4,633.3 | 1.64× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 86,833.3 | 52,933.3 | 1.64× faster |
| stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 8,263.6 | 5,036.4 | 1.64× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 837.0 | 510.0 | 1.64× faster |
| count nonzero | 1,024 elements | 1,143.8 | 696.7 | 1.64× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 66,266.6 | 40,366.6 | 1.64× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 10,712.5 | 6,525.0 | 1.64× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 16,527.3 | 10,063.6 | 1.64× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 9,857.1 | 5,990.5 | 1.65× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,950.0 | 2,400.0 | 1.65× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 13,401.5 | 8,142.5 | 1.65× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 66,400.0 | 40,333.3 | 1.65× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 849.9 | 1.65× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 9,833.4 | 5,966.7 | 1.65× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 22,329.5 | 13,504.5 | 1.65× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,095.5 | 662.5 | 1.65× faster |
| Contour: add tuple in-place | 32 × 3, float64 | 1,580.0 | 955.5 | 1.65× faster |
| arange: descending float | 576 elements | 825.8 | 499.3 | 1.65× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 9,262.5 | 5,600.0 | 1.65× faster |
| Output reuse: square **Below 2.0×** | 8 × 3, float64 | 396.5 | 239.5 | 1.66× faster |
| divide | 1,024 elements | 990.2 | 598.1 | 1.66× faster |
| Output reuse: nanmax across strided rows **Below 2.0×** | 512 × 64, float64, step -1 | 86,572.0 | 52,287.0 | 1.66× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,912.5 | 1,154.5 | 1.66× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 2,846.5 | 1,718.0 | 1.66× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 121,182.0 | 73,048.0 | 1.66× faster |
| stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 8,009.1 | 4,827.3 | 1.66× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 12,854.6 | 7,745.5 | 1.66× faster |
| Output reuse: nanmin across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 84,450.0 | 50,876.0 | 1.66× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 10,800.0 | 6,500.0 | 1.66× faster |
| not equal | 1,024 elements | 715.7 | 430.6 | 1.66× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 10,200.0 | 6,133.4 | 1.66× faster |
| equal | 1,024 elements | 705.9 | 424.1 | 1.66× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,500.1 | 900.1 | 1.67× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 896.8 | 537.8 | 1.67× faster |
| 2D subtract with broadcast output **Below 2.0×** | 8 × 3, int64/int64, contiguous | 1,036.7 | 621.5 | 1.67× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 11,752.8 | 7,042.8 | 1.67× faster |
| stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 10,100.0 | 6,050.0 | 1.67× faster |
| Array method: astype | 3 elements | 374.4 | 224.1 | 1.67× faster |
| Contour: add tuple in-place | 40 × 2, float64 | 1,548.5 | 924.0 | 1.68× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 16,381.8 | 9,763.6 | 1.68× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 85,300.0 | 50,800.0 | 1.68× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 9,300.0 | 5,537.5 | 1.68× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 11,212.5 | 6,675.0 | 1.68× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 121,781.3 | 72,462.0 | 1.68× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,046.5 | 622.5 | 1.68× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 4,795.2 | 2,852.4 | 1.68× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 4,861.9 | 2,890.5 | 1.68× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 4,510.5 | 2,680.7 | 1.68× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 84,133.4 | 49,966.7 | 1.68× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 764.5 | 454.0 | 1.68× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 25,287.5 | 15,012.5 | 1.68× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,076.2 | 1,823.8 | 1.69× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 10,425.0 | 6,175.0 | 1.69× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 25,325.0 | 14,987.5 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,194.9 | 1,890.6 | 1.69× faster |
| Contour: add tuple in-place | 36 × 2, float64 | 1,535.5 | 907.5 | 1.69× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 10,537.5 | 6,212.5 | 1.70× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 7,041.7 | 4,150.0 | 1.70× faster |
| Output reuse: matmul **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 1,584.5 | 933.8 | 1.70× faster |
| Contour: add tuple in-place | 48 × 2, float64 | 1,604.5 | 945.5 | 1.70× faster |
| hstack: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 14,421.5 | 8,494.0 | 1.70× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 8,041.7 | 4,733.3 | 1.70× faster |
| zeros | 3 elements | 205.8 | 121.1 | 1.70× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,400.0 | 2,000.0 | 1.70× faster |
| empty | 3 elements | 197.1 | 115.9 | 1.70× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 10,250.0 | 6,025.0 | 1.70× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 340,104.2 | 199,907.5 | 1.70× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 6,012.5 | 3,525.0 | 1.71× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 13,350.0 | 7,825.0 | 1.71× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 11,738.2 | 6,878.8 | 1.71× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 10,866.7 | 6,366.7 | 1.71× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,039.5 | 609.0 | 1.71× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 11,100.0 | 6,499.9 | 1.71× faster |
| squared length | 16,384 values, stepped bool | 9,750.5 | 5,707.3 | 1.71× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 10,200.0 | 5,962.5 | 1.71× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,576.2 | 1,504.8 | 1.71× faster |
| integer equal | 1,024 elements, int64 | 778.6 | 454.4 | 1.71× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 18,310.0 | 10,687.0 | 1.71× faster |
| Contour: add tuple in-place | 47 × 2, float64 | 1,617.0 | 943.5 | 1.71× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 377,356.5 | 220,160.0 | 1.71× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 4,857.1 | 2,833.3 | 1.71× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 377,699.0 | 220,279.2 | 1.71× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 839.5 | 489.5 | 1.72× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 809.0 | 471.5 | 1.72× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 **Below 2.0×** | 576 × 3 | 4,554.4 | 2,652.6 | 1.72× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 18,419.5 | 10,721.5 | 1.72× faster |
| Output reuse: vecdot **Below 2.0×** | 8 × 3, float64 | 1,037.7 | 604.0 | 1.72× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 15,646.3 | 9,092.5 | 1.72× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,360.0 | 790.0 | 1.72× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 5,214.3 | 3,028.6 | 1.72× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 4,790.0 | 2,780.0 | 1.72× faster |
| Output reuse: nanmin across strided rows **Below 2.0×** | 512 × 64, float64, step -1 | 89,503.0 | 51,939.5 | 1.72× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 851.5 | 494.0 | 1.72× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 512 × 17 | 4,027.3 | 2,336.3 | 1.72× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,323.8 | 768.0 | 1.72× faster |
| stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 4,327.3 | 2,509.1 | 1.72× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,043.0 | 604.0 | 1.73× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 10,687.5 | 6,187.5 | 1.73× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 7,141.7 | 4,133.3 | 1.73× faster |
| arange | 1,024 elements | 728.3 | 421.3 | 1.73× faster |
| integer operator.equal | 1,024 elements, int64 | 838.1 | 484.6 | 1.73× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 377,474.7 | 218,268.7 | 1.73× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 377,093.5 | 217,895.5 | 1.73× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 12,790.9 | 7,390.9 | 1.73× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 785.0 | 453.5 | 1.73× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 5,014.3 | 2,895.2 | 1.73× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,095.3 | 2,364.5 | 1.73× faster |
| Contour: isfinite all | 10,000 elements | 3,215.0 | 1,855.0 | 1.73× faster |
| 2D reflected true division | 48 × 64 int64, reversed, scalar 17 | 5,200.0 | 3,000.0 | 1.73× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 794.0 | 458.0 | 1.73× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 10,975.0 | 6,325.0 | 1.74× faster |
| logical xor | 1,024 elements | 1,974.8 | 1,137.9 | 1.74× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 17,145.9 | 9,873.9 | 1.74× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 836.0 | 481.0 | 1.74× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 6,501.0 | 3,737.0 | 1.74× faster |
| Output reuse: positive **Below 2.0×** | 8 × 3, float64 | 457.3 | 262.7 | 1.74× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 804.0 | 462.0 | 1.74× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,085.5 | 2,347.7 | 1.74× faster |
| Arguments: add output broadcast **Below 2.0×** | 8 × 3, float64 | 1,407.2 | 808.5 | 1.74× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 4,957.1 | 2,847.6 | 1.74× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 809.5 | 465.0 | 1.74× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,113.5 | 639.5 | 1.74× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 744.5 | 427.5 | 1.74× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 12,809.1 | 7,354.5 | 1.74× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 512 × 3 × 3 | 5,042.9 | 2,895.2 | 1.74× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 20,966.6 | 12,033.3 | 1.74× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 2,094.7 | 1,200.5 | 1.74× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 1,079.7 | 618.7 | 1.74× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 6,058.3 | 3,470.8 | 1.75× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 800.5 | 458.5 | 1.75× faster |
| integer not equal | 1,024 elements, int64 | 795.6 | 455.5 | 1.75× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 16,195.2 | 9,267.2 | 1.75× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 817.0 | 467.0 | 1.75× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 2,800.0 | 1,600.0 | 1.75× faster |
| in-place floor divide | 1,024 elements | 2,100.1 | 1,200.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,491.8 | 852.0 | 1.75× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 13,900.0 | 7,936.4 | 1.75× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 512 × 17 | 3,936.4 | 2,245.4 | 1.75× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,363.6 | 8,190.9 | 1.75× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 6,555.5 | 3,733.5 | 1.76× faster |
| nvarray | 3 elements | 210.7 | 119.8 | 1.76× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,094.9 | 3,462.9 | 1.76× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 13,809.1 | 7,836.4 | 1.76× faster |
| ptp | 1,024 elements | 3,052.2 | 1,730.0 | 1.76× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 13,827.3 | 7,836.4 | 1.76× faster |
| isfinite | 3 elements | 445.0 | 252.0 | 1.77× faster |
| integer less | 1,024 elements, int64 | 805.4 | 455.8 | 1.77× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 512 × 3 × 3 | 5,176.2 | 2,928.6 | 1.77× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 9, float64 | 443,346.0 | 250,682.0 | 1.77× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 428,927.8 | 242,360.2 | 1.77× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 54,900.1 | 30,999.9 | 1.77× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 5,214.3 | 2,942.9 | 1.77× faster |
| integer greater equal | 1,024 elements, int64 | 825.2 | 465.7 | 1.77× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 300,740.0 | 169,640.0 | 1.77× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,335.2 | 752.7 | 1.77× faster |
| hypot | 3 elements | 422.2 | 238.0 | 1.77× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 13,912.5 | 7,837.5 | 1.78× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 6,302.2 | 3,549.7 | 1.78× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 5,300.0 | 2,983.3 | 1.78× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 424,366.5 | 238,834.7 | 1.78× faster |
| Arguments: add output broadcast **Below 2.0×** | 512 × 3, float64 | 2,760.0 | 1,550.0 | 1.78× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 13,836.4 | 7,763.6 | 1.78× faster |
| vecdot | 1,024 elements | 1,079.0 | 605.3 | 1.78× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,362.5 | 1,325.0 | 1.78× faster |
| integer greater | 1,024 elements, int64 | 813.5 | 456.0 | 1.78× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 8,333.3 | 4,666.7 | 1.79× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 1,121.8 | 628.0 | 1.79× faster |
| arcsinh | 3 elements | 499.5 | 278.8 | 1.79× faster |
| integer less equal | 1,024 elements, int64 | 832.2 | 464.4 | 1.79× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 803.5 | 448.0 | 1.79× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 512 × 3 × 3 | 5,295.2 | 2,952.4 | 1.79× faster |
| isscalar | 3 elements | 681.3 | 379.3 | 1.80× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 58,400.0 | 32,500.0 | 1.80× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 9, float64 | 460,640.0 | 256,108.0 | 1.80× faster |
| squared length | 128 values, stepped bool | 371.5 | 206.5 | 1.80× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 **Below 2.0×** | 4,097 elements | 6,141.7 | 3,412.5 | 1.80× faster |
| sin out **Below 2.0×** | 8 elements | 450.0 | 250.0 | 1.80× faster |
| isscalar | 1,024 elements | 680.2 | 377.5 | 1.80× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 4,065.6 | 2,255.4 | 1.80× faster |
| Output reuse: isinf **Below 2.0×** | 8 × 3, float64 | 406.0 | 225.0 | 1.80× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/int64, contiguous | 1,078.1 | 596.9 | 1.81× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 454,771.0 | 251,739.3 | 1.81× faster |
| size | 1,024 elements | 301.0 | 166.5 | 1.81× faster |
| zeros | 1,024 elements | 345.6 | 191.2 | 1.81× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 454,154.3 | 251,105.0 | 1.81× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 20,816.7 | 11,500.0 | 1.81× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 512 × 3 × 3 | 4,985.7 | 2,752.4 | 1.81× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 3,925.8 | 2,165.6 | 1.81× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 **Below 2.0×** | 4,097 elements | 6,195.8 | 3,416.7 | 1.81× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 7,800.1 | 4,300.1 | 1.81× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 7,333.3 | 4,041.7 | 1.81× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 772.7 | 425.8 | 1.82× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,515.6 | 834.4 | 1.82× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 5,280.1 | 2,905.5 | 1.82× faster |
| integer abs | 1,024 elements, int64 | 1,016.5 | 559.3 | 1.82× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 39,573.5 | 21,755.0 | 1.82× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 512 × 3 × 3 | 5,052.4 | 2,776.2 | 1.82× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 2,585.0 | 1,420.0 | 1.82× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 512 × 3 × 3 | 5,042.9 | 2,766.7 | 1.82× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 6,300.0 | 3,454.2 | 1.82× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 14,063.6 | 7,709.1 | 1.82× faster |
| arange: float dtype | 576 elements | 771.0 | 422.5 | 1.82× faster |
| 2D reflected true division | 48 × 64 int64, contiguous, scalar 17 | 5,299.9 | 2,899.9 | 1.83× faster |
| integer multiply | 1,024 elements, int64 | 1,021.7 | 558.8 | 1.83× faster |
| sinh | 3 elements | 471.5 | 257.7 | 1.83× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,088.7 | 2,231.6 | 1.83× faster |
| Array protocol: reversed | 1,024 int64 elements | 28,469.0 | 15,533.5 | 1.83× faster |
| Output reuse: logical not **Below 2.0×** | 8 × 3, float64 | 422.0 | 230.3 | 1.83× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 944.0 | 515.0 | 1.83× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 7,529.2 | 4,104.2 | 1.83× faster |
| Output reuse: isfinite **Below 2.0×** | 8 × 3, float64 | 402.8 | 219.3 | 1.84× faster |
| Arguments: divmod partial out **Below 2.0×** | 8 × 3, float64 | 1,760.3 | 957.8 | 1.84× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 7,429.2 | 4,041.7 | 1.84× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 6,166.7 | 3,354.2 | 1.84× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 **Below 2.0×** | 4,097 elements | 6,229.2 | 3,387.5 | 1.84× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,525.4 | 1,914.1 | 1.84× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 305,820.0 | 166,040.0 | 1.84× faster |
| Output reuse: isnan **Below 2.0×** | 8 × 3, float64 | 405.2 | 220.0 | 1.84× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 6,237.5 | 3,383.3 | 1.84× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 73,545.2 | 39,877.0 | 1.84× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 13,625.0 | 7,387.5 | 1.84× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 1,067.5 | 578.7 | 1.84× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 13,612.5 | 7,375.0 | 1.85× faster |
| size | 3 elements | 290.8 | 157.5 | 1.85× faster |
| Output reuse: signbit **Below 2.0×** | 8 × 3, float64 | 396.0 | 214.5 | 1.85× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 6,093.5 | 3,300.0 | 1.85× faster |
| determinant | 32 × 32 | 10,570.0 | 5,721.9 | 1.85× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 9,073.0 | 4,909.3 | 1.85× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 797.5 | 431.5 | 1.85× faster |
| exp | 3 elements | 470.5 | 254.5 | 1.85× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 7,583.3 | 4,100.0 | 1.85× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 143,266.7 | 77,366.7 | 1.85× faster |
| Output reuse: rint **Below 2.0×** | 8 × 3, float64 | 388.5 | 209.7 | 1.85× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 6,012.5 | 3,245.8 | 1.85× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 962,280.0 | 519,460.0 | 1.85× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,116.5 | 602.5 | 1.85× faster |
| Arguments: unravel index order | 8 coordinates, F order | 1,271.3 | 685.7 | 1.85× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 73,574.2 | 39,631.5 | 1.86× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,299.9 | 700.1 | 1.86× faster |
| Output reuse: sqrt **Below 2.0×** | 8 × 3, float64 | 454.5 | 244.8 | 1.86× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 5,450.0 | 2,933.4 | 1.86× faster |
| Output reuse: fabs **Below 2.0×** | 8 × 3, float64 | 428.8 | 230.8 | 1.86× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,357.0 | 730.1 | 1.86× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 917.5 | 493.5 | 1.86× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 906.5 | 487.5 | 1.86× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,110.0 | 2,210.0 | 1.86× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 3,937.1 | 2,116.8 | 1.86× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 512 × 3 × 3 | 5,076.2 | 2,728.6 | 1.86× faster |
| arcsin | 3 elements | 469.7 | 252.0 | 1.86× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,291.1 | 3,374.7 | 1.86× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,559.4 | 1,908.2 | 1.87× faster |
| arctan | 3 elements | 448.2 | 240.2 | 1.87× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 683.5 | 366.0 | 1.87× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 512 × 3 × 3 | 5,161.9 | 2,761.9 | 1.87× faster |
| Output reuse: abs **Below 2.0×** | 8 × 3, float64 | 463.5 | 247.5 | 1.87× faster |
| Output reuse: sign **Below 2.0×** | 8 × 3, float64 | 456.3 | 243.5 | 1.87× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 922.0 | 492.0 | 1.87× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 140,166.6 | 74,733.4 | 1.88× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 684.7 | 365.0 | 1.88× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 399,420.0 | 212,620.0 | 1.88× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,563.7 | 1,894.5 | 1.88× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 883.5 | 469.5 | 1.88× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,534.4 | 1,877.7 | 1.88× faster |
| linalg.det | 32 × 32 | 10,807.0 | 5,740.7 | 1.88× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 6,479.2 | 3,441.7 | 1.88× faster |
| log2 | 3 elements | 477.3 | 253.5 | 1.88× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 6,495.8 | 3,450.0 | 1.88× faster |
| Arguments: astype dtype | 8 × 3, float64 | 427.5 | 227.0 | 1.88× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,361.7 | 723.0 | 1.88× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 877.0 | 465.0 | 1.89× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 908.5 | 481.5 | 1.89× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 304,660.0 | 161,300.0 | 1.89× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,700.1 | 899.9 | 1.89× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,700.1 | 899.9 | 1.89× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,698.0 | 1,956.6 | 1.89× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 748.5 | 396.0 | 1.89× faster |
| Output reuse: negative **Below 2.0×** | 8 × 3, float64 | 465.0 | 246.0 | 1.89× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 791.5 | 418.5 | 1.89× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 674.3 | 356.3 | 1.89× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 972,620.0 | 513,820.0 | 1.89× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 4,097 × 3 × 9 | 113,833.4 | 60,133.3 | 1.89× faster |
| Output reuse: positive **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 1,111.8 | 587.3 | 1.89× faster |
| Array protocol: iter | 1,024 int64 elements | 29,173.5 | 15,405.0 | 1.89× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,250.0 | 660.0 | 1.89× faster |
| empty | 1,024 elements | 242.3 | 127.9 | 1.89× faster |
| clip | 64 × 64, int64, broadcast array bounds | 11,754.3 | 6,204.7 | 1.89× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 304,420.0 | 160,680.0 | 1.89× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 6,901.0 | 3,642.0 | 1.89× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 889.5 | 469.0 | 1.90× faster |
| Output reuse: isnan **Below 2.0×** | 512 × 3, float64 | 638.5 | 336.3 | 1.90× faster |
| expm1 | 3 elements | 457.3 | 240.7 | 1.90× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,990.9 | 7,890.9 | 1.90× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,491.8 | 1,837.5 | 1.90× faster |
| Output reuse: trunc **Below 2.0×** | 8 × 3, float64 | 400.7 | 210.7 | 1.90× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 796.0 | 418.5 | 1.90× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 945.5 | 497.0 | 1.90× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 4,212.5 | 2,212.5 | 1.90× faster |
| Output reuse: invert **Below 2.0×** | 8 × 3, int64 | 413.7 | 217.0 | 1.91× faster |
| log1p | 3 elements | 467.8 | 245.3 | 1.91× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 678.5 | 355.7 | 1.91× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 785.5 | 411.5 | 1.91× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 4,200.0 | 2,200.0 | 1.91× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 711.0 | 372.0 | 1.91× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 4,015.0 | 2,100.0 | 1.91× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 15,445.5 | 8,072.7 | 1.91× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 870.0 | 454.5 | 1.91× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 49,277.5 | 25,695.0 | 1.92× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 6,765.0 | 3,525.8 | 1.92× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 49,355.0 | 25,715.5 | 1.92× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 9,912.5 | 5,162.5 | 1.92× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 6,782.0 | 3,531.5 | 1.92× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 3,600.0 | 1,874.2 | 1.92× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,368.0 | 712.1 | 1.92× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 691.0 | 359.5 | 1.92× faster |
| log | 3 elements | 462.7 | 240.7 | 1.92× faster |
| Arguments: sort axis | 512 × 3, float64 | 35,735.0 | 18,585.0 | 1.92× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,670.3 | 1,907.8 | 1.92× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 4,568.4 | 2,374.2 | 1.92× faster |
| Output reuse: negative **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 1,037.8 | 539.3 | 1.92× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 5,379.3 | 2,794.1 | 1.93× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 3,589.5 | 1,864.1 | 1.93× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,383.3 | 1,237.5 | 1.93× faster |
| integer absolute | 1,024 elements, int64 | 1,077.6 | 559.4 | 1.93× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 21,133.3 | 10,966.7 | 1.93× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 **Below 2.0×** | 4,097 elements | 6,962.5 | 3,612.5 | 1.93× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 144,500.1 | 74,966.7 | 1.93× faster |
| Output reuse: floor **Below 2.0×** | 8 × 3, float64 | 399.0 | 206.8 | 1.93× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 8,350.0 | 4,325.0 | 1.93× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 3,716.8 | 1,925.0 | 1.93× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 7,727.3 | 4,000.0 | 1.93× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,576.2 | 1,333.3 | 1.93× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 1,042.5 | 539.5 | 1.93× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 5,766.7 | 2,983.3 | 1.93× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 972.5 | 503.0 | 1.93× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 6,186.5 | 3,197.5 | 1.93× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 7,175.0 | 3,708.3 | 1.93× faster |
| Output reuse: ceil **Below 2.0×** | 8 × 3, float64 | 402.0 | 207.8 | 1.94× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 7,308.3 | 3,775.0 | 1.94× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 20,966.7 | 10,816.7 | 1.94× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 10,225.0 | 5,275.0 | 1.94× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 15,354.5 | 7,918.2 | 1.94× faster |
| integer operator.less equal | 1,024 elements, int64 | 892.0 | 460.0 | 1.94× faster |
| nvarray | 1,024 elements | 330.8 | 170.6 | 1.94× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 21,016.7 | 10,833.3 | 1.94× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,557.8 | 1,832.4 | 1.94× faster |
| Output reuse: cumsum **Below 2.0×** | 512 × 32, float64, reversed, flattened | 42,418.8 | 21,845.5 | 1.94× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 771.0 | 397.0 | 1.94× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 **Below 2.0×** | 4,097 elements | 7,025.0 | 3,616.7 | 1.94× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,400.0 | 1,750.1 | 1.94× faster |
| count nonzero | 3 elements | 374.0 | 192.5 | 1.94× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 8,940.2 | 4,600.8 | 1.94× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 6,891.7 | 3,541.7 | 1.95× faster |
| integer operator.less | 1,024 elements, int64 | 868.9 | 446.5 | 1.95× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,309.1 | 3,754.5 | 1.95× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 1,073.7 | 551.2 | 1.95× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 8,928.8 | 4,581.2 | 1.95× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 4,481.2 | 2,299.2 | 1.95× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 7,308.3 | 3,741.7 | 1.95× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 990.0 | 506.0 | 1.96× faster |
| integer operator.not equal | 1,024 elements, int64 | 881.7 | 450.5 | 1.96× faster |
| integer operator.greater | 1,024 elements, int64 | 883.1 | 451.2 | 1.96× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,450.0 | 2,783.3 | 1.96× faster |
| maximum | 1,024 elements | 770.6 | 393.5 | 1.96× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,187.5 | 2,137.5 | 1.96× faster |
| Arguments: bincount minlength | 8 elements | 507.5 | 259.0 | 1.96× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed bool input and stepped output | 1,105.0 | 563.5 | 1.96× faster |
| positive | 1,024 elements | 767.9 | 391.4 | 1.96× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 1,025.5 | 522.5 | 1.96× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 3,240.5 | 1,651.0 | 1.96× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 3,723.8 | 1,896.9 | 1.96× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 41,500.0 | 21,133.3 | 1.96× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 985.5 | 501.5 | 1.97× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 10,450.0 | 5,312.5 | 1.97× faster |
| integer operator.greater equal | 1,024 elements, int64 | 906.1 | 460.5 | 1.97× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 15,745.4 | 8,000.0 | 1.97× faster |
| sort | 1,024 elements, non-monotonic, repeated | 23,340.3 | 11,846.0 | 1.97× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 767.0 | 389.0 | 1.97× faster |
| log10 | 3 elements | 479.5 | 242.7 | 1.98× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 13,576.5 | 6,872.5 | 1.98× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,773.0 | 3,427.5 | 1.98× faster |
| signbit | 1,024 elements | 745.0 | 377.0 | 1.98× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 888.0 | 448.8 | 1.98× faster |
| where(condition): 1d | 512 elements | 1,880.0 | 950.0 | 1.98× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,361.3 | 687.9 | 1.98× faster |
| concatenate | 3 elements | 795.2 | 401.7 | 1.98× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 3,725.0 | 1,880.9 | 1.98× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 488,564.7 | 246,431.5 | 1.98× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 4,547.7 | 2,292.2 | 1.98× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,299.2 | 654.3 | 1.99× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 838.5 | 422.0 | 1.99× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 1,060.5 | 533.6 | 1.99× faster |
| Arguments: unique equal nan | 512 elements | 15,495.0 | 7,795.0 | 1.99× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 7,191.7 | 3,616.7 | 1.99× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 822.0 | 413.0 | 1.99× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 935.5 | 470.0 | 1.99× faster |
| frombuffer | 1,024 elements | 318.5 | 160.0 | 1.99× faster |
| integer mod | 3 elements, int64 | 445.8 | 223.7 | 1.99× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 4,097 × 9 | 41,133.3 | 20,633.4 | 1.99× faster |
| frombuffer.writable | 1,024 elements | 321.5 | 161.2 | 1.99× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,516.7 | 2,766.6 | 1.99× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 3,685.9 | 1,848.0 | 1.99× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 10,475.0 | 5,250.0 | 2.00× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 139,633.3 | 69,966.6 | 2.00× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 855.5 | 428.5 | 2.00× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,822.5 | 3,412.7 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.1 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,200.0 | 1,100.1 | 2.00× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 3,400.0 | 1,700.1 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| in-place multiply | 1,024 elements | 1,600.0 | 800.0 | 2.00× faster |
| frombuffer.writable | 3 elements | 308.0 | 154.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,500.1 | 749.9 | 2.00× faster |
| Output reuse: assign bool to bool | 576 elements | 595.0 | 297.3 | 2.00× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 803,826.7 | 401,465.5 | 2.00× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 499,711.0 | 249,539.0 | 2.00× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 6,137.5 | 3,062.5 | 2.00× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 883.0 | 440.5 | 2.00× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 10,200.0 | 5,087.5 | 2.00× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 7,141.7 | 3,558.3 | 2.01× faster |
| minimum | 1,024 elements | 787.4 | 392.3 | 2.01× faster |
| integer remainder | 3 elements, int64 | 447.6 | 223.0 | 2.01× faster |
| dot | 1,024 elements | 806.3 | 401.0 | 2.01× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,150.0 | 1,566.7 | 2.01× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 37,337.5 | 18,562.5 | 2.01× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,275.0 | 2,125.0 | 2.01× faster |
| Output reuse: ceil | 512 × 3, float64 | 786.8 | 391.0 | 2.01× faster |
| copysign | 3 elements | 493.5 | 245.3 | 2.01× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 41,333.3 | 20,533.3 | 2.01× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 8,641.7 | 4,291.7 | 2.01× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 8,041.7 | 3,991.7 | 2.01× faster |
| Contour: fill rows | 40 × 2, float64 | 699.5 | 347.0 | 2.02× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,426,140.0 | 1,699,220.0 | 2.02× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 949.2 | 470.5 | 2.02× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 861.5 | 427.0 | 2.02× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 846.5 | 419.5 | 2.02× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 58,133.3 | 28,800.0 | 2.02× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,046.9 | 518.0 | 2.02× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 4,097 × 9 | 41,366.6 | 20,466.7 | 2.02× faster |
| fabs | 3 elements | 444.5 | 219.7 | 2.02× faster |
| Arguments: empty like shape | 8 × 3, float64 | 453.2 | 223.7 | 2.03× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,476,960.0 | 1,716,360.0 | 2.03× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 800,376.2 | 395,089.7 | 2.03× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 22,977.5 | 11,334.0 | 2.03× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 41,833.4 | 20,633.3 | 2.03× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 37,762.5 | 18,612.5 | 2.03× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 806.5 | 397.5 | 2.03× faster |
| mod | 3 elements | 452.8 | 223.1 | 2.03× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 428,579.8 | 211,025.5 | 2.03× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,532.0 | 2,231.3 | 2.03× faster |
| Contour: column slice add | 40 × 2, float64 | 1,039.0 | 511.0 | 2.03× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 8,008.3 | 3,937.5 | 2.03× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 862.5 | 424.0 | 2.03× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 609.5 | 299.5 | 2.04× faster |
| floor divide | 3 elements | 453.4 | 222.8 | 2.04× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 835.5 | 410.5 | 2.04× faster |
| empty like | 3 elements | 354.3 | 174.0 | 2.04× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,056.3 | 518.8 | 2.04× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,826.6 | 1,879.3 | 2.04× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 137,933.3 | 67,733.4 | 2.04× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 3,258.3 | 1,600.0 | 2.04× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 627.2 | 308.0 | 2.04× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 917.5 | 450.5 | 2.04× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 860.5 | 422.5 | 2.04× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 4,766.7 | 2,340.4 | 2.04× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 10,262.5 | 5,037.5 | 2.04× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 894.5 | 439.0 | 2.04× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 7,263.6 | 3,563.6 | 2.04× faster |
| remainder | 3 elements | 449.8 | 220.6 | 2.04× faster |
| Output reuse: assign int to bool | 576 elements | 606.3 | 297.2 | 2.04× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 4,097 × 9 | 42,633.3 | 20,900.0 | 2.04× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 641.0 | 314.1 | 2.04× faster |
| Column-major output: not equal | 99 × 331, float64, transposed | 8,145.4 | 3,990.8 | 2.04× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 851.5 | 417.0 | 2.04× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 8,101.0 | 3,967.2 | 2.04× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 1,445,494.5 | 706,774.8 | 2.05× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,432,340.0 | 1,677,540.0 | 2.05× faster |
| where(condition): 2d | 512 × 2 | 5,955.0 | 2,910.0 | 2.05× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 835.0 | 408.0 | 2.05× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 1,916.7 | 936.3 | 2.05× faster |
| integer floor divide | 3 elements, int64 | 462.1 | 225.6 | 2.05× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 109,966.6 | 53,666.7 | 2.05× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 1,461,654.3 | 713,166.0 | 2.05× faster |
| Output reuse: assign float to bool | 576 elements | 609.5 | 297.3 | 2.05× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 846.0 | 412.5 | 2.05× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 22,300.0 | 10,866.7 | 2.05× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 749.0 | 364.5 | 2.05× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 8,136.5 | 3,959.0 | 2.06× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 24,888.0 | 12,107.2 | 2.06× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 1,445,936.8 | 703,107.0 | 2.06× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 802,440.0 | 390,159.2 | 2.06× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,531.6 | 2,202.3 | 2.06× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 934.5 | 454.0 | 2.06× faster |
| Column-major output: less | 99 × 331, float64, transposed | 8,261.9 | 4,013.8 | 2.06× faster |
| fmax | 3 elements | 527.0 | 256.0 | 2.06× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 10,500.0 | 5,100.0 | 2.06× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 871.5 | 423.0 | 2.06× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 936.5 | 454.5 | 2.06× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 8,318.2 | 4,036.4 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,470.3 | 2,169.1 | 2.06× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 801.0 | 388.5 | 2.06× faster |
| Output reuse: abs | 512 × 3, float64 | 961.3 | 466.0 | 2.06× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 7,391.7 | 3,583.3 | 2.06× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 394.3 | 191.0 | 2.06× faster |
| Output reuse: negative | 512 × 3, float64 | 908.2 | 440.0 | 2.06× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,157.4 | 3,464.8 | 2.07× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 941.3 | 455.5 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 4,077.7 | 1,973.0 | 2.07× faster |
| Output reuse: floor | 512 × 3, float64 | 797.5 | 385.5 | 2.07× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 67,066.6 | 32,400.0 | 2.07× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 8,058.3 | 3,891.7 | 2.07× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,050.8 | 507.4 | 2.07× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,129.9 | 545.6 | 2.07× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 10,650.0 | 5,137.5 | 2.07× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,081.7 | 521.8 | 2.07× faster |
| fmin | 3 elements | 534.0 | 257.5 | 2.07× faster |
| arccos | 3 elements | 388.3 | 187.2 | 2.07× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,616.8 | 2,226.2 | 2.07× faster |
| Arguments: repeat counts | 8 × 3, float64 | 1,086.2 | 523.7 | 2.07× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 27,545.5 | 13,281.0 | 2.07× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 116,866.7 | 56,300.0 | 2.08× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 793.0 | 382.0 | 2.08× faster |
| Output reuse: logical or: rank 2, same shape, right | 2,048 × 3, bool | 598.0 | 288.0 | 2.08× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 4,097 × 3 × 9 | 112,066.7 | 53,966.7 | 2.08× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 931.5 | 448.5 | 2.08× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 7,512.5 | 3,616.7 | 2.08× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 917.0 | 441.0 | 2.08× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 16,700.0 | 8,028.6 | 2.08× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 7,958.3 | 3,825.0 | 2.08× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,048.4 | 503.9 | 2.08× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 760.0 | 365.0 | 2.08× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 500.0 | 240.0 | 2.08× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,046.5 | 502.0 | 2.08× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 810.0 | 388.5 | 2.08× faster |
| result type | 3 elements | 227.1 | 108.9 | 2.08× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 64,500.1 | 30,933.3 | 2.09× faster |
| result type | 1,024 elements | 226.7 | 108.7 | 2.09× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 2,299.9 | 2.09× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 792,275.7 | 379,608.0 | 2.09× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 140,133.3 | 67,100.0 | 2.09× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,440.2 | 2,124.6 | 2.09× faster |
| Output reuse: logical xor: rank 2, same shape, right | 2,048 × 3, bool | 594.0 | 284.0 | 2.09× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,043.8 | 498.8 | 2.09× faster |
| Output reuse: assign bool to float | 576 elements | 663.5 | 316.7 | 2.09× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,438,140.0 | 1,641,040.0 | 2.10× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 58,733.4 | 28,033.4 | 2.10× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 841.5 | 401.5 | 2.10× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 425,760.3 | 203,083.8 | 2.10× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 109,933.3 | 52,433.4 | 2.10× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 818.5 | 390.0 | 2.10× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 426,580.0 | 203,180.0 | 2.10× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 817.0 | 389.0 | 2.10× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 66,933.4 | 31,866.7 | 2.10× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,789.0 | 3,707.8 | 2.10× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,021.1 | 485.9 | 2.10× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 425,839.0 | 202,621.5 | 2.10× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,456.3 | 2,120.3 | 2.10× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,083.3 | 1,466.7 | 2.10× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 427,528.5 | 203,323.5 | 2.10× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 65,633.3 | 31,200.0 | 2.10× faster |
| Output reuse: logical and: rank 2, same shape, right | 2,048 × 3, bool | 606.0 | 288.0 | 2.10× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 66,933.4 | 31,799.9 | 2.10× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 66,733.4 | 31,700.0 | 2.11× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 5,147.4 | 2,443.9 | 2.11× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,970.0 | 1,410.0 | 2.11× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 817.5 | 388.0 | 2.11× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 65,100.0 | 30,866.7 | 2.11× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 920.3 | 436.3 | 2.11× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 961.0 | 455.5 | 2.11× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 64,866.7 | 30,733.3 | 2.11× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 7,512.5 | 3,558.3 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,070.7 | 1,453.9 | 2.11× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 8,497.1 | 4,022.8 | 2.11× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 7,437.5 | 3,520.8 | 2.11× faster |
| ravel multi index | 1,024 elements | 6,343.2 | 3,002.8 | 2.11× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,066.4 | 504.7 | 2.11× faster |
| Column-major output: less | 128 × 256, float64, transposed | 8,523.6 | 4,033.5 | 2.11× faster |
| Output reuse: logical or: rank 2, same shape, left | 2,048 × 3, bool | 596.0 | 282.0 | 2.11× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,823.2 | 3,701.5 | 2.11× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 6,200.0 | 2,933.4 | 2.11× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 7,566.7 | 3,579.2 | 2.11× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 7,399.9 | 3,500.0 | 2.11× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 1,429,337.8 | 675,474.5 | 2.12× faster |
| Contour: isfinite all | 4,096 elements | 2,085.4 | 985.4 | 2.12× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 66,466.7 | 31,400.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,915.2 | 1,375.8 | 2.12× faster |
| Output reuse: logical and: rank 2, same shape, left | 2,048 × 3, bool | 598.0 | 282.0 | 2.12× faster |
| Output reuse: assign float to float | 576 elements | 642.7 | 303.0 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,279.3 | 2,488.7 | 2.12× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 27,777.5 | 13,087.5 | 2.12× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,445.7 | 2,565.6 | 2.12× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 6,197.3 | 2,914.7 | 2.13× faster |
| trunc | 1,024 elements | 765.2 | 359.8 | 2.13× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 587.5 | 276.2 | 2.13× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 4,097 × 3 × 9 | 117,300.0 | 55,133.3 | 2.13× faster |
| Output reuse: Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 42,505.5 | 19,953.0 | 2.13× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,545.5 | 1,663.6 | 2.13× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 66,066.6 | 31,000.0 | 2.13× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 67,066.6 | 31,466.7 | 2.13× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 963.5 | 452.0 | 2.13× faster |
| Array method: astype | 1,024 elements | 1,025.2 | 480.7 | 2.13× faster |
| Output reuse: concatenate | 8 × 3, float64 | 927.7 | 435.0 | 2.13× faster |
| tan | 3 elements | 381.7 | 178.9 | 2.13× faster |
| Output reuse: assign int to int | 576 elements | 645.0 | 302.3 | 2.13× faster |
| squared length | 128 values, packed bool | 310.0 | 145.2 | 2.13× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,699.9 | 2,200.0 | 2.14× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 8,631.0 | 4,038.2 | 2.14× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,200.0 | 2,900.1 | 2.14× faster |
| Output reuse: assign int to float | 576 elements | 682.0 | 318.7 | 2.14× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,410.2 | 2,527.3 | 2.14× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,810.2 | 1,779.8 | 2.14× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 2,456,120.0 | 1,147,040.0 | 2.14× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 3,583.3 | 1,672.9 | 2.14× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 8,590.2 | 4,009.6 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,043.4 | 486.7 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,040.6 | 485.2 | 2.14× faster |
| rint | 3 elements | 453.3 | 211.3 | 2.15× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,029.3 | 479.7 | 2.15× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 66,900.0 | 31,166.7 | 2.15× faster |
| cos | 3 elements | 379.2 | 176.6 | 2.15× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 1,046.9 | 487.5 | 2.15× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 5,203.5 | 2,422.8 | 2.15× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 43,735.0 | 20,354.5 | 2.15× faster |
| Arguments: argsort axis | 512 × 3, float64 | 37,110.0 | 17,265.0 | 2.15× faster |
| Output reuse: assign float to int | 576 elements | 670.2 | 311.7 | 2.15× faster |
| Output reuse: assign bool to int | 576 elements | 669.3 | 311.3 | 2.15× faster |
| Array method: flatten | 3 elements | 298.8 | 138.8 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,125.0 | 1,452.0 | 2.15× faster |
| Output reuse: logical xor: rank 2, same shape, separate | 2,048 × 3, bool | 620.0 | 288.0 | 2.15× faster |
| sin | 3 elements | 379.3 | 176.1 | 2.15× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,040.2 | 482.8 | 2.15× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 434,507.2 | 201,660.2 | 2.15× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,881.2 | 2,264.8 | 2.16× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 8,642.4 | 4,008.1 | 2.16× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,116.4 | 1,444.5 | 2.16× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 43,982.5 | 20,385.5 | 2.16× faster |
| sqrt out | 8 elements | 410.0 | 190.0 | 2.16× faster |
| Contour: readonly view | 12 × 2, float64 | 286.0 | 132.5 | 2.16× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 2,499.9 | 2.16× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 1,050.4 | 485.9 | 2.16× faster |
| Output reuse: logical xor: rank 2, same shape, left | 2,048 × 3, bool | 614.0 | 284.0 | 2.16× faster |
| unravel index | 3 elements | 989.7 | 456.7 | 2.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,764.8 | 2,198.8 | 2.17× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,631,460.0 | 752,760.0 | 2.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,280.5 | 590.6 | 2.17× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 10,098.2 | 4,653.8 | 2.17× faster |
| Array method: copy | 3 elements | 313.8 | 144.6 | 2.17× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,469.5 | 2,519.5 | 2.17× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 8,279.2 | 3,812.5 | 2.17× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 4,994.7 | 2,300.0 | 2.17× faster |
| left shift | 1,024 elements | 1,494.7 | 688.3 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,036.7 | 477.3 | 2.17× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 2,440,740.0 | 1,123,660.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,043.8 | 480.5 | 2.17× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 552.3 | 2.17× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,168.2 | 537.5 | 2.17× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,999.9 | 2,300.1 | 2.17× faster |
| isnan | 3 elements | 425.0 | 195.5 | 2.17× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 3,316.7 | 1,525.0 | 2.17× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 8,646.8 | 3,975.7 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,045.3 | 480.5 | 2.18× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 7,520.8 | 3,454.2 | 2.18× faster |
| Contour: readonly view | 36 × 2, float64 | 293.0 | 134.5 | 2.18× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 4,240.0 | 1,946.2 | 2.18× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,781.6 | 2,194.1 | 2.18× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 985.3 | 452.0 | 2.18× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 119,533.3 | 54,833.3 | 2.18× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 4,306.2 | 1,973.8 | 2.18× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,709.1 | 1,700.0 | 2.18× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,800.0 | 2,200.0 | 2.18× faster |
| Output reuse: logical and: rank 2, same shape, separate | 2,048 × 3, bool | 624.0 | 286.0 | 2.18× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 118,633.3 | 54,366.7 | 2.18× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 989.0 | 453.0 | 2.18× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,052.3 | 481.6 | 2.18× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,046.5 | 478.9 | 2.19× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,152.0 | 2,812.5 | 2.19× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,673.5 | 3,506.0 | 2.19× faster |
| trunc | 3 elements | 440.0 | 201.0 | 2.19× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 4,097 × 3 × 9 | 112,033.3 | 51,166.7 | 2.19× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 460.0 | 210.0 | 2.19× faster |
| Contour: readonly view | 100 × 2, float64 | 292.5 | 133.5 | 2.19× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,634.2 | 745.7 | 2.19× faster |
| bincount | 3 elements | 469.0 | 213.8 | 2.19× faster |
| fromiter | 1,024 elements | 24,000.7 | 10,937.2 | 2.19× faster |
| Output reuse: logical or: rank 2, same shape, separate | 2,048 × 3, bool | 628.0 | 286.0 | 2.20× faster |
| Contour: readonly view | 1,000 × 2, float64 | 296.5 | 135.0 | 2.20× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 854.5 | 389.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,206.3 | 548.4 | 2.20× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 500.1 | 2.20× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,499.9 | 2,500.0 | 2.20× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 990.0 | 450.0 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 582.8 | 264.8 | 2.20× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 133,000.0 | 60,400.0 | 2.20× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 117,333.3 | 53,266.7 | 2.20× faster |
| Column-major output: less equal | 99 × 331, float64, transposed | 8,903.3 | 4,036.6 | 2.21× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 1,063.3 | 482.0 | 2.21× faster |
| isinf | 3 elements | 442.0 | 200.0 | 2.21× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 4,333.8 | 1,960.0 | 2.21× faster |
| Column-major output: equal | 99 × 331, float64, transposed | 8,718.1 | 3,940.5 | 2.21× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,027.7 | 463.7 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,203.5 | 543.0 | 2.22× faster |
| signbit | 3 elements | 450.8 | 203.3 | 2.22× faster |
| Arguments: bincount weights | 8 elements | 592.5 | 267.0 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,422.3 | 640.6 | 2.22× faster |
| frombuffer | 3 elements | 330.5 | 148.7 | 2.22× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,205.1 | 542.2 | 2.22× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 135,766.7 | 61,066.7 | 2.22× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 4,370.8 | 1,964.6 | 2.22× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 4,527.0 | 2,031.2 | 2.23× faster |
| integer operator.positive | 3 elements, int64 | 421.1 | 188.9 | 2.23× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,796.7 | 805.7 | 2.23× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 877.5 | 393.5 | 2.23× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 661.3 | 296.5 | 2.23× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 8, float64 | 432,440.0 | 193,804.0 | 2.23× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 7, float64 | 413,838.0 | 185,334.0 | 2.23× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 41,575.0 | 18,587.5 | 2.24× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 124,366.6 | 55,600.0 | 2.24× faster |
| cumprod | 1,024 elements | 5,006.6 | 2,237.9 | 2.24× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 4,320.0 | 1,930.8 | 2.24× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 2,500.1 | 2.24× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 43,981.5 | 19,628.0 | 2.24× faster |
| ndim | 3 elements | 247.7 | 110.5 | 2.24× faster |
| ndim | 1,024 elements | 248.5 | 110.7 | 2.24× faster |
| Arguments: transpose axes | 8 × 3, float64 | 595.2 | 265.2 | 2.24× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 4,126.2 | 1,838.5 | 2.24× faster |
| Column-major output: greater | 99 × 331, float64, transposed | 8,870.6 | 3,950.0 | 2.25× faster |
| 3D vector unary plus | pre-existing rows | 395.3 | 176.0 | 2.25× faster |
| round.decimals | 1,024 elements | 4,286.5 | 1,907.2 | 2.25× faster |
| inner | 1,024 elements | 1,125.8 | 500.8 | 2.25× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 1,031.3 | 458.6 | 2.25× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 42,133.3 | 18,733.3 | 2.25× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 8, float64 | 434,316.0 | 193,080.0 | 2.25× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,047.3 | 464.8 | 2.25× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 41,933.3 | 18,600.1 | 2.25× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,103.5 | 489.5 | 2.25× faster |
| concatenate | 1,024 elements | 1,288.8 | 571.5 | 2.26× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 1,031.6 | 457.0 | 2.26× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,400.0 | 620.0 | 2.26× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 8,712.5 | 3,858.3 | 2.26× faster |
| 2D vector unary plus | pre-existing rows | 395.4 | 174.9 | 2.26× faster |
| Arguments: empty like shape | 512 × 3, float64 | 520.0 | 230.0 | 2.26× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,144.1 | 1,390.2 | 2.26× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, bool | 534.0 | 236.0 | 2.26× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 4,504.6 | 1,990.8 | 2.26× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,094.5 | 3,575.5 | 2.26× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 3,851.6 | 1,701.2 | 2.26× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,239.1 | 547.3 | 2.26× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,235.5 | 1,428.5 | 2.26× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,421.0 | 3,273.5 | 2.27× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 651.2 | 287.1 | 2.27× faster |
| Output reuse: hypot | 8 × 3, float64 | 735.8 | 324.3 | 2.27× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,256.3 | 2,755.9 | 2.27× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,680.0 | 740.0 | 2.27× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 10,323.8 | 4,542.9 | 2.27× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 4,244.6 | 1,867.7 | 2.27× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 534,520.0 | 235,180.0 | 2.27× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,043.0 | 458.6 | 2.27× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 66,500.0 | 29,233.3 | 2.27× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 1,041.8 | 457.8 | 2.28× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 68,000.0 | 29,866.7 | 2.28× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 17,542.9 | 7,700.0 | 2.28× faster |
| minimum | 512 × 1, float64 | 773.0 | 339.3 | 2.28× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 7, float64 | 417,462.0 | 183,188.0 | 2.28× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,458.0 | 3,269.5 | 2.28× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 18,060.5 | 7,910.0 | 2.28× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,043.7 | 457.0 | 2.28× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,049.2 | 459.4 | 2.28× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,044.1 | 457.0 | 2.28× faster |
| Column-major output: greater equal | 99 × 331, float64, transposed | 8,898.3 | 3,894.4 | 2.28× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 42,175.0 | 18,450.0 | 2.29× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 4,660.0 | 2,038.5 | 2.29× faster |
| fromiter | 3 elements | 700.7 | 306.5 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,057.4 | 462.5 | 2.29× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 2,403.1 | 1,050.8 | 2.29× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 2,864,100.0 | 1,252,300.0 | 2.29× faster |
| stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 42,333.3 | 18,500.0 | 2.29× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 7,969.0 | 3,482.5 | 2.29× faster |
| square | 1,024 elements | 826.3 | 361.0 | 2.29× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 66,866.6 | 29,200.0 | 2.29× faster |
| around.decimals | 1,024 elements | 4,347.7 | 1,898.5 | 2.29× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 8,283.3 | 3,616.7 | 2.29× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 526,960.0 | 229,980.0 | 2.29× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,124.2 | 490.6 | 2.29× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 68,900.0 | 30,066.7 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,063.3 | 463.7 | 2.29× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 4,626.2 | 2,016.9 | 2.29× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 2,948,720.0 | 1,285,160.0 | 2.29× faster |
| take | 1,024 elements | 4,752.0 | 2,070.2 | 2.30× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 1,307.2 | 569.5 | 2.30× faster |
| column stack | 1,024 elements | 3,527.2 | 1,536.3 | 2.30× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 24,239.0 | 10,555.0 | 2.30× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,233.6 | 537.1 | 2.30× faster |
| Arguments: array dtype | 8 × 3, int64 | 2,301.3 | 1,001.8 | 2.30× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 67,333.4 | 29,300.0 | 2.30× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,351.2 | 587.9 | 2.30× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 505.3 | 219.7 | 2.30× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,299.9 | 1,000.0 | 2.30× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 24,150.0 | 10,500.0 | 2.30× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,201.2 | 521.9 | 2.30× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,127.7 | 489.8 | 2.30× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 18,157.2 | 7,885.7 | 2.30× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 608.6 | 264.1 | 2.30× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,435.9 | 1,923.4 | 2.31× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 67,200.0 | 29,133.3 | 2.31× faster |
| Array method: readonly_view | 1,024 elements | 289.5 | 125.5 | 2.31× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 68,533.3 | 29,700.0 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,407.4 | 1,909.8 | 2.31× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 7,945.5 | 3,439.0 | 2.31× faster |
| integer operator.remainder | 3 elements, int64 | 499.1 | 216.0 | 2.31× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,127.7 | 487.9 | 2.31× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 5,250.9 | 2,270.2 | 2.31× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 2,413.8 | 1,043.1 | 2.31× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,121.9 | 484.8 | 2.31× faster |
| squeeze | 1 × 16 × 64 | 443.5 | 191.5 | 2.32× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 4,097 × 9 | 42,100.0 | 18,166.7 | 2.32× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 2,911,560.0 | 1,255,040.0 | 2.32× faster |
| Arguments: transpose axes | 512 × 3, float64 | 580.0 | 250.0 | 2.32× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 10,142.9 | 4,371.4 | 2.32× faster |
| count nonzero | 128 values, packed bool | 313.2 | 135.0 | 2.32× faster |
| Array protocol: pickle | 3 int64 elements | 5,156.7 | 2,221.7 | 2.32× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,229.7 | 529.7 | 2.32× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,208.6 | 520.3 | 2.32× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,450.4 | 1,915.6 | 2.32× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 4,333.8 | 1,864.6 | 2.32× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 24,318.5 | 10,461.5 | 2.32× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,323.0 | 568.8 | 2.33× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 9,981.0 | 4,290.5 | 2.33× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 11,809.5 | 5,076.2 | 2.33× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 4,324.6 | 1,856.9 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,133.6 | 486.7 | 2.33× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 2,517.0 | 1,080.0 | 2.33× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 23,750.0 | 10,187.5 | 2.33× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 18,485.7 | 7,928.6 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,131.2 | 1,343.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,238.7 | 531.3 | 2.33× faster |
| isnan | 1,024 elements | 665.0 | 285.0 | 2.33× faster |
| interp.periodic | 1,024 elements | 51,322.0 | 21,992.2 | 2.33× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 23,918.2 | 10,245.5 | 2.33× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 512 × 3 × 9 | 18,442.9 | 7,900.0 | 2.33× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 18,042.9 | 7,728.6 | 2.33× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,204,780.0 | 1,372,400.0 | 2.34× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 24,636.4 | 10,536.4 | 2.34× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 512 × 3 × 9 | 18,214.3 | 7,785.7 | 2.34× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,301.6 | 556.3 | 2.34× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,499.9 | 2,350.1 | 2.34× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 5,343.9 | 2,282.5 | 2.34× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,440.6 | 1,896.1 | 2.34× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,071,380.0 | 884,100.0 | 2.34× faster |
| add | 3 elements | 413.2 | 176.3 | 2.34× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 70,233.4 | 29,966.6 | 2.34× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 4,400.0 | 1,876.9 | 2.34× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,212.5 | 517.2 | 2.34× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 3,437.0 | 1,465.0 | 2.35× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 24,487.5 | 10,437.5 | 2.35× faster |
| fmin.different | 3 elements | 508.3 | 216.5 | 2.35× faster |
| subtract | 3 elements | 413.9 | 176.3 | 2.35× faster |
| operator.left shift | 1,024 elements | 1,659.1 | 706.3 | 2.35× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 8,420.8 | 3,583.3 | 2.35× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,103.5 | 469.5 | 2.35× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 60,386.5 | 25,693.0 | 2.35× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,885.5 | 1,652.0 | 2.35× faster |
| array | 3 elements | 369.0 | 156.9 | 2.35× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,055.1 | 448.4 | 2.35× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 60,477.0 | 25,694.5 | 2.35× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 512 × 9 | 6,747.6 | 2,866.7 | 2.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,755.3 | 745.5 | 2.35× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 24,575.0 | 10,437.5 | 2.35× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 3,606.3 | 1,531.2 | 2.36× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 195,533,983.3 | 83,005,216.7 | 2.36× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 4,356.9 | 1,849.2 | 2.36× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,471.4 | 1,047.6 | 2.36× faster |
| multiply | 3 elements | 416.6 | 176.4 | 2.36× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 6,466.7 | 2,738.1 | 2.36× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 4,749.1 | 2,010.5 | 2.36× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,066.8 | 451.6 | 2.36× faster |
| empty like | 1,024 elements | 401.5 | 169.7 | 2.37× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 4,578.5 | 1,935.4 | 2.37× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,680.0 | 710.0 | 2.37× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 2,970,180.0 | 1,255,040.0 | 2.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,724.5 | 728.0 | 2.37× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 1,584.0 | 668.2 | 2.37× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,144.9 | 1,326.6 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,355.5 | 571.5 | 2.37× faster |
| Array method: readonly_view | 3 elements | 293.0 | 123.5 | 2.37× faster |
| integer operator.positive | 1,024 elements, int64 | 1,061.1 | 447.2 | 2.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,143.0 | 481.5 | 2.37× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 4,640.0 | 1,953.8 | 2.37× faster |
| integer positive | 3 elements, int64 | 399.7 | 168.3 | 2.37× faster |
| bitwise and | 3 elements | 409.3 | 172.4 | 2.37× faster |
| positive | 3 elements | 382.4 | 161.0 | 2.38× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 137,533.3 | 57,899.9 | 2.38× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 4,943.9 | 2,080.7 | 2.38× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, bool | 556.0 | 234.0 | 2.38× faster |
| Arguments: fromiter count | 8 Python integers | 817.5 | 344.0 | 2.38× faster |
| mean: empty rows | 10,000 elements | 14,733.5 | 6,199.7 | 2.38× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 10,438.1 | 4,390.5 | 2.38× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,100.0 | 6,350.1 | 2.38× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 3,627.1 | 1,525.0 | 2.38× faster |
| logical and | 3 elements | 420.6 | 176.8 | 2.38× faster |
| bitwise xor | 3 elements | 411.3 | 172.9 | 2.38× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 6, float64 | 397,492.0 | 167,098.0 | 2.38× faster |
| integer true divide | 1,024 elements, int64 | 2,473.0 | 1,039.5 | 2.38× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 512 × 3 × 9 | 19,957.1 | 8,385.7 | 2.38× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 6, float64 | 400,008.0 | 168,054.0 | 2.38× faster |
| bitwise or | 3 elements | 411.5 | 172.9 | 2.38× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,114.5 | 468.0 | 2.38× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 55,879.7 | 23,445.8 | 2.38× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 23,100.0 | 9,690.9 | 2.38× faster |
| interp.unordered | 1,024 elements | 39,120.5 | 16,398.8 | 2.39× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 873.2 | 366.0 | 2.39× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 6,728.6 | 2,819.0 | 2.39× faster |
| left shift | 3 elements | 412.1 | 172.6 | 2.39× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 6,719.0 | 2,814.3 | 2.39× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 118,933.3 | 49,800.0 | 2.39× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 2,524.6 | 1,056.9 | 2.39× faster |
| isfinite | 1,024 elements | 741.3 | 310.3 | 2.39× faster |
| integer subtract | 3 elements, int64 | 429.1 | 179.5 | 2.39× faster |
| Arguments: full array fill | 8 × 3, float64 | 801.7 | 335.2 | 2.39× faster |
| Output reuse: add | 1,024 elements, packed float64 | 679.2 | 284.0 | 2.39× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,016.0 | 1,678.9 | 2.39× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 2,495.4 | 1,043.1 | 2.39× faster |
| operator.floordiv | 3 elements | 521.3 | 217.9 | 2.39× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 23,772.7 | 9,936.4 | 2.39× faster |
| divide | 3 elements | 420.4 | 175.7 | 2.39× faster |
| logical or | 3 elements | 423.2 | 176.8 | 2.39× faster |
| integer positive | 1,024 elements, int64 | 997.4 | 416.6 | 2.39× faster |
| Column-major output: square | 128 × 256, float64, transposed | 9,803.3 | 4,094.4 | 2.39× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 23,950.0 | 10,000.0 | 2.40× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 25,337.5 | 10,575.0 | 2.40× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,100.0 | 6,299.9 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,198.4 | 500.0 | 2.40× faster |
| integer multiply | 3 elements, int64 | 431.8 | 180.0 | 2.40× faster |
| right shift | 3 elements | 414.8 | 172.9 | 2.40× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.1 | 2.40× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 1,958.6 | 2.40× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 25,025.0 | 10,425.0 | 2.40× faster |
| right shift | 1,024 elements | 1,731.0 | 721.0 | 2.40× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 395,120.0 | 164,535.2 | 2.40× faster |
| integer maximum | 3 elements, int64 | 438.3 | 182.5 | 2.40× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,504.8 | 1,042.9 | 2.40× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 2,590.5 | 1,078.0 | 2.40× faster |
| integer add | 3 elements, int64 | 432.8 | 180.0 | 2.40× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 25,637.5 | 10,662.5 | 2.40× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,327.3 | 551.6 | 2.41× faster |
| squared length | 1,024 elements | 933.2 | 387.4 | 2.41× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 744.1 | 308.6 | 2.41× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 138,899.9 | 57,533.4 | 2.41× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 2,838.5 | 1,175.4 | 2.41× faster |
| maximum | 3 elements | 425.4 | 176.1 | 2.42× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 24,062.5 | 9,962.5 | 2.42× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 869.2 | 359.7 | 2.42× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 6,260.0 | 2,590.0 | 2.42× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,123.4 | 464.5 | 2.42× faster |
| true divide | 3 elements | 424.7 | 175.5 | 2.42× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 7,659.5 | 3,165.0 | 2.42× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 3,631.3 | 1,500.0 | 2.42× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 12,531.5 | 5,174.0 | 2.42× faster |
| logical xor | 3 elements | 421.1 | 173.9 | 2.42× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 13,119.0 | 5,414.3 | 2.42× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,562.5 | 644.7 | 2.42× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,386.7 | 571.9 | 2.42× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 4,859.6 | 2,003.5 | 2.43× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 2,533.8 | 1,044.6 | 2.43× faster |
| integer divide | 1,024 elements, int64 | 2,519.3 | 1,038.2 | 2.43× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 6,814.3 | 2,804.8 | 2.43× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,608.0 | 661.8 | 2.43× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 871.3 | 358.5 | 2.43× faster |
| Column-major output: square | 99 × 331, float64, transposed | 9,998.0 | 4,113.5 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,335.2 | 549.2 | 2.43× faster |
| Column-major output: floor | 99 × 331, float64, transposed | 10,356.7 | 4,259.0 | 2.43× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 3,690.0 | 1,516.0 | 2.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,044.5 | 428.9 | 2.44× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 12,533.3 | 5,142.9 | 2.44× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,365.2 | 560.2 | 2.44× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 145,700.0 | 59,766.6 | 2.44× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 11,695.2 | 4,795.2 | 2.44× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,804.2 | 739.6 | 2.44× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,220.3 | 500.0 | 2.44× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,040.6 | 426.2 | 2.44× faster |
| Array protocol: unpickle | 3 int64 elements | 3,353.3 | 1,373.1 | 2.44× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,228.5 | 503.0 | 2.44× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 3,180,920.0 | 1,301,980.0 | 2.44× faster |
| nonzero | 3 elements | 661.8 | 270.8 | 2.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,410.2 | 577.0 | 2.44× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,935.7 | 2,836.5 | 2.45× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 6,847.6 | 2,800.0 | 2.45× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,881.6 | 1,587.1 | 2.45× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 167,566.7 | 68,500.0 | 2.45× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 24,575.0 | 10,037.5 | 2.45× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,222.7 | 498.4 | 2.45× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,425.0 | 580.0 | 2.46× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,284.4 | 522.7 | 2.46× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 7,081.0 | 2,881.0 | 2.46× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 3,168,680.0 | 1,288,960.0 | 2.46× faster |
| integer greater equal | 3 elements, int64 | 445.4 | 181.2 | 2.46× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 405,600.0 | 164,940.0 | 2.46× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 141,400.0 | 57,466.7 | 2.46× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 649.9 | 2.46× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 7,081.0 | 2,876.2 | 2.46× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 2,595.4 | 1,053.8 | 2.46× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,146.1 | 465.2 | 2.46× faster |
| add | 1,024 elements | 753.2 | 305.7 | 2.46× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 12,133.3 | 4,923.8 | 2.46× faster |
| integer divmod | 1,024 elements, int64 | 8,870.8 | 3,599.3 | 2.46× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 5,089.5 | 2,064.9 | 2.46× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 7,490.5 | 3,039.0 | 2.46× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 10,752.4 | 4,361.9 | 2.47× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 24,200.0 | 9,812.5 | 2.47× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 4,549.1 | 1,843.9 | 2.47× faster |
| Arguments: take clip | 8 × 3, float64 | 1,235.2 | 500.5 | 2.47× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,346.5 | 545.5 | 2.47× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,799.9 | 6,399.8 | 2.47× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 4,568.4 | 1,849.1 | 2.47× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 6,346.7 | 2,568.8 | 2.47× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 12,795.5 | 5,177.5 | 2.47× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 8,826.7 | 3,568.5 | 2.47× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 996,840.0 | 402,780.0 | 2.47× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 1,166.5 | 471.2 | 2.48× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,203.1 | 485.9 | 2.48× faster |
| prod | 1,024 elements | 2,721.0 | 1,098.7 | 2.48× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,417.6 | 1,783.6 | 2.48× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,133.6 | 1,264.8 | 2.48× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,245.7 | 1,712.5 | 2.48× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 24,299.8 | 9,800.1 | 2.48× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 2,807.7 | 1,132.3 | 2.48× faster |
| divmod | 3 elements | 1,065.3 | 429.5 | 2.48× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,354.7 | 546.1 | 2.48× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 1,440.0 | 580.0 | 2.48× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 4,652.6 | 1,873.7 | 2.48× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 4,097 elements | 4,916.7 | 1,979.2 | 2.48× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 4,720.8 | 1,900.0 | 2.48× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 1,317.5 | 530.2 | 2.48× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 393,470.5 | 158,274.0 | 2.49× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,819.5 | 1,536.3 | 2.49× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 4,879.2 | 1,962.5 | 2.49× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,138.3 | 1,261.7 | 2.49× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,427.3 | 573.8 | 2.49× faster |
| shape | 3 elements | 274.3 | 110.2 | 2.49× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 5, float64 | 383,582.0 | 154,022.0 | 2.49× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,700.0 | 6,300.0 | 2.49× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,133.2 | 454.7 | 2.49× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 7,493.5 | 3,004.0 | 2.49× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 31,173.5 | 12,495.5 | 2.49× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 163,833.4 | 65,633.3 | 2.50× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 164,766.6 | 66,000.0 | 2.50× faster |
| Output reuse: maximum: paired column views, reversed, left | 512 rows, parent width 2, float64 | 2,429.0 | 972.5 | 2.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,230.1 | 492.2 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,499.9 | 2,200.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,000.0 | 2,000.0 | 2.50× faster |
| in-place floor divide | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| in-place mod | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,223.0 | 489.1 | 2.50× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 20,541.5 | 8,207.5 | 2.50× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 4,615.8 | 1,843.9 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,062.1 | 424.2 | 2.50× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,580.2 | 1,029.4 | 2.51× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 795.3 | 317.2 | 2.51× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 5, float64 | 385,828.0 | 153,908.0 | 2.51× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,248.8 | 497.7 | 2.51× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 820.0 | 326.8 | 2.51× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 909,833.3 | 362,300.0 | 2.51× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,424.6 | 567.2 | 2.51× faster |
| minimum | 3 elements | 439.0 | 174.7 | 2.51× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,424.2 | 566.8 | 2.51× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 9,314.0 | 3,704.0 | 2.51× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 448,276.2 | 178,188.8 | 2.52× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,053.9 | 418.7 | 2.52× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,270.3 | 504.7 | 2.52× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 24,958.5 | 9,910.5 | 2.52× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 25,187.5 | 10,000.0 | 2.52× faster |
| Contour: flatnonzero sparse | 16,384 elements | 3,275.0 | 1,300.0 | 2.52× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 25,162.5 | 9,987.5 | 2.52× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 166,366.7 | 66,033.3 | 2.52× faster |
| integer minimum | 3 elements, int64 | 457.1 | 181.4 | 2.52× faster |
| Output reuse: sign | 512 × 3, float64 | 1,429.5 | 567.2 | 2.52× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,861.5 | 1,135.4 | 2.52× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 9,337.5 | 3,703.5 | 2.52× faster |
| floor | 3 elements | 384.5 | 152.4 | 2.52× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 1,342.2 | 532.0 | 2.52× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,299.9 | 2,100.1 | 2.52× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 2,100.1 | 2.52× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 909,066.7 | 359,800.0 | 2.53× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 24,550.0 | 9,712.5 | 2.53× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 408,060.0 | 161,360.0 | 2.53× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,096.1 | 2,410.2 | 2.53× faster |
| subtract | 1,024 elements | 742.6 | 293.6 | 2.53× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, bool | 592.0 | 234.0 | 2.53× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 1,344.1 | 531.3 | 2.53× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 394,899.3 | 156,058.3 | 2.53× faster |
| Output reuse: minimum: paired column views, reversed, left | 512 rows, parent width 3, float64 | 2,471.0 | 976.0 | 2.53× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,935,480.0 | 1,159,380.0 | 2.53× faster |
| sqrt | 3 elements | 375.9 | 148.4 | 2.53× faster |
| Output reuse: maximum: paired column views, reversed, left | 512 rows, parent width 3, float64 | 2,491.5 | 983.5 | 2.53× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 453.9 | 2.53× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,278.9 | 504.7 | 2.53× faster |
| operator.divmod | 3 elements | 1,188.6 | 468.8 | 2.54× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,304.7 | 514.5 | 2.54× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,535.5 | 605.5 | 2.54× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,172.3 | 462.1 | 2.54× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 25,150.0 | 9,912.5 | 2.54× faster |
| isinf | 1,024 elements | 807.5 | 318.2 | 2.54× faster |
| greater equal | 3 elements | 436.2 | 171.8 | 2.54× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 6,243.7 | 2,458.8 | 2.54× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 11,076.2 | 4,361.9 | 2.54× faster |
| nonzero | 1,024 elements | 4,290.3 | 1,689.2 | 2.54× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,065.6 | 419.5 | 2.54× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,240.0 | 1,275.0 | 2.54× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,440.2 | 566.4 | 2.54× faster |
| multiply | 1,024 elements | 757.0 | 297.6 | 2.54× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,249.6 | 1,670.7 | 2.54× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,232.4 | 484.4 | 2.54× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 8,985.0 | 3,530.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,349.9 | 2,099.9 | 2.55× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,080.1 | 423.8 | 2.55× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 12,623.8 | 4,952.4 | 2.55× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 4,973.7 | 1,950.9 | 2.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,100.0 | 2,000.0 | 2.55× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 33,438.5 | 13,112.5 | 2.55× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 24,675.0 | 9,675.0 | 2.55× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,060.2 | 415.6 | 2.55× faster |
| operator.right shift | 1,024 elements | 1,868.3 | 732.2 | 2.55× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,346.9 | 527.7 | 2.55× faster |
| ceil | 3 elements | 384.3 | 150.6 | 2.55× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 4,926.3 | 1,929.8 | 2.55× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, int64 | 3,488.0 | 1,366.0 | 2.55× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 745.7 | 291.8 | 2.56× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,667.7 | 652.3 | 2.56× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,060.9 | 414.8 | 2.56× faster |
| operator.divmod | 1,024 elements | 8,835.7 | 3,454.9 | 2.56× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,731.7 | 3,023.0 | 2.56× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,057.0 | 413.3 | 2.56× faster |
| operator.matmul | 1,024 elements | 1,066.2 | 416.5 | 2.56× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,869,300.0 | 1,120,600.0 | 2.56× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,267.2 | 1,275.0 | 2.56× faster |
| arange | 3 elements | 415.1 | 161.9 | 2.56× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 1,113.5 | 433.8 | 2.57× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 4,819.3 | 1,877.2 | 2.57× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 5,545.6 | 2,157.9 | 2.57× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 5,036.8 | 1,959.6 | 2.57× faster |
| rint | 1,024 elements | 822.5 | 320.0 | 2.57× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 4,097 elements | 5,012.5 | 1,950.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,347.3 | 523.8 | 2.57× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 33,648.5 | 13,081.5 | 2.57× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 733.6 | 285.2 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,230.1 | 478.1 | 2.57× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 13,057.1 | 5,071.4 | 2.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,416.4 | 550.0 | 2.58× faster |
| Arguments: interp boundaries | 512 elements | 7,160.0 | 2,780.0 | 2.58× faster |
| shape | 1,024 elements | 284.0 | 110.2 | 2.58× faster |
| Output reuse: minimum: paired column views, reversed, left | 512 rows, parent width 2, float64 | 2,479.5 | 962.5 | 2.58× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,268.0 | 492.2 | 2.58× faster |
| Arguments: sort axis | 8 × 3, float64 | 1,347.0 | 522.5 | 2.58× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,858.7 | 2,657.7 | 2.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,411.7 | 546.9 | 2.58× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 5,580.7 | 2,161.4 | 2.58× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,417.2 | 548.4 | 2.58× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 68,519.3 | 26,513.3 | 2.58× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,423.4 | 550.8 | 2.58× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,334.8 | 516.4 | 2.58× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 17,191.3 | 6,645.0 | 2.59× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 136,700.0 | 52,833.3 | 2.59× faster |
| bitwise invert | 3 elements | 379.7 | 146.7 | 2.59× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,563.3 | 603.5 | 2.59× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,136.3 | 1,596.5 | 2.59× faster |
| logical not | 3 elements | 381.7 | 147.2 | 2.59× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,000.1 | 2,699.9 | 2.59× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,235.9 | 476.6 | 2.59× faster |
| floor | 1,024 elements | 715.1 | 275.5 | 2.60× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 12,103.0 | 4,661.0 | 2.60× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,911,660.0 | 1,121,100.0 | 2.60× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,267.6 | 2,796.9 | 2.60× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,534.0 | 590.3 | 2.60× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,240.6 | 477.3 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,299.9 | 500.1 | 2.60× faster |
| integer absolute | 3 elements, int64 | 397.7 | 153.0 | 2.60× faster |
| bitwise not | 3 elements | 381.9 | 146.8 | 2.60× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,566.5 | 1,755.3 | 2.60× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,239.8 | 476.6 | 2.60× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 519,040.0 | 199,420.0 | 2.60× faster |
| integer divmod | 3 elements, int64 | 1,070.7 | 411.4 | 2.60× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,899.9 | 2,650.0 | 2.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,386.3 | 532.4 | 2.60× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,235.2 | 2,777.7 | 2.60× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 12,352.0 | 4,742.0 | 2.60× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 25,337.5 | 9,725.0 | 2.61× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 418,998.0 | 160,806.0 | 2.61× faster |
| matmul | 1,024 elements | 1,055.4 | 404.9 | 2.61× faster |
| invert | 3 elements | 383.6 | 146.9 | 2.61× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,403.5 | 537.5 | 2.61× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 1,235,540.0 | 472,900.0 | 2.61× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,272.2 | 2,783.2 | 2.61× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,823.0 | 2,993.0 | 2.61× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D reflected subtraction | 48 × 64 int64, reversed, scalar 17 | 3,400.0 | 1,299.9 | 2.62× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 3,400.0 | 1,299.9 | 2.62× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,400.0 | 1,299.9 | 2.62× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,030.1 | 393.8 | 2.62× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,224.6 | 468.0 | 2.62× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 9,152.5 | 3,497.0 | 2.62× faster |
| atleast 1d | 1,024 elements | 340.2 | 130.0 | 2.62× faster |
| 3D vector absolute value | pre-existing rows | 377.8 | 144.3 | 2.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,339.8 | 511.3 | 2.62× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 7,911.7 | 3,017.7 | 2.62× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,227.3 | 468.0 | 2.62× faster |
| atleast 1d | 3 elements | 341.0 | 130.0 | 2.62× faster |
| integer abs | 3 elements, int64 | 401.5 | 153.0 | 2.62× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,378.2 | 525.0 | 2.63× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 4,084,500.0 | 1,555,480.0 | 2.63× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 9,226.0 | 3,513.0 | 2.63× faster |
| Contour: isfinite all | 2,048 elements | 1,711.3 | 651.5 | 2.63× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,368.8 | 521.1 | 2.63× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 13,448.0 | 5,118.0 | 2.63× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,873.0 | 2,996.2 | 2.63× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,871.5 | 1,853.9 | 2.63× faster |
| absolute | 3 elements | 387.2 | 147.3 | 2.63× faster |
| Arguments: eye dtype | 512 × 3, int64 | 1,420.0 | 540.0 | 2.63× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,400.0 | 912.5 | 2.63× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,224.2 | 465.2 | 2.63× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 1,899.9 | 2.63× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,899.9 | 2.63× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 13,607.0 | 5,166.0 | 2.63× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,303.5 | 2,392.6 | 2.63× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,825.0 | 2,210.5 | 2.64× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,114.8 | 1,561.3 | 2.64× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 24,800.1 | 9,400.1 | 2.64× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 418,585.2 | 158,590.7 | 2.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,539.8 | 1,718.8 | 2.64× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 617.0 | 233.5 | 2.64× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,771.1 | 1,426.6 | 2.64× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 12,377.8 | 4,681.5 | 2.64× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 3,469.0 | 1,312.0 | 2.64× faster |
| round.decimals | 3 elements | 2,837.0 | 1,072.7 | 2.64× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,031.2 | 389.8 | 2.65× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 522,180.0 | 197,360.0 | 2.65× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 13,776.2 | 5,204.8 | 2.65× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 3,551.0 | 1,340.0 | 2.65× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 138,600.0 | 52,300.0 | 2.65× faster |
| integer negative | 3 elements, int64 | 404.3 | 152.5 | 2.65× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,958,240.0 | 1,115,160.0 | 2.65× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,554.3 | 1,716.8 | 2.65× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,231.6 | 464.1 | 2.65× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 12,376.5 | 4,660.5 | 2.66× faster |
| abs | 3 elements | 389.4 | 146.6 | 2.66× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 5,805.3 | 2,184.2 | 2.66× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,796,620.0 | 675,960.0 | 2.66× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 5,708.8 | 2,147.4 | 2.66× faster |
| integer less | 3 elements, int64 | 431.9 | 162.4 | 2.66× faster |
| 2D vector absolute value | pre-existing rows | 379.8 | 142.7 | 2.66× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,364.8 | 512.8 | 2.66× faster |
| negative | 3 elements | 390.4 | 146.7 | 2.66× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 140,866.7 | 52,900.0 | 2.66× faster |
| amin | 1,024 elements | 1,684.3 | 632.1 | 2.66× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,349.2 | 505.5 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 1,056.2 | 395.7 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,358.2 | 508.6 | 2.67× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 5,400.0 | 2,020.8 | 2.67× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 5,658.3 | 2,116.7 | 2.67× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,179.0 | 2,682.2 | 2.68× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,042.6 | 389.5 | 2.68× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,305.9 | 1,234.8 | 2.68× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,236.3 | 461.7 | 2.68× faster |
| transpose | 16 × 64 | 513.5 | 191.8 | 2.68× faster |
| integer equal | 3 elements, int64 | 431.8 | 161.2 | 2.68× faster |
| Array method: copy | 1,024 elements | 576.5 | 215.2 | 2.68× faster |
| frombuffer.offset | 1,024 elements | 601.5 | 224.2 | 2.68× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,046.1 | 389.8 | 2.68× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,099.9 | 1,899.9 | 2.68× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 38,162.5 | 14,212.5 | 2.69× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 9,592.7 | 3,572.3 | 2.69× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,232.0 | 458.6 | 2.69× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 34,225.0 | 12,737.5 | 2.69× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,236.7 | 460.2 | 2.69× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,598.7 | 2,826.3 | 2.69× faster |
| Output reuse: add | 512 × 3, float64 | 1,035.0 | 384.7 | 2.69× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,048.8 | 389.8 | 2.69× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,240.6 | 460.9 | 2.69× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 3,499.9 | 1,299.9 | 2.69× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,241.4 | 460.9 | 2.69× faster |
| amax | 1,024 elements | 1,700.7 | 631.2 | 2.69× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 1,265,800.0 | 469,740.0 | 2.69× faster |
| Array method: flatten | 1,024 elements | 556.5 | 206.5 | 2.70× faster |
| Column-major output: absolute | 99 × 331, float64, transposed | 9,837.8 | 3,648.7 | 2.70× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,516.7 | 933.3 | 2.70× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 1,055.9 | 391.4 | 2.70× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,053.0 | 390.3 | 2.70× faster |
| equal | 3 elements | 425.6 | 157.5 | 2.70× faster |
| integer not equal | 3 elements, int64 | 437.7 | 162.0 | 2.70× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,135.9 | 420.3 | 2.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,885.5 | 1,807.4 | 2.70× faster |
| integer greater | 3 elements, int64 | 440.3 | 162.9 | 2.70× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 5,750.9 | 2,126.3 | 2.70× faster |
| around.decimals | 3 elements | 2,878.8 | 1,063.3 | 2.71× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,246.1 | 459.8 | 2.71× faster |
| less | 3 elements | 423.1 | 155.9 | 2.71× faster |
| Arguments: eye dtype | 8 × 3, int64 | 1,169.3 | 430.8 | 2.71× faster |
| in-place right shift | 1,024 elements | 1,900.0 | 699.9 | 2.71× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,135.2 | 418.0 | 2.72× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 40,037.5 | 14,737.5 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,305.9 | 480.5 | 2.72× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,261.3 | 464.1 | 2.72× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 12,099.8 | 4,446.7 | 2.72× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 5,300.0 | 1,947.4 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,339.1 | 491.8 | 2.72× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 1,232,600.0 | 452,600.0 | 2.72× faster |
| not equal | 3 elements | 428.1 | 157.2 | 2.72× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 580,991.0 | 213,191.0 | 2.73× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 6,575.8 | 2,412.9 | 2.73× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 580,342.3 | 212,934.3 | 2.73× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 868.2 | 318.5 | 2.73× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 5,512.5 | 2,020.8 | 2.73× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 41,587.5 | 15,237.5 | 2.73× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,315.6 | 482.0 | 2.73× faster |
| reshape | 1,024 elements | 891.3 | 326.5 | 2.73× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,315.2 | 1,214.5 | 2.73× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 437,683.7 | 160,244.2 | 2.73× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,291.8 | 472.7 | 2.73× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 5,626.3 | 2,057.9 | 2.73× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 653.0 | 238.8 | 2.74× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 5,657.9 | 2,068.4 | 2.74× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 23,700.0 | 8,663.6 | 2.74× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 675,704.5 | 246,955.2 | 2.74× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 11,888.8 | 4,344.5 | 2.74× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,199.9 | 1,899.9 | 2.74× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,304.7 | 476.6 | 2.74× faster |
| ceil | 1,024 elements | 685.4 | 250.3 | 2.74× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,499.8 | 912.0 | 2.74× faster |
| sign | 3 elements | 401.3 | 146.4 | 2.74× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,283.6 | 468.0 | 2.74× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,143.0 | 416.4 | 2.74× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,460.0 | 1,260.0 | 2.75× faster |
| integer less equal | 3 elements, int64 | 444.8 | 161.9 | 2.75× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,776,680.0 | 646,300.0 | 2.75× faster |
| in-place true divide | 3 elements | 1,099.9 | 400.0 | 2.75× faster |
| greater | 3 elements | 428.7 | 155.9 | 2.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,358.6 | 493.8 | 2.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,353.5 | 491.4 | 2.75× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 573,239.0 | 208,098.0 | 2.75× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 525.5 | 190.7 | 2.75× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 436,239.0 | 158,210.5 | 2.76× faster |
| column stack | 3 elements | 2,235.7 | 810.5 | 2.76× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 574,775.5 | 208,348.3 | 2.76× faster |
| less equal | 3 elements | 431.6 | 156.4 | 2.76× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,732.0 | 2,802.0 | 2.76× faster |
| transpose | 1 × 3 | 509.7 | 184.5 | 2.76× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,080.1 | 390.6 | 2.76× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 700,770.5 | 253,236.0 | 2.77× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 22,590.9 | 8,154.5 | 2.77× faster |
| Column-major output: multiply | 99 × 331, float64, transposed | 12,173.6 | 4,393.3 | 2.77× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 23,381.8 | 8,436.4 | 2.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 6,474.6 | 2,335.9 | 2.77× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 39,887.5 | 14,387.5 | 2.77× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 8,972.7 | 3,236.4 | 2.77× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,052.3 | 379.5 | 2.77× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 5,215.8 | 1,880.7 | 2.77× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 5,880.7 | 2,119.3 | 2.77× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,405.9 | 506.6 | 2.77× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,269,600.0 | 457,100.0 | 2.78× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 5,594.7 | 2,014.0 | 2.78× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 22,681.8 | 8,163.6 | 2.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,285.2 | 1,181.2 | 2.78× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 797,920.0 | 286,860.0 | 2.78× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 13,400.0 | 4,816.6 | 2.78× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,030.0 | 370.0 | 2.78× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 9,927.5 | 3,562.8 | 2.79× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,352.0 | 485.2 | 2.79× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 9,159.5 | 3,285.0 | 2.79× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 1,276,060.0 | 457,400.0 | 2.79× faster |
| Column-major output: subtract | 99 × 331, float64, transposed | 12,237.7 | 4,385.5 | 2.79× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 14,333.3 | 5,133.3 | 2.79× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 12,365.5 | 4,428.3 | 2.79× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 13,600.0 | 4,866.7 | 2.79× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 5,568.4 | 1,991.2 | 2.80× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,515.5 | 541.2 | 2.80× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,592.7 | 2,710.7 | 2.80× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,994.2 | 3,567.5 | 2.80× faster |
| Output reuse: clip | 512 × 3, float64 | 3,009.3 | 1,073.5 | 2.80× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,752.3 | 981.5 | 2.80× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 4,317.7 | 1,539.3 | 2.81× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,651.6 | 1,300.8 | 2.81× faster |
| Arguments: randint dtype | 512 Boolean elements | 6,250.0 | 2,220.0 | 2.82× faster |
| atleast 2d | 1,024 elements | 641.5 | 227.8 | 2.82× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 3,000.0 | 1,064.6 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,200.0 | 2,200.0 | 2.82× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,702.3 | 1,313.3 | 2.82× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,926.2 | 1,392.2 | 2.82× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 51,537.0 | 18,273.5 | 2.82× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 68,250.2 | 24,197.0 | 2.82× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,562.5 | 553.9 | 2.82× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 7,603.2 | 2,692.7 | 2.82× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,625.8 | 575.8 | 2.82× faster |
| Contour: flatnonzero sparse | 10,000 elements | 2,485.0 | 880.0 | 2.82× faster |
| Array method: prod | 3 elements | 829.0 | 293.5 | 2.82× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 14,500.0 | 5,133.3 | 2.82× faster |
| subtract: rank 2, same shape, in-place | 100,000 × 3, float64 | 83,770.0 | 29,650.0 | 2.83× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 5,986.0 | 2,117.5 | 2.83× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 14,466.7 | 5,116.7 | 2.83× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,324,960.0 | 821,940.0 | 2.83× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,902.5 | 3,498.2 | 2.83× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,822.9 | 643.8 | 2.83× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,549.7 | 2,665.2 | 2.83× faster |
| Column-major output: divide | 99 × 331, float64, transposed | 15,713.7 | 5,545.3 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,340.2 | 472.7 | 2.84× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,740.0 | 966.2 | 2.84× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 15,821.6 | 5,576.8 | 2.84× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 12,190.5 | 4,295.2 | 2.84× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,982.5 | 1,755.0 | 2.84× faster |
| flatnonzero | 1,024 elements | 4,878.5 | 1,717.5 | 2.84× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,614.0 | 2,676.5 | 2.84× faster |
| Output reuse: divmod | 512 × 3, float64 | 20,525.0 | 7,214.7 | 2.84× faster |
| 3D vector addition | pre-existing rows | 450.7 | 158.4 | 2.85× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 9,913.8 | 3,484.3 | 2.85× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 13,850.0 | 4,866.7 | 2.85× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 10,453.0 | 3,672.5 | 2.85× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, int64 | 2,870.0 | 1,008.0 | 2.85× faster |
| operator.right shift | 3 elements | 496.1 | 174.1 | 2.85× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 51,793.0 | 18,171.0 | 2.85× faster |
| Arguments: fromiter count | 512 Python integers | 10,305.0 | 3,615.0 | 2.85× faster |
| stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 9,200.0 | 3,227.3 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,352.7 | 474.2 | 2.85× faster |
| bool | scalar 1,024 | 314.5 | 110.2 | 2.85× faster |
| integer operator.invert | 3 elements, int64 | 393.9 | 138.1 | 2.85× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, int64 | 2,866.0 | 1,004.0 | 2.85× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,875,040.0 | 656,820.0 | 2.85× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 5,733.3 | 2,008.3 | 2.85× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 35,812.5 | 12,537.5 | 2.86× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,284,960.0 | 798,960.0 | 2.86× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 3,819.7 | 1,335.5 | 2.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,299.9 | 2,200.0 | 2.86× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,594.1 | 556.3 | 2.87× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 3,690.7 | 1,287.5 | 2.87× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 2,517.0 | 878.0 | 2.87× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,825.8 | 1,333.6 | 2.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,837.3 | 640.3 | 2.87× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 4,064.3 | 1,416.3 | 2.87× faster |
| frombuffer.offset | 3 elements | 600.5 | 209.3 | 2.87× faster |
| multiply: rank 2, same shape, in-place | 100,000 × 3, float64 | 79,250.0 | 27,592.0 | 2.87× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 3,595,080.0 | 1,251,460.0 | 2.87× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 13,933.3 | 4,850.0 | 2.87× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 7,154.2 | 2,488.5 | 2.87× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,485.7 | 516.7 | 2.88× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 7,170.2 | 2,493.8 | 2.88× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 9,381.5 | 3,262.5 | 2.88× faster |
| Arguments: array dtype | 512 × 3, int64 | 120,045.0 | 41,745.0 | 2.88× faster |
| clip | 16 × 16, int64, broadcast array bounds | 3,745.7 | 1,300.7 | 2.88× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 14,783.3 | 5,133.3 | 2.88× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,584.8 | 550.0 | 2.88× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,308.5 | 454.0 | 2.88× faster |
| integer operator.bitwise or | 3 elements, int64 | 544.8 | 188.9 | 2.88× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,862.5 | 1,338.7 | 2.89× faster |
| operator.left shift | 3 elements | 495.0 | 171.5 | 2.89× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 931,400.0 | 322,733.3 | 2.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,145.7 | 396.9 | 2.89× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,361.7 | 471.5 | 2.89× faster |
| diagonal | 1 × 3 | 835.0 | 289.0 | 2.89× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,821.9 | 1,667.2 | 2.89× faster |
| 2D vector addition | pre-existing rows | 455.3 | 157.4 | 2.89× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 3,851,360.0 | 1,331,300.0 | 2.89× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 645.5 | 222.8 | 2.90× faster |
| unique with inverse indices | 512 elements, float64, reversed | 27,100.1 | 9,349.9 | 2.90× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 932,666.7 | 321,666.6 | 2.90× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,350.0 | 1,500.1 | 2.90× faster |
| integer operator.add | 3 elements, int64 | 479.2 | 165.2 | 2.90× faster |
| bool | scalar 3 | 314.0 | 108.3 | 2.90× faster |
| operator.xor | 3 elements | 489.7 | 168.7 | 2.90× faster |
| integer operator.multiply | 3 elements, int64 | 479.6 | 165.2 | 2.90× faster |
| Output reuse: fmin | 8 × 3, float64 | 654.0 | 225.2 | 2.90× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 14,216.0 | 4,896.0 | 2.90× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 1,158.2 | 398.7 | 2.90× faster |
| fliplr | 1,024 elements | 510.8 | 175.7 | 2.91× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,232.0 | 423.8 | 2.91× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 3,637,120.0 | 1,249,720.0 | 2.91× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, int64 | 3,470.0 | 1,192.0 | 2.91× faster |
| integer negative | 1,024 elements, int64 | 693.5 | 237.9 | 2.91× faster |
| Output reuse: maximum | 8 × 3, float64 | 625.2 | 214.5 | 2.91× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,812.3 | 964.6 | 2.92× faster |
| logical or: rank 2, same shape, allocate | 2,048 × 3, bool | 700.0 | 240.0 | 2.92× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,148.4 | 393.8 | 2.92× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 137,866.6 | 47,266.6 | 2.92× faster |
| Output reuse: divide | 8 × 3, float64 | 602.5 | 206.5 | 2.92× faster |
| Column-major output: add | 99 × 331, float64, transposed | 12,778.8 | 4,376.6 | 2.92× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,136.3 | 389.1 | 2.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,102.3 | 1,062.1 | 2.92× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.8 | 393.8 | 2.92× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 9,674.4 | 3,309.7 | 2.92× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,235.5 | 422.7 | 2.92× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 47,793.7 | 16,343.3 | 2.92× faster |
| Array method: sum | 1,024 elements | 989.1 | 338.1 | 2.93× faster |
| Arguments: full array fill | 512 × 3, float64 | 2,955.0 | 1,010.0 | 2.93× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 11,677.3 | 3,988.0 | 2.93× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,920.0 | 996.9 | 2.93× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,322.7 | 451.6 | 2.93× faster |
| unique: return index | 512 elements | 15,310.0 | 5,225.0 | 2.93× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,333.6 | 455.1 | 2.93× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 4,387.7 | 1,496.9 | 2.93× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,325.4 | 452.0 | 2.93× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,815.4 | 960.0 | 2.93× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 662.0 | 225.5 | 2.94× faster |
| Output reuse: round | 512 × 3, float64 | 1,651.0 | 562.2 | 2.94× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,159.0 | 394.5 | 2.94× faster |
| integer operator.subtract | 3 elements, int64 | 490.3 | 166.8 | 2.94× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,853.8 | 970.8 | 2.94× faster |
| atleast 2d | 3 elements | 624.0 | 212.2 | 2.94× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 185,264.5 | 62,903.2 | 2.95× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,852.3 | 967.7 | 2.95× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 2,276.3 | 772.2 | 2.95× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 4,260.0 | 1,444.6 | 2.95× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,630.8 | 552.3 | 2.95× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 3,941,940.0 | 1,334,960.0 | 2.95× faster |
| Output reuse: minimum | 8 × 3, float64 | 627.0 | 212.3 | 2.95× faster |
| diagonal | 32 × 32 | 812.5 | 275.0 | 2.95× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,122.7 | 1,056.6 | 2.96× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,152.3 | 389.8 | 2.96× faster |
| normalize | 1,024 elements | 3,124.3 | 1,056.9 | 2.96× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 10,668.5 | 3,608.5 | 2.96× faster |
| Arguments: argsort axis | 8 × 3, float64 | 1,507.0 | 509.5 | 2.96× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 64,333.4 | 21,700.0 | 2.96× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 2,681.3 | 904.3 | 2.97× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 10,633.0 | 3,581.5 | 2.97× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,494.1 | 4,542.6 | 2.97× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 839,180.0 | 282,280.0 | 2.97× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,772.3 | 1,268.0 | 2.98× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,346.1 | 452.3 | 2.98× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 117,800.0 | 39,566.7 | 2.98× faster |
| random.rand | 3 elements | 792.0 | 266.0 | 2.98× faster |
| Output reuse: divide: rank 3, same shape, separate | 1,000 × 100 × 3, float64 | 137,700.0 | 46,230.0 | 2.98× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 2,444.3 | 820.6 | 2.98× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 116,666.6 | 39,166.6 | 2.98× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 801,440.0 | 268,740.0 | 2.98× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 6,042.1 | 2,022.8 | 2.99× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 9,815.8 | 3,285.0 | 2.99× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 4,376.9 | 1,464.6 | 2.99× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 6,070.0 | 2,030.0 | 2.99× faster |
| reshape | 3 elements | 886.5 | 296.3 | 2.99× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 4,578.5 | 1,527.7 | 3.00× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 899.9 | 300.1 | 3.00× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 900.1 | 300.1 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.1 | 300.1 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,500.1 | 500.1 | 3.00× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 899.9 | 300.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,500.2 | 1,500.1 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,399.9 | 1,800.0 | 3.00× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,170.0 | 2,390.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,099.9 | 1,699.9 | 3.00× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 1,500.1 | 500.0 | 3.00× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 899.9 | 299.9 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,791.4 | 1,263.3 | 3.00× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 900.1 | 299.9 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.1 | 299.9 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.1 | 299.9 | 3.00× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,820.8 | 606.2 | 3.00× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 3,279.5 | 1,091.5 | 3.00× faster |
| Output reuse: add | 8 × 3, float64 | 613.7 | 204.3 | 3.00× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 2,429.9 | 808.2 | 3.01× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 5,726.0 | 1,903.5 | 3.01× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,833.3 | 608.3 | 3.01× faster |
| integer operator.bitwise and | 3 elements, int64 | 567.7 | 188.3 | 3.02× faster |
| 3D vector component-wise division | pre-existing rows | 479.2 | 158.8 | 3.02× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,924.6 | 969.2 | 3.02× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 8,896.5 | 2,945.0 | 3.02× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,120.3 | 1,032.8 | 3.02× faster |
| negative | 1,024 elements | 659.7 | 218.0 | 3.03× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,956.9 | 976.9 | 3.03× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 10,370.5 | 3,424.0 | 3.03× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 169,750.5 | 56,038.3 | 3.03× faster |
| 2D vector component-wise division | pre-existing rows | 486.1 | 160.4 | 3.03× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 9,724.8 | 3,209.5 | 3.03× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,132.0 | 1,033.6 | 3.03× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 4,070.8 | 1,343.1 | 3.03× faster |
| Output reuse: argmin | 512 × 3, float64 | 5,910.7 | 1,944.5 | 3.04× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 819.9 | 269.4 | 3.04× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 4,312.3 | 1,416.9 | 3.04× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,088.7 | 357.0 | 3.05× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,660.0 | 1,200.0 | 3.05× faster |
| Arguments: diag offset | 512 × 3, float64 | 1,190.0 | 390.0 | 3.05× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 4,346.8 | 1,424.3 | 3.05× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 53,691,783.4 | 17,589,366.7 | 3.05× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 899.7 | 294.7 | 3.05× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 4,353.8 | 1,426.2 | 3.05× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,499.9 | 1,800.0 | 3.06× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 28,646.5 | 9,374.0 | 3.06× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,679.7 | 549.6 | 3.06× faster |
| 3D vector component-wise multiplication | pre-existing rows | 483.4 | 158.1 | 3.06× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 3,985.0 | 1,302.0 | 3.06× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 4,265.8 | 1,393.5 | 3.06× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 3,038.5 | 992.3 | 3.06× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,309.8 | 1,080.7 | 3.06× faster |
| integer operator.negative | 3 elements, int64 | 425.5 | 138.8 | 3.06× faster |
| Output reuse: multiply | 8 × 3, float64 | 630.5 | 205.5 | 3.07× faster |
| 3D vector subtraction | pre-existing rows | 491.9 | 160.0 | 3.07× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,000.0 | 1,299.9 | 3.08× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,299.9 | 3.08× faster |
| integer operator.absolute | 3 elements, int64 | 425.6 | 138.2 | 3.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,241.0 | 1,051.2 | 3.08× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,570.0 | 2,455.0 | 3.08× faster |
| stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 4,587.5 | 1,487.5 | 3.08× faster |
| Output reuse: subtract | 8 × 3, float64 | 640.7 | 207.8 | 3.08× faster |
| squared distance | 1,024 elements | 1,863.1 | 603.8 | 3.09× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 172,468.2 | 55,876.7 | 3.09× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,036,880.0 | 1,631,260.0 | 3.09× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 4,575.4 | 1,481.5 | 3.09× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 891.0 | 288.5 | 3.09× faster |
| where | 3 elements | 964.5 | 312.2 | 3.09× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,991,980.0 | 1,615,080.0 | 3.09× faster |
| linalg.norm | 1,024 elements | 1,482.1 | 479.5 | 3.09× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,217.6 | 393.7 | 3.09× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,900.0 | 3,200.0 | 3.09× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,121.1 | 1,008.6 | 3.09× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,231.6 | 397.7 | 3.10× faster |
| repeat | 3 elements | 1,165.5 | 376.3 | 3.10× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 3,108.2 | 1,002.3 | 3.10× faster |
| divmod | 1,024 elements | 13,290.5 | 4,285.5 | 3.10× faster |
| Output reuse: take | 512 × 3, float64 | 5,923.2 | 1,908.8 | 3.10× faster |
| Output reuse: invert | 512 × 3, int64 | 1,231.8 | 396.7 | 3.10× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 504,400.0 | 162,320.0 | 3.11× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 882,352.3 | 283,899.5 | 3.11× faster |
| Arguments: diag offset | 8 × 3, float64 | 1,172.5 | 377.2 | 3.11× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,673.0 | 1,180.0 | 3.11× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 10,557.0 | 3,390.0 | 3.11× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,997.2 | 3,852.0 | 3.11× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 65,733.3 | 21,100.0 | 3.12× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 915,980.0 | 294,020.0 | 3.12× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,700.1 | 3.12× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,251.5 | 722.0 | 3.12× faster |
| 2D vector component-wise multiplication | pre-existing rows | 489.7 | 156.9 | 3.12× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 3,718.2 | 1,190.9 | 3.12× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 54,537.7 | 17,466.0 | 3.12× faster |
| squeeze | 1 × 3 | 425.8 | 136.3 | 3.12× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 684,460.0 | 218,880.0 | 3.13× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 3,456.0 | 1,104.7 | 3.13× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,234.4 | 394.5 | 3.13× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,700.0 | 3,100.1 | 3.13× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 2,364.9 | 755.7 | 3.13× faster |
| vstack | 1,024 elements | 3,246.5 | 1,037.2 | 3.13× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 123,033.4 | 39,300.0 | 3.13× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,588.7 | 507.2 | 3.13× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,137.5 | 1,001.6 | 3.13× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 922,740.0 | 294,280.0 | 3.14× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 14,965.5 | 4,772.7 | 3.14× faster |
| 3D vector negation | pre-existing rows | 408.0 | 130.1 | 3.14× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 28,796.5 | 9,180.0 | 3.14× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 1,024,960.0 | 326,100.0 | 3.14× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 3,833.0 | 1,219.0 | 3.14× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 11,886.2 | 3,779.0 | 3.15× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,310.0 | 1,370.0 | 3.15× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,252.3 | 398.0 | 3.15× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,642.3 | 3,382.5 | 3.15× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 792,720.0 | 251,740.0 | 3.15× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,240.6 | 393.8 | 3.15× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,218.8 | 3,559.5 | 3.15× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 35,937 × 2 × 3 | 779,740.0 | 247,380.0 | 3.15× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,320.0 | 1,370.0 | 3.15× faster |
| 2D vector negation | pre-existing rows | 406.3 | 128.8 | 3.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,156.6 | 1,000.0 | 3.16× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 798,920.0 | 253,060.0 | 3.16× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 123,200.0 | 39,000.1 | 3.16× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 122,400.0 | 38,733.4 | 3.16× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,579,280.0 | 816,160.0 | 3.16× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,796.1 | 1,201.2 | 3.16× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 67,000.0 | 21,200.0 | 3.16× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 170,425.5 | 53,923.7 | 3.16× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 124,533.4 | 39,400.0 | 3.16× faster |
| diag | 3 elements | 1,266.8 | 400.7 | 3.16× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, bool | 740.0 | 234.0 | 3.16× faster |
| 2D tile | 48 × 64, reps (2, 3) | 10,086.0 | 3,188.2 | 3.16× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,030.0 | 1,590.0 | 3.16× faster |
| vstack | 3 elements | 2,506.0 | 791.5 | 3.17× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 30,426.0 | 9,608.0 | 3.17× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 2,478.4 | 782.5 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,238.3 | 390.6 | 3.17× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,055.0 | 1,910.0 | 3.17× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 2,380.4 | 750.5 | 3.17× faster |
| Output reuse: fmax | 8 × 3, float64 | 700.3 | 220.7 | 3.17× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,664.6 | 524.6 | 3.17× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 169,387.0 | 53,372.3 | 3.17× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 8,277.2 | 2,607.0 | 3.17× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 4,340.4 | 1,366.7 | 3.18× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 3,775.0 | 1,187.5 | 3.18× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 15,202.8 | 4,780.5 | 3.18× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,998.0 | 942.0 | 3.18× faster |
| add: rank 2, same shape, in-place | 100,000 × 3, float64 | 90,648.0 | 28,462.0 | 3.18× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 877,573.3 | 275,482.0 | 3.19× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,548.7 | 1,114.0 | 3.19× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 21,900.0 | 6,872.7 | 3.19× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,748.0 | 1,176.2 | 3.19× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 21,872.7 | 6,863.6 | 3.19× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,099.9 | 1,600.0 | 3.19× faster |
| Arguments: interp boundaries | 8 elements | 1,767.5 | 554.3 | 3.19× faster |
| stack: rank 2, bool, column, axis=0 | 576 × 3 | 3,352.6 | 1,050.9 | 3.19× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, bool | 766.0 | 240.0 | 3.19× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,105.1 | 346.1 | 3.19× faster |
| abs | 1,024 elements | 705.8 | 221.0 | 3.19× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,975.4 | 1,244.5 | 3.19× faster |
| array equiv | 1,024 elements | 2,677.0 | 838.0 | 3.19× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,266.0 | 396.1 | 3.20× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 1,067,180.0 | 333,800.0 | 3.20× faster |
| Output reuse: copysign | 8 × 3, float64 | 688.2 | 215.3 | 3.20× faster |
| logical and: rank 2, same shape, allocate | 2,048 × 3, bool | 774.0 | 242.0 | 3.20× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 19,927.3 | 6,227.3 | 3.20× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,209.4 | 1,002.7 | 3.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,115.6 | 348.4 | 3.20× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 3,887.0 | 1,214.0 | 3.20× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 24,065.8 | 7,515.1 | 3.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,106.3 | 345.3 | 3.20× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,111.3 | 346.9 | 3.20× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,099,860.0 | 343,180.0 | 3.20× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,954.5 | 3,418.0 | 3.20× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,207.8 | 1,000.4 | 3.21× faster |
| Output reuse: cumprod | 512 × 3, float64 | 6,905.8 | 2,153.2 | 3.21× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 21,718.2 | 6,763.6 | 3.21× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,116.4 | 347.7 | 3.21× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 11,827.0 | 3,682.5 | 3.21× faster |
| absolute | 1,024 elements | 709.0 | 220.5 | 3.21× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,928,600.0 | 1,220,860.0 | 3.22× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 4,007.0 | 1,245.0 | 3.22× faster |
| Output reuse: greater | 8 × 3, float64 | 639.2 | 198.5 | 3.22× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 623,016.0 | 193,422.5 | 3.22× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,952.3 | 1,226.6 | 3.22× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,017.2 | 1,246.5 | 3.22× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 626,864.5 | 194,217.0 | 3.23× faster |
| Output reuse: cumsum | 512 × 3, float64 | 6,928.0 | 2,146.0 | 3.23× faster |
| 2D vector subtraction | pre-existing rows | 512.4 | 158.7 | 3.23× faster |
| Column-major output: negative | 99 × 331, float64, transposed | 9,582.7 | 2,968.0 | 3.23× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,160.2 | 978.5 | 3.23× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,123.0 | 347.7 | 3.23× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,943,600.0 | 601,580.0 | 3.23× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,659,920.0 | 823,060.0 | 3.23× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 22,660.1 | 7,009.5 | 3.23× faster |
| Output reuse: less | 8 × 3, float64 | 625.5 | 193.3 | 3.24× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 20,100.0 | 6,209.1 | 3.24× faster |
| Output reuse: not equal | 8 × 3, float64 | 648.2 | 200.3 | 3.24× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,128.1 | 348.4 | 3.24× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 67,499.9 | 20,833.4 | 3.24× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 8,326.3 | 2,568.4 | 3.24× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,094.1 | 337.5 | 3.24× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,325.8 | 1,025.2 | 3.24× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 3,075.0 | 947.9 | 3.24× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,858.0 | 3,346.2 | 3.24× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 9, float64 | 921,520.0 | 283,818.0 | 3.25× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 400.0 | 3.25× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 27,618.2 | 8,490.9 | 3.25× faster |
| Contour: multiply float tuple | 40 × 2, float64 | 1,659.0 | 510.0 | 3.25× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,727.7 | 530.8 | 3.26× faster |
| Arguments: full like array fill | 512 × 3, float64 | 3,190.0 | 980.0 | 3.26× faster |
| Column-major output: sqrt | 99 × 331, float64, transposed | 22,655.8 | 6,957.9 | 3.26× faster |
| logical and: int64 / float scalar first | 10,000 elements | 14,944.2 | 4,588.0 | 3.26× faster |
| Output reuse: logical and: int64 / float scalar | 10,000 elements | 15,358.5 | 4,714.8 | 3.26× faster |
| Output reuse: greater equal | 8 × 3, float64 | 647.5 | 198.3 | 3.27× faster |
| Output reuse: fmin: paired column views, reversed, left | 512 rows, parent width 3, float64 | 3,436.5 | 1,052.0 | 3.27× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,218.0 | 983.6 | 3.27× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,178.5 | 360.2 | 3.27× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 512 × 9 | 6,061.9 | 1,852.4 | 3.27× faster |
| integer subtract | 1,024 elements, int64 | 1,022.5 | 312.4 | 3.27× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 9,109.1 | 2,781.8 | 3.27× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 637,568.0 | 194,670.5 | 3.28× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 27,481.8 | 8,390.9 | 3.28× faster |
| logical and: int64 / int scalar | 10,000 elements | 15,381.7 | 4,695.2 | 3.28× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 6,950.0 | 2,120.0 | 3.28× faster |
| random.randint | 1,024 elements | 12,671.5 | 3,865.0 | 3.28× faster |
| int64 | scalar 1,024 | 360.7 | 110.0 | 3.28× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 27,772.7 | 8,463.6 | 3.28× faster |
| Column-major output: add | 128 × 256, float64, transposed | 12,317.2 | 3,752.0 | 3.28× faster |
| Arguments: tile reps | 512 × 3, float64 | 16,420.0 | 5,000.0 | 3.28× faster |
| rollaxis | 16 × 64 | 814.5 | 248.0 | 3.28× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 1,400.0 | 3.29× faster |
| logical and: int64 / int scalar first | 10,000 elements | 15,250.3 | 4,640.2 | 3.29× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 28,320.0 | 8,610.0 | 3.29× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,114,000.0 | 338,440.0 | 3.29× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,144.5 | 347.7 | 3.29× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,710.2 | 4,770.3 | 3.29× faster |
| clip | 1,024 elements | 2,756.4 | 836.9 | 3.29× faster |
| Arguments: take clip | 512 × 3, float64 | 6,260.0 | 1,900.0 | 3.29× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 69,633.4 | 21,133.3 | 3.29× faster |
| logical and: int64 / float scalar | 10,000 elements | 15,071.7 | 4,559.0 | 3.31× faster |
| diag | 32 elements | 1,705.0 | 515.5 | 3.31× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,787.3 | 3,260.8 | 3.31× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 3,125.0 | 943.7 | 3.31× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,299.9 | 1,600.0 | 3.31× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 3,778.9 | 1,140.4 | 3.31× faster |
| Contour: multiply float tuple | 47 × 2, float64 | 1,750.0 | 528.0 | 3.31× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 1,223.0 | 368.8 | 3.32× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 38,187.5 | 11,512.5 | 3.32× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 6,019.0 | 1,814.3 | 3.32× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 512 × 17 | 9,363.6 | 2,818.2 | 3.32× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 10,996.5 | 3,307.3 | 3.32× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,165.0 | 8,170.0 | 3.32× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 27,845.5 | 8,372.7 | 3.33× faster |
| intp | scalar 1,024 | 372.5 | 112.0 | 3.33× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 630,967.0 | 189,707.5 | 3.33× faster |
| flip | 1,024 elements | 607.5 | 182.5 | 3.33× faster |
| Output reuse: take | 8 × 3, float64 | 1,878.8 | 564.0 | 3.33× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 300.1 | 3.33× faster |
| in-place left shift | 3 elements | 1,000.0 | 300.1 | 3.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,457.8 | 437.4 | 3.33× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 9,363.6 | 2,809.1 | 3.33× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,041,220.0 | 312,340.0 | 3.33× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 6,176.2 | 1,852.4 | 3.33× faster |
| in-place subtract | 3 elements | 1,000.0 | 299.9 | 3.33× faster |
| in-place multiply | 3 elements | 1,000.0 | 299.9 | 3.33× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 299.9 | 3.33× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 299.9 | 3.33× faster |
| in-place right shift | 3 elements | 1,000.0 | 299.9 | 3.33× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 751.3 | 225.0 | 3.34× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 1,032,900.0 | 309,140.0 | 3.34× faster |
| Output reuse: logical and: int64 / float scalar first | 10,000 elements | 15,680.8 | 4,692.2 | 3.34× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 38,875.0 | 11,625.0 | 3.34× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,249.2 | 373.4 | 3.35× faster |
| Output reuse: round | 8 × 3, float64 | 1,095.7 | 327.5 | 3.35× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 22,845.4 | 6,827.3 | 3.35× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,405.0 | 8,185.0 | 3.35× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,791.0 | 534.8 | 3.35× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 15,566.7 | 4,647.6 | 3.35× faster |
| logical xor: rank 2, same shape, allocate | 2,048 × 3, bool | 824.0 | 246.0 | 3.35× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,622,480.0 | 1,678,320.0 | 3.35× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,251.5 | 1,567.0 | 3.35× faster |
| Contour: bound column add | 40 × 2, float64 | 667.0 | 199.0 | 3.35× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 3,135.4 | 935.4 | 3.35× faster |
| Contour: multiply float tuple | 36 × 2, float64 | 1,650.0 | 492.0 | 3.35× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 10,933.7 | 3,259.2 | 3.35× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 4,825.0 | 1,437.5 | 3.36× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 21,000.0 | 6,254.6 | 3.36× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 4,245.5 | 1,263.6 | 3.36× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 38,362.5 | 11,412.5 | 3.36× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 401.7 | 119.5 | 3.36× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 4,289.5 | 1,275.4 | 3.36× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,002.0 | 297.8 | 3.37× faster |
| 2D vector addition | indexed row, tuple as left operand | 903.8 | 268.5 | 3.37× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 11,427.7 | 3,394.5 | 3.37× faster |
| Output reuse: fmax: paired column views, reversed, left | 512 rows, parent width 2, float64 | 3,456.0 | 1,025.0 | 3.37× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,794.5 | 531.6 | 3.38× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 3,137.5 | 929.2 | 3.38× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 3,798.2 | 1,124.6 | 3.38× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 20,972.7 | 6,209.1 | 3.38× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 512 × 17 | 9,490.9 | 2,809.1 | 3.38× faster |
| trace | 1 × 3 | 1,388.0 | 410.5 | 3.38× faster |
| divide: rank 3, same shape, in-place | 1,000 × 100 × 3, float64 | 131,232.0 | 38,796.0 | 3.38× faster |
| array equal | 1,024 elements | 2,426.0 | 717.0 | 3.38× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,995.2 | 1,771.4 | 3.38× faster |
| Output reuse: fmin: paired column views, reversed, left | 512 rows, parent width 2, float64 | 3,391.0 | 1,001.5 | 3.39× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,547.7 | 457.0 | 3.39× faster |
| Contour: multiply float tuple | 48 × 2, float64 | 1,698.5 | 501.5 | 3.39× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 43,133.4 | 12,733.4 | 3.39× faster |
| integer operator.less | 3 elements, int64 | 526.6 | 155.5 | 3.39× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 2,413.4 | 712.4 | 3.39× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 3,197.9 | 943.7 | 3.39× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,277.3 | 377.0 | 3.39× faster |
| flip | 3 elements | 619.7 | 182.8 | 3.39× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 31,993.5 | 9,430.5 | 3.39× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,580.0 | 760.0 | 3.39× faster |
| 2D vector addition | indexed row, tuple as right operand | 903.0 | 266.0 | 3.40× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 3,511.5 | 1,034.3 | 3.40× faster |
| fliplr | 3 elements | 500.0 | 147.3 | 3.40× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,815.0 | 8,185.0 | 3.40× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 903,640.0 | 265,880.0 | 3.40× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 9,518.2 | 2,800.0 | 3.40× faster |
| Contour: multiply row | 32 × 3, float64 | 1,276.0 | 375.0 | 3.40× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 512 × 9 | 6,304.8 | 1,852.4 | 3.40× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 512 × 17 | 9,381.8 | 2,754.6 | 3.41× faster |
| integer operator.equal | 3 elements, int64 | 530.8 | 155.8 | 3.41× faster |
| 3D vector addition | indexed row, tuple as left operand | 937.7 | 275.2 | 3.41× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 512 × 17 | 9,572.7 | 2,809.1 | 3.41× faster |
| Output reuse: fmax: paired column views, reversed, left | 512 rows, parent width 3, float64 | 3,455.5 | 1,014.0 | 3.41× faster |
| int64 | scalar 3 | 361.3 | 106.0 | 3.41× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 32,501.2 | 9,534.5 | 3.41× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 2,284.5 | 670.1 | 3.41× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 43,300.0 | 12,700.1 | 3.41× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 21,418.2 | 6,281.8 | 3.41× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 6,300.0 | 1,847.6 | 3.41× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 9,518.2 | 2,790.9 | 3.41× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 152,664.2 | 44,748.7 | 3.41× faster |
| 3D vector addition | indexed row, tuple as right operand | 931.0 | 272.9 | 3.41× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 4,007.0 | 1,174.0 | 3.41× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 761.3 | 223.0 | 3.41× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 918.5 | 269.0 | 3.41× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 2,393.8 | 701.0 | 3.41× faster |
| argmax | 1,024 elements | 1,325.3 | 388.0 | 3.42× faster |
| Output reuse: divide: rank 2, same shape, separate | 100,000 × 3, float64 | 156,736.0 | 45,840.0 | 3.42× faster |
| Output reuse: right shift | 8 × 3, int64 | 784.0 | 229.3 | 3.42× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 9,014.0 | 2,633.3 | 3.42× faster |
| integer operator.less equal | 3 elements, int64 | 531.7 | 155.3 | 3.42× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,103.9 | 5,870.3 | 3.42× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 2,455.7 | 716.5 | 3.43× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 3,946.0 | 1,151.0 | 3.43× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,399.9 | 3.43× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 30,582.5 | 8,916.5 | 3.43× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,195.3 | 348.4 | 3.43× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 20,990.9 | 6,118.2 | 3.43× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 469,900.0 | 136,960.0 | 3.43× faster |
| Contour: multiply row | 31 × 3, float64 | 1,283.5 | 374.0 | 3.43× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,205.8 | 1,808.3 | 3.43× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,608,380.0 | 1,634,080.0 | 3.43× faster |
| Output reuse: equal | 8 × 3, float64 | 686.5 | 200.0 | 3.43× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 44,633.3 | 13,000.0 | 3.43× faster |
| Output reuse: left shift | 8 × 3, int64 | 788.0 | 229.5 | 3.43× faster |
| Output reuse: less equal | 8 × 3, float64 | 683.8 | 199.0 | 3.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,112.5 | 1,196.1 | 3.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 11,323.8 | 3,293.4 | 3.44× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 40,362.5 | 11,737.5 | 3.44× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 3,239.6 | 941.7 | 3.44× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,546.4 | 449.5 | 3.44× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 44,500.0 | 12,933.3 | 3.44× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 3,168.7 | 920.8 | 3.44× faster |
| Arguments: interp period | 512 elements | 20,385.0 | 5,920.0 | 3.44× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 152,881.5 | 44,376.8 | 3.45× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 69,861.0 | 20,277.0 | 3.45× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 3,505.0 | 1,017.0 | 3.45× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 951.9 | 276.1 | 3.45× faster |
| intp | scalar 3 | 374.0 | 108.5 | 3.45× faster |
| integer operator.not equal | 3 elements, int64 | 537.8 | 156.0 | 3.45× faster |
| integer operator.greater equal | 3 elements, int64 | 538.9 | 156.3 | 3.45× faster |
| bitwise or | 1,024 elements | 1,037.3 | 300.6 | 3.45× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,760.0 | 510.0 | 3.45× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 39,400.0 | 11,412.5 | 3.45× faster |
| eye | 32 × 32 | 1,638.5 | 474.2 | 3.45× faster |
| Arguments: bincount minlength | 512 elements | 3,075.0 | 890.0 | 3.45× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 924.1 | 267.4 | 3.46× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 3,428.5 | 991.5 | 3.46× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 479,520.0 | 138,660.0 | 3.46× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 43,466.7 | 12,566.6 | 3.46× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 6,400.0 | 1,850.0 | 3.46× faster |
| trace | 32 × 32 | 1,449.5 | 418.7 | 3.46× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,299.9 | 3.46× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 3,245.8 | 937.5 | 3.46× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 43,766.7 | 12,633.3 | 3.46× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 10,361.9 | 2,990.5 | 3.46× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 70,479.5 | 20,337.0 | 3.47× faster |
| Output reuse: divide: rank 1, same shape, separate | 300,000, float64 | 158,910.0 | 45,852.0 | 3.47× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 43,900.0 | 12,666.6 | 3.47× faster |
| Contour: multiply row | 48 × 2, float64 | 1,327.5 | 383.0 | 3.47× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 2,519.6 | 725.8 | 3.47× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 40,362.5 | 11,625.0 | 3.47× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 3,638.5 | 1,047.0 | 3.48× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 953.1 | 274.1 | 3.48× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, int64 | 4,166.0 | 1,198.0 | 3.48× faster |
| integer operator.greater | 3 elements, int64 | 542.7 | 156.0 | 3.48× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,528.9 | 439.2 | 3.48× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,523.4 | 437.5 | 3.48× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 918.2 | 263.6 | 3.48× faster |
| Contour: multiply integer tuple | 32 × 3, float64 | 2,048.5 | 588.0 | 3.48× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,350.3 | 1,822.0 | 3.49× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 41,650.0 | 11,950.0 | 3.49× faster |
| integer operator.negative | 1,024 elements, int64 | 769.8 | 220.8 | 3.49× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,610.5 | 5,908.2 | 3.49× faster |
| Contour: multiply float tuple | 31 × 3, float64 | 1,687.5 | 483.5 | 3.49× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 10,471.4 | 3,000.0 | 3.49× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 40,012.5 | 11,462.5 | 3.49× faster |
| Contour: multiply float tuple | 32 × 3, float64 | 1,707.5 | 489.0 | 3.49× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 45,166.7 | 12,933.3 | 3.49× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 959.7 | 274.7 | 3.49× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,002.7 | 5,721.9 | 3.50× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 66,933.4 | 19,133.3 | 3.50× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 928.9 | 265.5 | 3.50× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 10,414.3 | 2,976.2 | 3.50× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,550.0 | 1,300.1 | 3.50× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,099.9 | 600.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,899.9 | 1,400.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 400.0 | 3.50× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 2,100.0 | 600.0 | 3.50× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 400.0 | 3.50× faster |
| divide: rank 1, same shape, in-place | 300,000, float64 | 132,490.0 | 37,840.0 | 3.50× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 894,752.7 | 255,529.8 | 3.50× faster |
| Arguments: full like array fill | 8 × 3, float64 | 1,032.8 | 294.7 | 3.50× faster |
| Contour: assign row | 40 × 2, float64 | 326.0 | 93.0 | 3.51× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 3,547.8 | 1,012.0 | 3.51× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 10,952.4 | 3,123.8 | 3.51× faster |
| divide: rank 2, same shape, in-place | 100,000 × 3, float64 | 134,780.0 | 38,432.0 | 3.51× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 1,008,600.0 | 287,580.0 | 3.51× faster |
| bitwise and | 1,024 elements | 1,041.1 | 296.8 | 3.51× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, bool | 814.0 | 232.0 | 3.51× faster |
| copy | 3 elements | 608.7 | 173.5 | 3.51× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 941.4 | 268.3 | 3.51× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 934.1 | 266.1 | 3.51× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 6,404.8 | 1,823.8 | 3.51× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,043.0 | 1,435.5 | 3.51× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 3,407.0 | 968.0 | 3.52× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 893,506.0 | 253,819.0 | 3.52× faster |
| Output reuse: floor divide | 8 × 3, float64 | 983.0 | 279.0 | 3.52× faster |
| Contour: multiply integer tuple | 31 × 3, float64 | 2,058.0 | 584.0 | 3.52× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 30,547.5 | 8,665.5 | 3.53× faster |
| Contour: multiply row | 47 × 2, float64 | 1,363.0 | 386.5 | 3.53× faster |
| Output reuse: divide: rank 3, same shape, left | 1,000 × 100 × 3, float64 | 133,196.0 | 37,738.0 | 3.53× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 786.2 | 222.7 | 3.53× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 6,304.8 | 1,785.7 | 3.53× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 3,575.0 | 1,012.0 | 3.53× faster |
| bitwise xor | 1,024 elements | 1,051.9 | 297.6 | 3.53× faster |
| eye | 2 × 2 | 1,258.7 | 356.0 | 3.54× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 9,700.2 | 2,743.3 | 3.54× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 3,519.0 | 995.0 | 3.54× faster |
| Output reuse: divide: rank 2, same shape, right | 100,000 × 3, float64 | 133,770.0 | 37,808.0 | 3.54× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 2,170.2 | 613.0 | 3.54× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 59,390.5 | 16,765.0 | 3.54× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, int64 | 3,600.0 | 1,016.0 | 3.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.1 | 1,099.9 | 3.55× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 9,026.3 | 2,543.9 | 3.55× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 3,520.0 | 992.0 | 3.55× faster |
| Contour: multiply row | 40 × 2, float64 | 1,320.5 | 372.0 | 3.55× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 9,858.7 | 2,773.8 | 3.55× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 3,743.0 | 1,053.0 | 3.55× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,548.0 | 435.2 | 3.56× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 968.5 | 272.2 | 3.56× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 968.7 | 272.1 | 3.56× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 561,112.0 | 157,539.3 | 3.56× faster |
| Output reuse: divide: rank 1, same shape, right | 300,000, float64 | 134,506.0 | 37,742.0 | 3.56× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 10,803.5 | 3,030.5 | 3.56× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,749.2 | 5,814.1 | 3.57× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 10,914.0 | 3,057.5 | 3.57× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 160,690.2 | 45,013.2 | 3.57× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 2,499.9 | 700.1 | 3.57× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 2,499.9 | 700.1 | 3.57× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 2,500.1 | 700.0 | 3.57× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 2,500.1 | 700.0 | 3.57× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,499.9 | 699.9 | 3.57× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,467.2 | 410.7 | 3.57× faster |
| Contour: multiply integer tuple | 48 × 2, float64 | 2,110.5 | 590.5 | 3.57× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,556.0 | 2,113.3 | 3.58× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,468.2 | 410.3 | 3.58× faster |
| Contour: multiply row | 36 × 2, float64 | 1,309.5 | 365.5 | 3.58× faster |
| Output reuse: divide: rank 3, same shape, right | 1,000 × 100 × 3, float64 | 135,588.0 | 37,840.0 | 3.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,299.9 | 1,200.0 | 3.58× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 4,358.5 | 1,216.0 | 3.58× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 987.3 | 275.3 | 3.59× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 561,085.8 | 156,372.0 | 3.59× faster |
| divide: rank 2, column divisor, in-place | 2,048 × 3, float64 | 20,062.0 | 5,590.0 | 3.59× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 286,016.0 | 79,679.0 | 3.59× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,610.0 | 1,840.7 | 3.59× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 71,224.3 | 19,832.2 | 3.59× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 705,860.0 | 196,520.0 | 3.59× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 411,300.0 | 114,466.6 | 3.59× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 9,740.2 | 2,709.5 | 3.59× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,619.1 | 4,341.0 | 3.60× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 9,693.5 | 2,692.7 | 3.60× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 499.9 | 3.60× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 17,997.0 | 4,997.0 | 3.60× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 65,466.6 | 18,166.6 | 3.60× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,537.5 | 426.3 | 3.61× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,775.0 | 1,046.1 | 3.61× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 3,735.0 | 1,035.0 | 3.61× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 65,233.3 | 18,066.6 | 3.61× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 3,528.7 | 976.2 | 3.61× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,536.5 | 1,807.8 | 3.62× faster |
| Contour: multiply integer tuple | 47 × 2, float64 | 2,047.0 | 566.0 | 3.62× faster |
| ptp | 3 elements | 2,467.5 | 682.3 | 3.62× faster |
| Arguments: full dtype | 8 × 3, int64 | 1,055.0 | 291.5 | 3.62× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 10,152.4 | 2,804.8 | 3.62× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 1,113,860.0 | 307,440.0 | 3.62× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 48,989.5 | 13,521.0 | 3.62× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 10,400.0 | 2,866.7 | 3.63× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,070,380.0 | 294,700.0 | 3.63× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 4,417.5 | 1,215.8 | 3.63× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 3,804.5 | 1,047.0 | 3.63× faster |
| cumsum | 1,024 elements | 3,967.5 | 1,091.7 | 3.63× faster |
| Output reuse: divide: rank 2, same shape, left | 100,000 × 3, float64 | 135,932.0 | 37,352.0 | 3.64× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 566,430.0 | 155,633.0 | 3.64× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,295.3 | 355.8 | 3.64× faster |
| sort | 3 elements, non-monotonic | 1,106.0 | 303.7 | 3.64× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 10,426.5 | 2,863.0 | 3.64× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 566,451.8 | 155,415.0 | 3.64× faster |
| Contour: multiply integer tuple | 40 × 2, float64 | 2,006.5 | 550.5 | 3.64× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,035.0 | 3,570.0 | 3.65× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,878.5 | 1,061.3 | 3.65× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 1,282.0 | 350.5 | 3.66× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 2,506.2 | 684.5 | 3.66× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,821.5 | 497.5 | 3.66× faster |
| Contour: multiply integer tuple | 36 × 2, float64 | 1,996.0 | 545.0 | 3.66× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 9,450.0 | 2,580.0 | 3.66× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 456,180.0 | 124,480.0 | 3.66× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,400.0 | 1,200.0 | 3.67× faster |
| in-place add | 3 elements | 1,100.1 | 299.9 | 3.67× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 3,614.0 | 985.0 | 3.67× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 482,720.0 | 131,400.0 | 3.67× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 10,585.7 | 2,876.2 | 3.68× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 699,940.0 | 190,120.0 | 3.68× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,410.0 | 1,740.0 | 3.68× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 38,129.0 | 10,347.5 | 3.68× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 19,861.3 | 5,376.6 | 3.69× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 593,760.0 | 160,560.0 | 3.70× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 38,370.5 | 10,372.5 | 3.70× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 10,923.8 | 2,952.4 | 3.70× faster |
| integer add | 1,024 elements, int64 | 1,103.8 | 298.3 | 3.70× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 160,513.3 | 43,344.8 | 3.70× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 3,764.0 | 1,016.0 | 3.70× faster |
| Output reuse: add | 32,768 elements, packed float64 | 12,017.0 | 3,235.0 | 3.71× faster |
| Array method: all | 1,024 elements | 2,235.5 | 601.8 | 3.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,554.3 | 417.6 | 3.72× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,080.7 | 290.0 | 3.73× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 9,700.0 | 2,600.0 | 3.73× faster |
| 2D vector cross product | pre-existing rows | 469.9 | 125.7 | 3.74× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 25,429.5 | 6,801.0 | 3.74× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 4,045.0 | 1,081.0 | 3.74× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 19,877.7 | 5,305.5 | 3.75× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 11,185.5 | 2,985.2 | 3.75× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 1,499.9 | 400.0 | 3.75× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 1,499.9 | 400.0 | 3.75× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 1,499.9 | 400.0 | 3.75× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,499.9 | 400.0 | 3.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,499.9 | 400.0 | 3.75× faster |
| in-place bitwise and | 1,024 elements | 1,499.9 | 400.0 | 3.75× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 191,596.7 | 51,096.2 | 3.75× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.2 | 1,200.0 | 3.75× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,500.1 | 400.0 | 3.75× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 4, float64 | 368,038.0 | 98,126.0 | 3.75× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 13,072.0 | 3,478.5 | 3.76× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 147,874.7 | 39,325.5 | 3.76× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,895.7 | 2,897.2 | 3.76× faster |
| rollaxis | 1 × 3 | 826.5 | 219.7 | 3.76× faster |
| full | 3 elements | 877.5 | 233.3 | 3.76× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,276.0 | 2,994.5 | 3.77× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 3,768.0 | 1,000.0 | 3.77× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 3,731.0 | 989.0 | 3.77× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,495.3 | 1,721.3 | 3.77× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 147,204.0 | 39,001.0 | 3.77× faster |
| Output reuse: any | 512 × 3, float64 | 8,784.0 | 2,326.7 | 3.78× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 19,903.9 | 5,270.3 | 3.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,393.5 | 1,427.3 | 3.78× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 35,937 elements | 173,040.0 | 45,740.0 | 3.78× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,107.5 | 2,667.5 | 3.79× faster |
| Array method: sum | 3 elements | 659.8 | 174.1 | 3.79× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,537.0 | 933.3 | 3.79× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 12,422.0 | 3,276.5 | 3.79× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,542.2 | 1,725.3 | 3.79× faster |
| Contour: flatnonzero sparse | 4,096 elements | 1,841.7 | 485.4 | 3.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,359.5 | 1,412.2 | 3.80× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 4, float64 | 369,956.0 | 97,466.0 | 3.80× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,300.0 | 2,450.0 | 3.80× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,005.0 | 1,578.5 | 3.80× faster |
| Output reuse: fmax: paired column views, reversed, left | 35,937 rows, parent width 3, float64 | 222,540.0 | 58,480.0 | 3.81× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,959.8 | 1,039.8 | 3.81× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 27,301.5 | 7,167.0 | 3.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,714.1 | 5,428.1 | 3.82× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 46,940.0 | 12,300.0 | 3.82× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 35,600.0 | 9,312.5 | 3.82× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,328.7 | 609.0 | 3.82× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,259.5 | 2,941.5 | 3.83× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 6, float64 | 729,808.0 | 190,654.0 | 3.83× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 852.3 | 222.5 | 3.83× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 26,862.5 | 7,012.5 | 3.83× faster |
| Output reuse: divide: rank 2, column divisor, separate | 2,048 × 3, float64 | 20,266.0 | 5,284.0 | 3.84× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 26,850.0 | 7,000.0 | 3.84× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 602,686.8 | 157,081.5 | 3.84× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 27,387.5 | 7,137.5 | 3.84× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,293.7 | 2,942.7 | 3.84× faster |
| Output reuse: divide: rank 2, column divisor, left | 2,048 × 3, float64 | 20,194.0 | 5,258.0 | 3.84× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 599,515.0 | 156,093.0 | 3.84× faster |
| Arguments: full dtype | 512 × 3, int64 | 1,460.0 | 380.0 | 3.84× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,799.8 | 2,550.1 | 3.84× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 4,714.0 | 1,226.3 | 3.84× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,101.0 | 1,587.0 | 3.84× faster |
| ix | 1,024 elements | 2,419.1 | 629.0 | 3.85× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 8,696.5 | 2,259.6 | 3.85× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 8,255.0 | 2,140.0 | 3.86× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,098.3 | 1,580.8 | 3.86× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 604,362.2 | 156,605.0 | 3.86× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 3,259,466.7 | 844,366.7 | 3.86× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 26,937.5 | 6,975.0 | 3.86× faster |
| Array protocol: iter | 3 int64 elements | 593.3 | 153.6 | 3.86× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 411,833.3 | 106,633.3 | 3.86× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 4,165.0 | 1,078.0 | 3.86× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 5,894.3 | 1,524.5 | 3.87× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 8,712.3 | 2,252.6 | 3.87× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,116.0 | 288.0 | 3.87× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 410,366.6 | 105,566.7 | 3.89× faster |
| Arguments: unravel index order | 512 coordinates, F order | 11,900.0 | 3,060.0 | 3.89× faster |
| Array method: min | 3 elements | 669.4 | 172.1 | 3.89× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 3,523,533.4 | 905,400.0 | 3.89× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 599,518.5 | 153,853.8 | 3.90× faster |
| array equiv | 3 elements | 1,953.7 | 501.2 | 3.90× faster |
| Output reuse: divide: rank 1, same shape, left | 300,000, float64 | 148,568.0 | 38,106.0 | 3.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,099.9 | 1,049.9 | 3.90× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,299.9 | 1,099.9 | 3.91× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,956.3 | 1,267.5 | 3.91× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,263.9 | 323.1 | 3.91× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,824.3 | 3,783.3 | 3.92× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,600.1 | 2,450.0 | 3.92× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 164,687.0 | 41,962.5 | 3.92× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 26,462.5 | 6,737.5 | 3.93× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 407,233.3 | 103,600.0 | 3.93× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,550,240.0 | 648,720.0 | 3.93× faster |
| operator.xor | 1,024 elements | 1,139.9 | 289.9 | 3.93× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 6,337.5 | 1,611.5 | 3.93× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 24,400.0 | 6,200.0 | 3.94× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,615.2 | 410.2 | 3.94× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 35,737.5 | 9,062.5 | 3.94× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,755.2 | 445.0 | 3.94× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 26,907.5 | 6,820.5 | 3.95× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 26,650.0 | 6,750.0 | 3.95× faster |
| Array method: max | 3 elements | 671.9 | 170.2 | 3.95× faster |
| sign | 1,024 elements | 1,440.4 | 364.7 | 3.95× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 3,374.2 | 852.2 | 3.96× faster |
| Output reuse: fmin: paired column views, reversed, left | 35,937 rows, parent width 3, float64 | 222,520.0 | 56,200.0 | 3.96× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 4,039.0 | 1,019.0 | 3.96× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,308,460.0 | 582,400.0 | 3.96× faster |
| Arguments: searchsorted right | 512 elements | 1,150.0 | 290.0 | 3.97× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,560,680.0 | 645,240.0 | 3.97× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,133,515.0 | 285,566.2 | 3.97× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 27,300.0 | 6,862.5 | 3.98× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 3,943.0 | 991.0 | 3.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,553.0 | 1,395.5 | 3.98× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 3,968.0 | 997.0 | 3.98× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 4,323.5 | 1,086.0 | 3.98× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 3,279.3 | 823.4 | 3.98× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 3,821.0 | 959.0 | 3.98× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 419,920.0 | 105,340.0 | 3.99× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,452.0 | 2,621.7 | 3.99× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 29,227.5 | 7,319.5 | 3.99× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 3,951.0 | 989.0 | 3.99× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 3,651,200.0 | 913,566.7 | 4.00× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 3,834.0 | 959.0 | 4.00× faster |
| in-place subtract | 1,024 elements | 1,599.8 | 400.0 | 4.00× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,080.0 | 520.0 | 4.00× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,000.0 | 6,500.0 | 4.00× faster |
| in-place add | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| in-place bitwise xor | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,099.9 | 4.00× faster |
| Output reuse: sum | 512 × 3, float64 | 7,297.0 | 1,823.2 | 4.00× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,614,780.0 | 902,260.0 | 4.01× faster |
| unique: return counts | 512 elements | 14,440.0 | 3,600.0 | 4.01× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 3, float64 | 353,606.0 | 88,128.0 | 4.01× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 7, float64 | 735,476.0 | 183,292.0 | 4.01× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 10,370.2 | 2,584.2 | 4.01× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 13,832.5 | 3,447.0 | 4.01× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,289,180.0 | 570,000.0 | 4.02× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,383,820.0 | 1,339,620.0 | 4.02× faster |
| 2D vector addition | existing row, tuple as left operand | 773.7 | 192.4 | 4.02× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 26,962.5 | 6,700.0 | 4.02× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 1,212,760.0 | 301,240.0 | 4.03× faster |
| ix | 3 elements | 2,379.7 | 590.9 | 4.03× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,436.3 | 356.2 | 4.03× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 1,190.3 | 295.0 | 4.03× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 780.7 | 193.5 | 4.03× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 8, float64 | 780,156.0 | 193,232.0 | 4.04× faster |
| Array protocol: contains | 1,024 int64 elements | 2,132.7 | 527.7 | 4.04× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 3, float64 | 353,252.0 | 87,406.0 | 4.04× faster |
| 2D vector subtraction | existing row, tuple as left operand | 788.2 | 195.0 | 4.04× faster |
| divide: rank 2, column divisor, allocate | 2,048 × 3, float64 | 20,676.0 | 5,114.0 | 4.04× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,418.2 | 2,576.8 | 4.04× faster |
| Output reuse: divide: rank 3, column divisor, separate | 1,000 × 100 × 3, float64 | 989,060.0 | 244,470.0 | 4.05× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,403,200.0 | 1,334,560.0 | 4.05× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 26,657.0 | 6,581.2 | 4.05× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 3,324.6 | 820.7 | 4.05× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 19,670.7 | 4,855.1 | 4.05× faster |
| Output reuse: divide: rank 2, column divisor, separate | 100,000 × 3, float64 | 1,009,618.0 | 249,142.0 | 4.05× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 352,978.7 | 87,088.5 | 4.05× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 3,296.0 | 812.8 | 4.06× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,035.2 | 994.5 | 4.06× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 5,518.5 | 1,360.0 | 4.06× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 4,037.0 | 994.0 | 4.06× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 583,740.0 | 143,680.0 | 4.06× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,276.0 | 805.8 | 4.07× faster |
| argwhere | 1,024 elements | 6,984.0 | 1,717.0 | 4.07× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 8,189.5 | 2,012.3 | 4.07× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,050.0 | 6,400.0 | 4.07× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,302.0 | 565.5 | 4.07× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,633.2 | 400.8 | 4.08× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,466.2 | 604.7 | 4.08× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 3,213.7 | 787.2 | 4.08× faster |
| 3D vector subtraction | existing row, tuple as left operand | 825.2 | 202.1 | 4.08× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 5,865.5 | 1,434.0 | 4.09× faster |
| Arguments: index range | 8 × 3, float64 | 2,186.5 | 534.5 | 4.09× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,800.0 | 440.0 | 4.09× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,638.3 | 400.4 | 4.09× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,600.1 | 6,499.9 | 4.09× faster |
| 3D vector addition | existing row, tuple as left operand | 809.5 | 197.8 | 4.09× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,090.5 | 2,460.2 | 4.10× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,805.0 | 440.0 | 4.10× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,129.0 | 2,223.0 | 4.11× faster |
| Arguments: full like dtype | 8 × 3, int64 | 1,421.7 | 346.0 | 4.11× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 4,019.0 | 978.0 | 4.11× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,511.5 | 2,554.7 | 4.11× faster |
| divide: rank 3, column divisor, in-place | 1,000 × 100 × 3, float64 | 981,808.0 | 238,612.0 | 4.11× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,047.0 | 1,469.5 | 4.12× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 819.4 | 199.0 | 4.12× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 4,020.0 | 976.0 | 4.12× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 4,083.0 | 991.0 | 4.12× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 3,364.8 | 816.4 | 4.12× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 4,402.5 | 1,068.0 | 4.12× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 3, float64 | 354,258.0 | 85,936.0 | 4.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,800.0 | 6,500.0 | 4.12× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 822.4 | 199.4 | 4.12× faster |
| 2D vector subtraction | existing row, tuple as right operand | 787.4 | 190.9 | 4.12× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 512 × 64 | 36,300.0 | 8,800.0 | 4.13× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 5,279.0 | 1,279.5 | 4.13× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,644.8 | 883.3 | 4.13× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 609,019.0 | 147,512.0 | 4.13× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 808.9 | 195.9 | 4.13× faster |
| Output reuse: divide: rank 3, column divisor, left | 1,000 × 100 × 3, float64 | 981,230.0 | 237,520.0 | 4.13× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,383.5 | 819.0 | 4.13× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 784.2 | 189.8 | 4.13× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 38,425.0 | 9,300.0 | 4.13× faster |
| copy | 1,024 elements | 966.0 | 233.7 | 4.13× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,408.0 | 2,034.0 | 4.13× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 3,462.5 | 837.5 | 4.13× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,545.8 | 2,549.2 | 4.14× faster |
| 2D vector addition | existing row, tuple as right operand | 783.1 | 189.1 | 4.14× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 4,086.0 | 986.0 | 4.14× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 5,534.5 | 1,335.5 | 4.14× faster |
| full | 1,024 elements | 1,207.3 | 291.3 | 4.15× faster |
| distance | 1,024 elements | 2,746.9 | 662.5 | 4.15× faster |
| integer operator.add | 1,024 elements, int64 | 1,198.1 | 288.9 | 4.15× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,400.1 | 5,400.0 | 4.15× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 5, float64 | 628,564.0 | 151,492.0 | 4.15× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,128.5 | 1,476.7 | 4.15× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 1,116.8 | 269.0 | 4.15× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,209.2 | 291.0 | 4.15× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 1,425.3 | 343.0 | 4.16× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 64,751.5 | 15,574.5 | 4.16× faster |
| 3D vector addition | existing row, tuple as right operand | 815.8 | 196.2 | 4.16× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 4,351.3 | 1,046.3 | 4.16× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 801.3 | 192.5 | 4.16× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 367,301.5 | 88,251.7 | 4.16× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 592,180.0 | 142,260.0 | 4.16× faster |
| Output reuse: divide: rank 2, column divisor, left | 100,000 × 3, float64 | 1,007,708.0 | 241,944.0 | 4.17× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 4,495.3 | 1,079.3 | 4.17× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,000.0 | 480.0 | 4.17× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 3,387.5 | 812.5 | 4.17× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 1,410.2 | 338.2 | 4.17× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 4,099.0 | 983.0 | 4.17× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,456.2 | 349.2 | 4.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,824.5 | 1,396.3 | 4.17× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 576 × 3 | 8,082.5 | 1,936.8 | 4.17× faster |
| divide: rank 2, column divisor, in-place | 100,000 × 3, float64 | 1,007,786.0 | 241,414.0 | 4.17× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 609,488.8 | 146,000.7 | 4.17× faster |
| Column-major output: bitwise and | 99 × 331, int64, transposed | 18,124.6 | 4,340.3 | 4.18× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 36,487.5 | 8,737.5 | 4.18× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 366,749.3 | 87,804.0 | 4.18× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 36,400.0 | 8,712.5 | 4.18× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 3,325.0 | 795.8 | 4.18× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,599.9 | 1,100.1 | 4.18× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 1,100.1 | 4.18× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 3,641.0 | 870.7 | 4.18× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 366,929.7 | 87,741.0 | 4.18× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,625.8 | 388.7 | 4.18× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,790,840.0 | 428,080.0 | 4.18× faster |
| Column-major output: bitwise xor | 99 × 331, int64, transposed | 17,820.7 | 4,259.3 | 4.18× faster |
| broadcast arrays | 1,024 elements | 1,606.7 | 384.0 | 4.18× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,904.0 | 694.0 | 4.18× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 3,417,500.0 | 816,100.0 | 4.19× faster |
| copysign | 1,024 elements | 3,000.5 | 716.5 | 4.19× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 576 × 3 | 7,780.7 | 1,857.9 | 4.19× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,391.5 | 332.3 | 4.19× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 24,770.3 | 5,914.0 | 4.19× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 64,912.0 | 15,493.5 | 4.19× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,096.2 | 1,453.5 | 4.19× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 37,633.3 | 8,966.6 | 4.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,635.9 | 389.5 | 4.20× faster |
| broadcast arrays | 3 elements | 1,551.0 | 369.0 | 4.20× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,700.1 | 5,400.0 | 4.20× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 164,457.0 | 39,121.8 | 4.20× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 36,162.5 | 8,600.0 | 4.20× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 4,207.0 | 1,000.0 | 4.21× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 911,034.0 | 216,520.8 | 4.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,300.1 | 5,299.9 | 4.21× faster |
| 3D vector subtraction | existing row, tuple as right operand | 831.3 | 197.5 | 4.21× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 36,350.0 | 8,625.0 | 4.21× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 3,337.5 | 791.7 | 4.22× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,397.2 | 804.8 | 4.22× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 901,586.0 | 213,517.2 | 4.22× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,356.0 | 794.8 | 4.22× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 8,890.0 | 2,105.0 | 4.22× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,335.0 | 1,500.0 | 4.22× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 8,254.4 | 1,952.6 | 4.23× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 3,161.4 | 747.4 | 4.23× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,000.0 | 2,599.8 | 4.23× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 8,808.8 | 2,078.9 | 4.24× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,930,840.0 | 1,163,000.0 | 4.24× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,250.0 | 4.24× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 8,594.7 | 2,026.3 | 4.24× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 12,416.5 | 2,924.5 | 4.25× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 3,428.1 | 807.0 | 4.25× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 802.3 | 188.7 | 4.25× faster |
| Arguments: ones dtype | 8 × 3, int64 | 1,027.0 | 241.5 | 4.25× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 8,500.0 | 1,998.2 | 4.25× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 8,573.7 | 2,014.0 | 4.26× faster |
| Output reuse: fmax: paired column views, reversed, left | 35,937 rows, parent width 2, float64 | 224,540.0 | 52,720.0 | 4.26× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,487.5 | 818.7 | 4.26× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 350,601.2 | 82,307.0 | 4.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,650.0 | 1,091.5 | 4.26× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 596,260.0 | 139,960.0 | 4.26× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 16,277.5 | 3,819.5 | 4.26× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,778.7 | 886.3 | 4.26× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 919,147.7 | 215,531.7 | 4.26× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 826.8 | 193.8 | 4.27× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,952.3 | 457.5 | 4.27× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 906,286.0 | 212,305.7 | 4.27× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 1,127,863.2 | 264,017.5 | 4.27× faster |
| Output reuse: all | 512 × 3, float64 | 9,402.8 | 2,200.5 | 4.27× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 29,912.2 | 6,999.0 | 4.27× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 8,164.9 | 1,908.8 | 4.28× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 38,933.3 | 9,100.0 | 4.28× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,348.3 | 1,016.0 | 4.28× faster |
| Column-major output: bitwise or | 99 × 331, int64, transposed | 18,165.9 | 4,240.8 | 4.28× faster |
| bitwise not | 1,024 elements | 960.0 | 223.9 | 4.29× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,973,720.0 | 1,159,440.0 | 4.29× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 167,815.7 | 39,097.5 | 4.29× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,065.0 | 2,110.0 | 4.30× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 37,666.6 | 8,766.7 | 4.30× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,195.0 | 1,440.5 | 4.30× faster |
| full like | 3 elements | 1,257.5 | 292.2 | 4.30× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,250.1 | 5,400.0 | 4.31× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 38,275.0 | 8,887.5 | 4.31× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,064.7 | 711.5 | 4.31× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,305.0 | 2,160.0 | 4.31× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 329,403.5 | 76,421.7 | 4.31× faster |
| integer remainder | 1,024 elements, int64 | 7,903.5 | 1,831.8 | 4.31× faster |
| array equal | 3 elements | 1,705.2 | 395.0 | 4.32× faster |
| Column-major output: add | 99 × 331, int64, transposed | 18,347.8 | 4,246.1 | 4.32× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 5,437.5 | 1,258.3 | 4.32× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 35,937 elements | 187,520.0 | 43,380.0 | 4.32× faster |
| Arguments: stack axis | 8 × 3, float64 | 3,012.7 | 696.5 | 4.33× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 329,466.0 | 76,131.8 | 4.33× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 4,224.0 | 976.0 | 4.33× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,451.0 | 797.2 | 4.33× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,239.5 | 1,902.5 | 4.33× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,188.0 | 1,428.7 | 4.33× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 349,754.8 | 80,735.7 | 4.33× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,265.0 | 3,985.0 | 4.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,590.2 | 828.1 | 4.34× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 8,735.1 | 2,014.0 | 4.34× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 5,620.8 | 1,295.8 | 4.34× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 9,124.6 | 2,103.5 | 4.34× faster |
| Arguments: ones dtype | 512 × 3, int64 | 1,410.0 | 325.0 | 4.34× faster |
| Output reuse: stack | 512 × 3, float64 | 7,345.0 | 1,689.0 | 4.35× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 327,555.5 | 75,316.7 | 4.35× faster |
| bitwise invert | 1,024 elements | 963.2 | 221.1 | 4.36× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 8,859.6 | 2,031.6 | 4.36× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 5,687.5 | 1,304.2 | 4.36× faster |
| integer mod | 1,024 elements, int64 | 7,998.8 | 1,833.9 | 4.36× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,100.1 | 4.36× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 42,297.2 | 9,693.5 | 4.36× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 36,233.3 | 8,299.9 | 4.37× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 330,424.7 | 75,673.0 | 4.37× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 350,226.3 | 80,206.7 | 4.37× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 3,171.0 | 726.0 | 4.37× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 8,229.8 | 1,884.2 | 4.37× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 36,400.0 | 8,333.3 | 4.37× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 3,164.0 | 724.0 | 4.37× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,199.6 | 1,875.4 | 4.37× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 14,377.0 | 3,287.0 | 4.37× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 8,180.7 | 1,870.2 | 4.37× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,510.0 | 1,030.0 | 4.38× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 5,516.7 | 1,258.3 | 4.38× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,710.0 | 390.0 | 4.38× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 8,717.5 | 1,987.7 | 4.39× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 8,066.7 | 1,838.6 | 4.39× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,926.0 | 894.5 | 4.39× faster |
| diff | 3 elements | 2,388.0 | 544.0 | 4.39× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 35,866.7 | 8,166.7 | 4.39× faster |
| flatnonzero | 3 elements | 1,365.0 | 310.7 | 4.39× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,386.1 | 315.5 | 4.39× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 11,908.0 | 2,708.0 | 4.40× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 35,045.0 | 7,968.5 | 4.40× faster |
| unique with inverse indices | 512 elements, int64, reversed | 27,049.9 | 6,150.0 | 4.40× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 8,044.7 | 1,828.8 | 4.40× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 5,554.2 | 1,262.5 | 4.40× faster |
| identity | 32 × 32 | 2,215.0 | 503.3 | 4.40× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 3,003.0 | 682.0 | 4.40× faster |
| hstack | 1,024 elements | 2,434.9 | 552.9 | 4.40× faster |
| take | 3 elements | 1,193.8 | 270.8 | 4.41× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 349,020.0 | 79,128.8 | 4.41× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 5,587.5 | 1,266.7 | 4.41× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,266.5 | 1,873.0 | 4.41× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 3,402.0 | 770.7 | 4.41× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,299.9 | 1,200.0 | 4.42× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 3,015.0 | 682.0 | 4.42× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 8,119.3 | 1,835.1 | 4.42× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,288.0 | 1,420.8 | 4.43× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 450,780.0 | 101,800.0 | 4.43× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.1 | 699.9 | 4.43× faster |
| Arguments: searchsorted right | 8 elements | 1,110.8 | 250.7 | 4.43× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,700.0 | 1,060.0 | 4.43× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 13,298.0 | 2,999.0 | 4.43× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 6,860.0 | 1,545.0 | 4.44× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,072.5 | 241.5 | 4.44× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 39,833.3 | 8,966.7 | 4.44× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 12,066.0 | 2,716.0 | 4.44× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,055.7 | 1,813.0 | 4.44× faster |
| stack | 1,024 elements | 3,272.9 | 735.9 | 4.45× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 36,200.0 | 8,133.3 | 4.45× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 35,433.0 | 7,957.5 | 4.45× faster |
| unravel index | 1,024 elements | 15,487.5 | 3,475.0 | 4.46× faster |
| vecdot | 3 elements | 1,018.5 | 228.5 | 4.46× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 403,120.0 | 90,400.0 | 4.46× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 427,520.0 | 95,840.0 | 4.46× faster |
| Output reuse: mean | 512 × 3, float64 | 9,922.5 | 2,223.3 | 4.46× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,736.5 | 1,506.5 | 4.47× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 3,620.0 | 809.0 | 4.47× faster |
| Contour: flatnonzero sparse | 2,048 elements | 1,679.4 | 375.3 | 4.48× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,474.0 | 328.8 | 4.48× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,480.0 | 329.5 | 4.49× faster |
| coplanar: integer points | 10,000 elements | 107,949.3 | 24,017.3 | 4.49× faster |
| interp | 3 elements | 1,181.5 | 262.7 | 4.50× faster |
| 2D reflected remainder | 48 × 64 int64, reversed, scalar 17 | 24,300.1 | 5,400.0 | 4.50× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 1,800.0 | 400.0 | 4.50× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 512 × 8 | 5,795.8 | 1,287.5 | 4.50× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 6,343.0 | 1,408.0 | 4.50× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 576 × 3 | 8,422.8 | 1,868.4 | 4.51× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 22,999.9 | 5,100.2 | 4.51× faster |
| integer floor divide | 1,024 elements, int64 | 7,836.6 | 1,736.1 | 4.51× faster |
| full like | 1,024 elements | 1,528.2 | 338.5 | 4.51× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 14,279.3 | 3,162.8 | 4.51× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 8,982.5 | 1,989.5 | 4.51× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 38,500.0 | 8,500.0 | 4.53× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 3,486.0 | 768.0 | 4.54× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 8,370.2 | 1,842.1 | 4.54× faster |
| argmin | 1,024 elements | 1,389.2 | 305.5 | 4.55× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 8,649.1 | 1,900.0 | 4.55× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 475,840.0 | 104,460.0 | 4.56× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 13,520.7 | 2,967.6 | 4.56× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 11,400.1 | 2,499.9 | 4.56× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,829.7 | 619.5 | 4.57× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 18,366.7 | 4,016.6 | 4.57× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 2,140.7 | 468.0 | 4.57× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 2,158.5 | 471.7 | 4.58× faster |
| operator.floordiv | 1,024 elements | 7,763.4 | 1,696.5 | 4.58× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,907.0 | 635.0 | 4.58× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 4,271.5 | 932.5 | 4.58× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 36,366.7 | 7,933.3 | 4.58× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,800.1 | 1,700.1 | 4.59× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 3,602.0 | 785.0 | 4.59× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,100.0 | 2,200.0 | 4.59× faster |
| Output reuse: fmin: paired column views, reversed, left | 35,937 rows, parent width 2, float64 | 224,020.0 | 48,780.0 | 4.59× faster |
| searchsorted | 3 elements | 1,072.3 | 233.2 | 4.60× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,856.5 | 1,709.0 | 4.60× faster |
| argsort | 3 elements, non-monotonic | 1,370.2 | 298.0 | 4.60× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 2,230.5 | 484.5 | 4.60× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 13,885.0 | 3,014.0 | 4.61× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,227.5 | 1,782.2 | 4.62× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 18,700.0 | 4,050.0 | 4.62× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,850.0 | 1,699.9 | 4.62× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 39,312.5 | 8,512.5 | 4.62× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,440.0 | 960.0 | 4.63× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 3,469.0 | 750.0 | 4.63× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 40,866.7 | 8,833.3 | 4.63× faster |
| interp.unordered | 3 elements | 1,268.8 | 274.0 | 4.63× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 18,066.6 | 3,900.0 | 4.63× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 6,280.5 | 1,354.5 | 4.64× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 512 × 32 | 18,783.3 | 4,050.0 | 4.64× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,967,520.0 | 423,820.0 | 4.64× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,766.0 | 810.9 | 4.64× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,529.0 | 544.5 | 4.64× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,012,487.7 | 217,605.5 | 4.65× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 36,000.0 | 7,733.4 | 4.66× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 3,506.0 | 753.0 | 4.66× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 40,833.3 | 8,766.6 | 4.66× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 6,286.0 | 1,348.0 | 4.66× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 39,333.3 | 8,433.3 | 4.66× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 8,013.5 | 1,717.2 | 4.67× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,820.0 | 390.0 | 4.67× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 6,025.0 | 1,290.5 | 4.67× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 900,260.0 | 192,800.0 | 4.67× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 17,355.2 | 3,714.1 | 4.67× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 6,212.5 | 1,329.2 | 4.67× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 4,402.3 | 941.7 | 4.67× faster |
| invert | 1,024 elements | 1,007.0 | 215.4 | 4.68× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 11,700.0 | 2,500.1 | 4.68× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 2,273.5 | 484.0 | 4.70× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 12,586.0 | 2,676.0 | 4.70× faster |
| around | 1,024 elements | 1,779.8 | 378.3 | 4.71× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 212,820.0 | 45,220.0 | 4.71× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 512 × 32 | 18,366.7 | 3,900.0 | 4.71× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 3,740.0 | 794.0 | 4.71× faster |
| identity | 2 × 2 | 1,835.0 | 389.5 | 4.71× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,300.1 | 700.0 | 4.71× faster |
| Column-major output: add | 128 × 256, int64, transposed | 17,799.1 | 3,773.2 | 4.72× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,010.7 | 1,697.2 | 4.72× faster |
| 2D reflected remainder | 48 × 64 int64, contiguous, scalar 17 | 23,599.9 | 5,000.0 | 4.72× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 18,500.0 | 3,916.6 | 4.72× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,968.0 | 2,322.0 | 4.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,074.3 | 1,073.5 | 4.73× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,100.0 | 4.73× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 6,099.0 | 1,286.0 | 4.74× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,791.0 | 1,641.0 | 4.75× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 6,140.0 | 1,293.0 | 4.75× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 17,664.2 | 3,719.3 | 4.75× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 482,320.0 | 101,440.0 | 4.75× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 3,654.0 | 768.0 | 4.76× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,860.0 | 390.0 | 4.77× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 5,844.5 | 1,223.7 | 4.78× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,791.0 | 1,629.7 | 4.78× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,958.6 | 4,171.1 | 4.78× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,595.0 | 960.0 | 4.79× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 7,887.8 | 1,646.8 | 4.79× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,038.7 | 2,301.2 | 4.80× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,600.1 | 2,000.0 | 4.80× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 19,437.9 | 4,040.6 | 4.81× faster |
| logical and: int64 / float scalar first | 576 elements | 1,963.8 | 408.0 | 4.81× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,299.9 | 1,100.1 | 4.82× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 512 × 32 | 18,716.7 | 3,883.3 | 4.82× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 12,963.5 | 2,689.5 | 4.82× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 154,686.0 | 32,084.2 | 4.82× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 936,600.0 | 194,160.0 | 4.82× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 155,212.2 | 32,171.5 | 4.82× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,750.0 | 570.0 | 4.82× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 2,682.5 | 556.0 | 4.82× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 22,199.9 | 4,600.0 | 4.83× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 23,800.0 | 4,925.0 | 4.83× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 19,533.2 | 4,040.2 | 4.83× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 881,498.7 | 182,193.0 | 4.84× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,866.3 | 1,623.2 | 4.85× faster |
| integer divide | 3 elements, int64 | 930.3 | 191.7 | 4.85× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,178.5 | 1,273.0 | 4.85× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 7,848.5 | 1,617.0 | 4.85× faster |
| around | 3 elements | 1,283.8 | 264.2 | 4.86× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,668.0 | 549.0 | 4.86× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,180.0 | 860.0 | 4.86× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 20,571.9 | 4,226.2 | 4.87× faster |
| Arguments: index range | 512 × 3, float64 | 30,235.0 | 6,200.0 | 4.88× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 7,863.5 | 1,611.5 | 4.88× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,589.5 | 1,550.5 | 4.89× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,266.5 | 1,278.0 | 4.90× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,599.9 | 4,200.0 | 4.90× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,227.5 | 2,084.0 | 4.91× faster |
| Output reuse: nanmin | 512 × 3, float64 | 18,895.8 | 3,850.2 | 4.91× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,696.1 | 3,194.1 | 4.91× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 41,166.7 | 8,366.7 | 4.92× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 512 × 32 | 18,716.7 | 3,800.0 | 4.93× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,199.9 | 4,100.0 | 4.93× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,200.2 | 4,099.9 | 4.93× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,852.0 | 3,217.2 | 4.93× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 10,992.3 | 2,227.8 | 4.93× faster |
| logical and: int64 / int scalar first | 576 elements | 2,102.3 | 426.0 | 4.93× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 2, float64 | 337,178.0 | 68,318.0 | 4.94× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 20,348.0 | 4,112.9 | 4.95× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 487,362.0 | 98,460.0 | 4.95× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 4,265.8 | 861.7 | 4.95× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 2, float64 | 337,150.0 | 68,094.0 | 4.95× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,149.9 | 2,050.0 | 4.95× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 20,322.3 | 4,099.6 | 4.96× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,196.0 | 1,249.0 | 4.96× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 587,323.3 | 118,383.0 | 4.96× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 2, float64 | 338,556.0 | 68,220.0 | 4.96× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 354,211.3 | 71,330.0 | 4.97× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,990.0 | 1,607.7 | 4.97× faster |
| Output reuse: nanmax | 512 × 3, float64 | 18,810.5 | 3,782.7 | 4.97× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 587,474.0 | 118,117.0 | 4.97× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 354,023.8 | 71,142.5 | 4.98× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 1,026,504.5 | 206,199.5 | 4.98× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 354,436.3 | 71,193.5 | 4.98× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,240.0 | 850.0 | 4.99× faster |
| diff | 1,024 elements | 3,271.0 | 655.3 | 4.99× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 354,428.3 | 70,997.7 | 4.99× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 26,220.0 | 5,250.0 | 4.99× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 156,175.7 | 31,262.2 | 5.00× faster |
| round | 1,024 elements | 1,525.9 | 305.3 | 5.00× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,500.0 | 4,100.0 | 5.00× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,650.0 | 730.0 | 5.00× faster |
| logical and: int64 / int scalar | 576 elements | 2,152.5 | 430.3 | 5.00× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 593,883.3 | 118,501.0 | 5.01× faster |
| logical and: int64 / float scalar | 576 elements | 2,043.5 | 407.5 | 5.01× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,314.5 | 1,257.0 | 5.02× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,760.0 | 350.0 | 5.03× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,965.0 | 2,180.0 | 5.03× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,144.0 | 2,016.5 | 5.03× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,714.5 | 1,533.5 | 5.03× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 158,549.8 | 31,499.8 | 5.03× faster |
| Arguments: isclose atol | 512 × 3, float64 | 20,730.0 | 4,115.0 | 5.04× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 355,628.7 | 70,572.7 | 5.04× faster |
| Output reuse: std | 512 × 3, float64 | 28,004.5 | 5,553.5 | 5.04× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,390.0 | 870.0 | 5.05× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 18,711.0 | 3,707.2 | 5.05× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,805.2 | 1,543.5 | 5.06× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,771.5 | 1,536.5 | 5.06× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,350.0 | 860.0 | 5.06× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,121.0 | 1,605.3 | 5.06× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 7,777.3 | 1,536.2 | 5.06× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 20,815.0 | 4,110.0 | 5.06× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 584,143.2 | 115,334.7 | 5.06× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.1 | 1,300.1 | 5.08× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,664.2 | 1,509.8 | 5.08× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,650.0 | 1,899.9 | 5.08× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,278.2 | 2,022.0 | 5.08× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 488,374.5 | 96,025.7 | 5.09× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 256,260.0 | 50,340.0 | 5.09× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 359,239.0 | 70,494.8 | 5.10× faster |
| Output reuse: stack | 8 × 3, float64 | 2,874.3 | 564.0 | 5.10× faster |
| broadcast shapes | 1,024 elements | 1,627.3 | 319.2 | 5.10× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 359,648.8 | 70,369.3 | 5.11× faster |
| Output reuse: ptp | 512 × 3, float64 | 29,232.5 | 5,716.8 | 5.11× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 112,100.0 | 21,900.0 | 5.12× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,141.0 | 418.0 | 5.12× faster |
| unique: return index | 8 elements | 5,745.0 | 1,120.0 | 5.13× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,606.5 | 313.0 | 5.13× faster |
| integer true divide | 3 elements, int64 | 943.1 | 183.6 | 5.14× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 30,150.0 | 5,870.0 | 5.14× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,650.0 | 1,099.9 | 5.14× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 4,169.0 | 811.0 | 5.14× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 699.9 | 5.14× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 362,356.5 | 70,374.5 | 5.15× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 23,450.0 | 4,550.0 | 5.15× faster |
| Arguments: repeat counts | 512 × 3, float64 | 11,610.0 | 2,250.0 | 5.16× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,220.0 | 430.0 | 5.16× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 158,343.2 | 30,560.0 | 5.18× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,538.0 | 489.5 | 5.18× faster |
| broadcast shapes | 3 elements | 1,577.3 | 304.0 | 5.19× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,840.0 | 740.0 | 5.19× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 257,920.0 | 49,640.0 | 5.20× faster |
| Output reuse: prod | 512 × 3, float64 | 6,502.0 | 1,250.7 | 5.20× faster |
| integer operator.invert | 1,024 elements, int64 | 1,083.1 | 208.1 | 5.21× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,900.0 | 1,899.9 | 5.21× faster |
| moveaxis | 1 × 3 | 2,822.3 | 541.0 | 5.22× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,305.5 | 1,973.5 | 5.22× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.1 | 1,300.1 | 5.23× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 158,913.8 | 30,374.7 | 5.23× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,090,860.0 | 590,020.0 | 5.24× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 112,733.3 | 21,500.0 | 5.24× faster |
| Arguments: allclose atol | 512 × 3, float64 | 23,395.0 | 4,460.0 | 5.25× faster |
| moveaxis | 16 × 64 | 2,797.2 | 533.0 | 5.25× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 10,260.0 | 1,947.8 | 5.27× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 113,033.3 | 21,433.4 | 5.27× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 113,300.0 | 21,466.7 | 5.28× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,345.5 | 633.7 | 5.28× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.1 | 699.9 | 5.29× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 3,301.0 | 623.5 | 5.29× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,258.0 | 614.3 | 5.30× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,562.5 | 1,420.3 | 5.32× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 112,633.3 | 21,100.0 | 5.34× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,557,240.0 | 291,300.0 | 5.35× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 49,525.0 | 9,245.0 | 5.36× faster |
| inner | 3 elements | 972.2 | 181.2 | 5.36× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,105,037.8 | 205,929.0 | 5.37× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 113,633.3 | 21,133.3 | 5.38× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 17,073.6 | 3,174.6 | 5.38× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 19,770.3 | 3,674.2 | 5.38× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 23,998.3 | 4,457.5 | 5.38× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,657,400.0 | 493,240.0 | 5.39× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,700.1 | 1,800.0 | 5.39× faster |
| Arguments: std correction | 512 × 3, float64 | 28,115.0 | 5,215.0 | 5.39× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, int64 | 151,096.0 | 28,010.0 | 5.39× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 3,325.8 | 616.3 | 5.40× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,031.0 | 1,487.7 | 5.40× faster |
| round | 3 elements | 1,071.3 | 198.4 | 5.40× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,730.0 | 320.0 | 5.41× faster |
| Arguments: std dtype | 512 × 3, float64 | 28,280.0 | 5,230.0 | 5.41× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,640,880.0 | 488,320.0 | 5.41× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 19,459.0 | 3,585.9 | 5.43× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 116,333.3 | 21,433.3 | 5.43× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 49,605.0 | 9,125.0 | 5.44× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 149,744.0 | 27,516.0 | 5.44× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,800.1 | 1,800.0 | 5.44× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,455.0 | 5,960.0 | 5.45× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,666,066.7 | 305,766.6 | 5.45× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 147,328.5 | 27,036.8 | 5.45× faster |
| Output reuse: radians | 512 × 3, float64 | 2,547.8 | 467.0 | 5.46× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 19,585.2 | 3,578.9 | 5.47× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,832.8 | 1,430.5 | 5.48× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,354.0 | 429.5 | 5.48× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 19,605.0 | 3,570.0 | 5.49× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 152,470.0 | 27,746.0 | 5.50× faster |
| Arguments: std ddof | 512 × 3, float64 | 28,760.0 | 5,230.0 | 5.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,299.9 | 600.0 | 5.50× faster |
| broadcast to | 1,024 elements | 2,694.8 | 489.7 | 5.50× faster |
| stack | 3 elements | 2,500.0 | 453.2 | 5.52× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,724.5 | 1,398.0 | 5.53× faster |
| all | 1,024 elements | 3,151.8 | 570.2 | 5.53× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 396,061.0 | 71,619.8 | 5.53× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,841.5 | 1,417.0 | 5.53× faster |
| Output reuse: var | 512 × 3, float64 | 27,046.0 | 4,883.2 | 5.54× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 151,146.7 | 27,247.0 | 5.55× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,835.0 | 1,412.0 | 5.55× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 446,700.0 | 80,490.3 | 5.55× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,099,906.0 | 198,184.0 | 5.55× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 472,909.2 | 85,188.5 | 5.55× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 472,805.5 | 85,141.5 | 5.55× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,923.5 | 1,426.5 | 5.55× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 473,308.2 | 85,207.5 | 5.55× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 50,810.0 | 9,145.0 | 5.56× faster |
| dot | 3 elements | 703.6 | 126.5 | 5.56× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 6,769.0 | 1,216.0 | 5.57× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 472,805.5 | 84,573.2 | 5.59× faster |
| Array method: any | 3 elements | 1,661.8 | 297.0 | 5.60× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 6,805.5 | 1,215.5 | 5.60× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,960.0 | 350.0 | 5.60× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,647.5 | 1,365.5 | 5.60× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 796,866.7 | 142,266.7 | 5.60× faster |
| Output reuse: clip | 8 × 3, float64 | 2,343.2 | 418.0 | 5.61× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 34,887.7 | 6,215.2 | 5.61× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,400.1 | 4,699.9 | 5.62× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 51,105.0 | 9,085.0 | 5.63× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 7,699.8 | 1,368.8 | 5.63× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 464,915.5 | 82,526.3 | 5.63× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,773.0 | 1,379.8 | 5.63× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 6,388.0 | 1,133.5 | 5.64× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,500.1 | 4,699.9 | 5.64× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 458,332.5 | 81,142.5 | 5.65× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, int64 | 157,414.0 | 27,864.0 | 5.65× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,807.0 | 495.3 | 5.67× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 463,278.2 | 81,654.0 | 5.67× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 52,485.0 | 9,250.0 | 5.67× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,249.9 | 4,800.0 | 5.68× faster |
| divide: rank 3, column divisor, allocate | 1,000 × 100 × 3, float64 | 1,365,740.0 | 240,414.0 | 5.68× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 52,155.0 | 9,180.0 | 5.68× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 19,980.0 | 3,510.0 | 5.69× faster |
| ones | 1,024 elements | 1,228.9 | 215.7 | 5.70× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,940.8 | 1,393.0 | 5.70× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 22,060.8 | 3,867.5 | 5.70× faster |
| meshgrid | two 32-element vectors | 15,311.3 | 2,682.2 | 5.71× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,753.2 | 1,357.0 | 5.71× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 699.9 | 5.72× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,830.0 | 320.0 | 5.72× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, int64 | 159,226.0 | 27,808.0 | 5.73× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 4, float64 | 553,680.0 | 96,654.0 | 5.73× faster |
| 3D vector dot product | pre-existing rows | 695.5 | 121.3 | 5.73× faster |
| 2D vector dot product | pre-existing rows | 695.4 | 121.3 | 5.74× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, int64 | 156,422.0 | 27,252.0 | 5.74× faster |
| nanmax | 1,024 elements, finite/NaN | 3,800.2 | 661.2 | 5.75× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,915.5 | 1,377.0 | 5.75× faster |
| divide: rank 2, column divisor, allocate | 100,000 × 3, float64 | 1,410,432.0 | 245,090.0 | 5.75× faster |
| ones | 3 elements | 930.2 | 161.5 | 5.76× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,710.0 | 470.0 | 5.77× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, int64 | 160,120.0 | 27,694.0 | 5.78× faster |
| nanmin | 1,024 elements, finite/NaN | 3,790.5 | 655.5 | 5.78× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,150.0 | 4,000.0 | 5.79× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 942,180.0 | 162,760.0 | 5.79× faster |
| indices | 32 × 32 | 4,457.0 | 769.5 | 5.79× faster |
| zeros like: dtype=bool | 8 elements | 1,275.0 | 220.0 | 5.80× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 160,530.0 | 27,698.0 | 5.80× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,921.5 | 1,365.8 | 5.80× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,560.0 | 440.0 | 5.82× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,570.0 | 441.3 | 5.82× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,400.1 | 4,700.2 | 5.83× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 53,205.0 | 9,125.0 | 5.83× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, int64 | 160,538.0 | 27,528.0 | 5.83× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,500.1 | 600.0 | 5.83× faster |
| clip | 3 elements | 2,211.0 | 378.8 | 5.84× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 53,405.0 | 9,140.0 | 5.84× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,800.1 | 3,899.9 | 5.85× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 845,200.0 | 144,520.0 | 5.85× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,099.9 | 699.9 | 5.86× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 863,000.0 | 147,100.0 | 5.87× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,979.3 | 1,359.5 | 5.87× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,757,800.0 | 298,666.6 | 5.89× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,779,860.0 | 981,020.0 | 5.89× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 121,800.0 | 20,666.7 | 5.89× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 1,404.8 | 238.0 | 5.90× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,733,160.0 | 971,340.0 | 5.90× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,499.9 | 1,100.1 | 5.91× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,500.2 | 1,100.0 | 5.91× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 108,800.1 | 18,400.0 | 5.91× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 847,400.0 | 143,200.0 | 5.92× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 3,417.3 | 577.0 | 5.92× faster |
| radians | 1,024 elements | 1,892.1 | 319.2 | 5.93× faster |
| broadcast to | 3 elements | 2,732.3 | 460.7 | 5.93× faster |
| Arguments: unique options | 512 elements | 32,150.0 | 5,420.0 | 5.93× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 512 × 128 | 107,266.7 | 18,033.3 | 5.95× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,800.1 | 4,000.0 | 5.95× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 108,266.7 | 18,166.6 | 5.96× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,620.0 | 1,277.3 | 5.97× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 7,690.5 | 1,288.5 | 5.97× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,223.4 | 539.8 | 5.97× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,634.8 | 1,277.0 | 5.98× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,735.2 | 1,293.3 | 5.98× faster |
| Arguments: var ddof | 512 × 3, float64 | 27,660.0 | 4,615.0 | 5.99× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,948.4 | 491.8 | 6.00× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 453,080.0 | 75,540.0 | 6.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.1 | 1,100.1 | 6.00× faster |
| rad2deg | 1,024 elements | 1,891.1 | 315.1 | 6.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 499.9 | 6.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 499.9 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 499.9 | 6.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 499.9 | 6.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 499.9 | 6.00× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 28,866.5 | 4,807.3 | 6.00× faster |
| Output reuse: amax | 512 × 3, float64 | 15,478.2 | 2,576.7 | 6.01× faster |
| Arguments: var dtype | 512 × 3, float64 | 27,165.0 | 4,520.0 | 6.01× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 14,352.8 | 2,386.3 | 6.01× faster |
| Arguments: var correction | 512 × 3, float64 | 27,405.0 | 4,550.0 | 6.02× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,800.1 | 3,950.1 | 6.03× faster |
| integer operator.matmul | 3 elements, int64 | 975.2 | 161.6 | 6.03× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,776.0 | 294.2 | 6.04× faster |
| sum | 1,024 elements | 1,822.4 | 301.6 | 6.04× faster |
| hstack | 3 elements | 1,798.0 | 296.3 | 6.07× faster |
| degrees | 1,024 elements | 1,890.4 | 311.4 | 6.07× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 7,615.5 | 1,254.5 | 6.07× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 139,196.0 | 22,913.8 | 6.07× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 7,998.0 | 1,316.3 | 6.08× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,165.0 | 520.0 | 6.09× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 458,220.5 | 75,225.0 | 6.09× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,684.8 | 1,259.5 | 6.10× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 453,339.3 | 74,286.8 | 6.10× faster |
| ones like | 3 elements | 1,422.5 | 233.0 | 6.11× faster |
| deg2rad | 1,024 elements | 1,888.4 | 308.5 | 6.12× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 457,806.0 | 74,778.0 | 6.12× faster |
| Column-major output: invert | 99 × 331, int64, transposed | 17,971.7 | 2,935.2 | 6.12× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 856,500.0 | 139,633.3 | 6.13× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,831.7 | 1,276.3 | 6.14× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 453,366.7 | 73,856.2 | 6.14× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,400.0 | 4,299.9 | 6.14× faster |
| integer operator.true divide | 3 elements, int64 | 1,044.8 | 170.0 | 6.14× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,850.1 | 4,199.9 | 6.15× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,630.3 | 1,238.7 | 6.16× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 139,943.8 | 22,714.3 | 6.16× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,945.8 | 1,289.3 | 6.16× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,717.8 | 1,252.0 | 6.16× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.1 | 600.0 | 6.17× faster |
| Array protocol: repr | 1,024 int64 elements | 35,408.5 | 5,739.3 | 6.17× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,900.0 | 1,278.8 | 6.18× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,799.9 | 1,100.1 | 6.18× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,465.0 | 560.0 | 6.19× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,000.0 | 6.20× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,664,300.0 | 268,366.7 | 6.20× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.1 | 499.9 | 6.20× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 301,980.0 | 48,680.0 | 6.20× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 310,840.0 | 50,040.0 | 6.21× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,100.1 | 4,200.0 | 6.21× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 867,000.0 | 139,400.0 | 6.22× faster |
| zeros like: dtype=bool | 512 elements | 1,370.0 | 220.0 | 6.23× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,105,408.5 | 177,349.0 | 6.23× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,103,884.8 | 177,067.2 | 6.23× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 460,314.8 | 73,733.5 | 6.24× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,500.0 | 560.0 | 6.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.1 | 400.0 | 6.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.1 | 400.0 | 6.25× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 476,894.5 | 76,269.5 | 6.25× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 310,840.0 | 49,680.0 | 6.26× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,390.3 | 1,337.5 | 6.27× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 313,160.0 | 49,920.0 | 6.27× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 7,671.7 | 1,218.5 | 6.30× faster |
| argmax | 3 elements | 1,147.8 | 182.2 | 6.30× faster |
| zeros like: dtype=int | 8 elements | 1,260.0 | 200.0 | 6.30× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 7,491.5 | 1,189.0 | 6.30× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,577.5 | 1,200.3 | 6.31× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,994.5 | 1,266.3 | 6.31× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,708.2 | 1,219.7 | 6.32× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,380.3 | 1,483.7 | 6.32× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,600.0 | 3,099.9 | 6.32× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 600.0 | 6.33× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 109,433.3 | 17,266.7 | 6.34× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,980.0 | 470.0 | 6.34× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,220.0 | 350.0 | 6.34× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,649.9 | 4,200.0 | 6.35× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,650.0 | 575.0 | 6.35× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,633.0 | 1,200.7 | 6.36× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,001.6 | 471.5 | 6.37× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,008.0 | 1,256.5 | 6.37× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,550.0 | 400.0 | 6.37× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,399.9 | 3,200.0 | 6.37× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,495.3 | 1,331.2 | 6.38× faster |
| zeros like: dtype=float | 8 elements | 1,280.0 | 200.0 | 6.40× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 7,219.5 | 1,128.0 | 6.40× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,091,020.5 | 170,440.8 | 6.40× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,711,466.7 | 267,300.0 | 6.40× faster |
| ones like | 1,024 elements | 1,735.8 | 271.0 | 6.40× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,591.5 | 1,338.0 | 6.42× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 109,533.3 | 17,033.3 | 6.43× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 7,493.5 | 1,164.5 | 6.43× faster |
| argmin | 3 elements | 1,111.8 | 172.8 | 6.44× faster |
| array | 1,024 elements | 33,532.0 | 5,204.8 | 6.44× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 7,914.8 | 1,228.5 | 6.44× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 466,420.0 | 72,320.0 | 6.45× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,400.1 | 3,000.0 | 6.47× faster |
| zeros like: dtype=int | 512 elements | 1,490.0 | 230.0 | 6.48× faster |
| zeros like: dtype=float | 512 elements | 1,490.0 | 230.0 | 6.48× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 7,329.5 | 1,130.0 | 6.49× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 1,631,766.6 | 251,533.4 | 6.49× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 1,801,633.4 | 277,566.6 | 6.49× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 116,000.0 | 17,866.7 | 6.49× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 16,092.0 | 2,477.2 | 6.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,899.9 | 600.0 | 6.50× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,100.0 | 1,400.0 | 6.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,507.7 | 231.0 | 6.53× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,300.0 | 3,100.1 | 6.55× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,680.0 | 560.0 | 6.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,200.1 | 1,400.0 | 6.57× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,090.5 | 317.5 | 6.58× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,373.8 | 359.4 | 6.61× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 108,100.0 | 16,333.3 | 6.62× faster |
| mod | 1,024 elements | 13,637.0 | 2,059.6 | 6.62× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,299.9 | 800.0 | 6.62× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,650.0 | 400.0 | 6.62× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,650.0 | 400.0 | 6.62× faster |
| remainder | 1,024 elements | 13,662.0 | 2,058.4 | 6.64× faster |
| Output reuse: floor divide | 512 × 3, float64 | 21,760.5 | 3,278.3 | 6.64× faster |
| floor divide | 1,024 elements | 14,022.0 | 2,106.5 | 6.66× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 1,098,522.5 | 164,894.5 | 6.66× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,464,756.2 | 219,732.0 | 6.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 600.0 | 6.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 449.9 | 6.67× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,666,800.0 | 249,966.7 | 6.67× faster |
| Arguments: split axis | 512 × 3, float64 | 7,070.0 | 1,060.0 | 6.67× faster |
| expand dims | 3 elements | 1,771.5 | 265.5 | 6.67× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,928.0 | 1,338.0 | 6.67× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 512 × 128 | 112,800.0 | 16,900.0 | 6.67× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,961.5 | 1,341.5 | 6.68× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,400.2 | 3,950.0 | 6.68× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,330.8 | 347.8 | 6.70× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,016,157.2 | 151,608.0 | 6.70× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 467,150.3 | 69,631.5 | 6.71× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,490.0 | 520.0 | 6.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,397.3 | 357.0 | 6.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,899.9 | 4,000.0 | 6.72× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,973.0 | 1,332.0 | 6.74× faster |
| Array method: mean | 1,024 elements | 3,218.8 | 477.5 | 6.74× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,699.9 | 400.0 | 6.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,699.9 | 400.0 | 6.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,699.9 | 400.0 | 6.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,699.9 | 400.0 | 6.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,699.9 | 400.0 | 6.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,699.9 | 400.0 | 6.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,000.0 | 4,000.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.1 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.1 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.1 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.1 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.1 | 400.0 | 6.75× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.1 | 400.0 | 6.75× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,015.2 | 446.5 | 6.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,400.0 | 3,900.1 | 6.77× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 450,995.7 | 66,625.5 | 6.77× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,672.7 | 1,131.7 | 6.78× faster |
| Output reuse: amin | 512 × 3, float64 | 15,460.0 | 2,279.8 | 6.78× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 8,680.8 | 1,279.7 | 6.78× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,800.1 | 1,000.0 | 6.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,800.1 | 1,000.0 | 6.80× faster |
| Arguments: split axis | 8 × 3, float64 | 7,016.0 | 1,031.5 | 6.80× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 455,416.3 | 66,885.5 | 6.81× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,026,611.3 | 150,681.2 | 6.81× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 403,279.8 | 59,178.0 | 6.81× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 8,159.5 | 1,197.3 | 6.82× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,423.0 | 355.5 | 6.82× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 3,735.5 | 548.0 | 6.82× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 469,149.7 | 68,777.0 | 6.82× faster |
| expand dims | 1,024 elements | 1,806.8 | 264.5 | 6.83× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,099.9 | 600.0 | 6.83× faster |
| linspace: dtype=int64 | 512 samples | 8,210.0 | 1,200.0 | 6.84× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 450,258.5 | 65,755.5 | 6.85× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 454,419.7 | 66,345.2 | 6.85× faster |
| split | 1,024 elements | 8,387.5 | 1,222.2 | 6.86× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 454,302.7 | 66,185.3 | 6.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,441.8 | 355.5 | 6.87× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,499.9 | 800.0 | 6.87× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 672,538.0 | 97,807.2 | 6.88× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,654.0 | 1,112.3 | 6.88× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,636.3 | 1,108.5 | 6.89× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,099.9 | 449.9 | 6.89× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,991.2 | 433.5 | 6.90× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 454,803.0 | 65,751.0 | 6.92× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 4,119.2 | 595.0 | 6.92× faster |
| Output reuse: remainder | 512 × 3, float64 | 21,604.3 | 3,116.5 | 6.93× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,414.5 | 347.7 | 6.94× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,043.7 | 1,156.0 | 6.96× faster |
| array split | 1,024 elements | 7,663.0 | 1,101.0 | 6.96× faster |
| linspace: dtype=bool | 512 samples | 7,750.0 | 1,110.0 | 6.98× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,454.2 | 1,353.5 | 6.99× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,394.5 | 342.6 | 6.99× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 12,375.0 | 1,770.0 | 6.99× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,368.7 | 1,196.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,799.9 | 400.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 671,034.3 | 95,848.0 | 7.00× faster |
| matmul | 3 elements | 909.7 | 129.9 | 7.00× faster |
| isclose | 1,024 elements | 20,042.0 | 2,861.5 | 7.00× faster |
| cumsum | 3 elements | 1,580.8 | 224.2 | 7.05× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,770.3 | 392.2 | 7.06× faster |
| Arguments: flip axis | 512 × 3, float64 | 1,705.0 | 240.0 | 7.10× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,750.0 | 3,200.0 | 7.11× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 10,249.0 | 1,440.5 | 7.11× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,850.0 | 400.0 | 7.12× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,850.0 | 400.0 | 7.12× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,850.0 | 400.0 | 7.12× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,850.0 | 400.0 | 7.12× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 12,997.5 | 1,823.7 | 7.13× faster |
| repeat | 1,024 elements | 7,356.5 | 1,028.5 | 7.15× faster |
| operator.matmul | 3 elements | 998.0 | 139.5 | 7.15× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,899.8 | 3,199.9 | 7.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,299.9 | 600.0 | 7.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,300.0 | 600.0 | 7.17× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,300.1 | 3,099.9 | 7.19× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 17,837.1 | 2,474.8 | 7.21× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 2,571.8 | 356.8 | 7.21× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,560.0 | 910.0 | 7.21× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,791,700.0 | 248,400.0 | 7.21× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,899.9 | 400.0 | 7.25× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,899.9 | 400.0 | 7.25× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,899.9 | 400.0 | 7.25× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,899.9 | 400.0 | 7.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,899.9 | 400.0 | 7.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,899.9 | 400.0 | 7.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,899.9 | 400.0 | 7.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,899.9 | 400.0 | 7.25× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,899.9 | 400.0 | 7.25× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,899.9 | 400.0 | 7.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,899.9 | 400.0 | 7.25× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,899.9 | 400.0 | 7.25× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,899.9 | 400.0 | 7.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,899.9 | 400.0 | 7.25× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.1 | 400.0 | 7.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.1 | 400.0 | 7.25× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.1 | 400.0 | 7.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.1 | 400.0 | 7.25× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.1 | 400.0 | 7.25× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.1 | 400.0 | 7.25× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.1 | 400.0 | 7.25× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.1 | 400.0 | 7.25× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.1 | 400.0 | 7.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.1 | 400.0 | 7.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.1 | 400.0 | 7.25× faster |
| isneginf | 3 elements | 1,508.0 | 207.8 | 7.26× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,760.2 | 380.1 | 7.26× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,936.3 | 541.8 | 7.27× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 14,845.5 | 2,043.3 | 7.27× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,500.2 | 1,166.5 | 7.29× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 4,067.3 | 558.0 | 7.29× faster |
| outer | 3 elements | 2,330.7 | 319.2 | 7.30× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,927.3 | 537.9 | 7.30× faster |
| squared length | 3 elements | 810.9 | 111.0 | 7.31× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 144,817.7 | 19,791.5 | 7.32× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 144,499.0 | 19,626.8 | 7.36× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,100.1 | 2,999.9 | 7.37× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,950.0 | 400.0 | 7.37× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,950.0 | 400.0 | 7.37× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,950.1 | 400.0 | 7.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,950.1 | 400.0 | 7.38× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,950.1 | 400.0 | 7.38× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 6,134.0 | 830.2 | 7.39× faster |
| meshgrid | two 3-element vectors | 13,845.2 | 1,873.3 | 7.39× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 146,439.5 | 19,745.0 | 7.42× faster |
| mean: empty rows | 576 elements | 9,157.8 | 1,233.3 | 7.43× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,300.0 | 1,250.0 | 7.44× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,648.5 | 1,161.0 | 7.45× faster |
| tile | 1,024 elements | 3,669.0 | 492.5 | 7.45× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,762.9 | 370.3 | 7.46× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 459,451.7 | 61,544.7 | 7.47× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 458,929.8 | 61,450.0 | 7.47× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,521.2 | 1,675.2 | 7.47× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,999.9 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,999.9 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,999.9 | 400.0 | 7.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 10,739.5 | 1,431.7 | 7.50× faster |
| 3D vector squared length | pre-existing rows | 801.4 | 106.5 | 7.53× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 15,864.8 | 2,107.3 | 7.53× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 449.9 | 7.56× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 148,261.5 | 19,620.3 | 7.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,900.0 | 2,499.9 | 7.56× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,939.5 | 1,180.7 | 7.57× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 447,392.5 | 59,082.5 | 7.57× faster |
| 2D vector squared length | pre-existing rows | 803.7 | 106.1 | 7.57× faster |
| isneginf | 1,024 elements | 2,343.8 | 309.0 | 7.58× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,878.8 | 1,169.5 | 7.59× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 448,913.5 | 59,117.0 | 7.59× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 465,107.5 | 61,238.0 | 7.60× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,576.0 | 470.5 | 7.60× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 499.9 | 7.60× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 459,269.0 | 60,410.3 | 7.60× faster |
| allclose | 1,024 elements | 22,675.5 | 2,978.3 | 7.61× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 4,559.5 | 598.5 | 7.62× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,050.0 | 400.0 | 7.62× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,050.1 | 400.0 | 7.63× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 449,656.0 | 58,918.0 | 7.63× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 449,500.5 | 58,650.2 | 7.66× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,031,808.3 | 134,627.7 | 7.66× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 2,716.5 | 354.0 | 7.67× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,200.1 | 2,499.9 | 7.68× faster |
| cross | 1,024 × 3 | 26,693.5 | 3,470.8 | 7.69× faster |
| split | 3 elements | 7,298.5 | 948.5 | 7.69× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,300.0 | 2,499.9 | 7.72× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,035,078.7 | 133,923.0 | 7.73× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,099.9 | 400.0 | 7.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,099.9 | 400.0 | 7.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,099.9 | 400.0 | 7.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,099.9 | 400.0 | 7.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.1 | 400.0 | 7.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.1 | 400.0 | 7.75× faster |
| zeros like | 1,024 elements | 1,485.8 | 191.3 | 7.77× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 1,026,859.5 | 132,105.3 | 7.77× faster |
| array split | 3 elements | 6,589.5 | 847.0 | 7.78× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,384.5 | 1,206.3 | 7.78× faster |
| indices | 2 × 2 | 3,047.5 | 391.5 | 7.78× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,700.0 | 2,400.0 | 7.79× faster |
| Arguments: flip axis | 8 × 3, float64 | 1,732.8 | 222.0 | 7.81× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 12,992.8 | 1,659.5 | 7.83× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,569.0 | 455.3 | 7.84× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,750.0 | 2,899.9 | 7.85× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,800.1 | 2,899.9 | 7.86× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,599.9 | 3,000.0 | 7.87× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,059.5 | 515.0 | 7.88× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 451,857.5 | 56,994.5 | 7.93× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,674.5 | 841.7 | 7.93× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 450,955.2 | 56,822.3 | 7.94× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,446.2 | 433.0 | 7.96× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 452,128.2 | 56,724.0 | 7.97× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 65,140.0 | 8,165.0 | 7.98× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 451,568.5 | 56,546.0 | 7.99× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 452,943.2 | 56,622.0 | 8.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,600.1 | 1,200.0 | 8.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 452,932.0 | 56,439.8 | 8.03× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 9,370.0 | 1,166.0 | 8.04× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 455,470.3 | 56,541.5 | 8.06× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,130.0 | 760.0 | 8.07× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 449,656.3 | 55,732.3 | 8.07× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,776.0 | 219.5 | 8.09× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 66,045.0 | 8,160.0 | 8.09× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,607.7 | 445.5 | 8.10× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,500.1 | 2,900.1 | 8.10× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 456,752.0 | 56,276.7 | 8.12× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 19,015.8 | 2,342.8 | 8.12× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 453,084.5 | 55,803.0 | 8.12× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,250.0 | 400.0 | 8.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,250.0 | 400.0 | 8.12× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 3,215.5 | 395.7 | 8.13× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 14,417.3 | 1,770.2 | 8.14× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,863.5 | 228.5 | 8.16× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,745.8 | 214.0 | 8.16× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 457,288.7 | 56,044.3 | 8.16× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,350.0 | 410.0 | 8.17× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,550.0 | 800.0 | 8.19× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 460,432.0 | 55,994.5 | 8.22× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,299.9 | 400.0 | 8.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,299.9 | 400.0 | 8.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,299.9 | 400.0 | 8.25× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.1 | 400.0 | 8.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.1 | 400.0 | 8.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.1 | 399.9 | 8.25× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 53,080.0 | 6,420.0 | 8.27× faster |
| Array method: mean | 3 elements | 2,607.7 | 314.0 | 8.30× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 998,535.5 | 120,132.0 | 8.31× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 16,407.8 | 1,970.3 | 8.33× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 147,867.5 | 17,744.5 | 8.33× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,800.0 | 455.0 | 8.35× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,944.3 | 352.5 | 8.35× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,699.9 | 800.0 | 8.37× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 78,306.5 | 9,350.0 | 8.38× faster |
| mean method: out | 512 × 4 × 3, float64 | 52,905.0 | 6,315.0 | 8.38× faster |
| Output reuse: sum | 8 × 3, float64 | 2,215.5 | 264.0 | 8.39× faster |
| prod | 3 elements | 1,578.5 | 188.0 | 8.40× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 10,649.3 | 1,263.7 | 8.43× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 54,060.0 | 6,410.0 | 8.43× faster |
| Array method: any | 1,024 elements | 2,526.5 | 299.5 | 8.44× faster |
| random.uniform | 3 elements | 2,305.0 | 272.5 | 8.46× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 33,715.8 | 3,971.0 | 8.49× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,099.9 | 600.0 | 8.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 2,732.8 | 320.5 | 8.53× faster |
| tile | 3 elements | 3,047.0 | 357.0 | 8.54× faster |
| linspace: dtype=int64 | 8 samples | 6,750.0 | 790.0 | 8.54× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 58,950.0 | 6,880.0 | 8.57× faster |
| linspace: endpoint=False | 512 samples | 5,320.0 | 620.0 | 8.58× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,150.1 | 600.0 | 8.58× faster |
| mean function: out | 512 × 4 × 3, float64 | 54,080.0 | 6,300.0 | 8.58× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 765,702.3 | 89,188.2 | 8.59× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,450.0 | 400.0 | 8.62× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,450.0 | 400.0 | 8.62× faster |
| Arguments: tile reps | 8 × 3, float64 | 3,462.3 | 400.0 | 8.66× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,950.0 | 340.0 | 8.68× faster |
| zeros like | 3 elements | 1,191.7 | 136.7 | 8.72× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,100.0 | 1,499.9 | 8.73× faster |
| Output reuse: prod | 8 × 3, float64 | 2,139.0 | 244.7 | 8.74× faster |
| diagflat | 32 elements | 5,032.8 | 575.5 | 8.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,499.9 | 400.0 | 8.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.1 | 400.0 | 8.75× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,022.2 | 230.7 | 8.76× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,109.5 | 240.2 | 8.78× faster |
| Array method: all | 3 elements | 1,401.0 | 159.3 | 8.79× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,299.9 | 600.0 | 8.83× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 299,530.0 | 33,900.0 | 8.84× faster |
| outer | 1,024 elements | 17,001.0 | 1,920.7 | 8.85× faster |
| cumprod | 3 elements | 1,553.2 | 175.2 | 8.87× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,099.9 | 800.0 | 8.87× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 60,550.0 | 6,805.0 | 8.90× faster |
| Output reuse: all | 8 × 3, float64 | 2,266.3 | 254.0 | 8.92× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,599.9 | 400.0 | 9.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 400.0 | 9.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 400.0 | 9.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 600.0 | 9.00× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 161,286.0 | 17,837.0 | 9.04× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 690,115.5 | 76,318.7 | 9.04× faster |
| 2D tile | 2 × 3, reps (2, 2) | 3,513.0 | 387.5 | 9.07× faster |
| diagflat | 3 elements | 4,536.7 | 500.0 | 9.07× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 667,046.2 | 73,481.7 | 9.08× faster |
| linspace | 1,024 elements | 6,232.3 | 685.6 | 9.09× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,830.0 | 750.0 | 9.11× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,304.3 | 692.2 | 9.11× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 16,490.0 | 1,810.0 | 9.11× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 401,017.0 | 43,948.2 | 9.12× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,299.9 | 800.0 | 9.12× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 440,311.5 | 48,220.7 | 9.13× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 700.1 | 9.14× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 396,525.2 | 43,374.2 | 9.14× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,499.9 | 600.0 | 9.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 600.0 | 9.17× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 12,414.5 | 1,353.0 | 9.18× faster |
| Output reuse: any | 8 × 3, float64 | 2,346.3 | 255.5 | 9.18× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 440,592.3 | 47,947.5 | 9.19× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 442,420.8 | 48,109.5 | 9.20× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,900.0 | 1,400.0 | 9.21× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 67,310.0 | 7,305.0 | 9.21× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 442,296.0 | 47,985.2 | 9.22× faster |
| Output reuse: amin | 8 × 3, float64 | 2,450.0 | 265.7 | 9.22× faster |
| in-place mod | 1,024 elements | 8,299.9 | 899.9 | 9.22× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,710.0 | 510.0 | 9.24× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 443,087.5 | 47,972.0 | 9.24× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 442,171.5 | 47,818.5 | 9.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 400.0 | 9.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.1 | 400.0 | 9.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.1 | 400.0 | 9.25× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 3,752.5 | 405.0 | 9.27× faster |
| divide: rank 2, same shape, allocate | 100,000 × 3, float64 | 565,394.0 | 61,006.0 | 9.27× faster |
| Arguments: identity dtype | 512 × 512, int64 | 313,990.0 | 33,870.0 | 9.27× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 441,870.0 | 47,658.0 | 9.27× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 442,266.5 | 47,684.5 | 9.27× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,499.9 | 700.1 | 9.28× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,499.9 | 700.0 | 9.29× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 85,324.5 | 9,172.0 | 9.30× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 11,763.2 | 1,259.0 | 9.34× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 68,325.0 | 7,275.0 | 9.39× faster |
| divide: rank 3, same shape, allocate | 1,000 × 100 × 3, float64 | 556,790.0 | 59,254.0 | 9.40× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,420.0 | 470.0 | 9.40× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,107.0 | 647.7 | 9.43× faster |
| fabs | 1,024 elements | 2,848.2 | 301.8 | 9.44× faster |
| Output reuse: amax | 8 × 3, float64 | 2,510.8 | 264.2 | 9.50× faster |
| divide: rank 1, same shape, allocate | 300,000, float64 | 559,864.0 | 58,908.0 | 9.50× faster |
| isposinf | 3 elements | 2,023.0 | 212.0 | 9.54× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 12,949.5 | 1,355.2 | 9.56× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,349.9 | 1,499.9 | 9.57× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,699.9 | 700.1 | 9.57× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,892,940.0 | 1,137,620.0 | 9.58× faster |
| isposinf | 1,024 elements | 2,907.5 | 303.3 | 9.59× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 49,610.0 | 5,170.0 | 9.60× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,821.8 | 189.2 | 9.63× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 4,057.7 | 420.3 | 9.66× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,433,960.0 | 559,340.0 | 9.71× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 771,931.3 | 79,370.3 | 9.73× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,600.0 | 1,499.9 | 9.73× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,899.9 | 400.0 | 9.75× faster |
| sum method: out | 512 × 4 × 3, float64 | 49,235.0 | 5,045.0 | 9.76× faster |
| linspace: retstep=True | 512 samples | 6,155.0 | 630.0 | 9.77× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, int64 | 588,432.0 | 60,192.0 | 9.78× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, int64 | 584,618.0 | 59,790.0 | 9.78× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,899.9 | 500.1 | 9.80× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 28,615.0 | 2,920.0 | 9.80× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 770,299.8 | 78,393.8 | 9.83× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 3,281.0 | 331.8 | 9.89× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 50,955.0 | 5,130.0 | 9.93× faster |
| amax | 3 elements | 1,451.6 | 146.1 | 9.94× faster |
| determinant | 3 × 3 | 2,980.2 | 299.1 | 9.97× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 11,185.0 | 1,120.0 | 9.99× faster |
| amin | 3 elements | 1,476.5 | 147.8 | 9.99× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,000.0 | 500.1 | 10.00× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 886,200.0 | 88,600.0 | 10.00× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 380,399.9 | 37,966.6 | 10.02× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, int64 | 592,560.0 | 59,134.0 | 10.02× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 811,700.0 | 80,833.4 | 10.04× faster |
| sum function: out | 512 × 4 × 3, float64 | 50,325.0 | 5,010.0 | 10.04× faster |
| sum | 3 elements | 1,532.7 | 152.5 | 10.05× faster |
| linalg.det | 3 × 3 | 3,023.0 | 300.7 | 10.05× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 2,143.8 | 213.0 | 10.06× faster |
| linspace: dtype=bool | 8 samples | 6,350.0 | 630.0 | 10.08× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 344,915.0 | 34,170.0 | 10.09× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 6,785.0 | 670.0 | 10.13× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 73,860.0 | 7,280.0 | 10.15× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 815,176.0 | 80,306.3 | 10.15× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 474,094.0 | 46,598.2 | 10.17× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 12,289.7 | 1,206.7 | 10.18× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,100.2 | 499.9 | 10.20× faster |
| mean | 1,024 elements | 3,753.7 | 367.3 | 10.22× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 874,733.4 | 85,500.0 | 10.23× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 74,830.0 | 7,295.0 | 10.26× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,665,600.0 | 1,133,100.0 | 10.30× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,360.0 | 520.0 | 10.31× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,741,460.0 | 555,980.0 | 10.33× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 472,857.2 | 45,725.5 | 10.34× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 817,315.8 | 78,867.0 | 10.36× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 492,526.8 | 47,304.5 | 10.41× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,020.0 | 290.0 | 10.41× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,300.2 | 700.0 | 10.43× faster |
| linspace: dtype=float64 | 512 samples | 6,580.0 | 630.0 | 10.44× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 5,954.0 | 569.3 | 10.46× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,800.1 | 649.9 | 10.46× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,250.0 | 500.1 | 10.50× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 387,900.0 | 36,800.0 | 10.54× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 15,190.0 | 1,440.3 | 10.55× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,550.0 | 430.0 | 10.58× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 491,760.0 | 46,382.5 | 10.60× faster |
| linspace: endpoint=False | 8 samples | 4,680.0 | 440.0 | 10.64× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 12,269.0 | 1,150.5 | 10.66× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 501,970.5 | 46,936.7 | 10.69× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 2,155.0 | 201.3 | 10.71× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 587,212.0 | 54,604.0 | 10.75× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 3,882.8 | 359.5 | 10.80× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,400.0 | 499.9 | 10.80× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 499.9 | 10.80× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, int64 | 590,114.0 | 54,440.0 | 10.84× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 811,966.7 | 74,833.3 | 10.85× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 12,919.7 | 1,186.7 | 10.89× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 501,914.8 | 46,041.2 | 10.90× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,125.0 | 470.0 | 10.90× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 587,002.0 | 53,744.0 | 10.92× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 679,210.7 | 62,161.7 | 10.93× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 12,562.0 | 1,149.5 | 10.93× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, int64 | 584,248.0 | 53,422.0 | 10.94× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 672,401.5 | 61,337.5 | 10.96× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, int64 | 587,638.0 | 53,536.0 | 10.98× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 396,766.7 | 36,100.0 | 10.99× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,499.9 | 500.1 | 11.00× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 434,033.3 | 39,466.7 | 11.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,600.1 | 600.0 | 11.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 499.9 | 11.00× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 671,284.5 | 60,961.5 | 11.01× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 513,299.5 | 46,480.8 | 11.04× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 29,489.7 | 2,667.3 | 11.06× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 3,798.0 | 343.0 | 11.07× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 527,550.0 | 47,570.2 | 11.09× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 670,803.0 | 60,412.5 | 11.10× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 386,866.7 | 34,766.7 | 11.13× faster |
| Arguments: interp period | 8 elements | 11,915.0 | 1,065.5 | 11.18× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 514,082.7 | 45,821.2 | 11.22× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 527,883.5 | 46,874.3 | 11.26× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 527,086.5 | 46,787.5 | 11.27× faster |
| unique: axis=0, return counts | 512 × 2 | 210,605.0 | 18,620.0 | 11.31× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,799.9 | 600.0 | 11.33× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 403,333.3 | 35,466.6 | 11.37× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 13,010.5 | 1,136.0 | 11.45× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 527,723.7 | 45,846.0 | 11.51× faster |
| interp.periodic | 3 elements | 11,875.7 | 1,028.5 | 11.55× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 238,354.0 | 20,633.5 | 11.55× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 4,091.8 | 354.0 | 11.56× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 414,666.6 | 35,800.0 | 11.58× faster |
| linspace: subnormal scalar endpoints | 8 samples | 6,545.0 | 560.0 | 11.69× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,007,105.5 | 85,706.5 | 11.75× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 585,284.0 | 49,616.0 | 11.80× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 558,910.5 | 47,303.2 | 11.82× faster |
| linspace: retstep=True | 8 samples | 5,200.0 | 440.0 | 11.82× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 15,123.5 | 1,279.5 | 11.82× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 4,161.7 | 352.0 | 11.82× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 13,457.0 | 1,130.0 | 11.91× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,005,648.5 | 84,147.2 | 11.95× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,908.5 | 327.0 | 11.95× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,774.5 | 232.0 | 11.96× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,200.1 | 600.0 | 12.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,200.1 | 600.0 | 12.00× faster |
| argwhere | 3 elements | 2,489.2 | 207.0 | 12.02× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 396,633.3 | 32,866.7 | 12.07× faster |
| unique: axis=0, return index | 512 × 2 | 224,060.0 | 18,560.0 | 12.07× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 558,202.0 | 46,211.0 | 12.08× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 609,056.2 | 50,381.3 | 12.09× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.2 | 499.9 | 12.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 449.9 | 12.22× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,550.0 | 1,840.0 | 12.26× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 607,566.2 | 49,308.8 | 12.32× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 500.1 | 12.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 499.9 | 12.40× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,600.0 | 370.0 | 12.43× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,230.0 | 420.0 | 12.45× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 15,230.0 | 1,210.0 | 12.59× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,780.0 | 1,720.0 | 12.66× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 243,975.0 | 19,110.0 | 12.77× faster |
| squared distance | 3 elements | 1,262.5 | 98.8 | 12.78× faster |
| any | 3 elements | 2,334.8 | 182.5 | 12.79× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 500.1 | 12.80× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 499.9 | 12.80× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 2,343.0 | 182.7 | 12.82× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,690.0 | 1,690.0 | 12.83× faster |
| Arguments: unique equal nan | 8 elements | 10,776.5 | 836.0 | 12.89× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 645,667.0 | 49,935.2 | 12.93× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 646,960.5 | 49,810.0 | 12.99× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 3,712.2 | 285.0 | 13.03× faster |
| linalg.norm | 3 elements | 1,328.2 | 101.8 | 13.05× faster |
| linspace: dtype=float64 | 8 samples | 5,745.0 | 440.0 | 13.06× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,599.9 | 499.9 | 13.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.1 | 499.9 | 13.20× faster |
| 3D vector squared distance | pre-existing rows | 1,251.9 | 94.8 | 13.21× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,299.9 | 400.0 | 13.25× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,299.9 | 400.0 | 13.25× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,299.9 | 400.0 | 13.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 400.0 | 13.25× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,300.2 | 400.0 | 13.25× faster |
| roll | 1,024 elements | 8,189.2 | 617.7 | 13.26× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 9,179.7 | 685.0 | 13.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,699.9 | 499.9 | 13.40× faster |
| 2D vector squared distance | pre-existing rows | 1,242.9 | 92.7 | 13.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,700.2 | 499.9 | 13.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,799.9 | 1,400.0 | 13.43× faster |
| distance | 3 elements | 1,977.8 | 147.1 | 13.44× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,399.9 | 400.0 | 13.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,400.0 | 400.0 | 13.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 400.0 | 13.50× faster |
| 3D vector length (norm) | pre-existing rows | 1,323.0 | 97.7 | 13.54× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,250.0 | 460.0 | 13.59× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 689,062.7 | 50,655.3 | 13.60× faster |
| 2D vector length (norm) | pre-existing rows | 1,317.9 | 96.4 | 13.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,499.9 | 400.0 | 13.75× faster |
| 3D vector distance | pre-existing rows | 1,953.6 | 141.8 | 13.78× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.1 | 499.9 | 13.80× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,000.1 | 1,300.0 | 13.85× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,999.9 | 1,299.9 | 13.85× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 9,831.3 | 707.5 | 13.90× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,550.0 | 1,405.0 | 13.91× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 224,820.0 | 16,080.0 | 13.98× faster |
| isclose | 16 × 16, strided int64, broadcast column | 22,786.7 | 1,627.8 | 14.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,999.9 | 499.9 | 14.00× faster |
| Arguments: size axis | 8 × 3, float64 | 2,320.2 | 164.7 | 14.08× faster |
| 2D vector distance | pre-existing rows | 1,964.5 | 138.9 | 14.15× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,100.2 | 500.1 | 14.20× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 4,346.6 | 305.5 | 14.23× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,500.0 | 1,300.0 | 14.23× faster |
| Arguments: randint dtype | 8 Boolean elements | 5,643.8 | 394.0 | 14.32× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,830.0 | 1,240.0 | 14.38× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,200.1 | 500.1 | 14.40× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 207,523.3 | 14,324.2 | 14.49× faster |
| sum | 128 values, packed bool | 2,623.7 | 180.0 | 14.58× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,299.9 | 500.1 | 14.60× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,599.8 | 449.9 | 14.67× faster |
| Arguments: unique options | 8 elements | 19,587.2 | 1,326.5 | 14.77× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 34,836.5 | 2,341.5 | 14.88× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,370.0 | 360.0 | 14.92× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 533,740.0 | 35,300.0 | 15.12× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 6,866.7 | 453.0 | 15.16× faster |
| mean | 3 elements | 3,064.5 | 202.0 | 15.17× faster |
| roll | 3 elements | 7,435.7 | 486.7 | 15.28× faster |
| Output reuse: var | 8 × 3, float64 | 10,851.0 | 708.0 | 15.33× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,905.0 | 450.0 | 15.34× faster |
| linspace | 3 elements | 5,051.0 | 329.2 | 15.35× faster |
| Arguments: size axis | 512 × 3, float64 | 2,620.0 | 170.0 | 15.41× faster |
| nansum | 1,024 elements, finite/NaN | 10,280.2 | 660.5 | 15.56× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 730,033.5 | 46,783.8 | 15.60× faster |
| all | 3 elements | 2,081.5 | 133.3 | 15.62× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 607,180.0 | 38,560.0 | 15.75× faster |
| var | 1,024 elements | 12,382.5 | 785.5 | 15.76× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 730,283.3 | 45,915.0 | 15.91× faster |
| Output reuse: std | 8 × 3, float64 | 11,304.5 | 707.5 | 15.98× faster |
| nanmin | 3 elements, finite/NaN | 3,437.5 | 214.5 | 16.03× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,450.0 | 400.0 | 16.12× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,499.9 | 400.0 | 16.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,499.9 | 400.0 | 16.25× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,500.2 | 400.0 | 16.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,550.1 | 400.0 | 16.38× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,550.1 | 400.0 | 16.38× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 538,500.0 | 32,700.0 | 16.47× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,600.1 | 400.0 | 16.50× faster |
| random.randint | 3 elements | 5,320.0 | 322.3 | 16.51× faster |
| nanmax | 3 elements, finite/NaN | 3,437.0 | 207.5 | 16.56× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 796,834.5 | 47,709.0 | 16.70× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,495.7 | 686.5 | 16.75× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,699.9 | 400.0 | 16.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,699.9 | 400.0 | 16.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,699.9 | 400.0 | 16.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,700.1 | 400.0 | 16.75× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,700.1 | 400.0 | 16.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,700.2 | 400.0 | 16.75× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 784,671.3 | 46,803.3 | 16.77× faster |
| normalize | 3 elements | 2,252.2 | 134.3 | 16.77× faster |
| std | 1,024 elements | 13,518.2 | 801.0 | 16.88× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,700.0 | 749.9 | 16.93× faster |
| Output reuse: mean | 8 × 3, float64 | 4,559.8 | 268.3 | 17.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.1 | 400.0 | 17.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,800.1 | 400.0 | 17.00× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 551,940.0 | 32,460.0 | 17.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,899.9 | 400.0 | 17.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,899.9 | 400.0 | 17.25× faster |
| 3D vector normalization | pre-existing rows | 2,267.3 | 130.1 | 17.43× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,399.9 | 700.0 | 17.71× faster |
| Arguments: var correction | 8 × 3, float64 | 10,676.5 | 601.8 | 17.74× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,177.2 | 684.0 | 17.80× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,500.0 | 699.9 | 17.86× faster |
| 2D vector normalization | pre-existing rows | 2,291.5 | 128.0 | 17.90× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,600.1 | 699.9 | 18.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,700.0 | 700.1 | 18.14× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,700.0 | 699.9 | 18.15× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 926,117.5 | 50,627.5 | 18.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,800.1 | 750.1 | 18.40× faster |
| Array protocol: contains | 3 int64 elements | 1,609.5 | 87.0 | 18.49× faster |
| allclose | 16 × 16, strided float64, broadcast column | 24,519.2 | 1,315.5 | 18.64× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 926,655.2 | 49,225.8 | 18.82× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,100.0 | 800.0 | 18.87× faster |
| isclose | 16 × 16, strided float64, broadcast column | 22,184.2 | 1,174.8 | 18.88× faster |
| any | 1,024 elements | 3,441.0 | 181.5 | 18.96× faster |
| Arguments: std correction | 8 × 3, float64 | 11,218.3 | 578.3 | 19.40× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,700.0 | 699.9 | 19.57× faster |
| linspace: array endpoints, axis=1 | 512 samples | 25,680.0 | 1,310.0 | 19.60× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,800.0 | 699.9 | 19.72× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 6,536.8 | 328.2 | 19.91× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,100.0 | 700.1 | 20.14× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,100.0 | 699.9 | 20.15× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,100.1 | 600.0 | 20.17× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,300.0 | 700.1 | 20.43× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,300.0 | 699.9 | 20.43× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,350.2 | 600.0 | 20.58× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,217.3 | 543.5 | 20.64× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,500.0 | 750.1 | 20.66× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,400.0 | 600.0 | 20.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,400.1 | 600.0 | 20.67× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,450.0 | 600.0 | 20.75× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,450.0 | 600.0 | 20.75× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,599.9 | 600.0 | 21.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,600.1 | 600.0 | 21.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,600.1 | 600.0 | 21.00× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,173.5 | 197.8 | 21.10× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,765.3 | 556.0 | 21.16× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 7,063.3 | 333.8 | 21.16× faster |
| sum | 16,384 values, packed bool | 14,717.3 | 693.8 | 21.21× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,900.0 | 699.9 | 21.29× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,799.9 | 600.0 | 21.33× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,950.1 | 699.9 | 21.36× faster |
| unique: return counts | 8 elements | 10,985.0 | 510.0 | 21.54× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,100.0 | 699.9 | 21.57× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,300.0 | 700.1 | 21.85× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,349.9 | 699.9 | 21.93× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,500.0 | 649.9 | 22.31× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,913.7 | 258.2 | 22.90× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,750.2 | 600.0 | 22.92× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,799.9 | 600.0 | 23.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,900.0 | 600.0 | 23.17× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,900.0 | 600.0 | 23.17× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,335.0 | 700.0 | 23.34× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,100.0 | 600.0 | 23.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,149.9 | 600.0 | 23.58× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,200.1 | 600.0 | 23.67× faster |
| nansum | 3 elements, finite/NaN | 4,747.5 | 199.0 | 23.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,450.1 | 600.0 | 24.08× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,450.1 | 600.0 | 24.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,600.1 | 600.0 | 24.33× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,799.9 | 600.0 | 24.67× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,850.1 | 600.0 | 24.75× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,999.9 | 600.0 | 25.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,199.9 | 600.0 | 25.33× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,200.0 | 600.0 | 25.33× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,300.0 | 600.0 | 25.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,399.9 | 600.0 | 25.67× faster |
| coplanar: integer points | 576 elements | 37,256.2 | 1,436.8 | 25.93× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 48,700.0 | 1,800.0 | 27.06× faster |
| unique: axis=0, return index | 8 × 2 | 35,430.0 | 1,240.0 | 28.57× faster |
| unique | 3 elements | 7,799.8 | 235.8 | 33.07× faster |
| unique: axis=0, return counts | 8 × 2 | 41,825.0 | 1,260.0 | 33.19× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 45,055.7 | 1,319.3 | 34.15× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 18,394.5 | 520.5 | 35.34× faster |
| Arguments: allclose atol | 8 × 3, float64 | 18,489.5 | 520.0 | 35.56× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 224,820.0 | 6,240.0 | 36.03× faster |
| var | 3 elements | 10,241.7 | 275.3 | 37.21× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 52,760.0 | 1,410.0 | 37.42× faster |
| allclose | 3 elements | 18,163.5 | 480.8 | 37.78× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 20,739.8 | 543.3 | 38.18× faster |
| std | 3 elements | 11,158.0 | 280.5 | 39.78× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 16,187.0 | 379.5 | 42.65× faster |
| Arguments: isclose atol | 8 × 3, float64 | 16,161.5 | 378.5 | 42.70× faster |
| isclose | 3 elements | 15,511.2 | 351.5 | 44.13× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 18,236.0 | 402.5 | 45.31× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 137,647.8 | 3,005.7 | 45.79× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 187,660.0 | 2,900.0 | 64.71× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 35,122.2 | 388.5 | 90.40× faster |
| cross | 3 elements | 17,389.0 | 186.7 | 93.13× faster |
| 3D vector cross product | pre-existing rows | 17,783.0 | 179.6 | 99.01× faster |
| Array protocol: repr | 3 int64 elements | 24,277.0 | 122.9 | 197.53× faster |
| coplanar | 4 points | 24,954.5 | 116.0 | 215.12× faster |
| coplanar | 1,024 points | 1,497,105.2 | 2,312.7 | 647.33× faster |
| get vector math | Python setting | — | 76.2 | — |
| set vector math | Python setting | — | 73.9 | — |
| vector math | Python setting | — | 1,439.0 | — |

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

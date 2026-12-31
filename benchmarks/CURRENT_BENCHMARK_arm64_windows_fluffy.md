# nvarray full benchmark (arm64, windows)

**Run started** 2026-12-30 18:04 Mountain Standard Time on **fred**

Transcendental math: **scalar default**

**9875 benchmark measurements** · **4936 NumPy comparisons**

nvarray faster than NumPy: **4741/4936**
Output reuse at or above 2.0× NumPy: **758/1372**
Median nvarray vs NumPy: **2.85× faster** · Average nvarray vs NumPy: **4.09× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,174.5 | 3,107.0 | 2.65× slower |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,180.0 | 3,112.0 | 2.64× slower |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,186.0 | 3,117.5 | 2.63× slower |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,190.0 | 3,106.2 | 2.61× slower |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,197.0 | 3,116.0 | 2.60× slower |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,206.8 | 3,107.8 | 2.58× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 13,038.3 | 33,339.5 | 2.56× slower |
| Strided predicates: isinf **NumPy wins** | 256 × 128, float64, fully reversed | 5,143.4 | 12,771.2 | 2.48× slower |
| Strided predicates: isfinite **NumPy wins** | 256 × 128, float64, fully reversed | 5,161.5 | 12,782.3 | 2.48× slower |
| linalg.norm **NumPy wins** | 24 × 18, float64, ord='nuc' | 25,473.0 | 60,207.0 | 2.36× slower |
| Strided predicates: isnan **NumPy wins** | 256 × 128, float64, fully reversed | 5,035.2 | 11,756.0 | 2.33× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,320.0 | 25,820.0 | 2.10× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,460.0 | 25,820.0 | 2.07× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,120.0 | 29,180.0 | 2.07× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,100.0 | 28,900.0 | 2.05× slower |
| Strided predicates: signbit **NumPy wins** | 256 × 128, float64, fully reversed | 5,185.2 | 9,958.3 | 1.92× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,780.0 | 30,260.0 | 1.92× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,720.0 | 29,660.0 | 1.89× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,760.0 | 27,280.0 | 1.85× slower |
| interp **NumPy wins** | 1,024 elements | 4,793.8 | 8,780.5 | 1.83× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,940.0 | 26,260.0 | 1.76× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 1,423.0 | 2,349.8 | 1.65× slower |
| integer power **NumPy wins** | 1,024 elements, int64 | 1,293.4 | 1,994.8 | 1.54× slower |
| integer pow **NumPy wins** | 1,024 elements, int64 | 1,292.8 | 1,970.0 | 1.52× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 313.2 | 476.0 | 1.52× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 325.0 | 490.0 | 1.51× slower |
| integer operator.power **NumPy wins** | 1,024 elements, int64 | 1,329.5 | 1,965.7 | 1.48× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,540.0 | 21,040.0 | 1.45× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,900.0 | 18,480.0 | 1.43× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,000.0 | 18,320.0 | 1.41× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,840.0 | 17,880.0 | 1.39× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,020.0 | 18,100.0 | 1.39× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,340.0 | 19,680.0 | 1.37× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,200.0 | 20,660.0 | 1.36× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,380.0 | 19,300.0 | 1.34× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,580.0 | 19,360.0 | 1.33× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,620.0 | 17,860.0 | 1.31× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,419.1 | 3,164.8 | 1.31× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,780.0 | 19,200.0 | 1.30× slower |
| Output reuse: equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,264.0 | 10,720.7 | 1.30× slower |
| Output reuse: less **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,270.8 | 10,727.8 | 1.30× slower |
| Output reuse: not equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,280.7 | 10,724.8 | 1.30× slower |
| Output reuse: less equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,293.6 | 10,729.2 | 1.29× slower |
| Output reuse: square **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,476.3 | 7,079.3 | 1.29× slower |
| Output reuse: greater **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,297.6 | 10,725.3 | 1.29× slower |
| Output reuse: greater equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,302.2 | 10,721.7 | 1.29× slower |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,310.9 | 10,724.7 | 1.29× slower |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,321.1 | 10,719.7 | 1.29× slower |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,312.2 | 10,702.1 | 1.29× slower |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,334.8 | 10,725.7 | 1.29× slower |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,348.3 | 10,741.8 | 1.29× slower |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,345.6 | 10,728.2 | 1.29× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,520.0 | 18,660.0 | 1.29× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 13,880.0 | 17,780.0 | 1.28× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,240.0 | 18,240.0 | 1.28× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,920.0 | 16,540.0 | 1.28× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,760.0 | 20,060.0 | 1.27× slower |
| left shift **NumPy wins** | 1,024 elements | 501.1 | 637.3 | 1.27× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 20,100.0 | 25,400.0 | 1.26× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,220.0 | 16,680.0 | 1.26× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,900.0 | 21,320.0 | 1.26× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 20,033.3 | 25,266.7 | 1.26× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,840.0 | 18,700.0 | 1.26× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,880.0 | 20,000.0 | 1.26× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 13,220.0 | 16,640.0 | 1.26× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,900.0 | 21,240.0 | 1.26× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,780.0 | 18,520.0 | 1.25× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 15,480.0 | 19,380.0 | 1.25× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,780.0 | 19,740.0 | 1.25× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,820.0 | 19,740.0 | 1.25× slower |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,565.8 | 6,930.9 | 1.25× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,620.0 | 16,940.0 | 1.24× slower |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 | 7,050.0 | 8,762.5 | 1.24× slower |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 | 7,075.0 | 8,787.5 | 1.24× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 15,220.0 | 18,900.0 | 1.24× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,760.0 | 21,980.0 | 1.24× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,360.0 | 21,380.0 | 1.23× slower |
| Typed indices: take **NumPy wins** | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,251.3 | 3,998.0 | 1.23× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,680.0 | 21,620.0 | 1.22× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 18,960.0 | 23,140.0 | 1.22× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,760.0 | 18,000.0 | 1.22× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,680.0 | 20,300.0 | 1.22× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 58,600.1 | 71,266.7 | 1.22× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 13,900.0 | 16,860.0 | 1.21× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,640.0 | 20,180.0 | 1.21× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 15,820.0 | 19,160.0 | 1.21× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 516.8 | 625.2 | 1.21× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 58,633.4 | 70,900.0 | 1.21× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 13,640.0 | 16,440.0 | 1.21× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,180.0 | 19,500.0 | 1.21× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, bool, reversed | 3,327.3 | 4,003.9 | 1.20× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,250.0 | 1,500.0 | 1.20× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,800.3 | 4,540.2 | 1.19× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 9 | 20,200.0 | 24,100.0 | 1.19× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 20,166.7 | 24,000.0 | 1.19× slower |
| right shift **NumPy wins** | 1,024 elements | 518.3 | 615.9 | 1.19× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 15,140.0 | 17,900.0 | 1.18× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,400.0 | 1.17× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 54,140.0 | 62,880.0 | 1.16× slower |
| Order queries: searchsorted **NumPy wins** | 4,096 int64 values, 32 × 32 queries, strided | 9,820.7 | 11,375.5 | 1.16× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 37,940.0 | 43,940.0 | 1.16× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 50.6 | 58.3 | 1.15× slower |
| 2D repeat, axis 1 **NumPy wins** | 8 × 12, reversed bool, variable counts | 816.8 | 939.0 | 1.15× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 51,400.0 | 58,920.0 | 1.15× slower |
| 2D reflected divmod **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 5,150.1 | 5,899.9 | 1.15× slower |
| tan **NumPy wins** | 1,024 elements | 3,703.8 | 4,228.8 | 1.14× slower |
| Typed indices: repeat **NumPy wins** | 1,024 indices, int64 vector, strided int64 counts | 2,843.7 | 3,236.8 | 1.14× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 51.0 | 58.0 | 1.14× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 38,260.0 | 43,360.0 | 1.13× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 535.5 | 604.2 | 1.13× slower |
| norm: rank 1, int64, reversed, axis=None, ord=1 **NumPy wins** | 35,937 elements | 27,380.0 | 30,780.0 | 1.12× slower |
| 2D reflected divmod **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 5,600.0 | 1.12× slower |
| operator.divmod **NumPy wins** | 1,024 elements | 1,946.2 | 2,164.9 | 1.11× slower |
| inner **NumPy wins** | 4,096 values per vector, 8 × 8 Boolean inner products | 778.0 | 858.0 | 1.10× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 38,600.0 | 42,500.0 | 1.10× slower |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 12,084.6 | 13,291.0 | 1.10× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 50,340.0 | 55,220.0 | 1.10× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 8,300.0 | 9,014.3 | 1.09× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 8,328.6 | 9,014.3 | 1.08× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 50,440.0 | 54,520.0 | 1.08× slower |
| integer floor divide **NumPy wins** | 1,024 elements, int64 | 1,397.6 | 1,503.7 | 1.08× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.8 | 82.5 | 1.07× slower |
| divide: rank 1, same shape, allocate **NumPy wins** | 300,000, float64 | 81,430.0 | 87,276.0 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 77.2 | 82.7 | 1.07× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 407.5 | 436.5 | 1.07× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 39,600.0 | 42,400.0 | 1.07× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, bool, transposed-strided | 2,607.8 | 2,782.0 | 1.07× slower |
| subtract: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 61,530.0 | 65,552.0 | 1.07× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,200.1 | 9,800.1 | 1.07× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 409.0 | 434.5 | 1.06× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 3,133.3 | 3,319.1 | 1.06× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 411.0 | 435.0 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 77.5 | 82.0 | 1.06× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 409.0 | 432.5 | 1.06× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 410.5 | 433.5 | 1.06× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 411.0 | 434.0 | 1.06× slower |
| subtract: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,368.0 | 1,444.0 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 77.3 | 81.5 | 1.06× slower |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 4,524.0 | 4,772.7 | 1.05× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 3,147.6 | 3,319.0 | 1.05× slower |
| integer divmod **NumPy wins** | 1,024 elements, int64 | 1,921.9 | 2,024.5 | 1.05× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,400.1 | 9,900.0 | 1.05× slower |
| 2D reflected remainder **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 3,899.9 | 4,099.9 | 1.05× slower |
| operator.floordiv **NumPy wins** | 1,024 elements | 1,422.2 | 1,493.9 | 1.05× slower |
| Output reuse: logical or: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 7,966.0 | 8,360.0 | 1.05× slower |
| Output reuse: divide: rank 1, same shape, right **Below 2.0×** | 300,000, float64 | 66,646.0 | 69,884.0 | 1.05× slower |
| multiply: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,402.0 | 1,470.0 | 1.05× slower |
| 2D reflected remainder **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 4,400.0 | 1.05× slower |
| 2D reflected floor division **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 4,400.0 | 1.05× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 409.5 | 428.0 | 1.05× slower |
| add: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,388.0 | 1,450.0 | 1.04× slower |
| divide: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,392.0 | 1,452.0 | 1.04× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 408.5 | 424.0 | 1.04× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 409.5 | 425.0 | 1.04× slower |
| mean: empty rows **NumPy wins** | 10,000 elements | 7,103.0 | 7,366.0 | 1.04× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 19,900.0 | 20,600.2 | 1.04× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 410.5 | 423.0 | 1.03× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,500.0 | 13,900.0 | 1.03× slower |
| divide: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, float64 | 60,266.0 | 62,014.0 | 1.03× slower |
| Output reuse: sin **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 206,467.7 | 212,190.3 | 1.03× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 1,405.7 | 1,443.6 | 1.03× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 52,180.0 | 53,560.0 | 1.03× slower |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 9,772.0 | 10,028.5 | 1.03× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 26,400.0 | 27,080.0 | 1.03× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 1,407.5 | 1,443.6 | 1.03× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 20,200.2 | 20,700.0 | 1.02× slower |
| multiply: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 61,778.0 | 63,270.0 | 1.02× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 409.5 | 419.0 | 1.02× slower |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 6,797.7 | 6,954.0 | 1.02× slower |
| Output reuse: nanmin across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 15,675.5 | 15,985.5 | 1.02× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 408.5 | 416.5 | 1.02× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 409.5 | 417.0 | 1.02× slower |
| Output reuse: nanmax across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 15,650.3 | 15,927.5 | 1.02× slower |
| bitwise or: rank 1, same shape, allocate **NumPy wins** | 300,000, int64 | 83,818.0 | 85,250.0 | 1.02× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 411.0 | 418.0 | 1.02× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 13,700.0 | 13,900.0 | 1.01× slower |
| Output reuse: divide: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, float64 | 60,024.0 | 60,886.0 | 1.01× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 409.5 | 415.0 | 1.01× slower |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, float64 | 62,432.0 | 63,202.0 | 1.01× slower |
| Output reuse: add **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,154.8 | 8,245.6 | 1.01× slower |
| Output reuse: divide **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,164.4 | 8,253.6 | 1.01× slower |
| add: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 62,760.0 | 63,438.0 | 1.01× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 413.0 | 416.5 | 1.01× slower |
| divide: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 60,584.0 | 60,968.0 | 1.01× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 9 | 3,128.6 | 3,142.9 | 1.00× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 1,447.7 | 1,454.2 | 1.00× slower |
| pow **NumPy wins** | 1,024 elements | 6,840.5 | 6,865.1 | 1.00× slower |
| stack: rank 3, float64, reversed, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 42,133.3 | 42,266.7 | 1.00× slower |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 9,176.0 | 9,202.0 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 50.1 | 50.1 | 1.00× slower |
| log10 **NumPy wins** | 1,024 elements | 4,705.5 | 4,706.3 | 1.00× slower |
| arcsinh **NumPy wins** | 1,024 elements | 6,704.5 | 6,705.5 | 1.00× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first **NumPy wins** | 512 × 9 | 3,133.3 | 3,133.3 | 1.00× slower |
| stack: rank 3, float64, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 23,799.9 | 23,800.0 | 1.00× slower |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 9,216.0 | 9,216.0 | 1.00× slower |
| Output reuse: divide: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, float64 | 59,942.0 | 59,940.0 | 1.00× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, int64 | 75,842.0 | 75,738.0 | 1.00× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 26,640.0 | 26,600.0 | 1.00× faster |
| integer positive | 1,024 elements, int64 | 415.2 | 414.5 | 1.00× faster |
| Output reuse: multiply **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,243.4 | 8,223.8 | 1.00× faster |
| Output reuse: subtract **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,242.9 | 8,220.9 | 1.00× faster |
| Output reuse: absolute **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,466.3 | 5,451.7 | 1.00× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 77,530.0 | 77,314.0 | 1.00× faster |
| Output reuse: floor **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,503.2 | 5,485.8 | 1.00× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,086.3 | 10,041.2 | 1.00× faster |
| random.uniform | 1,024 elements | 4,605.7 | 4,584.8 | 1.00× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 26,040.0 | 25,920.0 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 50.2 | 49.9 | 1.01× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 22,980.0 | 22,860.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 14,599.9 | 1.01× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 49,620.0 | 49,260.0 | 1.01× faster |
| power | 1,024 elements | 6,918.6 | 6,863.0 | 1.01× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 56,200.0 | 55,660.0 | 1.01× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 35,937 elements | 30,600.0 | 30,240.0 | 1.01× faster |
| Output reuse: invert **Below 2.0×** | 99 × 331, int64, column-major input and output | 5,480.8 | 5,416.3 | 1.01× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 26,422.0 | 26,108.5 | 1.01× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, int64 | 75,504.0 | 74,588.0 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 10,949.9 | 1.01× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,172.1 | 8,061.4 | 1.01× faster |
| Output reuse: divide: rank 1, same shape, separate **Below 2.0×** | 300,000, float64 | 87,974.0 | 86,756.0 | 1.01× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 40,560.0 | 39,980.0 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,900.0 | 13,700.0 | 1.01× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 26,503.0 | 26,115.0 | 1.01× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 7,112.3 | 7,007.3 | 1.01× faster |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,223.5 | 8,100.6 | 1.02× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,248.2 | 8,121.6 | 1.02× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, float64 | 82,112.0 | 80,796.0 | 1.02× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,189.1 | 3,137.9 | 1.02× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,526.5 | 5,437.2 | 1.02× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 38,420.0 | 37,780.0 | 1.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 11,100.0 | 1.02× faster |
| Output reuse: bitwise and **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,216.2 | 8,068.9 | 1.02× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 6,901.5 | 6,776.0 | 1.02× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, int64 | 77,404.0 | 75,982.0 | 1.02× faster |
| Output reuse: negative **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,525.0 | 5,423.0 | 1.02× faster |
| Output reuse: bitwise xor **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,253.7 | 8,093.5 | 1.02× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,233.3 | 8,071.6 | 1.02× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,585.0 | 10,374.3 | 1.02× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 42,320.0 | 41,460.0 | 1.02× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,256.2 | 8,088.1 | 1.02× faster |
| Output reuse: logical and: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 9,208.0 | 9,020.0 | 1.02× faster |
| Output reuse: add **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,302.5 | 8,129.1 | 1.02× faster |
| Output reuse: sqrt **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,596.5 | 10,372.1 | 1.02× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,254.2 | 8,071.3 | 1.02× faster |
| Output reuse: logical or: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 9,264.0 | 9,056.0 | 1.02× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 9,414.0 | 9,196.0 | 1.02× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 42,466.6 | 41,466.6 | 1.02× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, int64 | 80,278.0 | 78,380.0 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 7,021.8 | 6,855.5 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,299.9 | 8,099.9 | 1.02× faster |
| Output reuse: logical and: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 9,276.0 | 9,050.0 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,100.2 | 7,899.9 | 1.03× faster |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 8,168.3 | 7,963.3 | 1.03× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, float64 | 61,914.0 | 60,334.0 | 1.03× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 8,877.0 | 8,650.0 | 1.03× faster |
| arctan2 | 1,024 elements | 8,747.4 | 8,520.8 | 1.03× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 14,600.1 | 1.03× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 11,311.2 | 11,007.3 | 1.03× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 16,940.1 | 16,478.7 | 1.03× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 23,500.0 | 22,840.0 | 1.03× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,132.2 | 5,958.3 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 5,445.8 | 5,287.7 | 1.03× faster |
| divide: rank 2, same shape, allocate | 100,000 × 3, float64 | 87,382.0 | 84,780.0 | 1.03× faster |
| divide: rank 1, same shape, in-place | 300,000, float64 | 66,732.0 | 64,728.0 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 193.5 | 187.7 | 1.03× faster |
| Output reuse: logical and: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 7,864.0 | 7,626.0 | 1.03× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,326.0 | 7,104.0 | 1.03× faster |
| integer absolute | 1,024 elements, int64 | 420.9 | 408.0 | 1.03× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,148.2 | 4,988.0 | 1.03× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,400.0 | 6,200.0 | 1.03× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 23,580.0 | 22,840.0 | 1.03× faster |
| integer abs | 1,024 elements, int64 | 420.0 | 406.8 | 1.03× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 7,932.0 | 7,682.0 | 1.03× faster |
| sinh | 1,024 elements | 4,918.0 | 4,760.5 | 1.03× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 7,854.0 | 7,600.0 | 1.03× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 38,100.0 | 36,866.6 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 8,800.1 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 11,700.0 | 1.03× faster |
| Output reuse: divide: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, float64 | 78,122.0 | 75,506.0 | 1.03× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 7,866.0 | 7,602.0 | 1.03× faster |
| Output reuse: logical and: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 7,964.0 | 7,696.0 | 1.03× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 8,600.1 | 1.03× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 4,127.5 | 3,988.0 | 1.03× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 25,820.0 | 24,940.0 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,800.1 | 8,500.1 | 1.04× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 28,500.0 | 27,520.0 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 11,100.0 | 1.04× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,439.5 | 4,284.8 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,199.9 | 13,700.0 | 1.04× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 26,040.0 | 25,120.0 | 1.04× faster |
| Output reuse: logical and: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 7,850.0 | 7,572.0 | 1.04× faster |
| minimum | 35,937 × 1, float64 | 9,270.3 | 8,941.5 | 1.04× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 29,000.0 | 27,966.7 | 1.04× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, bool | 7,836.0 | 7,554.0 | 1.04× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 7,866.0 | 7,580.0 | 1.04× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,500.0 | 15,900.0 | 1.04× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 4,484.5 | 4,319.3 | 1.04× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,407.8 | 8,095.9 | 1.04× faster |
| Output reuse: bitwise or **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,444.2 | 8,130.7 | 1.04× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,556.6 | 5,348.9 | 1.04× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,471.0 | 4,301.5 | 1.04× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 77,984.0 | 75,006.0 | 1.04× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, bool | 7,846.0 | 7,546.0 | 1.04× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, bool | 7,826.0 | 7,524.0 | 1.04× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 7,856.0 | 7,552.0 | 1.04× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 5,577.3 | 5,360.3 | 1.04× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,412.4 | 8,082.2 | 1.04× faster |
| Output reuse: logical or: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 7,876.0 | 7,566.0 | 1.04× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 82,208.0 | 78,970.0 | 1.04× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 23,860.0 | 22,900.0 | 1.04× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,254.2 | 11,749.8 | 1.04× faster |
| sin | 1,024 elements | 4,101.7 | 3,931.2 | 1.04× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 19,580.0 | 18,760.0 | 1.04× faster |
| log1p | 1,024 elements | 4,838.7 | 4,635.7 | 1.04× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 26,280.0 | 25,160.0 | 1.04× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,280.0 | 15,580.0 | 1.04× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 16,620.0 | 15,900.0 | 1.05× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 22,540.0 | 21,560.0 | 1.05× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,100.2 | 8,699.9 | 1.05× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 22,660.0 | 21,640.0 | 1.05× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 23,100.0 | 22,040.0 | 1.05× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 26,480.0 | 25,260.0 | 1.05× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 25,160.0 | 23,980.0 | 1.05× faster |
| Contour: read-only buffer | 100 × 2, float64 | 341.0 | 325.0 | 1.05× faster |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,612.7 | 5,348.2 | 1.05× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 23,720.0 | 22,600.0 | 1.05× faster |
| arcsin | 1,024 elements | 4,215.8 | 4,016.0 | 1.05× faster |
| Output reuse: logical xor: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 9,446.0 | 8,998.0 | 1.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.1 | 7,999.8 | 1.05× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 24,860.0 | 23,660.0 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.1 | 8,850.0 | 1.05× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 11,700.0 | 1.05× faster |
| Output reuse: logical or: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 7,962.0 | 7,572.0 | 1.05× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 23,500.0 | 22,340.0 | 1.05× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 25,080.0 | 23,840.0 | 1.05× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, bool | 7,960.0 | 7,566.0 | 1.05× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 25,440.0 | 24,180.0 | 1.05× faster |
| logical and: rank 1, same shape, allocate | 300,000, bool | 9,600.0 | 9,122.0 | 1.05× faster |
| Contour: read-only buffer | 1,000 × 2, float64 | 340.5 | 323.5 | 1.05× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,999.9 | 3,800.0 | 1.05× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 23,140.0 | 21,980.0 | 1.05× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 22,740.0 | 21,600.0 | 1.05× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 3,182.8 | 3,022.8 | 1.05× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 4,374.5 | 4,153.2 | 1.05× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 25,280.0 | 24,000.0 | 1.05× faster |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 437.5 | 415.0 | 1.05× faster |
| logical and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,518.0 | 9,028.0 | 1.05× faster |
| logical and: rank 2, same shape, allocate | 100,000 × 3, bool | 9,534.0 | 9,040.0 | 1.05× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 19,280.0 | 18,280.0 | 1.05× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 9,125.0 | 8,651.5 | 1.05× faster |
| ravel multi index | 3 elements | 626.3 | 593.8 | 1.05× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,180.0 | 15,340.0 | 1.05× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 26,760.0 | 25,360.0 | 1.06× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 39,640.0 | 37,560.0 | 1.06× faster |
| Output reuse: logical or: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 7,908.0 | 7,492.0 | 1.06× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,400.1 | 10,800.1 | 1.06× faster |
| Output reuse: logical or: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 9,476.0 | 8,970.0 | 1.06× faster |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 438.0 | 414.0 | 1.06× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 26,640.0 | 25,180.0 | 1.06× faster |
| arctan | 1,024 elements | 3,586.8 | 3,390.0 | 1.06× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,280.1 | 3,100.0 | 1.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 8,600.1 | 1.06× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 25,860.0 | 24,400.0 | 1.06× faster |
| expm1 | 1,024 elements | 2,954.5 | 2,786.2 | 1.06× faster |
| Output reuse: logical and: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 7,966.0 | 7,508.0 | 1.06× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, bool | 9,564.0 | 9,010.0 | 1.06× faster |
| logical or: rank 2, same shape, allocate | 100,000 × 3, bool | 9,566.0 | 9,010.0 | 1.06× faster |
| Output reuse: logical xor: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 9,578.0 | 9,016.0 | 1.06× faster |
| Output reuse: divide: rank 1, same shape, left **Below 2.0×** | 300,000, float64 | 68,826.0 | 64,786.0 | 1.06× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,572.0 | 9,006.0 | 1.06× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 39,333.3 | 37,000.0 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,400.1 | 7,900.2 | 1.06× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, bool | 9,572.0 | 9,000.0 | 1.06× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 26,520.0 | 24,920.0 | 1.06× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 44,533.3 | 41,833.4 | 1.06× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 39,000.1 | 36,633.3 | 1.06× faster |
| integer operator.positive | 1,024 elements, int64 | 428.2 | 402.2 | 1.06× faster |
| integer operator.absolute | 1,024 elements, int64 | 431.1 | 404.9 | 1.06× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,287.5 | 3,085.2 | 1.07× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 24,140.0 | 22,640.0 | 1.07× faster |
| sin out **Below 2.0×** | 512 elements | 2,730.0 | 2,560.0 | 1.07× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 16,960.0 | 15,900.0 | 1.07× faster |
| Arguments: unravel index order | 512 coordinates, F order | 1,600.0 | 1,500.0 | 1.07× faster |
| Arguments: rollaxis start | 512 × 1 × 3, float64 | 560.0 | 525.0 | 1.07× faster |
| log2 | 1,024 elements | 3,118.2 | 2,919.8 | 1.07× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,832.8 | 8,263.7 | 1.07× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, bool | 9,588.0 | 8,970.0 | 1.07× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 7,597.0 | 7,104.5 | 1.07× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,160.0 | 16,980.0 | 1.07× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 7,966.0 | 7,448.0 | 1.07× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,380.0 | 17,180.0 | 1.07× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,220.0 | 15,160.0 | 1.07× faster |
| log | 1,024 elements | 3,136.3 | 2,929.7 | 1.07× faster |
| integer equal | 1,024 elements, int64 | 429.4 | 401.0 | 1.07× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 2,658.5 | 2,482.0 | 1.07× faster |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 442.5 | 413.0 | 1.07× faster |
| Arguments: rollaxis start | 8 × 1 × 3, float64 | 549.0 | 511.7 | 1.07× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 19,380.0 | 18,060.0 | 1.07× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 23,960.0 | 22,320.0 | 1.07× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 27,966.7 | 26,033.3 | 1.07× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 440.0 | 409.5 | 1.07× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 6,119.5 | 5,694.0 | 1.07× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 438.0 | 407.5 | 1.07× faster |
| cos | 1,024 elements | 2,834.2 | 2,635.7 | 1.08× faster |
| integer less equal | 1,024 elements, int64 | 430.8 | 400.4 | 1.08× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 439.0 | 408.0 | 1.08× faster |
| Array method: tobytes | 3 elements | 78.3 | 72.7 | 1.08× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, bool | 9,676.0 | 8,988.0 | 1.08× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,240.0 | 16,940.0 | 1.08× faster |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 440.0 | 408.5 | 1.08× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 35,937 × 3 | 88,080.0 | 81,740.0 | 1.08× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,580.0 | 17,240.0 | 1.08× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 19,280.0 | 17,880.0 | 1.08× faster |
| logical or: rank 1, same shape, allocate | 300,000, bool | 9,680.0 | 8,970.0 | 1.08× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,260.0 | 15,060.0 | 1.08× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,699.9 | 6,200.0 | 1.08× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 16,560.0 | 15,300.0 | 1.08× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 16,460.0 | 15,200.0 | 1.08× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 9,039.5 | 8,343.4 | 1.08× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,280.0 | 15,020.0 | 1.08× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 16,500.0 | 15,220.0 | 1.08× faster |
| minimum: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 16,660.0 | 15,360.0 | 1.08× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, bool | 9,806.0 | 9,036.0 | 1.09× faster |
| squared length | 16,384 values, stepped bool | 5,068.5 | 4,668.5 | 1.09× faster |
| integer greater | 1,024 elements, int64 | 431.2 | 397.1 | 1.09× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 443.0 | 407.5 | 1.09× faster |
| logical xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,808.0 | 9,022.0 | 1.09× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 23,400.0 | 21,520.0 | 1.09× faster |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 441.5 | 406.0 | 1.09× faster |
| Contour: read-only buffer | 36 × 2, float64 | 340.0 | 312.5 | 1.09× faster |
| logical xor: rank 2, same shape, allocate | 100,000 × 3, bool | 9,782.0 | 8,990.0 | 1.09× faster |
| Contour: bound column add | 10,000 × 2, float64 | 2,465.0 | 2,265.0 | 1.09× faster |
| logical xor: rank 1, same shape, allocate | 300,000, bool | 9,790.0 | 8,990.0 | 1.09× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 35,937 × 3 | 89,040.0 | 81,760.0 | 1.09× faster |
| Contour: read-only buffer | 12 × 2, float64 | 341.5 | 313.5 | 1.09× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,800.0 | 14,500.0 | 1.09× faster |
| integer greater equal | 1,024 elements, int64 | 433.0 | 397.0 | 1.09× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 24,280.0 | 22,260.0 | 1.09× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 14,955.3 | 13,708.0 | 1.09× faster |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 444.0 | 406.5 | 1.09× faster |
| minimum: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 14,580.0 | 13,340.0 | 1.09× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 345.5 | 316.0 | 1.09× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 35,937 elements | 31,120.0 | 28,460.0 | 1.09× faster |
| Array method: tolist | 3 elements | 91.3 | 83.5 | 1.09× faster |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 444.0 | 405.5 | 1.09× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 24,900.0 | 22,733.4 | 1.10× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,654.0 | 2,422.5 | 1.10× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 445.5 | 406.5 | 1.10× faster |
| fmin | 1,024 elements | 542.0 | 494.0 | 1.10× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,940.0 | 14,520.0 | 1.10× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 23,940.0 | 21,800.0 | 1.10× faster |
| maximum: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 16,480.0 | 15,000.0 | 1.10× faster |
| fmin.different | 1,024 elements | 515.0 | 468.5 | 1.10× faster |
| stack: rank 3, bool, inner step, axis=0 | 4,097 × 3 × 5 | 40,200.0 | 36,566.7 | 1.10× faster |
| integer less | 1,024 elements, int64 | 439.8 | 400.0 | 1.10× faster |
| Array method: tolist | 1,024 elements | 9,504.7 | 8,642.7 | 1.10× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 53,240.0 | 48,380.0 | 1.10× faster |
| Arguments: asarray copy | 8 × 3, float64 | 93.0 | 84.5 | 1.10× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,340.0 | 13,020.0 | 1.10× faster |
| divide: rank 3, same shape, allocate | 1,000 × 100 × 3, float64 | 85,686.0 | 77,758.0 | 1.10× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,199.5 | 6,532.5 | 1.10× faster |
| argsort | 64 × 64, bool, strided axis 0 | 30,268.5 | 27,449.5 | 1.10× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, bool | 9,876.0 | 8,954.0 | 1.10× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,750.4 | 2,492.2 | 1.10× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,224.5 | 6,545.5 | 1.10× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 953.2 | 863.0 | 1.10× faster |
| fmax: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 14,560.0 | 13,180.0 | 1.10× faster |
| fmax: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 17,500.0 | 15,840.0 | 1.10× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,300.0 | 13,840.0 | 1.11× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,840.0 | 13,420.0 | 1.11× faster |
| exp | 1,024 elements | 2,308.0 | 2,086.0 | 1.11× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 10,034.0 | 9,064.0 | 1.11× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 443.5 | 400.5 | 1.11× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 50,166.6 | 45,266.6 | 1.11× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 17,080.0 | 15,400.0 | 1.11× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,746.9 | 2,476.6 | 1.11× faster |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.1 | 449.9 | 1.11× faster |
| arccos | 1,024 elements | 4,552.7 | 4,095.0 | 1.11× faster |
| Arguments: array copy | 8 × 3, float64 | 94.3 | 84.7 | 1.11× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 446.0 | 401.0 | 1.11× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 371,300.0 | 333,566.7 | 1.11× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,900.0 | 11,580.0 | 1.11× faster |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 443.5 | 398.0 | 1.11× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,980.0 | 11,640.0 | 1.12× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 48,433.4 | 43,433.3 | 1.12× faster |
| maximum: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 14,520.0 | 13,020.0 | 1.12× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 93,666.7 | 83,933.4 | 1.12× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 93,700.0 | 83,933.4 | 1.12× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,360.0 | 12,860.0 | 1.12× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 448.5 | 401.5 | 1.12× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 444.0 | 397.0 | 1.12× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,900.0 | 13,320.0 | 1.12× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,297.3 | 2,945.7 | 1.12× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 377.0 | 336.8 | 1.12× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,694.0 | 5,085.0 | 1.12× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,960.0 | 13,340.0 | 1.12× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 93,800.0 | 83,633.3 | 1.12× faster |
| fmin: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 16,260.0 | 14,480.0 | 1.12× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 19,620.0 | 17,460.0 | 1.12× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 2,400.0 | 1.12× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.1 | 800.0 | 1.13× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 15,440.0 | 13,720.0 | 1.13× faster |
| Contour: minimum identical | 16,384 elements | 3,816.7 | 3,383.3 | 1.13× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 454.0 | 401.5 | 1.13× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 377.5 | 333.0 | 1.13× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,012.5 | 7,950.0 | 1.13× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 93,100.0 | 82,000.0 | 1.14× faster |
| fmin: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 14,580.0 | 12,840.0 | 1.14× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 98,533.4 | 86,733.3 | 1.14× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,660.0 | 12,900.0 | 1.14× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,460.0 | 12,720.0 | 1.14× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,364.9 | 11,735.7 | 1.14× faster |
| Array method: transpose | 3 elements | 172.0 | 151.0 | 1.14× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 6,520.0 | 5,712.5 | 1.14× faster |
| Contour: column slice add | 10,000 × 2, float64 | 2,780.0 | 2,435.0 | 1.14× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 94,233.3 | 82,533.3 | 1.14× faster |
| in-place power | 1,024 elements | 800.0 | 700.1 | 1.14× faster |
| integer not equal | 1,024 elements, int64 | 459.4 | 400.7 | 1.15× faster |
| Contour: minimum identical | 4,096 elements | 1,035.4 | 902.1 | 1.15× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,699.7 | 3,222.5 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 203.0 | 176.6 | 1.15× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 48,268.3 | 41,901.2 | 1.15× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,137.5 | 7,925.0 | 1.15× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 376.2 | 326.2 | 1.15× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 371.5 | 322.0 | 1.15× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 9,530.5 | 8,259.0 | 1.15× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,807.0 | 2,426.5 | 1.16× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 375.8 | 324.8 | 1.16× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 377.5 | 326.2 | 1.16× faster |
| integer operator.equal | 1,024 elements, int64 | 451.8 | 390.4 | 1.16× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,112.5 | 7,862.5 | 1.16× faster |
| integer operator.less | 1,024 elements, int64 | 455.9 | 392.6 | 1.16× faster |
| Output reuse: hypot **Below 2.0×** | 512 × 3, float64 | 4,450.0 | 3,830.2 | 1.16× faster |
| integer operator.less equal | 1,024 elements, int64 | 455.2 | 391.1 | 1.16× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.1 | 600.0 | 1.17× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 298,720.0 | 255,980.0 | 1.17× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 448.0 | 383.5 | 1.17× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 48,300.0 | 41,266.7 | 1.17× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 23,650.0 | 20,190.0 | 1.17× faster |
| stack: rank 2, bool, inner step, axis=0 | 4,097 × 3 | 9,287.5 | 7,925.0 | 1.17× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 449.0 | 383.0 | 1.17× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 340.0 | 290.0 | 1.17× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 47,530.2 | 40,501.5 | 1.17× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,577.5 | 8,160.0 | 1.17× faster |
| Contour: minimum identical | 10,000 elements | 2,485.0 | 2,115.0 | 1.17× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,580.0 | 8,153.0 | 1.18× faster |
| integer operator.greater | 1,024 elements, int64 | 455.9 | 387.7 | 1.18× faster |
| integer minimum | 1,024 elements, int64 | 506.5 | 430.6 | 1.18× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 9,074.6 | 7,703.1 | 1.18× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, float64 | 1,836.0 | 1,558.0 | 1.18× faster |
| integer maximum | 1,024 elements, int64 | 506.1 | 428.8 | 1.18× faster |
| Array method: reshape | 1,024 elements | 135.9 | 114.9 | 1.18× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 327.2 | 276.0 | 1.19× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,640.0 | 11,500.0 | 1.19× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 9,017.6 | 7,600.0 | 1.19× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,600.0 | 11,460.0 | 1.19× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 174.5 | 146.5 | 1.19× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 2,926.5 | 2,455.5 | 1.19× faster |
| integer operator.greater equal | 1,024 elements, int64 | 462.0 | 387.7 | 1.19× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,781.8 | 5,654.5 | 1.20× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 43,779.5 | 36,495.0 | 1.20× faster |
| in-place power | 3 elements | 299.9 | 249.9 | 1.20× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 599.9 | 499.9 | 1.20× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 499.9 | 1.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 499.9 | 1.20× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 499.9 | 1.20× faster |
| integer operator.not equal | 1,024 elements, int64 | 475.2 | 395.8 | 1.20× faster |
| hypot | 1,024 elements | 3,027.9 | 2,520.5 | 1.20× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 1,473.8 | 1,226.2 | 1.20× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 43,851.5 | 36,468.5 | 1.20× faster |
| searchsorted | 1,024 elements | 9,593.3 | 7,978.0 | 1.20× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,200.0 | 7,650.0 | 1.20× faster |
| Contour: bound column add | 1,000 × 2, float64 | 547.5 | 455.0 | 1.20× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 1,476.9 | 1,226.2 | 1.20× faster |
| Array method: transpose | 1,024 elements | 171.5 | 141.8 | 1.21× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 264,726.7 | 218,593.8 | 1.21× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 6,918.2 | 5,709.1 | 1.21× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 248,398.7 | 204,974.5 | 1.21× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 265,981.7 | 219,336.7 | 1.21× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 2,012.5 | 1,654.0 | 1.22× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,799.8 | 2,300.1 | 1.22× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,300.0 | 7,637.5 | 1.22× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 263,870.0 | 216,609.3 | 1.22× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 60,533.3 | 49,600.0 | 1.22× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.1 | 899.9 | 1.22× faster |
| Output reuse: logical xor: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 9,340.0 | 7,638.0 | 1.22× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 9,400.0 | 7,662.5 | 1.23× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,699.9 | 2,200.0 | 1.23× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 249,994.8 | 203,509.8 | 1.23× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,635.2 | 2,958.6 | 1.23× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,634.4 | 2,955.5 | 1.23× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 252,838.3 | 205,573.7 | 1.23× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,827.3 | 5,545.5 | 1.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,947.3 | 1,580.5 | 1.23× faster |
| where | 1,024 elements | 1,112.4 | 902.7 | 1.23× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 9,340.0 | 7,574.0 | 1.23× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,437.5 | 7,650.0 | 1.23× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, bool | 9,316.0 | 7,538.0 | 1.24× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,787.5 | 7,912.5 | 1.24× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, bool | 9,416.0 | 7,610.0 | 1.24× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 31,500.0 | 25,433.3 | 1.24× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 9,712.9 | 7,842.2 | 1.24× faster |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 9,364.0 | 7,560.0 | 1.24× faster |
| linalg.det | 32 × 32 | 6,322.3 | 5,099.5 | 1.24× faster |
| Output reuse: logical xor: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 9,382.0 | 7,566.0 | 1.24× faster |
| Array method: prod | 1,024 elements | 1,698.2 | 1,368.0 | 1.24× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 9,562.5 | 7,675.0 | 1.25× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 271,642.0 | 217,937.8 | 1.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,943.4 | 1,558.6 | 1.25× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 9,837.5 | 7,887.5 | 1.25× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 800.0 | 1.25× faster |
| determinant | 32 × 32 | 6,346.2 | 5,075.1 | 1.25× faster |
| Output reuse: logical xor: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 9,558.0 | 7,628.0 | 1.25× faster |
| Arguments: identity dtype | 512 × 512, int64 | 22,700.0 | 18,055.0 | 1.26× faster |
| stack: rank 3, bool, inner step, axis=0 | 576 × 3 × 5 | 7,009.1 | 5,572.7 | 1.26× faster |
| stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 4,866.6 | 3,866.7 | 1.26× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, float64 | 1,410.0 | 1,120.0 | 1.26× faster |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, float64 | 1,418.0 | 1,124.0 | 1.26× faster |
| Output reuse: nanmax across rows **Below 2.0×** | 512 × 64, float64 | 12,210.2 | 9,665.0 | 1.26× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 9,430.0 | 7,462.0 | 1.26× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,261.5 | 8,107.5 | 1.27× faster |
| Output reuse: logical xor: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 9,504.0 | 7,506.0 | 1.27× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,280.5 | 8,117.5 | 1.27× faster |
| Array method: tolist.rows | 3 × 3 float64 | 134.3 | 106.0 | 1.27× faster |
| Arguments: astype copy | 8 × 3, float64 | 102.0 | 80.5 | 1.27× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 364,300.0 | 287,500.0 | 1.27× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,794.5 | 2,994.0 | 1.27× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 287.5 | 226.6 | 1.27× faster |
| Arguments: interp boundaries | 512 elements | 1,900.0 | 1,495.0 | 1.27× faster |
| Output reuse: nanmin across rows **Below 2.0×** | 512 × 64, float64 | 12,275.5 | 9,656.3 | 1.27× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 201,808.7 | 158,629.7 | 1.27× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 476.5 | 374.5 | 1.27× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,290.9 | 5,718.2 | 1.28× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 479.0 | 375.0 | 1.28× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,072.7 | 5,536.4 | 1.28× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 44,666.7 | 34,900.0 | 1.28× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 4,097 × 3 × 9 | 59,866.7 | 46,700.0 | 1.28× faster |
| Array method: ravel | 3 elements | 94.7 | 73.8 | 1.28× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,004.0 | 1,560.0 | 1.28× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 2,099.9 | 1.29× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,293.4 | 2,560.9 | 1.29× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,136.4 | 5,545.5 | 1.29× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,010.0 | 1,560.0 | 1.29× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 482.0 | 374.0 | 1.29× faster |
| fmax | 1,024 elements | 542.2 | 420.5 | 1.29× faster |
| Array method: ravel | 1,024 elements | 94.9 | 73.5 | 1.29× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 45,266.6 | 35,066.7 | 1.29× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 3,177.5 | 2,461.5 | 1.29× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,006.0 | 1,552.0 | 1.29× faster |
| squared length | 16,384 values, packed bool | 772.0 | 596.8 | 1.29× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,354.5 | 5,681.8 | 1.29× faster |
| Arguments: tobytes order | 8 × 3, float64 | 252.5 | 194.3 | 1.30× faster |
| Arguments: ravel multi index modes | 512 elements | 2,250.0 | 1,730.0 | 1.30× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 466,360.0 | 358,569.0 | 1.30× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 295.3 | 226.6 | 1.30× faster |
| divide: rank 2, same shape, allocate | 2,048 × 3, float64 | 2,034.0 | 1,556.0 | 1.31× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 468,583.3 | 357,888.3 | 1.31× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,371.3 | 1,047.1 | 1.31× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 6,520.2 | 4,978.5 | 1.31× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,145.4 | 5,454.5 | 1.31× faster |
| Array method: reshape | 3 elements | 136.8 | 104.4 | 1.31× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,172.7 | 5,463.6 | 1.31× faster |
| float64 | scalar 3 | 102.5 | 78.0 | 1.31× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 464,110.5 | 353,047.5 | 1.31× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,650.0 | 8,087.5 | 1.32× faster |
| float64 | scalar 1,024 | 102.5 | 77.7 | 1.32× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 4,455.5 | 3,378.8 | 1.32× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 485.0 | 367.5 | 1.32× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 4,459.5 | 3,370.3 | 1.32× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 726.0 | 548.5 | 1.32× faster |
| logical and: int64 / float scalar first | 10,000 elements | 6,583.8 | 4,973.0 | 1.32× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 435,191.7 | 328,665.5 | 1.32× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 9,662.2 | 7,292.2 | 1.33× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 10,137.5 | 7,650.0 | 1.33× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,606.5 | 1,211.2 | 1.33× faster |
| Arguments: randint dtype | 512 Boolean elements | 3,065.0 | 2,310.0 | 1.33× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,675.0 | 8,037.5 | 1.33× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 433,947.5 | 326,374.2 | 1.33× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 13,571.0 | 10,201.5 | 1.33× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 4,508.2 | 3,388.3 | 1.33× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 7,354.5 | 5,527.3 | 1.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,671.1 | 1,254.7 | 1.33× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 113.2 | 85.0 | 1.33× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 4,518.0 | 3,386.2 | 1.33× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 4,097 × 3 × 3 | 20,466.7 | 15,333.3 | 1.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,954.3 | 1,462.5 | 1.34× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 435,858.2 | 326,099.5 | 1.34× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 44,166.7 | 33,033.3 | 1.34× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 296.9 | 221.9 | 1.34× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 436,095.8 | 325,818.0 | 1.34× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 13,727.0 | 10,229.0 | 1.34× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 475,002.2 | 353,942.5 | 1.34× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 4,097 × 3 × 3 | 20,600.0 | 15,333.4 | 1.34× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 10,862.5 | 8,075.0 | 1.35× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,659.0 | 1,232.4 | 1.35× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,699.9 | 2,000.0 | 1.35× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.1 | 2,000.0 | 1.35× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 10,912.5 | 8,075.0 | 1.35× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 345.0 | 255.0 | 1.35× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 330,466.7 | 244,100.0 | 1.35× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 6,162.5 | 4,550.0 | 1.35× faster |
| Contour: column slice add | 1,000 × 2, float64 | 783.0 | 578.0 | 1.35× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 54,700.0 | 40,366.7 | 1.36× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,723.0 | 4,218.8 | 1.36× faster |
| count nonzero | 16,384 values, packed bool | 771.5 | 567.7 | 1.36× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 6,200.0 | 4,562.5 | 1.36× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,741.5 | 4,220.0 | 1.36× faster |
| stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 47,000.0 | 34,533.3 | 1.36× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 4,097 × 3 × 9 | 59,766.7 | 43,900.1 | 1.36× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 2,660.0 | 1,950.0 | 1.36× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 74,633.3 | 54,700.0 | 1.36× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 4,097 × 3 × 9 | 59,099.9 | 43,266.7 | 1.37× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,966.8 | 1,438.3 | 1.37× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 4,097 × 3 × 9 | 58,966.6 | 43,100.0 | 1.37× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 390.3 | 285.0 | 1.37× faster |
| Output reuse: positive **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 14,959.8 | 10,922.2 | 1.37× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 4,097 × 3 × 3 | 20,566.7 | 15,000.0 | 1.37× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 59,133.3 | 43,100.1 | 1.37× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 4,097 × 3 × 9 | 59,100.0 | 43,033.3 | 1.37× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 550.1 | 400.0 | 1.38× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 4,097 × 3 × 3 | 20,766.7 | 15,100.0 | 1.38× faster |
| stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 6,537.5 | 4,750.0 | 1.38× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 350.3 | 254.2 | 1.38× faster |
| Array method: totuples | 1,024 × 3 float64 | 56,510.0 | 40,940.8 | 1.38× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 68,366.7 | 49,500.0 | 1.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,020.7 | 1,462.9 | 1.38× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 394.8 | 285.7 | 1.38× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 6,337.5 | 4,587.5 | 1.38× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,487.5 | 6,129.0 | 1.38× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 395.7 | 285.8 | 1.38× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,564.5 | 6,182.0 | 1.39× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 49,375.8 | 35,595.8 | 1.39× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,372.8 | 989.5 | 1.39× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 4,097 × 3 × 9 | 60,633.4 | 43,700.0 | 1.39× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 54,900.0 | 39,566.7 | 1.39× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 47,566.7 | 34,266.7 | 1.39× faster |
| stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 6,437.5 | 4,637.5 | 1.39× faster |
| Arguments: empty dtype | 8 × 3, int64 | 171.0 | 123.0 | 1.39× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 71,443.0 | 51,385.5 | 1.39× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 4,097 × 3 × 9 | 60,866.7 | 43,766.7 | 1.39× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 837.3 | 602.0 | 1.39× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 3,970.8 | 2,854.2 | 1.39× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 3,487.0 | 2,505.3 | 1.39× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 396.0 | 284.5 | 1.39× faster |
| stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 47,100.0 | 33,833.3 | 1.39× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 44,633.3 | 32,033.4 | 1.39× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 79,066.6 | 56,700.0 | 1.39× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 6,425.0 | 4,600.0 | 1.40× faster |
| Arguments: add casting unsafe **Below 2.0×** | 8 × 3, float64 | 725.2 | 518.0 | 1.40× faster |
| Output reuse: logical and **Below 2.0×** | 99 × 331, float64, column-major input and output | 16,478.8 | 11,766.9 | 1.40× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 7,405.0 | 5,287.0 | 1.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,009.8 | 1,434.4 | 1.40× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,391.4 | 2,416.8 | 1.40× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 47,166.7 | 33,600.0 | 1.40× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 395.5 | 281.3 | 1.41× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 4,097 × 9 | 20,600.0 | 14,633.3 | 1.41× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 2,319.0 | 1,646.0 | 1.41× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,008.3 | 2,841.7 | 1.41× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,100.0 | 5,727.3 | 1.41× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,600.0 | 6,787.5 | 1.41× faster |
| Contour: isfinite all | 16,384 elements | 2,916.7 | 2,058.3 | 1.42× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,154.5 | 5,745.4 | 1.42× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,512.1 | 1,064.9 | 1.42× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 4,097 × 9 | 20,766.7 | 14,600.0 | 1.42× faster |
| Output reuse: logical and **Below 2.0×** | 128 × 256, float64, column-major input and output | 16,792.4 | 11,803.3 | 1.42× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 176.5 | 124.0 | 1.42× faster |
| iterable | 3 elements | 105.7 | 74.2 | 1.42× faster |
| iterable | 1,024 elements | 105.8 | 74.2 | 1.42× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 8,290.9 | 5,818.2 | 1.42× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 4,097 × 9 | 20,633.3 | 14,466.7 | 1.43× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 8,272.7 | 5,800.0 | 1.43× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 4,097 × 9 | 20,500.0 | 14,366.7 | 1.43× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 237,510.0 | 166,438.3 | 1.43× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 37,066.0 | 25,920.0 | 1.43× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 9,887.5 | 6,912.5 | 1.43× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 4,097 × 9 | 20,833.4 | 14,533.3 | 1.43× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,237.5 | 5,044.0 | 1.43× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,912.5 | 6,900.0 | 1.44× faster |
| unravel index | 1,024 elements | 1,884.7 | 1,310.2 | 1.44× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,402.7 | 2,365.2 | 1.44× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 4,097 × 3 × 3 | 20,366.6 | 14,133.4 | 1.44× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 4,097 × 9 | 20,733.3 | 14,366.7 | 1.44× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,396.1 | 2,350.8 | 1.44× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 47,533.3 | 32,833.3 | 1.45× faster |
| sort | 64 × 64, bool, strided axis 0 | 29,423.8 | 20,317.5 | 1.45× faster |
| where(condition): 2d | 8 × 2 | 420.0 | 290.0 | 1.45× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 8,636.0 | 5,962.5 | 1.45× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,298.0 | 5,033.5 | 1.45× faster |
| Output reuse: logical and: int64 / int scalar first **Below 2.0×** | 10,000 elements | 6,586.3 | 4,542.0 | 1.45× faster |
| stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 47,666.6 | 32,833.4 | 1.45× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 6,593.5 | 4,539.0 | 1.45× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,020.8 | 2,766.7 | 1.45× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 4,016.7 | 2,762.5 | 1.45× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 7,188.0 | 4,930.2 | 1.46× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 43,999.9 | 30,166.6 | 1.46× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 50,833.4 | 34,833.3 | 1.46× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 303.0 | 207.5 | 1.46× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 11,957.0 | 8,187.0 | 1.46× faster |
| zeros | 1,024 elements | 229.5 | 157.1 | 1.46× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 50,800.0 | 34,766.7 | 1.46× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,985.7 | 3,407.8 | 1.46× faster |
| logical and: int64 / int scalar first | 10,000 elements | 6,633.2 | 4,530.0 | 1.46× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 4,543.2 | 3,101.5 | 1.46× faster |
| Contour: minimum identical | 2,048 elements | 740.2 | 505.2 | 1.47× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 10,012.5 | 6,825.0 | 1.47× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 4,097 × 9 | 21,000.0 | 14,300.0 | 1.47× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 8,118.2 | 5,527.3 | 1.47× faster |
| Arguments: ravel multi index modes | 8 elements | 628.3 | 427.5 | 1.47× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 62,666.7 | 42,566.6 | 1.47× faster |
| Arguments: bincount weights | 512 elements | 1,060.0 | 720.0 | 1.47× faster |
| stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 4,872.7 | 3,309.1 | 1.47× faster |
| logical and: int64 / float scalar | 10,000 elements | 6,656.0 | 4,517.7 | 1.47× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 51,333.3 | 34,833.3 | 1.47× faster |
| Output reuse: logical not **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,171.3 | 6,901.6 | 1.47× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 308.5 | 209.3 | 1.47× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 4,097 × 9 | 21,166.7 | 14,333.4 | 1.48× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 307.2 | 208.0 | 1.48× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 7,289.5 | 4,932.3 | 1.48× faster |
| Output reuse: logical not **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,194.3 | 6,897.3 | 1.48× faster |
| signbit | 1,024 elements | 411.0 | 277.8 | 1.48× faster |
| Output reuse: logical and: int64 / int scalar **Below 2.0×** | 10,000 elements | 6,622.3 | 4,472.5 | 1.48× faster |
| stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 4,900.0 | 3,309.1 | 1.48× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 51,766.7 | 34,900.0 | 1.48× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,245.5 | 4,881.8 | 1.48× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 20,633.4 | 13,900.0 | 1.48× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,067.0 | 3,412.5 | 1.48× faster |
| equal | 1,024 elements | 588.7 | 395.8 | 1.49× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,405.2 | 31,194.5 | 1.49× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 1,977.3 | 1,328.2 | 1.49× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,300.0 | 4,900.0 | 1.49× faster |
| Arguments: bincount minlength | 512 elements | 970.0 | 650.0 | 1.49× faster |
| logical and: int64 / int scalar | 10,000 elements | 6,674.7 | 4,470.0 | 1.49× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 704.7 | 471.9 | 1.49× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 299.0 | 200.0 | 1.49× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 4,673.0 | 3,125.2 | 1.50× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 7,350.7 | 4,912.8 | 1.50× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 7,400.0 | 4,936.4 | 1.50× faster |
| Arguments: empty dtype | 512 × 3, int64 | 210.0 | 140.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 525.0 | 349.7 | 1.50× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 4,002.7 | 2,666.2 | 1.50× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 267,000.0 | 177,760.0 | 1.50× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 4,697.5 | 3,124.5 | 1.50× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,945.4 | 6,609.1 | 1.50× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,945.4 | 6,609.1 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,443.0 | 958.5 | 1.51× faster |
| bincount | 1,024 elements | 1,559.2 | 1,035.5 | 1.51× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 7,404.3 | 4,916.7 | 1.51× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,184.0 | 6,097.0 | 1.51× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 77,180.0 | 51,213.0 | 1.51× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,188.5 | 6,097.0 | 1.51× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 96,400.0 | 63,933.4 | 1.51× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 289.0 | 191.5 | 1.51× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 10,287.5 | 6,812.5 | 1.51× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 10,118.2 | 6,700.0 | 1.51× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,450.0 | 958.5 | 1.51× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 7,472.7 | 4,927.3 | 1.52× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 14,522.2 | 9,572.8 | 1.52× faster |
| nvarray | 1,024 elements | 229.8 | 151.4 | 1.52× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 10,625.0 | 7,000.0 | 1.52× faster |
| isfinite | 3 elements | 261.5 | 172.2 | 1.52× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,167.6 | 1,427.3 | 1.52× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 4,736.4 | 3,118.2 | 1.52× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 20,502.3 | 13,496.8 | 1.52× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 280.8 | 184.8 | 1.52× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 4,890.9 | 3,218.2 | 1.52× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,852.2 | 2,534.8 | 1.52× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 199,180.0 | 131,040.0 | 1.52× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 4,672.7 | 3,072.7 | 1.52× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 10,136.3 | 6,663.6 | 1.52× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 4,766.7 | 3,133.4 | 1.52× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 407.5 | 267.5 | 1.52× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 407.5 | 267.0 | 1.53× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 407.5 | 267.0 | 1.53× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 410.0 | 268.5 | 1.53× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 408.5 | 267.5 | 1.53× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 379.8 | 248.5 | 1.53× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 10,400.0 | 6,800.0 | 1.53× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 45,433.3 | 29,700.0 | 1.53× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 14,832.2 | 9,689.5 | 1.53× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 409.0 | 267.0 | 1.53× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 4,097 × 3 × 3 | 21,200.0 | 13,833.4 | 1.53× faster |
| stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 10,562.5 | 6,887.5 | 1.53× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 711.7 | 464.1 | 1.53× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 409.5 | 267.0 | 1.53× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 412.0 | 268.5 | 1.53× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 4,827.3 | 3,145.5 | 1.53× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 4,097 × 3 × 3 | 21,200.0 | 13,800.0 | 1.54× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 412.0 | 268.0 | 1.54× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,383.3 | 2,850.0 | 1.54× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 411.5 | 267.5 | 1.54× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 412.0 | 267.5 | 1.54× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 14,236.3 | 9,236.4 | 1.54× faster |
| Output reuse: prod **Below 2.0×** | 512 × 3, float64 | 3,828.5 | 2,483.5 | 1.54× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 14,263.6 | 9,236.4 | 1.54× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 7,909.1 | 5,118.2 | 1.55× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 14,263.6 | 9,227.3 | 1.55× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 14,245.4 | 9,209.1 | 1.55× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,325.0 | 2,795.8 | 1.55× faster |
| maximum | 1,024 elements | 486.5 | 314.5 | 1.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,169.5 | 1,402.0 | 1.55× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,266.7 | 2,754.2 | 1.55× faster |
| stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 7,945.5 | 5,127.3 | 1.55× faster |
| Array method: astype | 3 elements | 211.7 | 136.6 | 1.55× faster |
| minimum | 1,024 elements | 487.0 | 314.0 | 1.55× faster |
| sqrt | 1,024 elements | 617.1 | 397.5 | 1.55× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 10,600.0 | 6,825.0 | 1.55× faster |
| stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 10,900.0 | 7,012.5 | 1.55× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 1,540.0 | 990.0 | 1.56× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 417.0 | 268.0 | 1.56× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,270.8 | 2,741.7 | 1.56× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 40,190.0 | 25,731.5 | 1.56× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,364.8 | 1,514.1 | 1.56× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 8,009.1 | 5,127.3 | 1.56× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 7,981.8 | 5,109.1 | 1.56× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 8,000.0 | 5,118.2 | 1.56× faster |
| stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 8,027.3 | 5,127.3 | 1.57× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 10,725.0 | 6,825.0 | 1.57× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 7,827.3 | 4,972.7 | 1.57× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 10,875.0 | 6,900.0 | 1.58× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,375.0 | 2,775.0 | 1.58× faster |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 258.2 | 163.7 | 1.58× faster |
| hstack: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,349.0 | 5,920.5 | 1.58× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,370.8 | 2,766.7 | 1.58× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 38,133.3 | 24,133.4 | 1.58× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 281.0 | 177.7 | 1.58× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 268.8 | 170.0 | 1.58× faster |
| divmod | 1,024 elements | 7,906.3 | 4,993.5 | 1.58× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 1,330.0 | 840.0 | 1.58× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 196,880.0 | 124,100.0 | 1.59× faster |
| where(condition): 1d | 8 elements | 270.0 | 170.0 | 1.59× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 4,441.7 | 2,795.8 | 1.59× faster |
| take | 1,024 elements | 2,468.0 | 1,551.0 | 1.59× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 682.8 | 428.9 | 1.59× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 512 × 3 × 9 | 8,757.1 | 5,500.0 | 1.59× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,965.0 | 4,996.5 | 1.59× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,336.4 | 5,854.5 | 1.59× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 4,454.2 | 2,791.7 | 1.60× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,372.7 | 5,872.7 | 1.60× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 258,040.0 | 161,340.0 | 1.60× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 500.1 | 1.60× faster |
| in-place true divide | 1,024 elements | 800.0 | 500.1 | 1.60× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 799.5 | 499.7 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 804.0 | 502.5 | 1.60× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 512 × 3 × 9 | 8,800.0 | 5,500.0 | 1.60× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 7,972.7 | 4,981.8 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 499.9 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 499.9 | 1.60× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 97,066.6 | 60,566.7 | 1.60× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,995.5 | 4,988.0 | 1.60× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 9,563.6 | 5,963.6 | 1.60× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 2,611.0 | 1,626.0 | 1.61× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,900.0 | 4,918.2 | 1.61× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 225.0 | 140.0 | 1.61× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 2,250.0 | 1,400.0 | 1.61× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 259,560.0 | 161,260.0 | 1.61× faster |
| integer power | 3 elements, int64 | 247.6 | 153.8 | 1.61× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 512 × 3 × 9 | 8,671.4 | 5,385.7 | 1.61× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 512 × 3 × 9 | 8,700.0 | 5,400.0 | 1.61× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 9,509.1 | 5,900.0 | 1.61× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 273.3 | 169.5 | 1.61× faster |
| integer pow | 3 elements, int64 | 248.2 | 153.8 | 1.61× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 40,166.6 | 24,866.6 | 1.62× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 512 × 3 × 9 | 8,885.7 | 5,500.0 | 1.62× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,000.0 | 4,945.4 | 1.62× faster |
| Output reuse: 2D logical or with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 280,192.3 | 173,143.0 | 1.62× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 260,880.0 | 161,100.0 | 1.62× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,582.2 | 1,593.8 | 1.62× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 256.0 | 158.0 | 1.62× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 512 × 3 × 9 | 8,985.7 | 5,542.9 | 1.62× faster |
| Output reuse: nanmin across strided rows **Below 2.0×** | 512 × 64, float64, step -1 | 15,682.2 | 9,661.3 | 1.62× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 39,500.0 | 24,333.4 | 1.62× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 261,080.0 | 160,780.0 | 1.62× faster |
| Output reuse: nanmax across strided rows **Below 2.0×** | 512 × 64, float64, step -1 | 15,670.8 | 9,649.3 | 1.62× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 512 × 3 × 9 | 8,771.4 | 5,400.0 | 1.62× faster |
| Output reuse: logical xor **Below 2.0×** | 128 × 256, float64, column-major input and output | 19,145.6 | 11,779.7 | 1.63× faster |
| squared length | 128 values, stepped bool | 239.7 | 147.5 | 1.63× faster |
| empty | 3 elements | 118.1 | 72.6 | 1.63× faster |
| stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 39,966.7 | 24,566.7 | 1.63× faster |
| nvarray | 3 elements | 120.0 | 73.7 | 1.63× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 371.9 | 228.1 | 1.63× faster |
| Output reuse: logical xor **Below 2.0×** | 99 × 331, float64, column-major input and output | 19,184.7 | 11,767.9 | 1.63× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 95,266.6 | 58,333.4 | 1.63× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 899.9 | 550.1 | 1.64× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 2,715.5 | 1,659.5 | 1.64× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.1 | 550.1 | 1.64× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 1,800.0 | 1,099.9 | 1.64× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 762.1 | 465.2 | 1.64× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 408.0 | 249.0 | 1.64× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 407.5 | 248.5 | 1.64× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 408.5 | 249.0 | 1.64× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 408.5 | 249.0 | 1.64× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 371.9 | 226.6 | 1.64× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 5,421.2 | 3,302.3 | 1.64× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 257.7 | 157.0 | 1.64× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 274.3 | 167.0 | 1.64× faster |
| Output reuse: 2D logical and with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 4,360.0 | 2,654.0 | 1.64× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,216.3 | 1,348.6 | 1.64× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 231,268.7 | 140,697.3 | 1.64× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 97,433.3 | 59,266.7 | 1.64× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,331.0 | 2,632.2 | 1.65× faster |
| Contour: isfinite all | 10,000 elements | 1,950.0 | 1,185.0 | 1.65× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 409.0 | 248.5 | 1.65× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 512 × 3 × 9 | 8,985.7 | 5,457.2 | 1.65× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 408.5 | 248.0 | 1.65× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 409.5 | 248.5 | 1.65× faster |
| stack: rank 3, bool, inner step, axis=3 | 4,097 × 3 × 5 | 40,066.7 | 24,300.0 | 1.65× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,109.0 | 1,884.8 | 1.65× faster |
| Contour: same column | 10,000 × 2, float64 | 165.0 | 100.0 | 1.65× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,101.6 | 1,879.3 | 1.65× faster |
| arange: integer step float dtype | 576 elements | 468.7 | 284.0 | 1.65× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 411.0 | 249.0 | 1.65× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,112.0 | 673.5 | 1.65× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 692,060.0 | 419,120.0 | 1.65× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,762.5 | 2,883.3 | 1.65× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 411.0 | 248.5 | 1.65× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,299.6 | 1,389.8 | 1.65× faster |
| zeros | 3 elements | 120.1 | 72.5 | 1.66× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 31,733.3 | 19,166.6 | 1.66× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 412.5 | 249.0 | 1.66× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 412.5 | 249.0 | 1.66× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,509.0 | 1.66× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 40,266.7 | 24,300.0 | 1.66× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 94,266.7 | 56,866.6 | 1.66× faster |
| stack: rank 3, bool, reversed, axis=3 | 4,097 × 3 × 5 | 40,100.0 | 24,166.7 | 1.66× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 414.0 | 249.5 | 1.66× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 7,475.0 | 4,500.0 | 1.66× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,977.3 | 1,189.1 | 1.66× faster |
| prod | 1,024 elements | 2,175.5 | 1,308.0 | 1.66× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,170.2 | 703.0 | 1.66× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 95,466.7 | 57,333.3 | 1.67× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 767.6 | 460.9 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 499.9 | 300.1 | 1.67× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 600.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 378.1 | 226.6 | 1.67× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 450.0 | 269.0 | 1.67× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 40,266.7 | 24,066.7 | 1.67× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,762.5 | 2,845.8 | 1.67× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,253,240.0 | 1,343,900.0 | 1.68× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,600.0 | 5,118.2 | 1.68× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 277.3 | 165.0 | 1.68× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 678.9 | 403.9 | 1.68× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 230,840.0 | 137,320.0 | 1.68× faster |
| arange: float stop | 10,000 elements | 3,455.5 | 2,055.3 | 1.68× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 7,737.5 | 4,600.0 | 1.68× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,350.0 | 1,990.0 | 1.68× faster |
| sqrt out **Below 2.0×** | 512 elements | 455.0 | 270.0 | 1.69× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 705,920.0 | 418,700.0 | 1.69× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,618.2 | 5,109.1 | 1.69× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 7,612.5 | 4,512.5 | 1.69× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 93,533.3 | 55,400.0 | 1.69× faster |
| count nonzero | 3 elements | 212.5 | 125.8 | 1.69× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 8,700.0 | 5,145.5 | 1.69× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 4,854.2 | 2,870.8 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,968.0 | 1,163.3 | 1.69× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 4,870.8 | 2,879.2 | 1.69× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 8,754.5 | 5,172.7 | 1.69× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 9,309.1 | 5,500.0 | 1.69× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 220.5 | 130.0 | 1.70× faster |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 754.5 | 444.8 | 1.70× faster |
| less | 1,024 elements | 587.1 | 345.7 | 1.70× faster |
| arange: bool | 1 elements | 183.5 | 108.0 | 1.70× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 549.7 | 323.5 | 1.70× faster |
| arange: fractional step | 10,000 elements | 3,484.7 | 2,050.5 | 1.70× faster |
| variable-count repeat | 8 elements, float64, contiguous | 849.9 | 500.1 | 1.70× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 7,675.0 | 4,512.5 | 1.70× faster |
| Output reuse: divmod **Below 2.0×** | 512 × 3, float64 | 12,762.0 | 7,502.2 | 1.70× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 239.5 | 140.8 | 1.70× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 7,425.0 | 4,362.5 | 1.70× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,563.0 | 2,092.0 | 1.70× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,556.0 | 2,086.7 | 1.70× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 248.5 | 145.7 | 1.70× faster |
| Arguments: add output broadcast **Below 2.0×** | 8 × 3, float64 | 685.5 | 401.5 | 1.71× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 820.0 | 480.0 | 1.71× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 7,475.0 | 4,375.0 | 1.71× faster |
| stack: rank 3, bool, contiguous, axis=3 | 4,097 × 3 × 5 | 41,533.3 | 24,300.0 | 1.71× faster |
| arange: descending float | 10,000 elements | 3,500.0 | 2,045.0 | 1.71× faster |
| Arguments: full dtype | 512 × 3, int64 | 890.0 | 520.0 | 1.71× faster |
| greater equal | 1,024 elements | 588.9 | 344.0 | 1.71× faster |
| Output reuse: floor **Below 2.0×** | 15 × 9, float64, column-major input and output | 259.0 | 151.3 | 1.71× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 4,097 × 3 × 9 | 95,900.0 | 56,000.0 | 1.71× faster |
| less equal | 1,024 elements | 588.7 | 343.6 | 1.71× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 74,681.0 | 43,585.5 | 1.71× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 4,097 × 9 | 31,700.0 | 18,500.0 | 1.71× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 447.5 | 261.0 | 1.71× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,381.2 | 1,388.3 | 1.72× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 31,733.3 | 18,500.0 | 1.72× faster |
| Arguments: unravel index order | 8 coordinates, F order | 641.7 | 374.0 | 1.72× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 4,097 × 9 | 31,633.3 | 18,433.4 | 1.72× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 448.5 | 261.0 | 1.72× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,645.5 | 4,445.5 | 1.72× faster |
| Arguments: ones dtype | 512 × 3, int64 | 860.0 | 500.0 | 1.72× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 9,181.8 | 5,336.4 | 1.72× faster |
| Contour: same column | 1,000 × 2, float64 | 154.0 | 89.5 | 1.72× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 278.0 | 161.5 | 1.72× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 448.5 | 260.5 | 1.72× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 31,533.3 | 18,300.0 | 1.72× faster |
| pow | 3 elements | 273.8 | 158.9 | 1.72× faster |
| isfinite | 1,024 elements | 422.8 | 245.0 | 1.73× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 9,118.2 | 5,281.8 | 1.73× faster |
| greater | 1,024 elements | 593.7 | 343.9 | 1.73× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 9,109.1 | 5,272.7 | 1.73× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 7,537.5 | 4,362.5 | 1.73× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 451.0 | 261.0 | 1.73× faster |
| not equal | 1,024 elements | 593.5 | 343.5 | 1.73× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,029.1 | 6,379.6 | 1.73× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,563.6 | 4,372.7 | 1.73× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 31,633.4 | 18,266.7 | 1.73× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 453.0 | 261.5 | 1.73× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 454.0 | 262.0 | 1.73× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 506.0 | 292.0 | 1.73× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 678.5 | 391.4 | 1.73× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 31,666.7 | 18,266.7 | 1.73× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 992.0 | 572.0 | 1.73× faster |
| square | 1,024 elements | 454.0 | 261.7 | 1.73× faster |
| rint | 1,024 elements | 446.0 | 257.0 | 1.74× faster |
| Output reuse: divide **Below 2.0×** | 15 × 9, float64, column-major input and output | 284.3 | 163.7 | 1.74× faster |
| Contour: same column | 40 × 2, float64 | 154.5 | 89.0 | 1.74× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 454.0 | 261.5 | 1.74× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 653.9 | 376.6 | 1.74× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 7,687.5 | 4,425.0 | 1.74× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,903.0 | 6,275.0 | 1.74× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 16,827.8 | 9,683.8 | 1.74× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 434.5 | 250.0 | 1.74× faster |
| power | 3 elements | 273.7 | 157.4 | 1.74× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 31,900.0 | 18,333.3 | 1.74× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 288.5 | 165.7 | 1.74× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,630.5 | 1,510.9 | 1.74× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,914.5 | 6,263.5 | 1.74× faster |
| arcsinh | 3 elements | 278.0 | 159.5 | 1.74× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 22,948.5 | 13,156.0 | 1.74× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,003.0 | 574.5 | 1.75× faster |
| arange: bool | 2 elements | 189.0 | 108.3 | 1.75× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 12,371.4 | 7,085.7 | 1.75× faster |
| trunc | 1,024 elements | 449.2 | 257.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,909.8 | 1,092.2 | 1.75× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 28,980.0 | 16,569.0 | 1.75× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 7,099.0 | 4,058.0 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.1 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,278.1 | 1,300.8 | 1.75× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,628.3 | 2,642.5 | 1.75× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 491.5 | 280.5 | 1.75× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 7,745.5 | 4,418.2 | 1.75× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 12,414.3 | 7,071.4 | 1.76× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 247,811.3 | 141,135.5 | 1.76× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 714.1 | 406.6 | 1.76× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 460.0 | 261.5 | 1.76× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 410.0 | 233.0 | 1.76× faster |
| Output reuse: multiply **Below 2.0×** | 15 × 9, float64, column-major input and output | 298.7 | 169.7 | 1.76× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 12,471.4 | 7,085.7 | 1.76× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 625,800.0 | 355,400.0 | 1.76× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 285.0 | 161.8 | 1.76× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 12,385.7 | 7,028.6 | 1.76× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 40,300.0 | 22,866.6 | 1.76× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 460.0 | 261.0 | 1.76× faster |
| Output reuse: subtract **Below 2.0×** | 15 × 9, float64, column-major input and output | 295.3 | 167.5 | 1.76× faster |
| Output reuse: logical or **Below 2.0×** | 16 × 8, float64, column-major input and output | 338.0 | 191.7 | 1.76× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 3,891.5 | 2,206.5 | 1.76× faster |
| Output reuse: 2D logical and with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 304,751.3 | 172,780.0 | 1.76× faster |
| sin out **Below 2.0×** | 8 elements | 300.0 | 170.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,699.9 | 1.76× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 40,133.3 | 22,733.4 | 1.77× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 460.0 | 260.5 | 1.77× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 4,900.7 | 2,772.8 | 1.77× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 3,881.0 | 2,193.0 | 1.77× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 512 × 3 × 9 | 12,442.8 | 7,028.6 | 1.77× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 7,918.2 | 4,472.7 | 1.77× faster |
| Output reuse: logical and **Below 2.0×** | 15 × 9, float64, column-major input and output | 351.0 | 198.2 | 1.77× faster |
| interp.periodic | 1,024 elements | 25,593.5 | 14,448.0 | 1.77× faster |
| Output reuse: bitwise and **Below 2.0×** | 15 × 9, int64, column-major input and output | 289.7 | 163.5 | 1.77× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 412.5 | 232.7 | 1.77× faster |
| log10 | 3 elements | 273.0 | 154.0 | 1.77× faster |
| copysign | 1,024 elements | 735.0 | 414.3 | 1.77× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 12,485.7 | 7,028.6 | 1.78× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 449.9 | 1.78× faster |
| sinh | 3 elements | 270.8 | 152.2 | 1.78× faster |
| integer operator.power | 3 elements, int64 | 265.0 | 149.0 | 1.78× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 12,657.2 | 7,114.3 | 1.78× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,271.4 | 2,961.9 | 1.78× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 5, float64 | 116,732.0 | 65,550.0 | 1.78× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 467.0 | 262.0 | 1.78× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 436.0 | 244.5 | 1.78× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 288.0 | 161.5 | 1.78× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 466.0 | 261.0 | 1.79× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 437.5 | 245.0 | 1.79× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 437.5 | 245.0 | 1.79× faster |
| stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 43,833.3 | 24,533.3 | 1.79× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 437.0 | 244.5 | 1.79× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 438.0 | 245.0 | 1.79× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 413.5 | 231.2 | 1.79× faster |
| Output reuse: bitwise or **Below 2.0×** | 15 × 9, int64, column-major input and output | 290.2 | 162.2 | 1.79× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 437.5 | 244.5 | 1.79× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 438.5 | 245.0 | 1.79× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 12,657.1 | 7,071.4 | 1.79× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 293.2 | 163.7 | 1.79× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 998.5 | 557.5 | 1.79× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,314.3 | 2,966.7 | 1.79× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 438.0 | 244.5 | 1.79× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 286.2 | 159.8 | 1.79× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 437.5 | 244.0 | 1.79× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 438.5 | 244.5 | 1.79× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 438.5 | 244.5 | 1.79× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,295.2 | 2,952.4 | 1.79× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,319.0 | 2,961.9 | 1.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,362.9 | 1,871.9 | 1.80× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,100.0 | 5,062.5 | 1.80× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 1,001.5 | 557.0 | 1.80× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, int64, column-major input and output | 291.8 | 162.3 | 1.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,918.4 | 1,066.4 | 1.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,102.0 | 1,168.4 | 1.80× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 899.9 | 500.1 | 1.80× faster |
| log1p | 3 elements | 271.8 | 151.0 | 1.80× faster |
| variable-count repeat | 8 elements, int64, reversed | 900.0 | 499.9 | 1.80× faster |
| empty | 1,024 elements | 138.7 | 77.1 | 1.80× faster |
| in-place multiply | 1,024 elements | 900.1 | 499.9 | 1.80× faster |
| arctan | 3 elements | 268.0 | 148.7 | 1.80× faster |
| Output reuse: logical and **Below 2.0×** | 16 × 8, float64, column-major input and output | 350.0 | 194.3 | 1.80× faster |
| ceil | 1,024 elements | 411.6 | 228.4 | 1.80× faster |
| arctan2 | 3 elements | 271.3 | 150.5 | 1.80× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 368.0 | 204.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 718.0 | 397.7 | 1.81× faster |
| divide | 1,024 elements | 479.4 | 265.5 | 1.81× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, float64, column-major input and output | 298.0 | 165.0 | 1.81× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 5, float64 | 119,306.0 | 65,992.0 | 1.81× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 257.7 | 142.5 | 1.81× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 289.0 | 159.7 | 1.81× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 660.2 | 364.8 | 1.81× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 689.8 | 381.2 | 1.81× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,598.7 | 1,988.8 | 1.81× faster |
| Output reuse: greater **Below 2.0×** | 512 × 3, float64 | 715.5 | 395.2 | 1.81× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 9,212.5 | 5,087.5 | 1.81× faster |
| ravel multi index | 1,024 elements | 3,685.2 | 2,033.0 | 1.81× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 441.5 | 243.5 | 1.81× faster |
| Output reuse: logical or **Below 2.0×** | 15 × 9, float64, column-major input and output | 356.8 | 196.7 | 1.81× faster |
| Output reuse: bitwise xor **Below 2.0×** | 15 × 9, int64, column-major input and output | 302.0 | 166.5 | 1.81× faster |
| Output reuse: equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 313.0 | 172.5 | 1.81× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 443.0 | 244.0 | 1.82× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 291.0 | 160.2 | 1.82× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 445.0 | 245.0 | 1.82× faster |
| stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 44,566.7 | 24,533.4 | 1.82× faster |
| Output reuse: not equal **Below 2.0×** | 512 × 3, float64 | 717.7 | 395.0 | 1.82× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 442.5 | 243.5 | 1.82× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 443.5 | 244.0 | 1.82× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 443.5 | 244.0 | 1.82× faster |
| Output reuse: greater equal **Below 2.0×** | 512 × 3, float64 | 718.0 | 395.0 | 1.82× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 444.5 | 244.5 | 1.82× faster |
| arcsin | 3 elements | 270.5 | 148.8 | 1.82× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 443.0 | 243.5 | 1.82× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 443.0 | 243.5 | 1.82× faster |
| minimum | 512 × 1, float64 | 440.8 | 242.2 | 1.82× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 444.0 | 244.0 | 1.82× faster |
| Output reuse: less equal **Below 2.0×** | 512 × 3, float64 | 717.5 | 394.3 | 1.82× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 9,237.5 | 5,075.0 | 1.82× faster |
| Output reuse: less **Below 2.0×** | 512 × 3, float64 | 719.2 | 395.0 | 1.82× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 295.5 | 162.2 | 1.82× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 444.0 | 243.5 | 1.82× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 372.0 | 204.0 | 1.82× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,099.9 | 1,699.9 | 1.82× faster |
| expm1 | 3 elements | 266.7 | 146.3 | 1.82× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 7,263.6 | 3,981.8 | 1.82× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 444.5 | 243.5 | 1.83× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,595.7 | 1,969.5 | 1.83× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 7,272.7 | 3,981.8 | 1.83× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 445.5 | 243.5 | 1.83× faster |
| Output reuse: equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 311.5 | 170.3 | 1.83× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 24,681.5 | 13,477.0 | 1.83× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 451.8 | 246.5 | 1.83× faster |
| Array protocol: unpickle | 3 int64 elements | 1,981.2 | 1,080.5 | 1.83× faster |
| frombuffer.writable | 1,024 elements | 167.0 | 91.0 | 1.84× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 507.5 | 276.5 | 1.84× faster |
| Output reuse: equal **Below 2.0×** | 512 × 3, float64 | 723.5 | 394.0 | 1.84× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 4,858.0 | 2,644.5 | 1.84× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 24,762.0 | 13,479.0 | 1.84× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 395.2 | 215.0 | 1.84× faster |
| floor | 1,024 elements | 418.0 | 227.3 | 1.84× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 7,345.4 | 3,990.9 | 1.84× faster |
| frombuffer.writable | 3 elements | 168.0 | 91.2 | 1.84× faster |
| Arguments: astype dtype | 8 × 3, float64 | 222.0 | 120.5 | 1.84× faster |
| Output reuse: negative **Below 2.0×** | 15 × 9, float64, column-major input and output | 260.7 | 141.5 | 1.84× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 376.0 | 204.0 | 1.84× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 376.0 | 204.0 | 1.84× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,559.4 | 1,385.9 | 1.85× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 9,350.0 | 5,062.5 | 1.85× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 40,674.0 | 22,021.5 | 1.85× faster |
| isclose | 128 × 128, strided int64, broadcast column | 51,187.3 | 27,701.5 | 1.85× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 2,600.0 | 1,407.0 | 1.85× faster |
| true divide | 1,024 elements | 490.4 | 265.3 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,110.9 | 1,141.4 | 1.85× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 398.7 | 215.5 | 1.85× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 4,776.2 | 2,580.9 | 1.85× faster |
| log | 3 elements | 263.7 | 142.5 | 1.85× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 447.0 | 241.5 | 1.85× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 16,755.0 | 9,051.5 | 1.85× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,560.0 | 8,400.0 | 1.85× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 378.0 | 204.0 | 1.85× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 297.5 | 160.5 | 1.85× faster |
| exp | 3 elements | 263.8 | 142.2 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,417.2 | 1,842.2 | 1.85× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 448.0 | 241.5 | 1.86× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 448.5 | 241.5 | 1.86× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,800.0 | 8,495.0 | 1.86× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 9,375.0 | 5,037.5 | 1.86× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 450.5 | 242.0 | 1.86× faster |
| Output reuse: invert **Below 2.0×** | 15 × 9, int64, column-major input and output | 264.5 | 142.0 | 1.86× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 748.0 | 401.6 | 1.86× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 557.4 | 299.2 | 1.86× faster |
| Output reuse: absolute **Below 2.0×** | 15 × 9, float64, column-major input and output | 262.8 | 141.0 | 1.86× faster |
| Output reuse: positive **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 568.0 | 304.7 | 1.86× faster |
| stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 9,625.0 | 5,162.5 | 1.86× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 452.0 | 242.0 | 1.87× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,264.5 | 1,747.7 | 1.87× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,337.9 | 1,251.6 | 1.87× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 618.0 | 330.8 | 1.87× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 460.0 | 246.0 | 1.87× faster |
| squared length | 128 values, packed bool | 191.3 | 102.3 | 1.87× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 5,045,280.0 | 2,696,100.0 | 1.87× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 92,133.3 | 49,233.3 | 1.87× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/int64, contiguous | 555.9 | 296.9 | 1.87× faster |
| Contour: isfinite all | 4,096 elements | 1,104.2 | 589.6 | 1.87× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 4,819.0 | 2,571.4 | 1.87× faster |
| stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 9,700.0 | 5,175.0 | 1.87× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 750.1 | 400.0 | 1.88× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 828,920.0 | 441,940.0 | 1.88× faster |
| Output reuse: negative **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 539.0 | 287.3 | 1.88× faster |
| log2 | 3 elements | 266.5 | 142.0 | 1.88× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 504.0 | 268.5 | 1.88× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 454.5 | 242.0 | 1.88× faster |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,027.5 | 547.0 | 1.88× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 92,433.3 | 49,200.0 | 1.88× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 260.7 | 138.8 | 1.88× faster |
| Arguments: repeat counts | 512 × 3, float64 | 3,590.0 | 1,910.0 | 1.88× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 727.7 | 387.1 | 1.88× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 4,838.1 | 2,571.4 | 1.88× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 233,135.8 | 123,846.7 | 1.88× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,675.0 | 8,325.0 | 1.88× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 580.5 | 308.3 | 1.88× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 262.5 | 139.3 | 1.89× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 534.5 | 283.5 | 1.89× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,387.9 | 1,265.6 | 1.89× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 4,097 × 3 × 9 | 92,233.4 | 48,866.7 | 1.89× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,863.6 | 3,636.3 | 1.89× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 457.0 | 242.0 | 1.89× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 510.0 | 270.0 | 1.89× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,387.1 | 1,263.7 | 1.89× faster |
| Output reuse: square **Below 2.0×** | 8 × 3, float64 | 200.3 | 106.0 | 1.89× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,386.3 | 1,262.9 | 1.89× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,390.2 | 1,264.8 | 1.89× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 457.5 | 242.0 | 1.89× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 457.5 | 242.0 | 1.89× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,384.8 | 1,260.9 | 1.89× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,387.9 | 1,262.5 | 1.89× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 386.0 | 204.0 | 1.89× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,600.1 | 5,600.0 | 1.89× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 262.2 | 138.5 | 1.89× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 729.3 | 385.2 | 1.89× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 **Below 2.0×** | 576 × 3 | 2,589.5 | 1,366.7 | 1.89× faster |
| isinf | 1,024 elements | 436.7 | 230.5 | 1.89× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,023.5 | 540.0 | 1.90× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 235,328.2 | 124,032.3 | 1.90× faster |
| square | 3 elements | 263.0 | 138.5 | 1.90× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,985.2 | 2,625.3 | 1.90× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 4,857.1 | 2,557.1 | 1.90× faster |
| variable-count repeat | 8 elements, float64, reversed | 950.1 | 500.1 | 1.90× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 308.3 | 162.2 | 1.90× faster |
| size | 1,024 elements | 181.0 | 95.2 | 1.90× faster |
| size | 3 elements | 181.7 | 95.5 | 1.90× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 2,589.5 | 1,359.6 | 1.90× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 461.0 | 242.0 | 1.90× faster |
| Arguments: fmax zero out **Below 2.0×** | 512 × 3, float64 | 820.0 | 430.0 | 1.91× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 6, float64 | 123,954.0 | 64,966.0 | 1.91× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 317.8 | 166.5 | 1.91× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 4,900.0 | 2,566.7 | 1.91× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,927.3 | 3,627.3 | 1.91× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 4,947.6 | 2,590.5 | 1.91× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 5,350.1 | 2,800.0 | 1.91× faster |
| frombuffer | 3 elements | 169.2 | 88.5 | 1.91× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 92,500.0 | 48,333.4 | 1.91× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 9,712.5 | 5,075.0 | 1.91× faster |
| frombuffer | 1,024 elements | 171.0 | 89.3 | 1.92× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 31,366.7 | 16,366.7 | 1.92× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 1,150.0 | 600.0 | 1.92× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 465.0 | 242.5 | 1.92× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 91,600.0 | 47,766.7 | 1.92× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 91,866.6 | 47,899.9 | 1.92× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 7,081.8 | 3,690.9 | 1.92× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 39,466.7 | 20,566.7 | 1.92× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 240.2 | 125.1 | 1.92× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 467.0 | 243.0 | 1.92× faster |
| Output reuse: invert **Below 2.0×** | 512 × 3, int64 | 412.7 | 214.7 | 1.92× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 31,333.3 | 16,300.0 | 1.92× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 18,183.3 | 9,450.0 | 1.92× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 4,628.5 | 2,405.0 | 1.92× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,872.5 | 6,683.0 | 1.93× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 12,328.5 | 6,400.0 | 1.93× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 31,400.0 | 16,300.0 | 1.93× faster |
| Output reuse: logical not **Below 2.0×** | 15 × 9, float64, column-major input and output | 302.5 | 157.0 | 1.93× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 537.0 | 278.5 | 1.93× faster |
| Output reuse: fmax **Below 2.0×** | 512 × 3, float64 | 749.3 | 388.5 | 1.93× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 3,287.5 | 1,704.2 | 1.93× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 94,000.0 | 48,700.0 | 1.93× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 31,466.7 | 16,300.0 | 1.93× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 5,047.6 | 2,614.3 | 1.93× faster |
| arange: float stop | 576 elements | 491.0 | 254.3 | 1.93× faster |
| Output reuse: less equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 317.2 | 164.3 | 1.93× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 3,220.8 | 1,666.7 | 1.93× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 539.7 | 279.2 | 1.93× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 12,371.4 | 6,400.0 | 1.93× faster |
| empty like | 3 elements | 204.0 | 105.5 | 1.93× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 31,666.7 | 16,366.7 | 1.93× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 87,200.0 | 45,066.6 | 1.93× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 512 × 3 × 3 | 3,438.1 | 1,776.2 | 1.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,325.0 | 1,716.4 | 1.94× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 223,060.0 | 115,140.0 | 1.94× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 2,530.9 | 1,305.1 | 1.94× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 **Below 2.0×** | 4,097 elements | 3,200.0 | 1,650.0 | 1.94× faster |
| Output reuse: less equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 313.2 | 161.5 | 1.94× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 7,109.1 | 3,663.6 | 1.94× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 7,200.0 | 3,709.1 | 1.94× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 5,047.6 | 2,600.0 | 1.94× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 2,525.8 | 1,300.8 | 1.94× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 196,666.7 | 101,266.7 | 1.94× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 **Below 2.0×** | 4,097 elements | 3,229.2 | 1,662.5 | 1.94× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 2,529.7 | 1,302.3 | 1.94× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 2,532.0 | 1,303.1 | 1.94× faster |
| Output reuse: not equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 319.3 | 164.2 | 1.94× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 4,097 × 9 | 31,433.3 | 16,166.7 | 1.94× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 4,097 × 3 × 9 | 92,733.3 | 47,666.6 | 1.95× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 548.3 | 281.7 | 1.95× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 4,646.5 | 2,387.5 | 1.95× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 512 × 3 × 3 | 3,457.1 | 1,776.2 | 1.95× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 512.0 | 263.0 | 1.95× faster |
| arange: integer step | 10,000 elements | 2,023.7 | 1,039.0 | 1.95× faster |
| Arguments: empty like shape | 8 × 3, float64 | 264.0 | 135.5 | 1.95× faster |
| Output reuse: logical xor **Below 2.0×** | 15 × 9, float64, column-major input and output | 374.2 | 192.0 | 1.95× faster |
| Arguments: tobytes order | 512 × 3, float64 | 975.0 | 500.0 | 1.95× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 12,314.3 | 6,314.3 | 1.95× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 12,457.1 | 6,385.7 | 1.95× faster |
| copysign | 3 elements | 288.8 | 148.0 | 1.95× faster |
| count nonzero | 128 values, packed bool | 191.3 | 98.0 | 1.95× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 2,531.3 | 1,296.5 | 1.95× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 31,566.6 | 16,166.7 | 1.95× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 512 × 3 × 9 | 12,385.7 | 6,342.9 | 1.95× faster |
| Output reuse: greater **Below 2.0×** | 15 × 9, float64, column-major input and output | 323.3 | 165.5 | 1.95× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 2,530.9 | 1,295.7 | 1.95× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 12,585.7 | 6,442.9 | 1.95× faster |
| random.randint | 1,024 elements | 7,993.7 | 4,089.8 | 1.95× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 512 × 3 × 3 | 3,504.8 | 1,790.5 | 1.96× faster |
| Output reuse: logical not **Below 2.0×** | 512 × 3, float64 | 776.5 | 396.5 | 1.96× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 4,097 × 9 | 31,733.3 | 16,200.0 | 1.96× faster |
| logical xor | 1,024 elements | 919.5 | 468.9 | 1.96× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 18,433.4 | 9,400.0 | 1.96× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,737.7 | 1,395.6 | 1.96× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 12,442.8 | 6,342.8 | 1.96× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,622.8 | 1,335.1 | 1.96× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,851.7 | 1,960.5 | 1.96× faster |
| Output reuse: logical xor **Below 2.0×** | 16 × 8, float64, column-major input and output | 371.8 | 189.0 | 1.97× faster |
| Arguments: unique equal nan | 512 elements | 7,790.0 | 3,960.0 | 1.97× faster |
| Output reuse: less **Below 2.0×** | 16 × 8, float64, column-major input and output | 318.2 | 161.7 | 1.97× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,337.5 | 2,204.2 | 1.97× faster |
| full | 1,024 elements | 679.3 | 345.0 | 1.97× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,349.2 | 1,193.0 | 1.97× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 705.8 | 358.3 | 1.97× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 9, float64 | 198,044.0 | 100,528.0 | 1.97× faster |
| Output reuse: isnan **Below 2.0×** | 512 × 3, float64 | 379.7 | 192.8 | 1.97× faster |
| arange: integer step | 576 elements | 439.5 | 223.0 | 1.97× faster |
| fmin | 3 elements | 299.2 | 151.8 | 1.97× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 381.2 | 193.3 | 1.97× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,332.8 | 1,182.4 | 1.97× faster |
| ndim | 1,024 elements | 153.0 | 77.5 | 1.97× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 341,030.5 | 172,730.0 | 1.97× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 3,325.0 | 1,683.3 | 1.98× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,345.7 | 1,187.5 | 1.98× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 3, float64/float64 | 103,601.7 | 52,447.7 | 1.98× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 3,442.9 | 1,742.9 | 1.98× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 3,358.3 | 1,700.0 | 1.98× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 12,628.6 | 6,385.7 | 1.98× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 3,320.8 | 1,679.2 | 1.98× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 87,533.3 | 44,233.3 | 1.98× faster |
| Array method: flatten | 3 elements | 162.1 | 81.9 | 1.98× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,343.7 | 1,183.2 | 1.98× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,325.0 | 2,183.3 | 1.98× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,050.0 | 530.0 | 1.98× faster |
| fabs | 3 elements | 263.5 | 133.0 | 1.98× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 9, float64 | 199,368.0 | 100,622.0 | 1.98× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,344.1 | 1,182.8 | 1.98× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 549.3 | 277.0 | 1.98× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 512 × 3 × 3 | 3,542.9 | 1,785.7 | 1.98× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 45,500.0 | 22,933.3 | 1.98× faster |
| Output reuse: less **Below 2.0×** | 15 × 9, float64, column-major input and output | 324.5 | 163.5 | 1.98× faster |
| Output reuse: greater equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 327.0 | 164.7 | 1.98× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,218.2 | 3,636.4 | 1.98× faster |
| fmax | 3 elements | 298.7 | 150.5 | 1.99× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 4,550.0 | 2,291.7 | 1.99× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 103,884.5 | 52,298.0 | 1.99× faster |
| Output reuse: not equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 322.5 | 162.2 | 1.99× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 4,383.3 | 2,204.2 | 1.99× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 3,495.2 | 1,757.1 | 1.99× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 476.5 | 239.5 | 1.99× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 45,433.3 | 22,833.3 | 1.99× faster |
| ndim | 3 elements | 154.2 | 77.5 | 1.99× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 477.0 | 239.5 | 1.99× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 13,296.5 | 6,671.0 | 1.99× faster |
| Output reuse: vecdot **Below 2.0×** | 8 × 3, float64 | 519.8 | 260.7 | 1.99× faster |
| Output reuse: greater **Below 2.0×** | 16 × 8, float64, column-major input and output | 325.5 | 163.2 | 1.99× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 281,024.2 | 140,865.3 | 1.99× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 1,919.2 | 962.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 543.5 | 272.3 | 2.00× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 512 × 3 × 3 | 3,566.7 | 1,785.7 | 2.00× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 3,362.5 | 1,683.3 | 2.00× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 489.5 | 245.0 | 2.00× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 209,996.0 | 105,082.3 | 2.00× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.1 | 2.00× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.1 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.1 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,800.0 | 2,400.0 | 2.00× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,600.1 | 5,299.9 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,499.9 | 2.00× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| integer subtract | 1,024 elements, int64 | 461.0 | 230.4 | 2.00× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 4,470.8 | 2,233.3 | 2.00× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 479.5 | 239.5 | 2.00× faster |
| integer add | 1,024 elements, int64 | 465.1 | 232.2 | 2.00× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 479.0 | 239.0 | 2.00× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 3,438.1 | 1,714.3 | 2.01× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 8, float64 | 150,098.0 | 74,824.0 | 2.01× faster |
| Output reuse: maximum: paired column views, independent, separate | 512 rows, parent width 9, float64 | 499.5 | 249.0 | 2.01× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 480.5 | 239.5 | 2.01× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 456.8 | 227.5 | 2.01× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 512 × 3 × 3 | 3,585.7 | 1,785.7 | 2.01× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 480.0 | 239.0 | 2.01× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 4,495.8 | 2,237.5 | 2.01× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 577.3 | 287.3 | 2.01× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 4,450.0 | 2,212.5 | 2.01× faster |
| Array method: copy | 1,024 elements | 341.1 | 169.5 | 2.01× faster |
| integer multiply | 1,024 elements, int64 | 764.8 | 379.8 | 2.01× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 481.5 | 239.0 | 2.01× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 481.5 | 239.0 | 2.01× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,200.0 | 1,090.0 | 2.02× faster |
| logical and: rank 2, same shape, allocate | 2,048 × 3, bool | 416.0 | 206.0 | 2.02× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 485.5 | 240.0 | 2.02× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 14,218.2 | 7,027.3 | 2.02× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 512 × 3 × 3 | 3,704.8 | 1,828.6 | 2.03× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,495.7 | 1,725.2 | 2.03× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 533.0 | 263.0 | 2.03× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 485.5 | 239.5 | 2.03× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 14,190.9 | 7,000.0 | 2.03× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 39,700.0 | 19,566.7 | 2.03× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 924.2 | 455.5 | 2.03× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 329.7 | 162.5 | 2.03× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 4,097 elements | 4,441.7 | 2,187.5 | 2.03× faster |
| unravel index | 3 elements | 494.0 | 243.2 | 2.03× faster |
| Array method: flatten | 1,024 elements | 350.2 | 172.4 | 2.03× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 482.5 | 237.5 | 2.03× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 13,559.5 | 6,671.0 | 2.03× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 4,525.0 | 2,225.0 | 2.03× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 512 × 3 × 3 | 3,728.6 | 1,833.3 | 2.03× faster |
| bitwise xor | 1,024 elements | 468.1 | 230.2 | 2.03× faster |
| count nonzero | 1,024 elements | 570.5 | 280.5 | 2.03× faster |
| Array method: copy | 3 elements | 162.1 | 79.7 | 2.03× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 3,557.1 | 1,747.6 | 2.04× faster |
| Output reuse: left shift | 512 × 3, int64 | 617.2 | 303.3 | 2.04× faster |
| bitwise and | 1,024 elements | 468.3 | 230.1 | 2.04× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,299.2 | 1,129.3 | 2.04× faster |
| bitwise or | 1,024 elements | 468.4 | 230.0 | 2.04× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 849.7 | 417.2 | 2.04× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,456.7 | 1,697.0 | 2.04× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 484.0 | 237.5 | 2.04× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 497.3 | 244.0 | 2.04× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 15,914.8 | 7,805.8 | 2.04× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 484.5 | 237.5 | 2.04× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 483.5 | 237.0 | 2.04× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 483.5 | 237.0 | 2.04× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 621.0 | 304.3 | 2.04× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 29,250.5 | 14,329.0 | 2.04× faster |
| Output reuse: fmin: paired column views, independent, separate | 512 rows, parent width 9, float64 | 512.5 | 251.0 | 2.04× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,302.0 | 1,127.3 | 2.04× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 485.0 | 237.5 | 2.04× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 486.5 | 238.0 | 2.04× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 484.5 | 237.0 | 2.04× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 4,097 elements | 4,495.8 | 2,195.8 | 2.05× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,152.7 | 3,004.5 | 2.05× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 486.5 | 237.5 | 2.05× faster |
| Array method: totuples | 3 × 3 float64 | 270.5 | 132.0 | 2.05× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 3,533.3 | 1,723.8 | 2.05× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 490.0 | 239.0 | 2.05× faster |
| subtract | 1,024 elements | 479.4 | 233.7 | 2.05× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 2,195.0 | 1,070.0 | 2.05× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 462.2 | 225.3 | 2.05× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,264.8 | 1,103.1 | 2.05× faster |
| integer floor divide | 3 elements, int64 | 248.6 | 121.0 | 2.05× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 4,591.7 | 2,233.3 | 2.06× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,326.0 | 1,617.5 | 2.06× faster |
| tan | 3 elements | 237.4 | 115.5 | 2.06× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,264.5 | 1,100.8 | 2.06× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 18,250.0 | 8,866.7 | 2.06× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 4,545.8 | 2,208.3 | 2.06× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 45,433.3 | 22,066.7 | 2.06× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,030.0 | 500.0 | 2.06× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 3,690.5 | 1,790.5 | 2.06× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,268.0 | 1,099.6 | 2.06× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 29,587.5 | 14,337.5 | 2.06× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 936.0 | 453.5 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 1,997.3 | 967.6 | 2.06× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 493.5 | 239.0 | 2.06× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 490.5 | 237.5 | 2.07× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 3,561.9 | 1,723.8 | 2.07× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.1 | 1,500.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.1 | 1,500.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,099.9 | 1,499.9 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,499.9 | 2.07× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.1 | 1,499.9 | 2.07× faster |
| add | 1,024 elements | 480.6 | 232.0 | 2.07× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 80,666.7 | 38,933.3 | 2.07× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 45,400.0 | 21,900.0 | 2.07× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 24,393.0 | 11,766.2 | 2.07× faster |
| arange: fractional step | 576 elements | 522.5 | 251.5 | 2.08× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,501.3 | 1,684.8 | 2.08× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, bool | 362.0 | 174.0 | 2.08× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 293,774.8 | 141,206.5 | 2.08× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, bool | 362.0 | 174.0 | 2.08× faster |
| sqrt out | 8 elements | 250.0 | 120.0 | 2.08× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,379.7 | 3,062.0 | 2.08× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 18,200.0 | 8,733.4 | 2.08× faster |
| isclose | 128 × 128, strided float64, broadcast column | 51,037.5 | 24,484.0 | 2.08× faster |
| arange: descending float | 576 elements | 523.2 | 251.0 | 2.08× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 4,487.5 | 2,152.5 | 2.08× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 2,154,233.3 | 1,032,199.9 | 2.09× faster |
| rint | 3 elements | 256.7 | 123.0 | 2.09× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 3,700.0 | 1,771.4 | 2.09× faster |
| arccos | 3 elements | 239.2 | 114.4 | 2.09× faster |
| squeeze | 1 × 16 × 64 | 242.3 | 115.8 | 2.09× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,743.9 | 1,310.5 | 2.09× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 5,300.2 | 2.09× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 498.5 | 238.0 | 2.09× faster |
| clip | 64 × 64, int64, broadcast array bounds | 8,032.5 | 3,832.0 | 2.10× faster |
| logical or: rank 2, same shape, allocate | 2,048 × 3, bool | 432.0 | 206.0 | 2.10× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 500.0 | 238.0 | 2.10× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 371,942.8 | 177,024.7 | 2.10× faster |
| mod | 3 elements | 271.5 | 129.1 | 2.10× faster |
| remainder | 3 elements | 271.4 | 129.0 | 2.10× faster |
| multiply | 1,024 elements | 489.0 | 232.3 | 2.10× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,928.5 | 62,191.8 | 2.11× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 567.5 | 269.5 | 2.11× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,568.8 | 1,694.5 | 2.11× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 131,281.0 | 62,310.0 | 2.11× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,427.8 | 1,626.5 | 2.11× faster |
| Output reuse: minimum: paired column views, independent, separate | 512 rows, parent width 9, float64 | 518.5 | 246.0 | 2.11× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,941.7 | 921.2 | 2.11× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 1,927.3 | 913.7 | 2.11× faster |
| cos | 3 elements | 232.6 | 110.2 | 2.11× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 134,268.0 | 63,562.0 | 2.11× faster |
| logical and | 1,024 elements | 1,000.2 | 473.3 | 2.11× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,375.3 | 1,596.8 | 2.11× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 131,545.7 | 62,222.0 | 2.11× faster |
| allclose | 128 × 128, strided float64, broadcast column | 51,986.7 | 24,576.7 | 2.12× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,761.4 | 1,305.3 | 2.12× faster |
| ones | 1,024 elements | 713.4 | 336.9 | 2.12× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 222,559.5 | 105,051.0 | 2.12× faster |
| Output reuse: radians | 8 × 3, float64 | 213.5 | 100.8 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 911.3 | 429.7 | 2.12× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,055.9 | 968.8 | 2.12× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 78,733.3 | 37,099.9 | 2.12× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, int64 | 135,250.0 | 63,712.0 | 2.12× faster |
| Contour: fill rows | 40 × 2, float64 | 431.0 | 203.0 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,057.0 | 968.8 | 2.12× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 39,433.3 | 18,566.7 | 2.12× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 79,266.6 | 37,300.0 | 2.13× faster |
| logical or | 1,024 elements | 1,006.6 | 472.8 | 2.13× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 39,466.7 | 18,533.3 | 2.13× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,499.9 | 2.13× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,056.0 | 2,835.7 | 2.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 676.0 | 316.5 | 2.14× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 81,100.0 | 37,933.3 | 2.14× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,860.8 | 48,095.7 | 2.14× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,002,980.0 | 935,420.0 | 2.14× faster |
| shape | 3 elements | 166.0 | 77.5 | 2.14× faster |
| Output reuse: degrees | 8 × 3, float64 | 214.3 | 100.0 | 2.14× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,378.1 | 1,109.4 | 2.14× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,150.0 | 5,200.0 | 2.14× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 557.0 | 259.8 | 2.14× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, int64 | 138,146.0 | 64,396.0 | 2.15× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 13,087.5 | 6,100.0 | 2.15× faster |
| trunc | 3 elements | 264.0 | 123.0 | 2.15× faster |
| Output reuse: logical or | 99 × 331, float64, column-major input and output | 25,272.9 | 11,772.9 | 2.15× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 337.1 | 157.0 | 2.15× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,996.0 | 47,975.8 | 2.15× faster |
| signbit | 3 elements | 262.5 | 122.3 | 2.15× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 4,620.5 | 2,151.5 | 2.15× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,830.0 | 850.0 | 2.15× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 1,927.7 | 895.3 | 2.15× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 13,137.5 | 6,100.0 | 2.15× faster |
| Output reuse: concatenate | 8 × 3, float64 | 518.7 | 240.7 | 2.15× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 222,508.5 | 103,116.5 | 2.16× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,107.0 | 1,439.1 | 2.16× faster |
| integer operator.multiply | 1,024 elements, int64 | 793.5 | 367.0 | 2.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 959.5 | 443.8 | 2.16× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, int64 | 139,818.0 | 64,644.0 | 2.16× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 582.0 | 269.0 | 2.16× faster |
| integer remainder | 3 elements, int64 | 259.1 | 119.7 | 2.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 659.8 | 304.7 | 2.17× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,016.7 | 1,854.2 | 2.17× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, int64 | 135,978.0 | 62,738.0 | 2.17× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 821.5 | 378.8 | 2.17× faster |
| floor divide | 3 elements | 276.4 | 127.3 | 2.17× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 526.5 | 242.5 | 2.17× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, bool | 430.0 | 198.0 | 2.17× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,089,300.0 | 1,882,960.0 | 2.17× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,466.5 | 1,596.0 | 2.17× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,374.2 | 1,093.0 | 2.17× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 135,156.0 | 62,206.0 | 2.17× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 2,840.4 | 1,307.0 | 2.17× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, int64 | 137,898.0 | 63,388.0 | 2.18× faster |
| fmin.different | 3 elements | 275.8 | 126.7 | 2.18× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 568.8 | 261.3 | 2.18× faster |
| shape | 1,024 elements | 166.5 | 76.5 | 2.18× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 4,747.6 | 2,180.9 | 2.18× faster |
| Output reuse: sqrt | 8 × 3, float64 | 193.8 | 89.0 | 2.18× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,490.2 | 1,143.8 | 2.18× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 90,066.7 | 41,366.7 | 2.18× faster |
| hypot | 3 elements | 254.8 | 117.0 | 2.18× faster |
| integer mod | 3 elements, int64 | 260.4 | 119.6 | 2.18× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 342.2 | 157.0 | 2.18× faster |
| isinf | 3 elements | 267.0 | 122.5 | 2.18× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 340.6 | 156.3 | 2.18× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,171.1 | 1,453.5 | 2.18× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 2,856.1 | 1,308.8 | 2.18× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 244.5 | 112.0 | 2.18× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,020.8 | 1,841.7 | 2.18× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,114.0 | 2,341.5 | 2.18× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,495.7 | 1,142.6 | 2.18× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 564.8 | 258.6 | 2.18× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 233,553.5 | 106,871.3 | 2.19× faster |
| Output reuse: positive | 8 × 3, float64 | 205.5 | 94.0 | 2.19× faster |
| isscalar | 1,024 elements | 489.3 | 223.7 | 2.19× faster |
| full like | 1,024 elements | 814.0 | 372.3 | 2.19× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 135,880.0 | 62,136.0 | 2.19× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,045.8 | 1,850.0 | 2.19× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 66,869.0 | 30,569.5 | 2.19× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 682.0 | 311.7 | 2.19× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 9,868.0 | 4,509.5 | 2.19× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 4,790.5 | 2,185.7 | 2.19× faster |
| array | 3 elements | 222.4 | 101.4 | 2.19× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 197,800.0 | 90,200.0 | 2.19× faster |
| Output reuse: sign | 512 × 3, float64 | 946.2 | 431.5 | 2.19× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,938.2 | 883.8 | 2.19× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 91,100.0 | 41,533.3 | 2.19× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,552.7 | 1,618.5 | 2.20× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 1,954.3 | 890.2 | 2.20× faster |
| round.decimals | 1,024 elements | 2,129.3 | 969.5 | 2.20× faster |
| around.decimals | 1,024 elements | 2,144.8 | 976.3 | 2.20× faster |
| Output reuse: take | 512 × 3, float64 | 3,425.0 | 1,558.2 | 2.20× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,050.0 | 1,841.7 | 2.20× faster |
| isscalar | 3 elements | 491.0 | 223.3 | 2.20× faster |
| Output reuse: copysign | 512 × 3, float64 | 904.5 | 411.0 | 2.20× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 4,747.6 | 2,157.1 | 2.20× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, int64 | 135,434.0 | 61,500.0 | 2.20× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 3,475,460.0 | 1,578,160.0 | 2.20× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,465.6 | 1,119.5 | 2.20× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, bool | 432.0 | 196.0 | 2.20× faster |
| Output reuse: signbit | 8 × 3, float64 | 199.8 | 90.5 | 2.21× faster |
| sin | 3 elements | 248.3 | 112.5 | 2.21× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 4,202.0 | 1,903.5 | 2.21× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 34,437.5 | 15,590.5 | 2.21× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,095.8 | 1,854.2 | 2.21× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 89,700.0 | 40,566.6 | 2.21× faster |
| rad2deg | 3 elements | 229.0 | 103.5 | 2.21× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,466.0 | 1,113.8 | 2.21× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 620.0 | 280.0 | 2.21× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.1 | 1,400.0 | 2.21× faster |
| Arguments: sort axis | 8 × 3, float64 | 804.3 | 363.0 | 2.22× faster |
| isnan | 3 elements | 269.8 | 121.8 | 2.22× faster |
| logical not | 1,024 elements | 673.0 | 303.5 | 2.22× faster |
| empty like | 1,024 elements | 229.5 | 103.5 | 2.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 989.2 | 446.0 | 2.22× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 4,852.4 | 2,185.7 | 2.22× faster |
| fromiter | 3 elements | 379.8 | 171.0 | 2.22× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 4,971.4 | 2,238.1 | 2.22× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 181,966.7 | 81,833.3 | 2.22× faster |
| Output reuse: positive | 512 × 3, float64 | 744.3 | 334.5 | 2.22× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 4,823.8 | 2,166.7 | 2.23× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 15,861.0 | 7,121.5 | 2.23× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 4,900.2 | 2,199.9 | 2.23× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,120.8 | 1,850.0 | 2.23× faster |
| result type | 3 elements | 142.4 | 63.9 | 2.23× faster |
| integer negative | 1,024 elements, int64 | 408.2 | 183.3 | 2.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 954.7 | 428.5 | 2.23× faster |
| result type | 1,024 elements | 142.5 | 63.9 | 2.23× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 91,066.7 | 40,866.7 | 2.23× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 562.5 | 252.3 | 2.23× faster |
| radians | 3 elements | 231.1 | 103.7 | 2.23× faster |
| deg2rad | 3 elements | 231.2 | 103.7 | 2.23× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,486.8 | 1,115.0 | 2.23× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 234,868.5 | 105,119.2 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,505.5 | 1,121.1 | 2.23× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 90,666.7 | 40,566.7 | 2.24× faster |
| concatenate | 3 elements | 411.2 | 184.0 | 2.24× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 182,666.7 | 81,666.7 | 2.24× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 139,239.0 | 62,241.7 | 2.24× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 8, float64 | 167,988.0 | 75,054.0 | 2.24× faster |
| degrees | 3 elements | 231.1 | 103.2 | 2.24× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 75,433.3 | 33,666.6 | 2.24× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 91,000.0 | 40,600.0 | 2.24× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 139,351.0 | 62,107.5 | 2.24× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,141.7 | 1,845.8 | 2.24× faster |
| integer operator.add | 1,024 elements, int64 | 491.9 | 219.1 | 2.24× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 678.9 | 302.3 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,514.5 | 1,119.5 | 2.25× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 1,496.9 | 666.2 | 2.25× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 560.9 | 249.6 | 2.25× faster |
| integer minimum | 3 elements, int64 | 248.4 | 110.5 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 899.9 | 400.0 | 2.25× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 160.0 | 2.25× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 900.1 | 400.0 | 2.25× faster |
| isnan | 1,024 elements | 440.0 | 195.5 | 2.25× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 4,900.0 | 2,176.2 | 2.25× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 541.0 | 240.0 | 2.25× faster |
| divide | 3 elements | 244.9 | 108.6 | 2.25× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 5,014.3 | 2,223.8 | 2.25× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,175.0 | 1,850.0 | 2.26× faster |
| true divide | 3 elements | 244.9 | 108.5 | 2.26× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 24,350.0 | 10,775.0 | 2.26× faster |
| subtract | 3 elements | 250.8 | 110.9 | 2.26× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 22,883.3 | 10,116.7 | 2.26× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 13,100.0 | 5,790.9 | 2.26× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 677.0 | 299.2 | 2.26× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 232,917.0 | 102,942.5 | 2.26× faster |
| divide: rank 2, column divisor, in-place | 2,048 × 3, float64 | 6,168.0 | 2,726.0 | 2.26× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 13,309.1 | 5,881.8 | 2.26× faster |
| integer operator.subtract | 1,024 elements, int64 | 493.1 | 217.9 | 2.26× faster |
| Arguments: take clip | 512 × 3, float64 | 3,695.0 | 1,630.0 | 2.27× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 301,759.8 | 133,116.2 | 2.27× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 1,489.2 | 656.9 | 2.27× faster |
| nonzero | 3 elements | 381.5 | 168.3 | 2.27× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 13,009.1 | 5,736.4 | 2.27× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 76,133.4 | 33,566.7 | 2.27× faster |
| where(condition): 1d | 512 elements | 1,180.0 | 520.0 | 2.27× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 16,149.0 | 7,115.5 | 2.27× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 557.0 | 245.3 | 2.27× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 234,510.5 | 103,275.5 | 2.27× faster |
| absolute | 1,024 elements | 414.3 | 182.4 | 2.27× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,499.9 | 1,100.1 | 2.27× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,000.0 | 440.0 | 2.27× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.1 | 1,100.0 | 2.27× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,499.9 | 1,099.9 | 2.27× faster |
| Arguments: fromiter count | 8 Python integers | 463.8 | 204.0 | 2.27× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 585.5 | 257.5 | 2.27× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 22,933.4 | 10,083.4 | 2.27× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,069.8 | 909.5 | 2.28× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 83,900.1 | 36,866.6 | 2.28× faster |
| Arguments: searchsorted right | 512 elements | 660.0 | 290.0 | 2.28× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 5,290.5 | 2,323.0 | 2.28× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 13,190.9 | 5,790.9 | 2.28× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 2,137,666.6 | 938,433.4 | 2.28× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 377.3 | 165.6 | 2.28× faster |
| Output reuse: sign | 8 × 3, float64 | 210.8 | 92.5 | 2.28× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 22,900.0 | 10,050.0 | 2.28× faster |
| integer maximum | 3 elements, int64 | 250.5 | 109.9 | 2.28× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 495.9 | 217.4 | 2.28× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 24,300.0 | 10,650.0 | 2.28× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 23,050.0 | 10,100.0 | 2.28× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 24,362.5 | 10,675.0 | 2.28× faster |
| Arguments: bincount minlength | 8 elements | 321.0 | 140.5 | 2.28× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 5,251.5 | 2,298.5 | 2.28× faster |
| operator.xor | 1,024 elements | 497.9 | 217.9 | 2.29× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,199.9 | 1,400.0 | 2.29× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,400.0 | 2.29× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.0 | 140.0 | 2.29× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,081.0 | 910.3 | 2.29× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 83,866.7 | 36,666.7 | 2.29× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 83,866.7 | 36,666.7 | 2.29× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 24,337.5 | 10,637.5 | 2.29× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 236,884.5 | 103,520.0 | 2.29× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,944.2 | 849.3 | 2.29× faster |
| Output reuse: rint | 8 × 3, float64 | 195.3 | 85.2 | 2.29× faster |
| Output reuse: divide: rank 2, column divisor, left | 2,048 × 3, float64 | 6,180.0 | 2,694.0 | 2.29× faster |
| Output reuse: logical xor: rank 2, same shape, right | 2,048 × 3, bool | 468.0 | 204.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 716.4 | 312.1 | 2.30× faster |
| negative | 1,024 elements | 416.4 | 181.3 | 2.30× faster |
| abs | 1,024 elements | 420.4 | 183.0 | 2.30× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 6, float64 | 151,034.0 | 65,738.0 | 2.30× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 380.9 | 165.6 | 2.30× faster |
| Output reuse: maximum: paired column views, reversed, left | 512 rows, parent width 2, float64 | 1,258.0 | 547.0 | 2.30× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 547.5 | 238.0 | 2.30× faster |
| multiply | 3 elements | 251.5 | 109.3 | 2.30× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 1,150.1 | 499.9 | 2.30× faster |
| Output reuse: logical not | 8 × 3, float64 | 206.5 | 89.7 | 2.30× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 500.4 | 217.5 | 2.30× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 5,464.5 | 2,374.0 | 2.30× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 381.2 | 165.6 | 2.30× faster |
| Output reuse: logical xor: rank 2, same shape, left | 2,048 × 3, bool | 470.0 | 204.0 | 2.30× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,494.5 | 1,081.7 | 2.31× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 2,050,500.0 | 888,933.4 | 2.31× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 689.5 | 298.8 | 2.31× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,299.9 | 2.31× faster |
| Output reuse: isfinite | 8 × 3, float64 | 205.0 | 88.7 | 2.31× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 6,698.5 | 2,898.0 | 2.31× faster |
| Output reuse: logical xor: rank 2, same shape, separate | 2,048 × 3, bool | 472.0 | 204.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,018.0 | 1,304.3 | 2.31× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 443.8 | 191.8 | 2.31× faster |
| minimum | 3 elements | 255.4 | 110.4 | 2.31× faster |
| Output reuse: isnan | 8 × 3, float64 | 205.5 | 88.7 | 2.32× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 544.5 | 235.2 | 2.32× faster |
| add | 3 elements | 253.3 | 109.3 | 2.32× faster |
| Output reuse: isinf | 8 × 3, float64 | 205.0 | 88.5 | 2.32× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 6,716.5 | 2,898.0 | 2.32× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,027.7 | 1,306.3 | 2.32× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 444.5 | 191.8 | 2.32× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,020.0 | 440.0 | 2.32× faster |
| invert | 1,024 elements | 424.8 | 183.2 | 2.32× faster |
| integer positive | 3 elements, int64 | 229.2 | 98.9 | 2.32× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 719.1 | 310.2 | 2.32× faster |
| Output reuse: divide: rank 2, column divisor, left | 100,000 × 3, float64 | 270,310.0 | 116,522.0 | 2.32× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 683.6 | 294.5 | 2.32× faster |
| bitwise invert | 1,024 elements | 424.5 | 182.9 | 2.32× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 7, float64 | 164,598.0 | 70,906.0 | 2.32× faster |
| bitwise not | 1,024 elements | 425.1 | 183.1 | 2.32× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,578.8 | 1,110.0 | 2.32× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 3, float64 | 96,958.0 | 41,734.0 | 2.32× faster |
| maximum | 3 elements | 256.3 | 110.3 | 2.32× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 23,866.7 | 10,266.7 | 2.32× faster |
| left shift | 3 elements | 247.5 | 106.4 | 2.33× faster |
| Output reuse: assign int to bool | 576 elements | 323.2 | 139.0 | 2.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,410.9 | 1,466.0 | 2.33× faster |
| Arguments: transpose axes | 8 × 3, float64 | 338.0 | 145.2 | 2.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,020.3 | 1,297.7 | 2.33× faster |
| integer subtract | 3 elements, int64 | 248.0 | 106.5 | 2.33× faster |
| Arguments: array dtype | 8 × 3, int64 | 1,581.8 | 679.5 | 2.33× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 13,125.0 | 5,637.5 | 2.33× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 1,558.5 | 669.2 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,019.1 | 1,296.1 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 553.9 | 237.5 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.1 | 300.1 | 2.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 654.3 | 280.5 | 2.33× faster |
| divide: rank 2, column divisor, in-place | 100,000 × 3, float64 | 270,198.0 | 115,822.0 | 2.33× faster |
| divide: rank 3, column divisor, in-place | 1,000 × 100 × 3, float64 | 269,240.0 | 115,404.0 | 2.33× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 280.0 | 120.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,027.3 | 1,297.3 | 2.33× faster |
| Output reuse: minimum: paired column views, reversed, left | 512 rows, parent width 2, float64 | 1,278.0 | 547.5 | 2.33× faster |
| in-place subtract | 1,024 elements | 700.1 | 299.9 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,024.2 | 1,295.3 | 2.33× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,359.0 | 1,438.3 | 2.34× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 13,112.5 | 5,612.5 | 2.34× faster |
| Output reuse: divide: rank 3, column divisor, left | 1,000 × 100 × 3, float64 | 270,360.0 | 115,698.0 | 2.34× faster |
| right shift | 3 elements | 249.0 | 106.6 | 2.34× faster |
| Output reuse: minimum | 512 × 3, float64 | 840.8 | 359.8 | 2.34× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,724.8 | 43,921.5 | 2.34× faster |
| logical or | 3 elements | 255.8 | 109.3 | 2.34× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 76,000.0 | 32,466.7 | 2.34× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,726.3 | 2,019.0 | 2.34× faster |
| Output reuse: fabs | 8 × 3, float64 | 227.7 | 97.2 | 2.34× faster |
| reshape | 1,024 elements | 445.0 | 190.0 | 2.34× faster |
| Output reuse: abs | 8 × 3, float64 | 205.0 | 87.5 | 2.34× faster |
| bitwise and | 3 elements | 249.5 | 106.4 | 2.35× faster |
| logical and | 3 elements | 255.1 | 108.8 | 2.35× faster |
| integer multiply | 3 elements, int64 | 249.9 | 106.6 | 2.35× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,050.0 | 1,299.9 | 2.35× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 102,660.3 | 43,751.7 | 2.35× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 1,552.3 | 661.5 | 2.35× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 555.5 | 236.7 | 2.35× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 27,832,800.0 | 11,859,350.0 | 2.35× faster |
| Output reuse: assign bool to bool | 576 elements | 321.0 | 136.8 | 2.35× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,536.2 | 1,080.2 | 2.35× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 77,300.0 | 32,900.0 | 2.35× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 76,833.3 | 32,700.0 | 2.35× faster |
| Arguments: index tuple | 512 × 3, float64 | 940.0 | 400.0 | 2.35× faster |
| integer add | 3 elements, int64 | 250.2 | 106.5 | 2.35× faster |
| Output reuse: trunc | 8 × 3, float64 | 201.0 | 85.5 | 2.35× faster |
| Output reuse: ceil | 8 × 3, float64 | 201.8 | 85.7 | 2.35× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 3, float64 | 97,144.0 | 41,264.0 | 2.35× faster |
| integer operator.negative | 1,024 elements, int64 | 423.2 | 179.7 | 2.35× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 718.4 | 305.1 | 2.35× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 415,204.5 | 176,301.0 | 2.36× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 7, float64 | 167,500.0 | 71,030.0 | 2.36× faster |
| bitwise xor | 3 elements | 251.1 | 106.5 | 2.36× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 102,754.2 | 43,540.8 | 2.36× faster |
| positive | 3 elements | 233.4 | 98.8 | 2.36× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,100.1 | 2.36× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,744.0 | 1,584.0 | 2.36× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 577.0 | 244.0 | 2.36× faster |
| Output reuse: floor | 8 × 3, float64 | 200.5 | 84.7 | 2.37× faster |
| stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 23,900.0 | 10,100.0 | 2.37× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 643.8 | 271.9 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 517.7 | 218.5 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 519.0 | 219.0 | 2.37× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 535.2 | 225.8 | 2.37× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 553.9 | 233.6 | 2.37× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,395.3 | 1,431.2 | 2.37× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 1,686.2 | 710.8 | 2.37× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 537.5 | 226.6 | 2.37× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 7,496,980.0 | 3,156,400.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 679.3 | 285.9 | 2.38× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 13,239.5 | 5,570.8 | 2.38× faster |
| array equal | 1,024 elements | 1,314.0 | 552.8 | 2.38× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 741.7 | 312.0 | 2.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 966.4 | 406.2 | 2.38× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 1,592.3 | 669.2 | 2.38× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 1,696.9 | 712.3 | 2.38× faster |
| divmod | 3 elements | 564.8 | 237.0 | 2.38× faster |
| Arguments: full array fill | 8 × 3, float64 | 459.5 | 192.8 | 2.38× faster |
| Contour: isfinite all | 2,048 elements | 934.0 | 391.8 | 2.38× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,099.9 | 1,299.9 | 2.38× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,299.9 | 2.38× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 542.2 | 227.3 | 2.38× faster |
| bitwise or | 3 elements | 253.7 | 106.4 | 2.39× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 13,247.0 | 5,552.0 | 2.39× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,452.7 | 1,446.9 | 2.39× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 549.2 | 230.1 | 2.39× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,809.4 | 1,595.7 | 2.39× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 445.2 | 186.5 | 2.39× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,809.8 | 1,595.3 | 2.39× faster |
| Output reuse: invert | 8 × 3, int64 | 203.0 | 85.0 | 2.39× faster |
| logical xor | 3 elements | 255.5 | 106.9 | 2.39× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 541.4 | 226.6 | 2.39× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 433.7 | 181.5 | 2.39× faster |
| Output reuse: hypot | 8 × 3, float64 | 396.8 | 166.0 | 2.39× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,321.8 | 971.0 | 2.39× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,912.5 | 799.7 | 2.39× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 541.8 | 226.6 | 2.39× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 6,919.5 | 2,892.0 | 2.39× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,093.5 | 874.5 | 2.39× faster |
| operator.floordiv | 3 elements | 262.2 | 109.5 | 2.39× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,030.0 | 430.0 | 2.40× faster |
| positive | 1,024 elements | 634.5 | 264.9 | 2.40× faster |
| Output reuse: maximum | 512 × 3, float64 | 861.7 | 359.5 | 2.40× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 1,586.2 | 661.5 | 2.40× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 500.1 | 2.40× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 500.1 | 2.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 500.1 | 2.40× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 77,233.3 | 32,166.6 | 2.40× faster |
| Output reuse: negative | 8 × 3, float64 | 203.7 | 84.8 | 2.40× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 6,977.0 | 2,896.0 | 2.41× faster |
| Output reuse: assign float to bool | 576 elements | 326.0 | 135.3 | 2.41× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,922.0 | 797.2 | 2.41× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,599.5 | 1,078.0 | 2.41× faster |
| Arguments: index tuple | 8 × 3, float64 | 918.8 | 381.0 | 2.41× faster |
| bool | scalar 3 | 181.0 | 75.0 | 2.41× faster |
| bool | scalar 1,024 | 180.0 | 74.5 | 2.42× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 551.6 | 228.1 | 2.42× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,165.5 | 2,135.8 | 2.42× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 550.0 | 227.3 | 2.42× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 678.1 | 280.1 | 2.42× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 7,644,200.0 | 3,156,560.0 | 2.42× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 544.9 | 225.0 | 2.42× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 418,539.7 | 172,765.2 | 2.42× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 698.8 | 288.3 | 2.42× faster |
| sqrt | 3 elements | 227.9 | 94.0 | 2.42× faster |
| in-place mod | 1,024 elements | 1,699.9 | 700.1 | 2.43× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 34,844.0 | 14,335.5 | 2.43× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,114.3 | 869.7 | 2.43× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,548.2 | 1,048.3 | 2.43× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 3,830,380.0 | 1,575,060.0 | 2.43× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 422,711.0 | 173,809.0 | 2.43× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 370.0 | 2.43× faster |
| Array method: prod | 3 elements | 444.3 | 182.5 | 2.43× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,540.5 | 1,043.5 | 2.43× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,330.0 | 3,420.0 | 2.44× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 49,681.5 | 20,388.2 | 2.44× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 4,557.5 | 1,869.5 | 2.44× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 677.7 | 277.7 | 2.44× faster |
| divide: rank 3, column divisor, allocate | 1,000 × 100 × 3, float64 | 285,888.0 | 117,118.0 | 2.44× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 330,789.7 | 135,502.0 | 2.44× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 557.0 | 228.1 | 2.44× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 3, float64 | 102,844.0 | 42,078.0 | 2.44× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 900.1 | 2.44× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 311.8 | 127.5 | 2.45× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 646.7 | 264.5 | 2.45× faster |
| divide: rank 2, column divisor, allocate | 100,000 × 3, float64 | 288,092.0 | 117,758.0 | 2.45× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,928.5 | 787.7 | 2.45× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,936.5 | 2,014.0 | 2.45× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,623.2 | 41,829.7 | 2.45× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,562.3 | 41,800.2 | 2.45× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,874.8 | 763.8 | 2.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 531.3 | 216.0 | 2.46× faster |
| Array protocol: pickle | 3 int64 elements | 2,895.7 | 1,177.3 | 2.46× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 549.6 | 223.4 | 2.46× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 336,227.0 | 136,601.0 | 2.46× faster |
| unique | 1,024 elements | 12,322.5 | 5,005.2 | 2.46× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,718.0 | 41,715.2 | 2.46× faster |
| Arguments: bincount weights | 8 elements | 348.5 | 141.5 | 2.46× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 702.3 | 285.2 | 2.46× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 35,317.0 | 14,335.0 | 2.46× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 8,541.7 | 3,466.7 | 2.46× faster |
| vecdot | 1,024 elements | 901.0 | 365.5 | 2.47× faster |
| logical xor: rank 2, same shape, allocate | 2,048 × 3, bool | 508.0 | 206.0 | 2.47× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,918.7 | 778.0 | 2.47× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 677.3 | 274.6 | 2.47× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 2, float64 | 89,864.0 | 36,414.0 | 2.47× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 555.9 | 225.0 | 2.47× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 4, float64 | 108,418.0 | 43,882.0 | 2.47× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,686.3 | 41,559.8 | 2.47× faster |
| operator.divmod | 3 elements | 569.7 | 230.6 | 2.47× faster |
| arange | 1,024 elements | 457.2 | 185.0 | 2.47× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 546.5 | 221.1 | 2.47× faster |
| Output reuse: subtract | 512 × 3, float64 | 575.5 | 232.8 | 2.47× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,198.3 | 41,666.3 | 2.48× faster |
| Output reuse: multiply | 512 × 3, float64 | 579.2 | 233.7 | 2.48× faster |
| Output reuse: add | 512 × 3, float64 | 584.5 | 235.7 | 2.48× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 102,632.7 | 41,386.2 | 2.48× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 2, float64 | 89,906.0 | 36,254.0 | 2.48× faster |
| integer operator.invert | 1,024 elements, int64 | 443.9 | 179.0 | 2.48× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 129,798.5 | 52,331.0 | 2.48× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 11,912.5 | 4,800.0 | 2.48× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 551.2 | 221.9 | 2.48× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 102,952.8 | 41,439.5 | 2.48× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 22,724.5 | 9,142.5 | 2.49× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 11,937.5 | 4,800.0 | 2.49× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 454.5 | 182.8 | 2.49× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,917.5 | 771.0 | 2.49× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 548.0 | 220.3 | 2.49× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 548.0 | 220.3 | 2.49× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 12,172.7 | 4,890.9 | 2.49× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 692.0 | 278.0 | 2.49× faster |
| ones like | 1,024 elements | 937.0 | 376.3 | 2.49× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 687.9 | 276.2 | 2.49× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 11,925.0 | 4,787.5 | 2.49× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 4,665.5 | 1,873.0 | 2.49× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 597.0 | 239.5 | 2.49× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 4,090.0 | 1,640.0 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 536.3 | 215.0 | 2.49× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 12,037.5 | 4,825.0 | 2.49× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 11,987.5 | 4,800.0 | 2.50× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 1,618.5 | 648.0 | 2.50× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 347.5 | 139.0 | 2.50× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 12,000.0 | 4,800.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.1 | 1,100.0 | 2.50× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 675,733.3 | 270,266.6 | 2.50× faster |
| in-place floor divide | 1,024 elements | 1,750.0 | 699.9 | 2.50× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 500.1 | 200.0 | 2.50× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 500.1 | 200.0 | 2.50× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 500.1 | 200.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.1 | 200.0 | 2.50× faster |
| in-place subtract | 3 elements | 500.1 | 200.0 | 2.50× faster |
| in-place bitwise or | 3 elements | 500.1 | 200.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 727.0 | 290.6 | 2.50× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,247.0 | 4,093.0 | 2.50× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 12,200.0 | 4,872.7 | 2.50× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 12,025.0 | 4,800.0 | 2.51× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 599.0 | 239.0 | 2.51× faster |
| transpose | 16 × 64 | 284.5 | 113.5 | 2.51× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 4,691.5 | 1,871.5 | 2.51× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 4, float64 | 109,524.0 | 43,678.0 | 2.51× faster |
| where(condition): 2d | 512 × 2 | 4,430.0 | 1,765.0 | 2.51× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 551.2 | 219.5 | 2.51× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 6,233.5 | 2,482.7 | 2.51× faster |
| concatenate | 1,024 elements | 958.0 | 381.5 | 2.51× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 720.3 | 286.7 | 2.51× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 685.2 | 272.7 | 2.51× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 716.8 | 285.2 | 2.51× faster |
| Arguments: sort axis | 512 × 3, float64 | 16,730.0 | 6,655.0 | 2.51× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 1,622.0 | 645.0 | 2.51× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 728.9 | 289.8 | 2.51× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,945.2 | 773.5 | 2.51× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 723.0 | 287.5 | 2.51× faster |
| transpose | 1 × 3 | 285.5 | 113.5 | 2.52× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,802.3 | 1,509.4 | 2.52× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 543.4 | 215.6 | 2.52× faster |
| integer negative | 3 elements, int64 | 228.9 | 90.8 | 2.52× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 729.3 | 289.1 | 2.52× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 12,409.1 | 4,918.2 | 2.52× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 8,558.3 | 3,391.7 | 2.52× faster |
| Arguments: tile reps | 512 × 3, float64 | 8,565.0 | 3,390.0 | 2.53× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 543.0 | 214.8 | 2.53× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 689.8 | 272.7 | 2.53× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 727.7 | 287.5 | 2.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,343.7 | 1,320.3 | 2.53× faster |
| integer abs | 3 elements, int64 | 229.1 | 90.4 | 2.53× faster |
| logical not | 3 elements | 232.0 | 91.6 | 2.53× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 273,740.0 | 107,880.0 | 2.54× faster |
| Output reuse: divide: rank 2, column divisor, separate | 2,048 × 3, float64 | 6,472.0 | 2,550.0 | 2.54× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 273,060.0 | 107,580.0 | 2.54× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 539.8 | 212.5 | 2.54× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 12,336.4 | 4,854.6 | 2.54× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 3,660.0 | 1,440.0 | 2.54× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 714.8 | 281.2 | 2.54× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 565.0 | 222.3 | 2.54× faster |
| ceil | 3 elements | 234.9 | 92.4 | 2.54× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,897.8 | 746.3 | 2.54× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 2, float64 | 93,416.0 | 36,730.0 | 2.54× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,460.2 | 2,145.5 | 2.54× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.1 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.1 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.1 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.1 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,099.9 | 2.55× faster |
| Array method: sum | 1,024 elements | 577.1 | 226.3 | 2.55× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 271,727.0 | 106,567.5 | 2.55× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 698.4 | 273.8 | 2.55× faster |
| integer operator.remainder | 3 elements, int64 | 275.1 | 107.7 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,299.9 | 899.9 | 2.56× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 899.9 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,322.7 | 1,300.0 | 2.56× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,931.2 | 755.0 | 2.56× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 6,457.5 | 2,523.0 | 2.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 708.6 | 276.6 | 2.56× faster |
| copy | 1,024 elements | 503.7 | 196.5 | 2.56× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,941.3 | 757.0 | 2.56× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 2,342,033.4 | 912,666.7 | 2.57× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 561.7 | 218.7 | 2.57× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 6,122.5 | 2,383.0 | 2.57× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 4,915.5 | 1,912.5 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 725.0 | 282.0 | 2.57× faster |
| Output reuse: round | 512 × 3, float64 | 817.3 | 317.5 | 2.57× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 6,497.0 | 2,521.0 | 2.58× faster |
| Arguments: argsort axis | 8 × 3, float64 | 896.5 | 347.8 | 2.58× faster |
| integer absolute | 3 elements, int64 | 233.4 | 90.5 | 2.58× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 3,993.2 | 1,548.5 | 2.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.2 | 1,900.0 | 2.58× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,947.0 | 754.7 | 2.58× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 174,470.5 | 67,531.3 | 2.58× faster |
| sign | 3 elements | 238.4 | 92.3 | 2.58× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 365,739.8 | 141,525.2 | 2.58× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, bool | 450.0 | 174.0 | 2.59× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 12,509.1 | 4,836.4 | 2.59× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,681.0 | 649.8 | 2.59× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 12,490.9 | 4,827.3 | 2.59× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,971.9 | 1,148.4 | 2.59× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 552.3 | 213.3 | 2.59× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 174,933.7 | 67,516.5 | 2.59× faster |
| atleast 1d | 3 elements | 226.3 | 87.3 | 2.59× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,968.7 | 1,144.5 | 2.59× faster |
| atleast 1d | 1,024 elements | 225.8 | 87.0 | 2.59× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 728.9 | 280.9 | 2.60× faster |
| floor | 3 elements | 237.7 | 91.6 | 2.60× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 496,911.2 | 191,451.7 | 2.60× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 12,672.7 | 4,881.8 | 2.60× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 12,672.7 | 4,881.8 | 2.60× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 560.2 | 215.6 | 2.60× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 44,090.0 | 16,971.3 | 2.60× faster |
| Output reuse: divide: rank 3, column divisor, separate | 1,000 × 100 × 3, float64 | 314,042.0 | 120,804.0 | 2.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 662.9 | 254.7 | 2.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,423.4 | 1,314.8 | 2.60× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,205.0 | 8,527.0 | 2.60× faster |
| bitwise invert | 3 elements | 235.9 | 90.6 | 2.60× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 449,607.8 | 172,480.2 | 2.61× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,195.5 | 4,292.5 | 2.61× faster |
| reshape | 3 elements | 467.0 | 179.0 | 2.61× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,440.0 | 1,700.0 | 2.61× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 604.3 | 231.2 | 2.61× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 4, float64 | 117,440.0 | 44,922.0 | 2.61× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 2,698.2 | 1,031.6 | 2.62× faster |
| array equiv | 1,024 elements | 1,468.5 | 560.7 | 2.62× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,935.7 | 739.0 | 2.62× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,929.2 | 736.5 | 2.62× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 726.6 | 277.3 | 2.62× faster |
| stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 2,325.0 | 887.5 | 2.62× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 642.5 | 245.2 | 2.62× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 2,700.0 | 1,029.8 | 2.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 681.3 | 259.8 | 2.62× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 5,430.0 | 2,070.0 | 2.62× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 598.4 | 228.1 | 2.62× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,936.7 | 738.0 | 2.62× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 557.8 | 212.5 | 2.63× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 1,262.3 | 480.5 | 2.63× faster |
| Contour: readonly view | 1,000 × 2, float64 | 194.5 | 74.0 | 2.63× faster |
| arange: float dtype | 576 elements | 469.2 | 178.2 | 2.63× faster |
| Arguments: array dtype | 512 × 3, int64 | 80,675.0 | 30,630.0 | 2.63× faster |
| Contour: readonly view | 100 × 2, float64 | 195.0 | 74.0 | 2.64× faster |
| negative | 3 elements | 236.7 | 89.8 | 2.64× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,899.9 | 1,100.1 | 2.64× faster |
| integer divmod | 3 elements, int64 | 571.5 | 216.5 | 2.64× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,981.5 | 1,129.3 | 2.64× faster |
| invert | 3 elements | 239.1 | 90.5 | 2.64× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 13,836.4 | 5,236.4 | 2.64× faster |
| 2D vector absolute value | pre-existing rows | 236.3 | 89.4 | 2.64× faster |
| abs | 3 elements | 237.4 | 89.7 | 2.65× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,410.0 | 8,471.2 | 2.65× faster |
| bitwise not | 3 elements | 239.5 | 90.5 | 2.65× faster |
| 3D vector absolute value | pre-existing rows | 237.8 | 89.8 | 2.65× faster |
| absolute | 3 elements | 237.7 | 89.8 | 2.65× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 13,890.9 | 5,245.4 | 2.65× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 512 × 128 | 33,400.0 | 12,600.0 | 2.65× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 603.9 | 227.7 | 2.65× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,076.6 | 782.8 | 2.65× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,180.0 | 3,080.0 | 2.66× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,179,800.0 | 444,120.0 | 2.66× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 705.1 | 265.2 | 2.66× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 618.7 | 232.8 | 2.66× faster |
| Contour: readonly view | 12 × 2, float64 | 195.5 | 73.5 | 2.66× faster |
| Contour: readonly view | 36 × 2, float64 | 197.0 | 74.0 | 2.66× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 325,907.5 | 122,385.5 | 2.66× faster |
| divide: rank 2, column divisor, allocate | 2,048 × 3, float64 | 6,740.0 | 2,530.0 | 2.66× faster |
| Output reuse: right shift | 512 × 3, int64 | 617.5 | 231.8 | 2.66× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.1 | 2.67× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 800.0 | 299.9 | 2.67× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 299.9 | 2.67× faster |
| in-place add | 1,024 elements | 800.0 | 299.9 | 2.67× faster |
| in-place left shift | 1,024 elements | 800.0 | 299.9 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 691.0 | 259.0 | 2.67× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,187,940.0 | 444,860.0 | 2.67× faster |
| Output reuse: divide: rank 2, column divisor, separate | 100,000 × 3, float64 | 320,228.0 | 119,878.0 | 2.67× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, bool | 524.0 | 196.0 | 2.67× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 621.2 | 232.0 | 2.68× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,085.2 | 778.1 | 2.68× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 621.2 | 231.7 | 2.68× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 4,930.0 | 1,839.0 | 2.68× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,003.5 | 1,119.5 | 2.68× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 704.3 | 262.5 | 2.68× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 605.9 | 225.8 | 2.68× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 19,106.0 | 7,119.5 | 2.68× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 610.2 | 227.3 | 2.68× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 239,060.0 | 89,000.0 | 2.69× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,013.7 | 1,119.5 | 2.69× faster |
| bincount | 3 elements | 282.5 | 104.7 | 2.70× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 512 × 64 | 17,266.6 | 6,400.0 | 2.70× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,018.0 | 1,118.0 | 2.70× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 27,460.2 | 10,172.2 | 2.70× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,941.0 | 718.8 | 2.70× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 19,210.5 | 7,111.0 | 2.70× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 1,937.9 | 717.2 | 2.70× faster |
| frombuffer.offset | 1,024 elements | 346.8 | 128.2 | 2.70× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 194.5 | 71.9 | 2.71× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,119.1 | 1,152.3 | 2.71× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 289.7 | 107.0 | 2.71× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 330,970.0 | 122,148.8 | 2.71× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 370,574.8 | 136,633.2 | 2.71× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,130.5 | 1,152.0 | 2.72× faster |
| intp | scalar 1,024 | 199.8 | 73.5 | 2.72× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,510.5 | 1,291.4 | 2.72× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 788.3 | 289.8 | 2.72× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 333,858.7 | 122,723.5 | 2.72× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,011.0 | 1,472.5 | 2.72× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,596,580.0 | 585,960.0 | 2.72× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 779.7 | 285.9 | 2.73× faster |
| 3D vector component-wise division | pre-existing rows | 259.0 | 95.0 | 2.73× faster |
| Array method: min | 1,024 elements | 485.8 | 178.0 | 2.73× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,619.3 | 959.7 | 2.73× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,935.9 | 708.6 | 2.73× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 785.5 | 287.5 | 2.73× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,943.0 | 710.9 | 2.73× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 12,608.2 | 4,610.8 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,180.5 | 797.3 | 2.73× faster |
| integer less equal | 3 elements, int64 | 249.3 | 91.1 | 2.74× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 1,940.2 | 709.4 | 2.74× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,016.0 | 1,467.5 | 2.74× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 455.5 | 166.4 | 2.74× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 588.3 | 214.8 | 2.74× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 196.9 | 71.9 | 2.74× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,067.2 | 754.7 | 2.74× faster |
| integer greater equal | 3 elements, int64 | 250.5 | 91.4 | 2.74× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 512 × 128 | 33,433.3 | 12,200.0 | 2.74× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 589.1 | 214.8 | 2.74× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,636.8 | 961.4 | 2.74× faster |
| integer greater | 3 elements, int64 | 250.6 | 91.3 | 2.74× faster |
| intp | scalar 3 | 201.8 | 73.5 | 2.74× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 8,541.7 | 3,108.3 | 2.75× faster |
| Arguments: reshape copy | 512 × 3, float64 | 990.0 | 360.0 | 2.75× faster |
| 2D vector component-wise division | pre-existing rows | 259.0 | 94.2 | 2.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,200.0 | 799.8 | 2.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 552.3 | 200.8 | 2.75× faster |
| integer equal | 3 elements, int64 | 249.8 | 90.7 | 2.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 729.3 | 264.8 | 2.75× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,080.0 | 2,570.0 | 2.75× faster |
| frombuffer.offset | 3 elements | 353.0 | 128.0 | 2.76× faster |
| 3D vector subtraction | pre-existing rows | 263.7 | 95.6 | 2.76× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,070.7 | 750.8 | 2.76× faster |
| diagonal | 1 × 3 | 452.8 | 164.0 | 2.76× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 198.4 | 71.9 | 2.76× faster |
| Arguments: searchsorted right | 8 elements | 621.2 | 225.0 | 2.76× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 457.4 | 165.6 | 2.76× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 596.9 | 216.0 | 2.76× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 240,420.0 | 86,980.0 | 2.76× faster |
| integer not equal | 3 elements, int64 | 251.0 | 90.8 | 2.77× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 696.9 | 252.0 | 2.77× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 655.1 | 236.7 | 2.77× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 596.9 | 215.6 | 2.77× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 512 × 64 | 17,166.7 | 6,200.0 | 2.77× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,360.0 | 491.0 | 2.77× faster |
| int64 | scalar 1,024 | 204.0 | 73.5 | 2.78× faster |
| 2D vector addition | pre-existing rows | 264.3 | 95.2 | 2.78× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 551.2 | 198.4 | 2.78× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 195.3 | 70.3 | 2.78× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 899.9 | 2.78× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 657.8 | 236.7 | 2.78× faster |
| Array method: max | 1,024 elements | 494.4 | 177.9 | 2.78× faster |
| integer operator.positive | 3 elements, int64 | 241.2 | 86.8 | 2.78× faster |
| 3D vector addition | pre-existing rows | 266.6 | 95.9 | 2.78× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 200.0 | 71.9 | 2.78× faster |
| 3D vector component-wise multiplication | pre-existing rows | 266.7 | 95.8 | 2.78× faster |
| 2D vector subtraction | pre-existing rows | 264.5 | 95.0 | 2.79× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 8,616.7 | 3,091.7 | 2.79× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 18,103.8 | 6,495.2 | 2.79× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 599.2 | 214.8 | 2.79× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 549.2 | 196.9 | 2.79× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 560.2 | 200.8 | 2.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,977.3 | 708.6 | 2.79× faster |
| stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 2,109.1 | 754.5 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 565.6 | 202.3 | 2.80× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 440.0 | 2.80× faster |
| 2D vector component-wise multiplication | pre-existing rows | 265.8 | 95.1 | 2.80× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 10,905.2 | 3,900.7 | 2.80× faster |
| int64 | scalar 3 | 204.3 | 73.0 | 2.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 668.0 | 238.7 | 2.80× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 869.0 | 310.5 | 2.80× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,277.7 | 456.5 | 2.80× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 13,209.1 | 4,718.2 | 2.80× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,845.0 | 659.0 | 2.80× faster |
| atleast 2d | 1,024 elements | 388.5 | 138.7 | 2.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 750.4 | 268.0 | 2.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 669.5 | 239.1 | 2.80× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 2,673.7 | 954.4 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 559.4 | 199.6 | 2.80× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 13,254.5 | 4,727.3 | 2.80× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 13,281.8 | 4,736.4 | 2.80× faster |
| integer operator.negative | 3 elements, int64 | 243.5 | 86.7 | 2.81× faster |
| 2D vector unary plus | pre-existing rows | 242.4 | 86.3 | 2.81× faster |
| integer operator.absolute | 3 elements, int64 | 245.9 | 87.5 | 2.81× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,084.3 | 385.5 | 2.81× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 551.6 | 196.1 | 2.81× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 466.0 | 165.6 | 2.81× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 560.5 | 199.2 | 2.81× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 778.5 | 276.6 | 2.81× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 5,379.0 | 1,910.5 | 2.82× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 512 × 32 | 9,016.6 | 3,200.0 | 2.82× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,894.5 | 4,575.5 | 2.82× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.1 | 1,100.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,099.9 | 1,099.9 | 2.82× faster |
| operator.right shift | 3 elements | 261.4 | 92.7 | 2.82× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 512 × 9 | 4,390.5 | 1,557.1 | 2.82× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 512 × 9 | 4,390.5 | 1,557.1 | 2.82× faster |
| not equal | 3 elements | 257.9 | 91.4 | 2.82× faster |
| less | 3 elements | 257.8 | 91.4 | 2.82× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 512 × 9 | 4,395.2 | 1,557.1 | 2.82× faster |
| atleast 2d | 3 elements | 391.0 | 138.5 | 2.82× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 849.9 | 2.82× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 650.8 | 230.5 | 2.82× faster |
| around.decimals | 3 elements | 1,493.3 | 528.8 | 2.82× faster |
| equal | 3 elements | 257.8 | 91.2 | 2.83× faster |
| operator.left shift | 3 elements | 261.6 | 92.6 | 2.83× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 48,476.5 | 17,150.0 | 2.83× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 512 × 9 | 4,390.5 | 1,552.4 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 787.5 | 278.1 | 2.83× faster |
| fliplr | 1,024 elements | 268.5 | 94.7 | 2.83× faster |
| integer operator.subtract | 3 elements, int64 | 262.0 | 92.4 | 2.83× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 213,240.0 | 75,240.0 | 2.83× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 849.9 | 299.9 | 2.83× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 1,027.5 | 362.5 | 2.83× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 297,526.0 | 104,927.3 | 2.84× faster |
| Arguments: argsort axis | 512 × 3, float64 | 20,255.0 | 7,140.0 | 2.84× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 658.6 | 232.0 | 2.84× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,610.2 | 919.5 | 2.84× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,610.2 | 919.5 | 2.84× faster |
| integer less | 3 elements, int64 | 258.8 | 91.1 | 2.84× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,650.9 | 933.3 | 2.84× faster |
| 3D vector unary plus | pre-existing rows | 246.8 | 86.8 | 2.84× faster |
| operator.xor | 3 elements | 263.0 | 92.4 | 2.85× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 560.5 | 196.9 | 2.85× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,649.1 | 929.8 | 2.85× faster |
| fliplr | 3 elements | 269.3 | 94.5 | 2.85× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 642.6 | 225.4 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 717.6 | 251.6 | 2.85× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 657.4 | 230.5 | 2.85× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 561.7 | 196.9 | 2.85× faster |
| integer operator.add | 3 elements, int64 | 264.8 | 92.8 | 2.85× faster |
| dot | 1,024 elements | 811.8 | 284.4 | 2.85× faster |
| round.decimals | 3 elements | 1,538.7 | 539.0 | 2.85× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 562.1 | 196.9 | 2.86× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 792.2 | 277.3 | 2.86× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 121,101.3 | 42,379.7 | 2.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 699.9 | 2.86× faster |
| integer operator.bitwise and | 3 elements, int64 | 264.5 | 92.5 | 2.86× faster |
| squeeze | 1 × 3 | 263.0 | 92.0 | 2.86× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,300.0 | 3,600.0 | 2.86× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,860.0 | 650.0 | 2.86× faster |
| integer operator.bitwise or | 3 elements, int64 | 264.6 | 92.4 | 2.86× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 561.3 | 196.1 | 2.86× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 382.3 | 133.5 | 2.86× faster |
| Array method: readonly_view | 3 elements | 194.0 | 67.7 | 2.86× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,198,220.0 | 418,340.0 | 2.86× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 124,440,866.7 | 43,442,233.3 | 2.86× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 653.5 | 228.1 | 2.86× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 1,839.0 | 641.5 | 2.87× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 648.4 | 226.2 | 2.87× faster |
| 3D vector negation | pre-existing rows | 246.7 | 86.0 | 2.87× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 656.6 | 228.9 | 2.87× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 555.9 | 193.7 | 2.87× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 121,605.2 | 42,371.7 | 2.87× faster |
| Array method: readonly_view | 1,024 elements | 193.8 | 67.5 | 2.87× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,200,360.0 | 418,040.0 | 2.87× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 982.5 | 342.0 | 2.87× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 2,427.0 | 844.5 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,300.0 | 800.0 | 2.88× faster |
| less equal | 3 elements | 262.1 | 91.1 | 2.88× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 825.0 | 286.7 | 2.88× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 44,041.0 | 15,300.5 | 2.88× faster |
| diagonal | 32 × 32 | 469.5 | 163.0 | 2.88× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 661.7 | 229.7 | 2.88× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,005.5 | 696.1 | 2.88× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,293.8 | 795.4 | 2.88× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 4,745.4 | 1,645.5 | 2.88× faster |
| Contour: assign row | 40 × 2, float64 | 187.5 | 65.0 | 2.88× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,352.5 | 468.7 | 2.89× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,295.4 | 795.4 | 2.89× faster |
| integer operator.multiply | 3 elements, int64 | 267.4 | 92.6 | 2.89× faster |
| greater equal | 3 elements | 264.5 | 91.6 | 2.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 900.1 | 2.89× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,432.8 | 842.2 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 899.9 | 2.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 899.9 | 2.89× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 899.9 | 2.89× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 899.9 | 2.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 553.1 | 191.4 | 2.89× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 645.7 | 223.4 | 2.89× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 300,263.0 | 103,901.5 | 2.89× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 649.2 | 224.6 | 2.89× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,552.0 | 882.8 | 2.89× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 1,873.5 | 648.0 | 2.89× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,301.5 | 795.4 | 2.89× faster |
| greater | 3 elements | 265.6 | 91.7 | 2.90× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 835.2 | 288.3 | 2.90× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,304.6 | 795.4 | 2.90× faster |
| logical and: int64 / float scalar first | 576 elements | 1,081.5 | 373.2 | 2.90× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,309.2 | 796.9 | 2.90× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 559.4 | 193.0 | 2.90× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,155.1 | 743.4 | 2.90× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,301.5 | 793.8 | 2.90× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,306.2 | 795.4 | 2.90× faster |
| sign | 1,024 elements | 945.3 | 326.0 | 2.90× faster |
| Output reuse: argmin | 8 × 3, float64 | 609.7 | 210.2 | 2.90× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 641.4 | 221.1 | 2.90× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 953.1 | 328.5 | 2.90× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,738.7 | 599.2 | 2.90× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,555.1 | 880.5 | 2.90× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 646.5 | 222.7 | 2.90× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 553.5 | 190.6 | 2.90× faster |
| arange | 3 elements | 276.8 | 95.3 | 2.90× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 1,357.5 | 467.3 | 2.91× faster |
| where | 3 elements | 495.1 | 170.4 | 2.91× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 837.9 | 288.3 | 2.91× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 302,053.5 | 103,893.0 | 2.91× faster |
| Array method: astype | 1,024 elements | 661.5 | 227.5 | 2.91× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 385.2 | 132.5 | 2.91× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,755.0 | 1,635.0 | 2.91× faster |
| Contour: add row in-place | 31 × 3, float64 | 580.5 | 199.5 | 2.91× faster |
| 2D vector negation | pre-existing rows | 250.1 | 85.9 | 2.91× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 204.7 | 70.3 | 2.91× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 2,714.0 | 931.6 | 2.91× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 239,780.0 | 82,280.0 | 2.91× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 553.5 | 189.8 | 2.92× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,473.7 | 4,964.0 | 2.92× faster |
| Contour: add row in-place | 32 × 3, float64 | 578.0 | 198.0 | 2.92× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,931.5 | 1,689.0 | 2.92× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 240,900.0 | 82,400.0 | 2.92× faster |
| stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 4,918.2 | 1,681.8 | 2.92× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 270,433.3 | 92,400.0 | 2.93× faster |
| Output reuse: argmax | 8 × 3, float64 | 617.2 | 210.8 | 2.93× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 305,040.8 | 104,094.0 | 2.93× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 442.1 | 150.8 | 2.93× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,871.0 | 638.0 | 2.93× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,227.3 | 759.4 | 2.93× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,976.0 | 1,694.5 | 2.94× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 553.1 | 188.3 | 2.94× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 955.5 | 325.0 | 2.94× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 554.7 | 188.7 | 2.94× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 135,533.4 | 46,100.0 | 2.94× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 512 × 32 | 9,066.7 | 3,083.3 | 2.94× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,221.5 | 755.5 | 2.94× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,499.9 | 849.9 | 2.94× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 645.7 | 219.5 | 2.94× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 637.1 | 216.4 | 2.94× faster |
| integer operator.invert | 3 elements, int64 | 255.0 | 86.4 | 2.95× faster |
| Contour: column slice add | 40 × 2, float64 | 590.0 | 200.0 | 2.95× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,588.7 | 877.3 | 2.95× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 154,327.3 | 52,290.2 | 2.95× faster |
| squared distance | 1,024 elements | 1,346.0 | 455.7 | 2.95× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 551.6 | 186.7 | 2.95× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,073.4 | 1,378.3 | 2.96× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,218.0 | 748.4 | 2.96× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,017.5 | 1,354.8 | 2.97× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 292,160.0 | 98,480.0 | 2.97× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 920.0 | 310.0 | 2.97× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,900.0 | 640.0 | 2.97× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 4,366.0 | 1,469.5 | 2.97× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 552.7 | 185.9 | 2.97× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 555.1 | 186.7 | 2.97× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 2,489.1 | 836.7 | 2.97× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 827.7 | 278.1 | 2.98× faster |
| mod | 1,024 elements | 7,498.9 | 2,517.7 | 2.98× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,215.6 | 743.8 | 2.98× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 833.2 | 279.7 | 2.98× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 556.2 | 186.7 | 2.98× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,886.0 | 633.0 | 2.98× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 647.3 | 217.2 | 2.98× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,027.2 | 1,686.5 | 2.98× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,219.9 | 744.5 | 2.98× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,215.6 | 743.0 | 2.98× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 558.2 | 187.1 | 2.98× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,069.7 | 358.5 | 2.98× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 512 × 3 × 9 | 11,985.7 | 4,014.3 | 2.99× faster |
| repeat | 1,024 elements | 1,719.2 | 575.3 | 2.99× faster |
| remainder | 1,024 elements | 7,527.1 | 2,517.3 | 2.99× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 643.7 | 215.2 | 2.99× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,355.0 | 1,120.0 | 3.00× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 512 × 3 × 9 | 11,985.7 | 4,000.0 | 3.00× faster |
| Contour: add row in-place | 36 × 2, float64 | 577.0 | 192.5 | 3.00× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 899.9 | 300.1 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| in-place add | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place multiply | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place mod | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place bitwise xor | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Arguments: repeat counts | 8 × 3, float64 | 567.0 | 189.0 | 3.00× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 512 × 3 × 9 | 12,000.0 | 4,000.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,699.9 | 899.9 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.1 | 899.9 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,356.5 | 451.8 | 3.00× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 13,617.2 | 4,534.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 646.5 | 215.2 | 3.00× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 13,627.0 | 4,535.9 | 3.00× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 4,933.3 | 1,641.7 | 3.01× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 512 × 3 × 9 | 12,028.6 | 4,000.0 | 3.01× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 7,601.5 | 2,524.0 | 3.01× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,580.1 | 856.3 | 3.01× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 4,979.5 | 1,652.3 | 3.01× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,933.0 | 1,636.2 | 3.01× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,900.0 | 630.0 | 3.02× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,750.3 | 911.8 | 3.02× faster |
| sort | 3 elements, non-monotonic | 601.5 | 199.3 | 3.02× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 13,590.2 | 4,501.6 | 3.02× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 615.6 | 203.9 | 3.02× faster |
| Contour: add row in-place | 40 × 2, float64 | 587.5 | 194.5 | 3.02× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,993.2 | 1,652.8 | 3.02× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 24,900.0 | 8,237.5 | 3.02× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, int64 | 3,042.0 | 1,006.0 | 3.02× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 680.5 | 225.0 | 3.02× faster |
| floor divide | 1,024 elements | 7,504.1 | 2,480.2 | 3.03× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,360.0 | 780.0 | 3.03× faster |
| Contour: add row in-place | 47 × 2, float64 | 607.5 | 200.5 | 3.03× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, int64 | 3,050.0 | 1,006.0 | 3.03× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 372,586.5 | 122,871.2 | 3.03× faster |
| diag | 32 elements | 958.8 | 316.0 | 3.03× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,051.7 | 1,664.5 | 3.03× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,765.0 | 1,569.8 | 3.04× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 9 | 31,100.0 | 10,233.4 | 3.04× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 4,097 × 9 | 31,100.0 | 10,233.3 | 3.04× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 684.0 | 225.0 | 3.04× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 24,587.5 | 8,087.5 | 3.04× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 35,661.0 | 11,726.5 | 3.04× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 35,608.5 | 11,707.0 | 3.04× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,650.0 | 3,500.0 | 3.04× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 846.5 | 278.1 | 3.04× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,753.5 | 4,515.2 | 3.05× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 594.0 | 195.0 | 3.05× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,938.0 | 636.0 | 3.05× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 2,325.0 | 762.5 | 3.05× faster |
| inner | 1,024 elements | 945.5 | 310.0 | 3.05× faster |
| searchsorted | 3 elements | 596.5 | 195.5 | 3.05× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 2,212.5 | 725.0 | 3.05× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 693.5 | 227.3 | 3.05× faster |
| Contour: add row in-place | 48 × 2, float64 | 610.5 | 200.0 | 3.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,500.0 | 1,800.0 | 3.06× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 614.8 | 201.2 | 3.06× faster |
| Output reuse: clip | 512 × 3, float64 | 2,230.2 | 729.5 | 3.06× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,732.8 | 566.7 | 3.06× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 91,200.0 | 29,800.0 | 3.06× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 618.7 | 202.0 | 3.06× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 4,097 × 3 × 9 | 91,200.0 | 29,766.6 | 3.06× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 20,087.5 | 6,550.0 | 3.07× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 24,812.5 | 8,087.5 | 3.07× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,808.5 | 1,567.0 | 3.07× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 9 | 31,100.0 | 10,133.3 | 3.07× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 4,097 × 9 | 31,100.0 | 10,133.3 | 3.07× faster |
| copy | 3 elements | 314.7 | 102.5 | 3.07× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,956.0 | 1,612.3 | 3.07× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 808,066.7 | 262,600.0 | 3.08× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 5,627.5 | 1,828.0 | 3.08× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 91,233.4 | 29,633.3 | 3.08× faster |
| Contour: multiply integer tuple | 32 × 3, float64 | 974.5 | 316.5 | 3.08× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,944.0 | 631.0 | 3.08× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,818.0 | 4,484.8 | 3.08× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 24,687.5 | 8,012.5 | 3.08× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,965.0 | 1,611.2 | 3.08× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,550.0 | 1,800.0 | 3.08× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 609.8 | 197.7 | 3.08× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,828.5 | 4,482.0 | 3.09× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 4,097 × 3 × 9 | 91,433.4 | 29,633.3 | 3.09× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 41,893.5 | 13,574.0 | 3.09× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,738.3 | 4,450.0 | 3.09× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 83,800.0 | 27,133.3 | 3.09× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 41,663.5 | 13,485.0 | 3.09× faster |
| Arguments: take clip | 8 × 3, float64 | 684.5 | 221.5 | 3.09× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 660,933.4 | 213,833.4 | 3.09× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 690.6 | 223.4 | 3.09× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 620.7 | 200.8 | 3.09× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,750.0 | 3,800.0 | 3.09× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 19,550.0 | 6,312.5 | 3.10× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,961.4 | 956.1 | 3.10× faster |
| Arguments: eye dtype | 512 × 3, int64 | 930.0 | 300.0 | 3.10× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 930.0 | 300.0 | 3.10× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,170.0 | 700.0 | 3.10× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,005.5 | 324.2 | 3.10× faster |
| flip | 1,024 elements | 349.0 | 112.5 | 3.10× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, int64 | 3,048.0 | 982.0 | 3.10× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 802,240.0 | 258,460.0 | 3.10× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 512 × 17 | 5,109.1 | 1,645.5 | 3.10× faster |
| logical and: int64 / float scalar | 576 elements | 1,093.0 | 352.0 | 3.11× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,800.1 | 3,800.0 | 3.11× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,336,820.0 | 1,074,460.0 | 3.11× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 8,183.3 | 2,633.3 | 3.11× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 19,637.5 | 6,312.5 | 3.11× faster |
| Contour: multiply integer tuple | 31 × 3, float64 | 980.5 | 315.0 | 3.11× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 19,700.0 | 6,325.0 | 3.11× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 4,097 × 3 × 9 | 92,333.3 | 29,633.4 | 3.12× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 512 × 3 × 9 | 12,514.3 | 4,014.3 | 3.12× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 4,912.5 | 1,575.0 | 3.12× faster |
| random.rand | 3 elements | 418.2 | 134.0 | 3.12× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,933.0 | 619.0 | 3.12× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 3,019.0 | 966.7 | 3.12× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 674.2 | 215.6 | 3.13× faster |
| Arguments: reshape copy | 8 × 3, float64 | 684.0 | 218.7 | 3.13× faster |
| Contour: multiply integer tuple | 48 × 2, float64 | 985.0 | 315.0 | 3.13× faster |
| 2D vector cross product | pre-existing rows | 298.0 | 95.3 | 3.13× faster |
| Contour: multiply integer tuple | 40 × 2, float64 | 967.5 | 309.0 | 3.13× faster |
| flip | 3 elements | 352.3 | 112.5 | 3.13× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 4,097 × 3 × 9 | 92,800.0 | 29,633.4 | 3.13× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,037.5 | 1,608.3 | 3.13× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 619.1 | 197.7 | 3.13× faster |
| trace | 32 × 32 | 719.2 | 229.5 | 3.13× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,821,680.0 | 581,200.0 | 3.13× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,170.0 | 1,010.5 | 3.14× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 32,100.0 | 10,220.0 | 3.14× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 12,657.1 | 4,028.6 | 3.14× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 2,992.3 | 952.3 | 3.14× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,603,560.0 | 828,580.0 | 3.14× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 56,666.6 | 18,033.4 | 3.14× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 57,353.2 | 18,251.8 | 3.14× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,611,840.0 | 830,400.0 | 3.15× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,114,140.0 | 353,820.0 | 3.15× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,630.0 | 835.0 | 3.15× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 2,950.9 | 936.8 | 3.15× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,205.0 | 700.0 | 3.15× faster |
| Contour: multiply row | 32 × 3, float64 | 619.0 | 196.5 | 3.15× faster |
| Contour: multiply integer tuple | 47 × 2, float64 | 992.5 | 315.0 | 3.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 2,163.3 | 686.3 | 3.15× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,745.0 | 4,995.0 | 3.15× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 92,700.0 | 29,400.0 | 3.15× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,300,260.0 | 1,046,040.0 | 3.16× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,373.0 | 1,701.5 | 3.16× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 30,583.5 | 9,683.5 | 3.16× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 179,266.6 | 56,733.3 | 3.16× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 671.5 | 212.5 | 3.16× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,312,500.0 | 1,048,120.0 | 3.16× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 273,660.0 | 86,580.0 | 3.16× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 30,628.0 | 9,688.0 | 3.16× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 274,340.0 | 86,740.0 | 3.16× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 270,733.3 | 85,566.7 | 3.16× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 2,966.2 | 936.9 | 3.17× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 4,097 × 9 | 31,666.7 | 10,000.0 | 3.17× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 4,097 × 3 × 9 | 92,366.7 | 29,166.7 | 3.17× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,881.0 | 1,540.5 | 3.17× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 4,097 × 9 | 31,800.0 | 10,033.3 | 3.17× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,940.0 | 612.0 | 3.17× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 7,961.9 | 2,509.5 | 3.17× faster |
| squared length | 1,024 elements | 848.9 | 267.6 | 3.17× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 512 × 3 × 9 | 12,785.7 | 4,028.6 | 3.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,335.9 | 4,516.8 | 3.17× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 7,966.7 | 2,509.5 | 3.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,327.7 | 4,511.7 | 3.18× faster |
| trace | 1 × 3 | 726.5 | 228.8 | 3.18× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,917.8 | 1,546.8 | 3.18× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 56,700.0 | 17,833.4 | 3.18× faster |
| Contour: multiply integer tuple | 36 × 2, float64 | 964.0 | 303.0 | 3.18× faster |
| Output reuse: fmax | 8 × 3, float64 | 340.0 | 106.7 | 3.19× faster |
| Output reuse: copysign | 8 × 3, float64 | 331.2 | 104.0 | 3.19× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 604.7 | 189.8 | 3.19× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 12,514.3 | 3,928.6 | 3.19× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 12,657.1 | 3,971.5 | 3.19× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,020.0 | 320.0 | 3.19× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 6,683.5 | 2,096.5 | 3.19× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 3,198.5 | 1,003.1 | 3.19× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 3,043.1 | 953.8 | 3.19× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 2,964.6 | 929.2 | 3.19× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,104.8 | 1,600.0 | 3.19× faster |
| Output reuse: fmin | 8 × 3, float64 | 339.0 | 106.2 | 3.19× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 56,800.0 | 17,800.0 | 3.19× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 8,009.5 | 2,509.5 | 3.19× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 785.7 | 246.0 | 3.19× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 56,966.7 | 17,833.4 | 3.19× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 4,097 × 3 × 9 | 92,533.3 | 28,966.7 | 3.19× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 12,642.9 | 3,957.2 | 3.19× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,983.0 | 620.0 | 3.20× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,133.3 | 1,604.8 | 3.20× faster |
| vecdot | 3 elements | 461.5 | 144.3 | 3.20× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,188.0 | 683.7 | 3.20× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,965.0 | 614.0 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 800.0 | 249.9 | 3.20× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 2,984.6 | 932.3 | 3.20× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,577.5 | 1,429.5 | 3.20× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 2,666.8 | 832.4 | 3.20× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,287.5 | 4,459.4 | 3.20× faster |
| Output reuse: any | 512 × 3, float64 | 4,290.2 | 1,338.5 | 3.21× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 787.0 | 245.5 | 3.21× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 3,087.7 | 963.1 | 3.21× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 12,414.3 | 3,871.4 | 3.21× faster |
| logical and: int64 / int scalar first | 576 elements | 1,133.8 | 353.5 | 3.21× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 19,041.0 | 5,936.5 | 3.21× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,766.7 | 862.5 | 3.21× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 8,204.8 | 2,557.1 | 3.21× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 8,075.0 | 2,516.7 | 3.21× faster |
| Output reuse: maximum | 8 × 3, float64 | 341.7 | 106.5 | 3.21× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 8,009.5 | 2,495.2 | 3.21× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,154.0 | 359.5 | 3.21× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 3,027.7 | 943.1 | 3.21× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 8,057.1 | 2,509.5 | 3.21× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 4,097 × 9 | 31,366.6 | 9,766.6 | 3.21× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,123.8 | 1,595.2 | 3.21× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 609.8 | 189.8 | 3.21× faster |
| Contour: multiply row | 31 × 3, float64 | 626.5 | 195.0 | 3.21× faster |
| integer operator.greater equal | 3 elements, int64 | 268.1 | 83.4 | 3.21× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 19,562.5 | 6,087.5 | 3.21× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,157.1 | 1,604.8 | 3.21× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,157.1 | 1,604.8 | 3.21× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 31,500.0 | 9,800.0 | 3.21× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 8,854.5 | 2,754.6 | 3.21× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 2,388.0 | 742.5 | 3.22× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,147.6 | 1,600.0 | 3.22× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,143.3 | 355.2 | 3.22× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 322,200.0 | 100,066.7 | 3.22× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,343,800.0 | 1,037,860.0 | 3.22× faster |
| unique: return counts | 512 elements | 7,235.0 | 2,245.0 | 3.22× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 295,767.5 | 91,767.7 | 3.22× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 92,500.0 | 28,699.9 | 3.22× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 8,091.7 | 2,508.3 | 3.23× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 3,172.3 | 983.1 | 3.23× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 3,183.1 | 986.2 | 3.23× faster |
| Output reuse: divide | 8 × 3, float64 | 331.7 | 102.7 | 3.23× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 19,169.0 | 5,935.5 | 3.23× faster |
| Output reuse: minimum | 8 × 3, float64 | 340.7 | 105.5 | 3.23× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,591.0 | 1,421.0 | 3.23× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 8,900.0 | 2,754.5 | 3.23× faster |
| around | 1,024 elements | 879.3 | 272.0 | 3.23× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 92,933.3 | 28,733.3 | 3.23× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,190.5 | 1,604.8 | 3.23× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 8,071.4 | 2,495.2 | 3.23× faster |
| integer operator.less equal | 3 elements, int64 | 267.9 | 82.8 | 3.24× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 4,097 × 9 | 31,500.0 | 9,733.3 | 3.24× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,195.2 | 1,604.8 | 3.24× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 607.0 | 187.5 | 3.24× faster |
| Output reuse: multiply | 8 × 3, float64 | 340.0 | 105.0 | 3.24× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 3,158.5 | 975.4 | 3.24× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 512 × 17 | 8,890.9 | 2,745.5 | 3.24× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 15,816.7 | 4,883.4 | 3.24× faster |
| integer operator.equal | 3 elements, int64 | 266.7 | 82.4 | 3.24× faster |
| Contour: multiply row | 36 × 2, float64 | 623.5 | 192.5 | 3.24× faster |
| Contour: multiply row | 47 × 2, float64 | 656.0 | 202.5 | 3.24× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,928.0 | 595.0 | 3.24× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 15,883.3 | 4,900.0 | 3.24× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,794.8 | 553.6 | 3.24× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 15,833.3 | 4,883.4 | 3.24× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 512 × 17 | 8,872.7 | 2,736.4 | 3.24× faster |
| logical and: int64 / int scalar | 576 elements | 1,132.7 | 349.3 | 3.24× faster |
| Output reuse: add | 8 × 3, float64 | 339.7 | 104.7 | 3.24× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 31,900.0 | 9,833.3 | 3.24× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 603.5 | 185.9 | 3.25× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 19,637.5 | 6,050.0 | 3.25× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 3,046.2 | 938.5 | 3.25× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 990.0 | 305.0 | 3.25× faster |
| Contour: multiply row | 40 × 2, float64 | 639.5 | 197.0 | 3.25× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 8,223.8 | 2,533.3 | 3.25× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 329,402.2 | 101,452.7 | 3.25× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 15,966.7 | 4,916.6 | 3.25× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 56,733.3 | 17,466.7 | 3.25× faster |
| integer operator.not equal | 3 elements, int64 | 267.6 | 82.4 | 3.25× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,491.3 | 459.0 | 3.25× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 15,866.7 | 4,883.4 | 3.25× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 15,866.7 | 4,883.3 | 3.25× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 298,316.7 | 91,751.5 | 3.25× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 512 × 17 | 8,809.1 | 2,709.1 | 3.25× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 15,883.4 | 4,883.3 | 3.25× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 2,468.7 | 758.7 | 3.25× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 512 × 17 | 8,845.4 | 2,718.2 | 3.25× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 3,030.8 | 930.8 | 3.26× faster |
| integer operator.greater | 3 elements, int64 | 270.1 | 82.9 | 3.26× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 92,666.7 | 28,433.4 | 3.26× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 15,916.7 | 4,883.4 | 3.26× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 57,066.7 | 17,500.0 | 3.26× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 3,066.2 | 940.0 | 3.26× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 19,700.0 | 6,037.5 | 3.26× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 56,833.3 | 17,400.1 | 3.27× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 31,366.7 | 9,600.0 | 3.27× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 512 × 3 × 9 | 12,842.8 | 3,928.6 | 3.27× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 664.1 | 203.1 | 3.27× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 19,875.0 | 6,075.0 | 3.27× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 331,709.3 | 101,369.0 | 3.27× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 609.8 | 186.3 | 3.27× faster |
| Output reuse: subtract | 8 × 3, float64 | 338.7 | 103.5 | 3.27× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 660.9 | 201.6 | 3.28× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 3,060.0 | 932.3 | 3.28× faster |
| normalize | 1,024 elements | 1,907.9 | 581.2 | 3.28× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,329.2 | 709.2 | 3.28× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,799.0 | 547.4 | 3.29× faster |
| Arguments: take wrap | 8 × 3, float64 | 708.2 | 215.5 | 3.29× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 31,566.6 | 9,600.1 | 3.29× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 447,315.3 | 135,966.2 | 3.29× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 57,733.4 | 17,533.3 | 3.29× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 3,092.3 | 938.5 | 3.30× faster |
| Arguments: astype dtype | 512 × 3, float64 | 890.0 | 270.0 | 3.30× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 613.3 | 185.9 | 3.30× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 13,172.7 | 3,990.9 | 3.30× faster |
| integer operator.less | 3 elements, int64 | 274.5 | 83.1 | 3.30× faster |
| matmul | 1,024 elements | 900.3 | 272.5 | 3.30× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 303,618.8 | 91,892.8 | 3.30× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,383.3 | 4,649.5 | 3.31× faster |
| Contour: multiply row | 48 × 2, float64 | 675.0 | 204.0 | 3.31× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 22,195.0 | 6,704.5 | 3.31× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,840.4 | 857.9 | 3.31× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 707.4 | 213.3 | 3.32× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 6,897.0 | 2,078.5 | 3.32× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,302.7 | 1,596.9 | 3.32× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 22,283.0 | 6,706.0 | 3.32× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 709.4 | 213.3 | 3.33× faster |
| Output reuse: floor divide | 8 × 3, float64 | 551.5 | 165.8 | 3.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,310.5 | 1,595.3 | 3.33× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 346,325.0 | 103,984.5 | 3.33× faster |
| Contour: flatnonzero sparse | 16,384 elements | 3,691.7 | 1,108.3 | 3.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 3,700.0 | 1,110.0 | 3.33× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 74,600.0 | 22,366.7 | 3.34× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,012.0 | 603.0 | 3.34× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 1,985.2 | 594.3 | 3.34× faster |
| Output reuse: remainder | 8 × 3, float64 | 554.3 | 165.7 | 3.34× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 2,089.5 | 624.8 | 3.34× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,789.7 | 535.0 | 3.34× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,840.4 | 849.1 | 3.35× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 698.0 | 208.6 | 3.35× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 16,554.5 | 4,944.5 | 3.35× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 74,700.0 | 22,300.0 | 3.35× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 4,625.0 | 1,379.2 | 3.35× faster |
| cumprod | 1,024 elements | 4,264.7 | 1,271.4 | 3.35× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 661.7 | 197.3 | 3.35× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,749.9 | 3,799.8 | 3.36× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 40,500.0 | 12,066.7 | 3.36× faster |
| Array method: max | 3 elements | 373.1 | 111.1 | 3.36× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 74,166.6 | 22,066.6 | 3.36× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 13,628.5 | 4,052.7 | 3.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,157.0 | 641.4 | 3.36× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 16,615.5 | 4,934.0 | 3.37× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,891.7 | 858.3 | 3.37× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,191.2 | 947.0 | 3.37× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 74,366.7 | 22,066.7 | 3.37× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 684.8 | 203.1 | 3.37× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 74,400.0 | 22,066.6 | 3.37× faster |
| operator.matmul | 1,024 elements | 923.0 | 273.8 | 3.37× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 74,533.4 | 22,100.1 | 3.37× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 666.8 | 197.7 | 3.37× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,035.0 | 306.8 | 3.37× faster |
| Array protocol: iter | 1,024 int64 elements | 18,185.0 | 5,388.7 | 3.37× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,859.7 | 847.4 | 3.37× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 675.4 | 200.0 | 3.38× faster |
| ptp | 1,024 elements | 1,618.0 | 478.7 | 3.38× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 4,662.5 | 1,379.2 | 3.38× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 4,650.0 | 1,375.0 | 3.38× faster |
| interp.unordered | 1,024 elements | 50,845.8 | 15,024.3 | 3.38× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 512 × 8 | 4,654.2 | 1,375.0 | 3.38× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 320,188.5 | 94,587.5 | 3.39× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 439.1 | 129.7 | 3.39× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 685.5 | 202.3 | 3.39× faster |
| clip | 1,024 elements | 1,938.5 | 572.1 | 3.39× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 13,653.1 | 4,029.3 | 3.39× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,420.0 | 3,960.0 | 3.39× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 102,280.0 | 30,180.0 | 3.39× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,937.3 | 866.2 | 3.39× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 542.6 | 160.0 | 3.39× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 439.8 | 129.7 | 3.39× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 4,679.2 | 1,379.2 | 3.39× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,154.7 | 634.8 | 3.39× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 19,793.0 | 5,830.5 | 3.39× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 40,633.3 | 11,966.6 | 3.40× faster |
| Array protocol: reversed | 1,024 int64 elements | 18,571.0 | 5,469.0 | 3.40× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 4,670.8 | 1,375.0 | 3.40× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 440.6 | 129.7 | 3.40× faster |
| interp.unordered | 3 elements | 633.0 | 186.2 | 3.40× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,160.9 | 635.5 | 3.40× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.1 | 499.9 | 3.40× faster |
| interp | 3 elements | 636.7 | 187.0 | 3.41× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 19,789.5 | 5,811.0 | 3.41× faster |
| Contour: add tuple in-place | 32 × 3, float64 | 773.5 | 227.0 | 3.41× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 442.2 | 129.7 | 3.41× faster |
| column stack | 1,024 elements | 2,302.0 | 674.7 | 3.41× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,708.3 | 1,379.2 | 3.41× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 451,660.0 | 132,260.0 | 3.41× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 421.8 | 123.5 | 3.41× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 669.9 | 196.1 | 3.42× faster |
| round | 1,024 elements | 824.3 | 241.0 | 3.42× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 2,140.7 | 626.0 | 3.42× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 2,939.7 | 859.5 | 3.42× faster |
| Array method: sum | 3 elements | 381.0 | 111.4 | 3.42× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 1,325,760.0 | 387,500.0 | 3.42× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,570.5 | 458.5 | 3.43× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,725.0 | 1,379.2 | 3.43× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 28,371.0 | 8,278.5 | 3.43× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 2,166.8 | 632.0 | 3.43× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 699.9 | 3.43× faster |
| 2D reflected subtraction | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 699.9 | 3.43× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 699.9 | 3.43× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 699.9 | 3.43× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 3,775.0 | 1,100.0 | 3.43× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 202,079.5 | 58,828.0 | 3.44× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,668.0 | 3,977.7 | 3.44× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,676.2 | 3,979.7 | 3.44× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 24,000.0 | 6,975.0 | 3.44× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 202,646.7 | 58,881.2 | 3.44× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 2,240.5 | 650.8 | 3.44× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 271,800.0 | 78,900.0 | 3.44× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,495.0 | 1,595.0 | 3.45× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 664.8 | 193.0 | 3.45× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 4,895.8 | 1,420.8 | 3.45× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,827.2 | 530.3 | 3.45× faster |
| Contour: flatnonzero sparse | 10,000 elements | 2,585.0 | 750.0 | 3.45× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,100.0 | 3,799.9 | 3.45× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,000.0 | 1,160.0 | 3.45× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 328,603.8 | 95,274.2 | 3.45× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,091.2 | 896.3 | 3.45× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 7,167.5 | 2,078.0 | 3.45× faster |
| Contour: add tuple in-place | 31 × 3, float64 | 785.0 | 227.5 | 3.45× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 442.2 | 128.1 | 3.45× faster |
| rollaxis | 16 × 64 | 509.3 | 147.5 | 3.45× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,099.0 | 897.3 | 3.45× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,314.8 | 959.0 | 3.46× faster |
| Array method: min | 3 elements | 384.0 | 111.0 | 3.46× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 512 × 17 | 5,127.3 | 1,481.8 | 3.46× faster |
| Output reuse: all | 512 × 3, float64 | 4,653.0 | 1,344.7 | 3.46× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 23,962.5 | 6,925.0 | 3.46× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 203,506.2 | 58,798.0 | 3.46× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 203,296.2 | 58,703.0 | 3.46× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,328.3 | 960.5 | 3.47× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 4,939.5 | 1,425.0 | 3.47× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,731.0 | 1,076.3 | 3.47× faster |
| diag | 3 elements | 740.5 | 213.5 | 3.47× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 24,237.5 | 6,987.5 | 3.47× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 660.2 | 190.2 | 3.47× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 35,400.0 | 10,200.0 | 3.47× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,850.0 | 3,699.9 | 3.47× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 656.6 | 189.1 | 3.47× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,210.3 | 348.5 | 3.47× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,199.9 | 3,799.9 | 3.47× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 23,637.5 | 6,800.0 | 3.48× faster |
| Contour: add tuple in-place | 48 × 2, float64 | 786.5 | 226.0 | 3.48× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,468.0 | 4,729.5 | 3.48× faster |
| Contour: add tuple in-place | 36 × 2, float64 | 763.0 | 219.0 | 3.48× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 216,975.2 | 62,276.3 | 3.48× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 23,650.0 | 6,787.5 | 3.48× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 443.7 | 127.3 | 3.48× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,481.0 | 3,581.5 | 3.48× faster |
| Contour: add tuple in-place | 47 × 2, float64 | 793.0 | 227.5 | 3.49× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 56,933.3 | 16,333.3 | 3.49× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 583.0 | 167.2 | 3.49× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,181.3 | 912.0 | 3.49× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 23,862.5 | 6,837.5 | 3.49× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,658.5 | 3,627.0 | 3.49× faster |
| Contour: add tuple in-place | 40 × 2, float64 | 768.0 | 220.0 | 3.49× faster |
| rollaxis | 1 × 3 | 513.5 | 147.0 | 3.49× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 19,475.0 | 5,575.0 | 3.49× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,766.7 | 791.7 | 3.49× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 13,882.8 | 3,970.3 | 3.50× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 23,825.0 | 6,812.5 | 3.50× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,795.9 | 513.4 | 3.50× faster |
| in-place right shift | 1,024 elements | 700.1 | 200.0 | 3.50× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 19,525.0 | 5,575.0 | 3.50× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 520.8 | 148.7 | 3.50× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,795.9 | 512.4 | 3.51× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,738.3 | 1,065.7 | 3.51× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,917.5 | 831.6 | 3.51× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 19,562.5 | 5,575.0 | 3.51× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 19,575.0 | 5,575.0 | 3.51× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 529.3 | 150.8 | 3.51× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 516.2 | 147.0 | 3.51× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,825.0 | 804.2 | 3.51× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 519.0 | 147.6 | 3.52× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 19,787.5 | 5,625.0 | 3.52× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,202.3 | 909.8 | 3.52× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 19,800.0 | 5,625.0 | 3.52× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 7,928.6 | 2,252.4 | 3.52× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 19,625.0 | 5,575.0 | 3.52× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 7,895.2 | 2,242.9 | 3.52× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 56,800.0 | 16,133.3 | 3.52× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,839.6 | 806.2 | 3.52× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,462.8 | 699.2 | 3.52× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,825.0 | 802.1 | 3.52× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,825.0 | 802.1 | 3.52× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 655.1 | 185.9 | 3.52× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 342,197.5 | 97,112.0 | 3.52× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,733.3 | 16,100.0 | 3.52× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 19,650.0 | 5,575.0 | 3.52× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 136,766.7 | 38,800.0 | 3.52× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 56,900.0 | 16,133.3 | 3.53× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 664.1 | 188.3 | 3.53× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 664.1 | 188.3 | 3.53× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,833.3 | 16,100.0 | 3.53× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 7,985.7 | 2,261.9 | 3.53× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 324,333.3 | 91,800.0 | 3.53× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,499.9 | 3.53× faster |
| Output reuse: take | 8 × 3, float64 | 1,007.2 | 285.0 | 3.53× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,473.8 | 416.9 | 3.54× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,843.7 | 804.2 | 3.54× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 7,047.0 | 1,991.5 | 3.54× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 4,925.0 | 1,391.7 | 3.54× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 6,237.5 | 1,762.5 | 3.54× faster |
| 2D vector addition | indexed row, tuple as left operand | 524.5 | 148.1 | 3.54× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 525.1 | 148.3 | 3.54× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 8,147.6 | 2,300.0 | 3.54× faster |
| 2D vector addition | indexed row, tuple as right operand | 519.0 | 146.5 | 3.54× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 5,280.0 | 1,490.0 | 3.54× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,367,800.0 | 949,780.0 | 3.55× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,186.3 | 898.5 | 3.55× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,182.5 | 897.2 | 3.55× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 7,990.5 | 2,252.4 | 3.55× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 12,063.7 | 3,400.0 | 3.55× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 12,100.0 | 3,409.1 | 3.55× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 8,033.3 | 2,261.9 | 3.55× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 339,716.5 | 95,640.7 | 3.55× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,841.7 | 800.0 | 3.55× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 13,944.9 | 3,925.8 | 3.55× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 522.8 | 147.1 | 3.55× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 24,187.5 | 6,800.0 | 3.56× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,724.0 | 1,328.0 | 3.56× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,883.3 | 810.4 | 3.56× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 533.9 | 150.0 | 3.56× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 81,500.0 | 22,900.1 | 3.56× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 521.1 | 146.3 | 3.56× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,872.9 | 806.2 | 3.56× faster |
| linalg.norm | 1,024 elements | 1,221.4 | 342.6 | 3.57× faster |
| Contour: bound column add | 40 × 2, float64 | 337.0 | 94.5 | 3.57× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 24,400.0 | 6,837.5 | 3.57× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 11,909.1 | 3,336.4 | 3.57× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 81,766.6 | 22,900.0 | 3.57× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 11,881.8 | 3,327.3 | 3.57× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 8,247.6 | 2,309.5 | 3.57× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,999.9 | 4,200.0 | 3.57× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 8,095.2 | 2,266.7 | 3.57× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 8,100.0 | 2,266.7 | 3.57× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 11,927.3 | 3,336.4 | 3.57× faster |
| 3D vector addition | indexed row, tuple as left operand | 544.7 | 152.3 | 3.58× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,642.3 | 1,018.0 | 3.58× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,900.0 | 15,899.9 | 3.58× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 24,425.0 | 6,825.0 | 3.58× faster |
| Contour: multiply float tuple | 48 × 2, float64 | 834.0 | 233.0 | 3.58× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 691.0 | 193.0 | 3.58× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,744.0 | 1,045.5 | 3.58× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 278.5 | 77.7 | 3.58× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,336.9 | 652.3 | 3.58× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 12,018.2 | 3,354.5 | 3.58× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 691.4 | 193.0 | 3.58× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,733.3 | 15,833.3 | 3.58× faster |
| Contour: multiply float tuple | 40 × 2, float64 | 812.0 | 226.5 | 3.58× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 56,900.0 | 15,866.7 | 3.59× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,450.0 | 3.59× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,733.0 | 1,319.2 | 3.59× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,237.1 | 623.4 | 3.59× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 40,333.3 | 11,233.3 | 3.59× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 547.9 | 152.5 | 3.59× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,264.3 | 351.8 | 3.59× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,069.7 | 297.5 | 3.60× faster |
| 3D vector addition | indexed row, tuple as right operand | 540.2 | 150.2 | 3.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,149.6 | 875.8 | 3.60× faster |
| Contour: multiply float tuple | 32 × 3, float64 | 817.0 | 227.0 | 3.60× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,312.1 | 3,975.8 | 3.60× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 112,853.5 | 31,347.8 | 3.60× faster |
| eye | 32 × 32 | 1,003.0 | 278.5 | 3.60× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,106.8 | 862.2 | 3.60× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,659.2 | 1,015.2 | 3.60× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,109.7 | 862.7 | 3.60× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,755.5 | 1,041.7 | 3.60× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 4,738.1 | 1,314.3 | 3.61× faster |
| Contour: multiply float tuple | 47 × 2, float64 | 836.5 | 232.0 | 3.61× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,893.8 | 802.1 | 3.61× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 111,868.7 | 30,981.7 | 3.61× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,337.7 | 924.3 | 3.61× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 40,333.3 | 11,166.6 | 3.61× faster |
| Contour: multiply float tuple | 36 × 2, float64 | 804.0 | 222.5 | 3.61× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 40,366.7 | 11,166.6 | 3.61× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 166,966.7 | 46,166.7 | 3.62× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,333.5 | 921.0 | 3.62× faster |
| Arguments: full like array fill | 8 × 3, float64 | 590.0 | 163.0 | 3.62× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,121.1 | 586.0 | 3.62× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 40,433.4 | 11,166.7 | 3.62× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 8,000.0 | 2,208.3 | 3.62× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,811.3 | 500.0 | 3.62× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 40,466.7 | 11,166.7 | 3.62× faster |
| Contour: multiply float tuple | 31 × 3, float64 | 823.0 | 227.0 | 3.63× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 40,500.0 | 11,166.6 | 3.63× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 547.6 | 150.8 | 3.63× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 7,991.7 | 2,200.0 | 3.63× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 546.2 | 150.2 | 3.64× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,248.5 | 5,013.0 | 3.64× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,324.6 | 3,933.6 | 3.64× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 83,799.9 | 22,999.9 | 3.64× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,200.0 | 1,699.9 | 3.65× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,906.5 | 2,714.7 | 3.65× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,906.8 | 2,714.8 | 3.65× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 14,881.0 | 4,076.0 | 3.65× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 2,301.7 | 630.2 | 3.65× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 4,804.8 | 1,314.3 | 3.66× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,729.2 | 472.9 | 3.66× faster |
| Arguments: interp boundaries | 8 elements | 978.5 | 267.5 | 3.66× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,122.8 | 578.9 | 3.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| array equal | 3 elements | 921.5 | 251.2 | 3.67× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 6,447.5 | 1,754.0 | 3.68× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 280.0 | 3.68× faster |
| distance | 1,024 elements | 1,808.2 | 491.3 | 3.68× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 4,995.2 | 1,357.1 | 3.68× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 512 × 9 | 4,771.4 | 1,295.2 | 3.68× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,444.5 | 663.3 | 3.69× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 6,524.5 | 1,769.0 | 3.69× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,309,900.0 | 896,140.0 | 3.69× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,079.8 | 1,915.7 | 3.70× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 3,009.5 | 814.3 | 3.70× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,693.2 | 1,269.2 | 3.70× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,156.6 | 853.5 | 3.70× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 2,018.2 | 545.5 | 3.70× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 372,645.5 | 100,667.5 | 3.70× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,201.5 | 864.5 | 3.70× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 4,838.1 | 1,304.8 | 3.71× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 4,857.1 | 1,309.5 | 3.71× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,877.1 | 775.0 | 3.71× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 1,890.9 | 509.1 | 3.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,431.3 | 923.5 | 3.72× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 35,066.7 | 9,433.4 | 3.72× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 659.8 | 177.3 | 3.72× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 35,100.0 | 9,433.3 | 3.72× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,082.0 | 828.3 | 3.72× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,803.1 | 484.5 | 3.72× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 270,633.3 | 72,700.0 | 3.72× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 192,460.0 | 51,700.0 | 3.72× faster |
| argsort | 3 elements, non-monotonic | 749.5 | 201.3 | 3.72× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 35,133.4 | 9,433.4 | 3.72× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 35,133.4 | 9,433.4 | 3.72× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 35,133.3 | 9,433.3 | 3.72× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 35,133.4 | 9,433.3 | 3.72× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 35,166.7 | 9,433.4 | 3.73× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 18,350.0 | 4,920.0 | 3.73× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,754.5 | 1,274.7 | 3.73× faster |
| flatnonzero | 3 elements | 716.0 | 191.8 | 3.73× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 35,100.0 | 9,400.0 | 3.73× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,708.0 | 1,260.5 | 3.74× faster |
| Array protocol: contains | 1,024 int64 elements | 1,121.6 | 300.0 | 3.74× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,742.2 | 1,267.8 | 3.74× faster |
| Output reuse: sum | 512 × 3, float64 | 4,045.5 | 1,080.8 | 3.74× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 6,586.5 | 1,759.5 | 3.74× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 5,033.3 | 1,342.9 | 3.75× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,999.9 | 4,000.0 | 3.75× faster |
| in-place bitwise or | 1,024 elements | 750.1 | 200.0 | 3.75× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,194.0 | 851.5 | 3.75× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 4,895.2 | 1,304.8 | 3.75× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,001,420.0 | 266,864.8 | 3.75× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,846.9 | 758.6 | 3.75× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,400.1 | 4,099.9 | 3.76× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,457.7 | 920.5 | 3.76× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,844.1 | 757.0 | 3.76× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 7,051.5 | 1,874.0 | 3.76× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,348.5 | 889.8 | 3.76× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,540.0 | 940.0 | 3.77× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,581.6 | 3,871.9 | 3.77× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,650.0 | 1,500.1 | 3.77× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,082.5 | 818.2 | 3.77× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 2,450.0 | 649.9 | 3.77× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 119,656.0 | 31,719.0 | 3.77× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,082.4 | 552.0 | 3.77× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,426.0 | 907.7 | 3.77× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 324,500.0 | 85,966.7 | 3.77× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 6,646.5 | 1,760.0 | 3.78× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 190,920.0 | 50,540.0 | 3.78× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,211.3 | 320.6 | 3.78× faster |
| Arguments: full array fill | 512 × 3, float64 | 1,890.0 | 500.0 | 3.78× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 1,909.0 | 505.0 | 3.78× faster |
| Array protocol: iter | 3 int64 elements | 380.4 | 100.6 | 3.78× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,332.3 | 616.9 | 3.78× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 189,094.2 | 50,012.7 | 3.78× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,312,580.0 | 875,940.0 | 3.78× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 189,384.7 | 50,051.7 | 3.78× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,083.5 | 814.5 | 3.79× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 189,263.8 | 49,974.8 | 3.79× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,087.5 | 814.8 | 3.79× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,079.7 | 812.5 | 3.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,469.2 | 915.0 | 3.79× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,333.8 | 615.4 | 3.79× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 10,135.0 | 2,670.0 | 3.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,014.1 | 530.5 | 3.80× faster |
| 2D vector subtraction | existing row, tuple as left operand | 420.2 | 110.7 | 3.80× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 189,409.0 | 49,844.0 | 3.80× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,088.0 | 812.3 | 3.80× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,883.3 | 758.3 | 3.80× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 199,590.0 | 52,488.5 | 3.80× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,176.8 | 835.3 | 3.80× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 10,155.0 | 2,670.0 | 3.80× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 542.0 | 142.5 | 3.80× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,182.3 | 836.2 | 3.81× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,768.3 | 990.0 | 3.81× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,806.2 | 474.2 | 3.81× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,026.2 | 531.3 | 3.81× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,793.8 | 470.1 | 3.82× faster |
| Array method: any | 3 elements | 744.3 | 195.0 | 3.82× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,534.7 | 52,541.3 | 3.82× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.1 | 550.1 | 3.82× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,845.3 | 744.9 | 3.82× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,774.7 | 52,556.8 | 3.82× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,845.3 | 744.5 | 3.82× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 120,051.2 | 31,400.5 | 3.82× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,300.0 | 4,000.0 | 3.82× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 606.6 | 158.6 | 3.83× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 380,166.7 | 99,366.7 | 3.83× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 192,680.0 | 50,360.0 | 3.83× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,799.0 | 470.1 | 3.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 607.0 | 158.6 | 3.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 601.2 | 157.0 | 3.83× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,929.0 | 1,286.8 | 3.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,840.6 | 741.4 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,299.9 | 600.0 | 3.83× faster |
| Arguments: diag offset | 512 × 3, float64 | 690.0 | 180.0 | 3.83× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 192,180.0 | 50,080.0 | 3.84× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,172.5 | 825.8 | 3.84× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,854.7 | 742.6 | 3.84× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 201,909.8 | 52,515.0 | 3.84× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,167.0 | 821.8 | 3.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,559.4 | 923.4 | 3.85× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,816.5 | 471.1 | 3.86× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,893.8 | 490.7 | 3.86× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 3,700.0 | 958.0 | 3.86× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 3,698.5 | 957.0 | 3.86× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 9,169.0 | 2,372.5 | 3.86× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,561,800.0 | 404,080.0 | 3.87× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 423.5 | 109.6 | 3.87× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,189.3 | 823.2 | 3.87× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,099.9 | 800.0 | 3.87× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,099.9 | 800.0 | 3.87× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 614.8 | 158.6 | 3.88× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 1,969.2 | 507.8 | 3.88× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,384,880.0 | 872,520.0 | 3.88× faster |
| Output reuse: right shift | 8 × 3, int64 | 397.3 | 102.2 | 3.89× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 414.2 | 106.5 | 3.89× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,255.0 | 580.0 | 3.89× faster |
| diff | 1,024 elements | 1,549.7 | 398.0 | 3.89× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,095.0 | 794.3 | 3.90× faster |
| coplanar: integer points | 10,000 elements | 65,767.7 | 16,865.3 | 3.90× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,183.5 | 816.0 | 3.90× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,902.7 | 1,512.5 | 3.90× faster |
| ix | 1,024 elements | 1,443.5 | 369.8 | 3.90× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 3,052,620.0 | 781,940.0 | 3.90× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 403.2 | 103.2 | 3.91× faster |
| broadcast arrays | 3 elements | 828.0 | 212.0 | 3.91× faster |
| Output reuse: left shift | 8 × 3, int64 | 408.2 | 104.5 | 3.91× faster |
| broadcast arrays | 1,024 elements | 827.3 | 211.8 | 3.91× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,869.3 | 990.3 | 3.91× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,299.9 | 1,100.1 | 3.91× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 1,100.1 | 3.91× faster |
| Contour: flatnonzero sparse | 4,096 elements | 1,522.9 | 389.6 | 3.91× faster |
| Output reuse: not equal | 8 × 3, float64 | 348.0 | 89.0 | 3.91× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 1,874.0 | 479.0 | 3.91× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 2,008.7 | 513.3 | 3.91× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 430.5 | 110.0 | 3.91× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 401.2 | 102.5 | 3.91× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,350.0 | 600.0 | 3.92× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 609.0 | 155.5 | 3.92× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,085.8 | 786.2 | 3.92× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,861.0 | 474.0 | 3.93× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 595.3 | 151.6 | 3.93× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 614.1 | 156.2 | 3.93× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 657.4 | 167.2 | 3.93× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 6,850.0 | 1,741.5 | 3.93× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 379,275.0 | 96,342.2 | 3.94× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 2,091.0 | 531.0 | 3.94× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,023.0 | 513.7 | 3.94× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,366.0 | 600.5 | 3.94× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,699.9 | 1,700.1 | 3.94× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,872.0 | 475.0 | 3.94× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 383,845.0 | 97,353.0 | 3.94× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 404.5 | 102.5 | 3.95× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,178.3 | 805.0 | 3.95× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 17,766.6 | 4,500.0 | 3.95× faster |
| 3D vector subtraction | existing row, tuple as left operand | 450.8 | 114.2 | 3.95× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 3,812.5 | 965.0 | 3.95× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 608.2 | 153.9 | 3.95× faster |
| 2D vector addition | existing row, tuple as left operand | 439.8 | 111.2 | 3.96× faster |
| 2D vector subtraction | existing row, tuple as right operand | 424.7 | 107.3 | 3.96× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,103.0 | 784.0 | 3.96× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 609.4 | 153.9 | 3.96× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 1,998.0 | 504.3 | 3.96× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,179.3 | 802.2 | 3.96× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 512 × 32 | 20,083.3 | 5,066.7 | 3.96× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 79,633.3 | 20,066.7 | 3.97× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,096.0 | 780.0 | 3.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,561.7 | 896.9 | 3.97× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,887.0 | 475.0 | 3.97× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,094.5 | 778.7 | 3.97× faster |
| Output reuse: equal | 8 × 3, float64 | 348.0 | 87.5 | 3.98× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 301,658.7 | 75,823.2 | 3.98× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 383,108.0 | 96,291.5 | 3.98× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 665.2 | 167.2 | 3.98× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 16,438.0 | 4,128.5 | 3.98× faster |
| ix | 3 elements | 1,442.2 | 362.1 | 3.98× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 300,000.2 | 75,312.5 | 3.98× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 450.7 | 113.1 | 3.98× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 603.9 | 151.6 | 3.98× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 2,216.7 | 556.2 | 3.99× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 428.5 | 107.4 | 3.99× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 79,533.3 | 19,933.3 | 3.99× faster |
| Output reuse: amin | 512 × 3, float64 | 9,275.7 | 2,324.7 | 3.99× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,964.2 | 1,244.0 | 3.99× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 3,818.5 | 956.5 | 3.99× faster |
| Output reuse: amax | 512 × 3, float64 | 9,264.2 | 2,319.5 | 3.99× faster |
| 2D vector addition | existing row, tuple as right operand | 430.7 | 107.8 | 3.99× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,927.2 | 1,233.0 | 4.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,088.3 | 522.3 | 4.00× faster |
| 3D vector subtraction | existing row, tuple as right operand | 443.9 | 111.0 | 4.00× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 3,836.0 | 959.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 800.0 | 200.0 | 4.00× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 800.0 | 200.0 | 4.00× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 800.0 | 200.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 200.0 | 4.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise xor | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,476.9 | 369.2 | 4.00× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 3,844.5 | 960.5 | 4.00× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 119,362.2 | 29,807.0 | 4.00× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,068.5 | 766.2 | 4.00× faster |
| Output reuse: less | 8 × 3, float64 | 349.5 | 87.3 | 4.01× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,670.8 | 416.7 | 4.01× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 36,633.3 | 9,133.3 | 4.01× faster |
| Arguments: interp period | 512 elements | 10,885.0 | 2,710.0 | 4.02× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 119,441.0 | 29,728.8 | 4.02× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,009.8 | 1,246.7 | 4.02× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 512 × 32 | 20,100.0 | 5,000.0 | 4.02× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 119,399.8 | 29,684.2 | 4.02× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 119,372.8 | 29,641.0 | 4.03× faster |
| Output reuse: greater equal | 8 × 3, float64 | 350.5 | 87.0 | 4.03× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 1,898.0 | 471.0 | 4.03× faster |
| 3D vector addition | existing row, tuple as left operand | 460.4 | 114.2 | 4.03× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 119,347.0 | 29,606.5 | 4.03× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 119,245.8 | 29,576.0 | 4.03× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,107.7 | 770.5 | 4.03× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,174.5 | 786.8 | 4.03× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 19,666.7 | 4,866.7 | 4.04× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,892.0 | 468.0 | 4.04× faster |
| argmax | 3 elements | 673.3 | 166.5 | 4.04× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,890.0 | 467.0 | 4.05× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 19,833.4 | 4,900.0 | 4.05× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 850.0 | 210.0 | 4.05× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,729.2 | 427.1 | 4.05× faster |
| Output reuse: less equal | 8 × 3, float64 | 351.5 | 86.8 | 4.05× faster |
| Output reuse: greater | 8 × 3, float64 | 350.8 | 86.5 | 4.05× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,717.5 | 423.3 | 4.06× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,375.5 | 44,195.5 | 4.06× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,691.7 | 416.7 | 4.06× faster |
| repeat | 3 elements | 588.0 | 144.8 | 4.06× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 458.9 | 112.9 | 4.06× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 23,412.5 | 5,762.5 | 4.06× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,458.7 | 44,154.5 | 4.06× faster |
| Array protocol: repr | 1,024 int64 elements | 15,778.0 | 3,881.6 | 4.06× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 188,502.2 | 46,364.0 | 4.07× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,192.7 | 785.3 | 4.07× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,907.0 | 469.0 | 4.07× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 135,700.0 | 33,366.6 | 4.07× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 2,011.7 | 494.5 | 4.07× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 2,947.7 | 724.6 | 4.07× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,192.8 | 784.8 | 4.07× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 68,099.9 | 16,733.4 | 4.07× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 36,633.3 | 9,000.0 | 4.07× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 448.6 | 110.2 | 4.07× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 82,399.9 | 20,233.4 | 4.07× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,000.1 | 2,699.9 | 4.07× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 188,097.5 | 46,162.0 | 4.07× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 19,833.3 | 4,866.6 | 4.08× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 17,800.0 | 4,366.7 | 4.08× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,768.7 | 46,053.0 | 4.08× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,189.5 | 781.7 | 4.08× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 6,703.5 | 1,643.0 | 4.08× faster |
| inner | 3 elements | 516.3 | 126.5 | 4.08× faster |
| nonzero | 1,024 elements | 2,942.5 | 721.0 | 4.08× faster |
| argmin | 3 elements | 666.5 | 163.2 | 4.08× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,900.0 | 1,199.9 | 4.08× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 188,030.5 | 46,040.5 | 4.08× faster |
| ptp | 3 elements | 1,388.7 | 340.0 | 4.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 1,991.4 | 487.5 | 4.08× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 135,366.6 | 33,133.3 | 4.09× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,630.2 | 888.2 | 4.09× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,330.0 | 570.0 | 4.09× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 179,682.0 | 43,890.7 | 4.09× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 2,947.7 | 720.0 | 4.09× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 2,949.2 | 720.0 | 4.10× faster |
| 3D vector addition | existing row, tuple as right operand | 459.2 | 112.1 | 4.10× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 19,466.7 | 4,750.0 | 4.10× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 7,106.5 | 1,733.5 | 4.10× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 68,433.3 | 16,666.6 | 4.11× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 331,833.3 | 80,800.0 | 4.11× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,705.7 | 415.2 | 4.11× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 179,625.0 | 43,692.3 | 4.11× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,100.0 | 2,699.9 | 4.11× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 2,947.7 | 716.9 | 4.11× faster |
| stack: rank 2, bool, column, axis=0 | 576 × 3 | 1,596.5 | 387.7 | 4.12× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 9,333.3 | 2,266.6 | 4.12× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 187,980.0 | 45,620.0 | 4.12× faster |
| Arguments: diag offset | 8 × 3, float64 | 671.8 | 163.0 | 4.12× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 861.7 | 209.0 | 4.12× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,696.3 | 411.2 | 4.12× faster |
| Output reuse: mean | 512 × 3, float64 | 5,172.0 | 1,253.5 | 4.13× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 25,995.0 | 6,299.5 | 4.13× faster |
| argmax | 1,024 elements | 1,195.5 | 289.5 | 4.13× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,683.5 | 407.5 | 4.13× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 204,429.0 | 49,440.8 | 4.13× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 60,355.2 | 14,596.3 | 4.13× faster |
| Arguments: eye dtype | 8 × 3, int64 | 730.0 | 176.5 | 4.14× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 2,137.0 | 516.5 | 4.14× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,078.1 | 502.0 | 4.14× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 2,068.0 | 499.3 | 4.14× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,069.0 | 6,292.0 | 4.14× faster |
| 2D reflected true division | 48 × 64 int64, reversed, scalar 17 | 2,899.9 | 699.9 | 4.14× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 204,696.3 | 49,396.0 | 4.14× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,653.0 | 881.0 | 4.15× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 846.5 | 203.9 | 4.15× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 19,333.3 | 4,650.0 | 4.16× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 868.7 | 208.6 | 4.16× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 293,962.8 | 70,572.5 | 4.17× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 19,650.0 | 4,716.6 | 4.17× faster |
| Arguments: full dtype | 8 × 3, int64 | 631.5 | 151.5 | 4.17× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 83,100.1 | 19,933.3 | 4.17× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,150.1 | 4.17× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 83,100.1 | 19,900.0 | 4.18× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 293,767.5 | 70,285.5 | 4.18× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 163,866.7 | 39,200.0 | 4.18× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 1,988.3 | 475.5 | 4.18× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,008.2 | 479.7 | 4.19× faster |
| array equiv | 3 elements | 1,077.8 | 257.3 | 4.19× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,479.7 | 353.0 | 4.19× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,089.5 | 498.4 | 4.19× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 512 × 32 | 19,500.0 | 4,650.0 | 4.19× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,219.6 | 290.7 | 4.20× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 2,830.5 | 674.5 | 4.20× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 299,710.2 | 71,412.3 | 4.20× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,085.9 | 496.9 | 4.20× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.1 | 500.1 | 4.20× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 9,316.7 | 2,216.7 | 4.20× faster |
| sort | 16 × 64, bool, strided axis 0 | 15,309.5 | 3,641.0 | 4.20× faster |
| hstack | 1,024 elements | 1,452.0 | 345.0 | 4.21× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 466.1 | 110.7 | 4.21× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 829.7 | 196.9 | 4.21× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,687.5 | 400.0 | 4.22× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,629.5 | 860.2 | 4.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,399.9 | 2,699.9 | 4.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,400.0 | 2,699.9 | 4.22× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 899.9 | 4.22× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,635.0 | 860.5 | 4.22× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,632.0 | 859.5 | 4.23× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 512 × 32 | 19,800.0 | 4,683.3 | 4.23× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,691.7 | 400.0 | 4.23× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,216.5 | 287.6 | 4.23× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 829.0 | 196.0 | 4.23× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 2,009.4 | 475.0 | 4.23× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 166,000.0 | 39,200.0 | 4.23× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,630.2 | 857.2 | 4.23× faster |
| eye | 2 × 2 | 712.0 | 168.0 | 4.24× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,690.0 | 870.0 | 4.24× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 192,340.0 | 45,340.0 | 4.24× faster |
| cumsum | 1,024 elements | 4,286.2 | 1,009.0 | 4.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 836.3 | 196.9 | 4.25× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,338.3 | 315.0 | 4.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 866.4 | 203.9 | 4.25× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 192,440.0 | 45,280.0 | 4.25× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 746.0 | 175.5 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 672.7 | 157.8 | 4.26× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 76,600.0 | 17,966.7 | 4.26× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,105.8 | 493.2 | 4.27× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 3,048,680.0 | 713,920.0 | 4.27× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 1,999.0 | 467.5 | 4.28× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,544.0 | 41,751.5 | 4.28× faster |
| vstack | 1,024 elements | 2,001.0 | 467.7 | 4.28× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 191,440.0 | 44,740.0 | 4.28× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 1,914.0 | 447.2 | 4.28× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 76,466.7 | 17,866.6 | 4.28× faster |
| unique: return index | 512 elements | 13,250.0 | 3,095.0 | 4.28× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 76,500.0 | 17,866.6 | 4.28× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,647.5 | 41,692.0 | 4.28× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 2,192.0 | 511.5 | 4.29× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,436.0 | 41,614.5 | 4.29× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,930.0 | 450.0 | 4.29× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 3,545.0 | 826.5 | 4.29× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 77,500.0 | 18,066.6 | 4.29× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 190,680.0 | 44,440.0 | 4.29× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 164,433.3 | 38,266.6 | 4.30× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 304,417.5 | 70,748.5 | 4.30× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,193.8 | 509.5 | 4.31× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 442.5 | 102.8 | 4.31× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 7,565.0 | 1,756.5 | 4.31× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 18,024.5 | 4,181.0 | 4.31× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 512 × 128 | 76,800.0 | 17,800.0 | 4.31× faster |
| Contour: flatnonzero sparse | 2,048 elements | 1,143.3 | 264.9 | 4.32× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 440.5 | 102.0 | 4.32× faster |
| Array method: all | 1,024 elements | 1,161.6 | 269.0 | 4.32× faster |
| Arguments: full like array fill | 512 × 3, float64 | 2,030.0 | 470.0 | 4.32× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 364,633.3 | 84,400.0 | 4.32× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 512 × 128 | 76,800.0 | 17,766.6 | 4.32× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 77,100.0 | 17,833.4 | 4.32× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 77,000.0 | 17,800.0 | 4.33× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,318.7 | 766.4 | 4.33× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,630.0 | 1,300.0 | 4.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,200.0 | 4.33× faster |
| Arguments: full like shape | 8 × 3, float64 | 802.0 | 185.0 | 4.34× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 3,619,060.0 | 833,760.0 | 4.34× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 2,275.8 | 524.0 | 4.34× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,000.0 | 230.0 | 4.35× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 111,374.0 | 25,602.3 | 4.35× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,770.5 | 866.2 | 4.35× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 307,596.0 | 70,641.8 | 4.35× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,485.0 | 341.0 | 4.35× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 5,398.8 | 1,239.0 | 4.36× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,954.0 | 448.0 | 4.36× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 19,073.0 | 4,372.0 | 4.36× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 17,166.7 | 3,933.4 | 4.36× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 111,026.7 | 25,415.5 | 4.37× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 1,950.0 | 446.0 | 4.37× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,275.0 | 520.0 | 4.37× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.1 | 800.0 | 4.38× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 2,051.5 | 468.8 | 4.38× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 1,967.0 | 449.3 | 4.38× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 597,480.0 | 136,460.0 | 4.38× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,725.0 | 393.8 | 4.38× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,996,940.0 | 683,900.0 | 4.38× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,792.0 | 862.7 | 4.40× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,470.8 | 332.3 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.1 | 700.1 | 4.43× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 40,000.0 | 9,033.4 | 4.43× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 40,000.0 | 9,033.3 | 4.43× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,913.5 | 432.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.1 | 699.9 | 4.43× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 40,033.4 | 9,033.4 | 4.43× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 40,366.7 | 9,100.0 | 4.44× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 4,991.7 | 1,125.0 | 4.44× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,550.0 | 800.0 | 4.44× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,330.0 | 525.0 | 4.44× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 2,536.2 | 571.0 | 4.44× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,469.2 | 330.8 | 4.44× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,938.0 | 436.0 | 4.44× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,952.0 | 439.0 | 4.45× faster |
| Arguments: ones dtype | 8 × 3, int64 | 599.2 | 134.8 | 4.45× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,020.0 | 454.0 | 4.45× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,989.0 | 447.0 | 4.45× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,148.0 | 932.0 | 4.45× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 626,500.0 | 140,660.0 | 4.45× faster |
| sum method: out | 8 × 4 × 3, float64 | 980.0 | 220.0 | 4.45× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 1,983.0 | 445.0 | 4.46× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 802.3 | 180.0 | 4.46× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,070.0 | 240.0 | 4.46× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,972.0 | 442.0 | 4.46× faster |
| Output reuse: std | 512 × 3, float64 | 13,771.5 | 3,085.0 | 4.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,699.9 | 1,500.1 | 4.47× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,970.0 | 441.0 | 4.47× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,150.0 | 5,630.0 | 4.47× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 17,133.4 | 3,833.3 | 4.47× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,210.0 | 5,640.0 | 4.47× faster |
| identity | 32 × 32 | 1,336.0 | 298.7 | 4.47× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 576 × 3 | 4,594.7 | 1,026.3 | 4.48× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,983.0 | 442.0 | 4.49× faster |
| Output reuse: var | 512 × 3, float64 | 13,111.5 | 2,922.0 | 4.49× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 1,915.0 | 426.8 | 4.49× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,762.3 | 837.5 | 4.49× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,722.9 | 383.3 | 4.49× faster |
| flatnonzero | 1,024 elements | 3,320.7 | 738.8 | 4.50× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,984.0 | 441.0 | 4.50× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 899.9 | 200.0 | 4.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,799.9 | 400.0 | 4.50× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,115.0 | 470.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,350.0 | 299.9 | 4.50× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 199,794.3 | 44,357.5 | 4.50× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 3,588,460.0 | 796,100.0 | 4.51× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 9,316.7 | 2,066.6 | 4.51× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 17,733.4 | 3,933.4 | 4.51× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,763.0 | 834.5 | 4.51× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 1,953.0 | 433.0 | 4.51× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 1,990.0 | 441.0 | 4.51× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 9,183.3 | 2,033.3 | 4.52× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 17,766.7 | 3,933.4 | 4.52× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 201,390.0 | 44,478.3 | 4.53× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,979.0 | 437.0 | 4.53× faster |
| Arguments: ones like shape | 8 × 3, float64 | 823.0 | 181.5 | 4.53× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,967.5 | 44,308.0 | 4.54× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 279,771.2 | 61,679.5 | 4.54× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,209,160.0 | 266,020.0 | 4.55× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 44,400.0 | 9,766.7 | 4.55× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 9,016.7 | 1,983.3 | 4.55× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 202,228.2 | 44,462.0 | 4.55× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 19,866.7 | 4,366.7 | 4.55× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,974.5 | 433.8 | 4.55× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 1,971.2 | 432.5 | 4.56× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,965.0 | 650.0 | 4.56× faster |
| diff | 3 elements | 1,264.0 | 277.0 | 4.56× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,998.0 | 437.0 | 4.57× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,818.0 | 834.8 | 4.57× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 68,233.3 | 14,900.1 | 4.58× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 5,000.0 | 1,091.7 | 4.58× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 9,316.6 | 2,033.3 | 4.58× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,200.0 | 480.0 | 4.58× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 19,866.7 | 4,333.3 | 4.58× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,022.0 | 441.0 | 4.59× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,858.0 | 841.3 | 4.59× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 7,225.0 | 1,575.0 | 4.59× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 23,625.0 | 5,150.0 | 4.59× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 3,060,180.0 | 666,340.0 | 4.59× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 23,550.0 | 5,125.0 | 4.60× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 23,437.5 | 5,100.0 | 4.60× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,880.0 | 5,630.0 | 4.60× faster |
| argsort | 16 × 64, bool, strided axis 0 | 15,976.2 | 3,472.7 | 4.60× faster |
| take | 3 elements | 633.7 | 137.8 | 4.60× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,870.0 | 5,620.0 | 4.60× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 23,537.5 | 5,112.5 | 4.60× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,299.9 | 1,150.0 | 4.61× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 23,400.0 | 5,075.0 | 4.61× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 23,437.5 | 5,075.0 | 4.62× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 36,666.7 | 7,933.3 | 4.62× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 955,329.7 | 206,631.5 | 4.62× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,960.5 | 639.1 | 4.63× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,200.5 | 259.0 | 4.64× faster |
| column stack | 3 elements | 1,264.8 | 272.7 | 4.64× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 36,633.3 | 7,900.0 | 4.64× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 174,333.3 | 37,566.6 | 4.64× faster |
| Arguments: std correction | 512 × 3, float64 | 14,140.0 | 3,045.0 | 4.64× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,210.0 | 3,060.0 | 4.64× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,580.7 | 340.3 | 4.64× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 86,120.0 | 18,520.0 | 4.65× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 7,212.5 | 1,550.0 | 4.65× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,704.0 | 365.8 | 4.66× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,070.0 | 3,020.0 | 4.66× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,400.0 | 300.1 | 4.66× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,400.0 | 300.1 | 4.66× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.1 | 4.66× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 300.1 | 4.66× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,400.0 | 299.9 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,400.0 | 299.9 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 299.9 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 299.9 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 299.9 | 4.67× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,550.0 | 2,900.0 | 4.67× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 2,456.0 | 525.3 | 4.68× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 587,780.0 | 125,680.0 | 4.68× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 86,060.0 | 18,400.0 | 4.68× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,702.5 | 364.0 | 4.68× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,105.0 | 450.0 | 4.68× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,310.0 | 280.0 | 4.68× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,695.2 | 362.3 | 4.68× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,456.5 | 524.8 | 4.68× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 187,791.5 | 40,112.2 | 4.68× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 33,400.0 | 7,133.3 | 4.68× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 188,195.8 | 40,186.8 | 4.68× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 68,099.9 | 14,533.4 | 4.69× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,732.8 | 40,054.0 | 4.69× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,465.0 | 312.5 | 4.69× faster |
| meshgrid | two 32-element vectors | 7,083.0 | 1,510.5 | 4.69× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 44,733.4 | 9,533.3 | 4.69× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,852.5 | 40,023.3 | 4.69× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 110,676.0 | 23,543.0 | 4.70× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 33,400.0 | 7,099.9 | 4.70× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 4,326.0 | 919.0 | 4.71× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,713.2 | 363.7 | 4.71× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,585.0 | 5,640.0 | 4.71× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 2,967.7 | 629.2 | 4.72× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 3,158.5 | 669.2 | 4.72× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 88,120.0 | 18,660.0 | 4.72× faster |
| Arguments: var correction | 512 × 3, float64 | 13,580.0 | 2,875.0 | 4.72× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 111,109.7 | 23,511.7 | 4.73× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 110,638.0 | 23,403.0 | 4.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,291.8 | 696.2 | 4.73× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,222.3 | 5,333.6 | 4.73× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 3,158.5 | 667.7 | 4.73× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,705.0 | 5,640.0 | 4.73× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 175,100.0 | 36,966.7 | 4.74× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 111,483.0 | 23,483.5 | 4.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,899.9 | 400.0 | 4.75× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.1 | 400.0 | 4.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.1 | 400.0 | 4.75× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 4,610.5 | 970.2 | 4.75× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,545.0 | 2,850.0 | 4.75× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 111,313.5 | 23,415.0 | 4.75× faster |
| mean: empty rows | 576 elements | 4,028.0 | 845.7 | 4.76× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,211,440.0 | 883,960.0 | 4.76× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 110,890.5 | 23,275.0 | 4.76× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 4,346.0 | 912.0 | 4.77× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 4,615.8 | 968.4 | 4.77× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 199,860.8 | 41,928.0 | 4.77× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 202,376.5 | 42,443.5 | 4.77× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 111,053.8 | 23,285.5 | 4.77× faster |
| integer operator.matmul | 3 elements, int64 | 457.3 | 95.8 | 4.77× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,766.7 | 579.2 | 4.78× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,720.0 | 360.0 | 4.78× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 10,379.5 | 2,172.0 | 4.78× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 199,610.8 | 41,768.0 | 4.78× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 201,361.5 | 42,112.7 | 4.78× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 576 × 3 | 4,600.0 | 961.4 | 4.78× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 201,315.2 | 42,065.0 | 4.79× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,155.0 | 450.0 | 4.79× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 576 × 3 | 4,622.8 | 964.9 | 4.79× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 3,023.1 | 630.8 | 4.79× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,970.0 | 5,625.0 | 4.79× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 202,552.8 | 42,220.3 | 4.80× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,714.5 | 41,828.2 | 4.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 500.1 | 4.80× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,086.5 | 643.0 | 4.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 499.9 | 4.80× faster |
| integer divide | 3 elements, int64 | 521.7 | 108.7 | 4.80× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,236.5 | 464.7 | 4.81× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 4,924.6 | 1,022.8 | 4.81× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,140.0 | 5,635.0 | 4.82× faster |
| full | 3 elements | 500.0 | 103.7 | 4.82× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 89,400.0 | 18,540.0 | 4.82× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,450.0 | 300.1 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,450.0 | 300.1 | 4.83× faster |
| around | 3 elements | 659.5 | 136.5 | 4.83× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 3,026.2 | 626.2 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 202,479.5 | 41,882.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,450.0 | 299.9 | 4.84× faster |
| full like | 3 elements | 634.0 | 131.0 | 4.84× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 3,019.0 | 623.8 | 4.84× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,260.0 | 260.0 | 4.85× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 3,050.8 | 629.2 | 4.85× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,669.3 | 344.0 | 4.85× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 4,796.5 | 987.7 | 4.86× faster |
| integer true divide | 3 elements, int64 | 527.8 | 108.6 | 4.86× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 44,233.4 | 9,100.0 | 4.86× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,304,200.0 | 884,380.0 | 4.87× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 1,697.0 | 348.5 | 4.87× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 103,376.0 | 21,216.3 | 4.87× faster |
| Arguments: full like dtype | 8 × 3, int64 | 799.2 | 164.0 | 4.87× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 103,466.5 | 21,226.0 | 4.87× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 3,060.0 | 627.7 | 4.87× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,950.1 | 400.0 | 4.88× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 2,388.7 | 489.8 | 4.88× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 4,446.5 | 911.5 | 4.88× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 4,912.3 | 1,005.3 | 4.89× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 3,061.5 | 626.2 | 4.89× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 173,733.3 | 35,500.0 | 4.89× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 512 × 64 | 44,400.0 | 9,066.7 | 4.90× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 4,777.2 | 975.4 | 4.90× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,026.5 | 38,186.2 | 4.90× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 179,205.0 | 36,572.7 | 4.90× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,411.0 | 36,402.0 | 4.90× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 4,443.5 | 906.5 | 4.90× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 4,601.8 | 938.6 | 4.90× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 188,500.3 | 38,426.2 | 4.91× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 186,805.5 | 38,071.5 | 4.91× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 187,857.2 | 38,275.5 | 4.91× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 4,780.7 | 973.7 | 4.91× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,763.5 | 36,386.5 | 4.91× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 4,801.8 | 977.2 | 4.91× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 179,296.2 | 36,483.3 | 4.91× faster |
| 2D reflected true division | 48 × 64 int64, contiguous, scalar 17 | 2,950.1 | 600.0 | 4.92× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 4,791.2 | 973.7 | 4.92× faster |
| Arguments: fromiter count | 512 Python integers | 7,040.0 | 1,430.0 | 4.92× faster |
| Arguments: index range | 8 × 3, float64 | 1,208.0 | 245.0 | 4.93× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 188,477.0 | 38,222.8 | 4.93× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 4,622.8 | 936.8 | 4.93× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,560.2 | 37,992.3 | 4.94× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,936.3 | 37,970.7 | 4.95× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 188,572.7 | 38,072.5 | 4.95× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 557.2 | 112.5 | 4.95× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 4,561.0 | 920.0 | 4.96× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 4,803.5 | 968.4 | 4.96× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 409,680.0 | 82,560.0 | 4.96× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 4,537.5 | 914.0 | 4.96× faster |
| indices | 32 × 32 | 2,319.3 | 466.2 | 4.97× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,940.0 | 390.0 | 4.97× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 10,659.3 | 2,140.0 | 4.98× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,814.0 | 35,821.7 | 4.99× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,241.2 | 248.5 | 4.99× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,576.5 | 35,733.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,499.9 | 300.1 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.1 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.1 | 300.1 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,499.9 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,499.9 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,499.9 | 300.0 | 5.00× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.1 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.1 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.1 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.1 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.1 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,499.9 | 299.9 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,499.9 | 299.9 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,499.9 | 299.9 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,499.9 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,499.9 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,499.9 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,499.9 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,499.9 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,499.9 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,499.9 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,499.9 | 299.9 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,499.9 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 299.9 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.1 | 299.9 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.1 | 299.9 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.1 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.1 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.1 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.1 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.1 | 299.9 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.1 | 299.9 | 5.00× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 178,988.5 | 35,751.5 | 5.01× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 179,172.3 | 35,697.0 | 5.02× faster |
| Output reuse: stack | 512 × 3, float64 | 4,403.5 | 875.7 | 5.03× faster |
| zeros like: dtype=float | 512 elements | 880.0 | 175.0 | 5.03× faster |
| vstack | 3 elements | 1,316.5 | 261.7 | 5.03× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 3,019.0 | 600.0 | 5.03× faster |
| Arguments: index range | 512 × 3, float64 | 17,030.0 | 3,380.0 | 5.04× faster |
| argmin | 1,024 elements | 1,196.0 | 237.0 | 5.05× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,087.7 | 215.5 | 5.05× faster |
| zeros like | 1,024 elements | 840.6 | 166.5 | 5.05× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 91,280.0 | 18,060.0 | 5.05× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 12,890.0 | 2,545.0 | 5.06× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 10,608.5 | 2,093.8 | 5.07× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,766.7 | 545.8 | 5.07× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 90,220.0 | 17,780.0 | 5.07× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,186.5 | 35,107.5 | 5.08× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 268,240.8 | 52,816.8 | 5.08× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 6,660.0 | 1,310.0 | 5.08× faster |
| sum | 1,024 elements | 1,104.1 | 216.7 | 5.10× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 177,986.7 | 34,928.8 | 5.10× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,634.8 | 35,051.0 | 5.10× faster |
| Output reuse: round | 8 × 3, float64 | 594.3 | 116.5 | 5.10× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.0 | 360.0 | 5.11× faster |
| stack | 1,024 elements | 1,856.8 | 362.9 | 5.12× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 7,614.3 | 1,485.7 | 5.12× faster |
| moveaxis | 1 × 3 | 1,697.0 | 330.2 | 5.14× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 7,566.7 | 1,471.4 | 5.14× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,680.0 | 910.0 | 5.14× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 7,561.9 | 1,466.7 | 5.16× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 7,566.7 | 1,466.7 | 5.16× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,552.2 | 300.8 | 5.16× faster |
| moveaxis | 16 × 64 | 1,686.7 | 326.7 | 5.16× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,550.1 | 300.1 | 5.16× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.1 | 300.1 | 5.16× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,099.9 | 600.0 | 5.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.1 | 600.0 | 5.17× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.1 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,550.0 | 299.9 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 299.9 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,550.1 | 299.9 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,550.1 | 299.9 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,550.1 | 299.9 | 5.17× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 89,340.0 | 17,260.0 | 5.18× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 781,480.0 | 150,780.0 | 5.18× faster |
| Array method: mean | 1,024 elements | 1,554.5 | 299.5 | 5.19× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,195.0 | 230.0 | 5.20× faster |
| matmul | 3 elements | 465.2 | 89.5 | 5.20× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 7,212.5 | 1,387.5 | 5.20× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 5,154.5 | 990.9 | 5.20× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,598.2 | 307.0 | 5.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,752.0 | 527.3 | 5.22× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 4,115.5 | 788.5 | 5.22× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,340,080.0 | 831,520.0 | 5.22× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,758.6 | 527.7 | 5.23× faster |
| fromiter | 1,024 elements | 13,668.7 | 2,613.5 | 5.23× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,721.9 | 520.3 | 5.23× faster |
| zeros like: dtype=int | 512 elements | 890.0 | 170.0 | 5.24× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,348,420.0 | 830,180.0 | 5.24× faster |
| outer | 1,024 elements | 6,916.7 | 1,320.2 | 5.24× faster |
| array | 1,024 elements | 20,974.0 | 4,002.2 | 5.24× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,625.0 | 310.0 | 5.24× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,709.8 | 516.4 | 5.25× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,580.0 | 300.0 | 5.27× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,707.8 | 514.1 | 5.27× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 93,900.0 | 17,820.0 | 5.27× faster |
| identity | 2 × 2 | 1,009.7 | 191.3 | 5.28× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 5,016.7 | 950.0 | 5.28× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,497.0 | 660.8 | 5.29× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,548.5 | 1,235.8 | 5.30× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 301,000.0 | 56,699.9 | 5.31× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,860.0 | 350.0 | 5.31× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,506.3 | 659.5 | 5.32× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,478.0 | 278.0 | 5.32× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,500.0 | 2,350.1 | 5.32× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,599.9 | 300.1 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 300.1 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.1 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.1 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.1 | 5.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.1 | 5.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.1 | 2,400.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,599.9 | 299.9 | 5.34× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,599.9 | 299.9 | 5.34× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,599.9 | 299.9 | 5.34× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 299.9 | 5.34× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 299.9 | 5.34× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 299.9 | 5.34× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,596.3 | 861.2 | 5.34× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,618.2 | 864.5 | 5.34× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 4,314,560.0 | 807,620.0 | 5.34× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 5,100.0 | 954.5 | 5.34× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,528.0 | 660.3 | 5.34× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,652,500.0 | 308,600.0 | 5.35× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 19,762.5 | 3,687.5 | 5.36× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 36,704.0 | 6,839.5 | 5.37× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 19,475.0 | 3,625.0 | 5.37× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 19,550.0 | 3,637.5 | 5.37× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,079.7 | 200.8 | 5.38× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 14,370.0 | 2,670.0 | 5.38× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,400.1 | 2,299.9 | 5.39× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 406,160.0 | 75,300.0 | 5.39× faster |
| operator.matmul | 3 elements | 488.2 | 90.5 | 5.40× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 1,495.0 | 277.0 | 5.40× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 28,692.0 | 5,316.0 | 5.40× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 84,880.0 | 15,720.0 | 5.40× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,700.0 | 2,350.0 | 5.40× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 19,612.5 | 3,625.0 | 5.41× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64, strided output | 28,730.0 | 5,309.5 | 5.41× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,934,420.0 | 356,820.0 | 5.42× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.8 | 498.0 | 5.42× faster |
| zeros like: dtype=bool | 8 elements | 760.0 | 140.0 | 5.43× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 28,921.5 | 5,324.7 | 5.43× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 56,733.3 | 10,433.3 | 5.44× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 7,212.5 | 1,325.0 | 5.44× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,450.0 | 1,000.0 | 5.45× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,946,000.0 | 356,940.0 | 5.45× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,705.9 | 496.1 | 5.45× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,303.5 | 788.5 | 5.46× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 83,720.0 | 15,320.0 | 5.46× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 1,147,480.0 | 209,920.0 | 5.47× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 407,980.0 | 74,580.0 | 5.47× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 1,919.0 | 350.5 | 5.48× faster |
| unique: return index | 8 elements | 2,795.0 | 510.0 | 5.48× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 19,475.0 | 3,550.0 | 5.49× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 90,300.0 | 16,440.0 | 5.49× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,336.5 | 788.5 | 5.50× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,499.9 | 1,000.0 | 5.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 400.0 | 5.50× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 19,800.0 | 3,600.0 | 5.50× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 14,327.5 | 2,604.7 | 5.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,650.0 | 299.9 | 5.50× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 5,000.0 | 908.3 | 5.50× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,289.5 | 959.6 | 5.51× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 19,575.0 | 3,550.0 | 5.51× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 28,300.0 | 5,125.0 | 5.52× faster |
| ones like | 3 elements | 745.5 | 135.0 | 5.52× faster |
| Output reuse: clip | 8 × 3, float64 | 1,227.0 | 222.0 | 5.53× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 19,625.0 | 3,550.0 | 5.53× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 56,766.7 | 10,266.7 | 5.53× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 28,225.0 | 5,100.0 | 5.53× faster |
| clip | 3 elements | 1,186.7 | 214.4 | 5.53× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 56,866.7 | 10,266.7 | 5.54× faster |
| Arguments: index memoryview | 8 × 3, float64 | 651.5 | 117.0 | 5.57× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,518.5 | 631.3 | 5.57× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 57,100.0 | 10,233.3 | 5.58× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 1,160,640.0 | 207,920.0 | 5.58× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 11,380.0 | 2,035.0 | 5.59× faster |
| Arguments: isclose atol | 512 × 3, float64 | 11,370.0 | 2,030.0 | 5.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 249.9 | 5.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 249.9 | 5.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 249.9 | 5.60× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 56,966.7 | 10,166.6 | 5.60× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 8,161.9 | 1,452.4 | 5.62× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,231.2 | 752.7 | 5.62× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,533.7 | 626.8 | 5.64× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,534.2 | 626.7 | 5.64× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,335.1 | 945.6 | 5.64× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,450.2 | 257.0 | 5.64× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,771.7 | 668.0 | 5.65× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,473.3 | 260.7 | 5.65× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 5, float64 | 375,532.0 | 66,450.0 | 5.65× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 4,819.3 | 852.6 | 5.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 3,935.7 | 695.0 | 5.66× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 323,200.1 | 57,066.6 | 5.66× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,699.9 | 300.1 | 5.66× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,699.9 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,699.9 | 299.9 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,699.9 | 299.9 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 299.9 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.1 | 299.9 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.1 | 299.9 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.1 | 299.9 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.1 | 299.9 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.1 | 299.9 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.1 | 299.9 | 5.67× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 4,854.4 | 856.1 | 5.67× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 87,180.0 | 15,360.0 | 5.68× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 7,947.6 | 1,400.0 | 5.68× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 4,847.4 | 852.6 | 5.69× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 56,866.6 | 10,000.0 | 5.69× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,793.3 | 666.8 | 5.69× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,520,720.0 | 442,920.0 | 5.69× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 4,822.8 | 847.4 | 5.69× faster |
| zeros like: dtype=int | 8 elements | 740.0 | 130.0 | 5.69× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,760,960.0 | 309,340.0 | 5.69× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 8,000.0 | 1,404.8 | 5.69× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 1,223,040.0 | 214,340.0 | 5.71× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,052,220.0 | 885,400.0 | 5.71× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 843,400.0 | 147,720.0 | 5.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,235.9 | 216.4 | 5.71× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,697.0 | 297.0 | 5.71× faster |
| zeros like: dtype=bool | 512 elements | 800.0 | 140.0 | 5.71× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 7,976.2 | 1,395.2 | 5.72× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 56,800.0 | 9,933.3 | 5.72× faster |
| integer operator.true divide | 3 elements, int64 | 543.3 | 95.0 | 5.72× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 1,692.0 | 295.0 | 5.74× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 164,123.0 | 28,585.3 | 5.74× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 857,240.0 | 149,240.0 | 5.74× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,691.0 | 294.0 | 5.75× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 85,680.0 | 14,880.0 | 5.76× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,730.0 | 300.0 | 5.77× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 1,702.0 | 295.0 | 5.77× faster |
| zeros like: dtype=float | 8 elements | 750.0 | 130.0 | 5.77× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,259.4 | 218.0 | 5.78× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.1 | 1,800.0 | 5.78× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,825.0 | 661.2 | 5.78× faster |
| round | 3 elements | 613.2 | 105.9 | 5.79× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 19,125.0 | 3,300.0 | 5.80× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 56,833.3 | 9,800.0 | 5.80× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,740.0 | 300.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,450.0 | 249.9 | 5.80× faster |
| amin | 1,024 elements | 981.5 | 169.2 | 5.80× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 1,516.0 | 261.0 | 5.81× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 19,112.5 | 3,287.5 | 5.81× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,715,040.0 | 294,360.0 | 5.83× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 442,280.0 | 75,900.0 | 5.83× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,750.1 | 300.1 | 5.83× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 19,100.0 | 3,275.0 | 5.83× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 600.0 | 5.83× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 19,262.5 | 3,300.0 | 5.84× faster |
| amax | 1,024 elements | 989.1 | 169.0 | 5.85× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,516.0 | 259.0 | 5.85× faster |
| argwhere | 1,024 elements | 4,023.1 | 686.9 | 5.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,652.3 | 282.0 | 5.86× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 12,730.0 | 2,170.0 | 5.87× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,729,220.0 | 294,320.0 | 5.88× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,299.9 | 899.9 | 5.89× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 441,420.0 | 74,780.0 | 5.90× faster |
| broadcast shapes | 1,024 elements | 812.0 | 137.5 | 5.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,050.0 | 1,700.1 | 5.91× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,701.7 | 287.8 | 5.91× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,697.0 | 286.8 | 5.92× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,769,620.0 | 636,960.0 | 5.92× faster |
| broadcast shapes | 3 elements | 815.5 | 137.7 | 5.92× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,673.0 | 282.0 | 5.93× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,780.0 | 300.0 | 5.93× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,100.0 | 1,700.1 | 5.94× faster |
| Arguments: allclose atol | 512 × 3, float64 | 12,840.0 | 2,160.0 | 5.94× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,350.0 | 899.9 | 5.95× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 785.0 | 132.0 | 5.95× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 1,672.0 | 281.0 | 5.95× faster |
| ones | 3 elements | 529.0 | 88.8 | 5.96× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 647,115.0 | 108,302.2 | 5.98× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 320,133.4 | 53,533.3 | 5.98× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 56,533.3 | 9,433.3 | 5.99× faster |
| in-place true divide | 3 elements | 600.0 | 100.1 | 5.99× faster |
| in-place floor divide | 3 elements | 600.0 | 100.1 | 5.99× faster |
| in-place bitwise and | 3 elements | 600.0 | 100.1 | 5.99× faster |
| in-place left shift | 3 elements | 600.0 | 100.1 | 5.99× faster |
| in-place right shift | 3 elements | 600.0 | 100.1 | 5.99× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,671.9 | 278.9 | 5.99× faster |
| Array method: all | 3 elements | 636.9 | 106.2 | 6.00× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,686.0 | 281.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 249.9 | 6.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 249.9 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.1 | 249.9 | 6.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 299.9 | 6.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 299.9 | 6.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 299.9 | 6.00× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 8,180.9 | 1,361.9 | 6.01× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,780.7 | 629.0 | 6.01× faster |
| all | 1,024 elements | 1,572.9 | 260.9 | 6.03× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 1,698.0 | 281.0 | 6.04× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 551,882.3 | 91,307.5 | 6.04× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 72,793.5 | 12,041.5 | 6.05× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,711.0 | 283.0 | 6.05× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,450.0 | 899.9 | 6.06× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,774.5 | 623.0 | 6.06× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,255.5 | 207.0 | 6.06× faster |
| Arguments: unique options | 512 elements | 20,500.0 | 3,375.0 | 6.07× faster |
| deg2rad | 1,024 elements | 1,200.8 | 197.7 | 6.07× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 56,300.0 | 9,266.7 | 6.08× faster |
| radians | 1,024 elements | 1,202.6 | 197.9 | 6.08× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 37,679.0 | 6,192.0 | 6.09× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,387,740.0 | 883,880.0 | 6.10× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 7,985.7 | 1,309.5 | 6.10× faster |
| degrees | 1,024 elements | 1,205.5 | 197.4 | 6.11× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 56,400.0 | 9,233.3 | 6.11× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 8,000.0 | 1,309.5 | 6.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,499.9 | 899.9 | 6.11× faster |
| rad2deg | 1,024 elements | 1,206.0 | 197.3 | 6.11× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,838.7 | 627.7 | 6.12× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.1 | 1,699.9 | 6.12× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,300.0 | 9,200.0 | 6.12× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,239.1 | 202.3 | 6.12× faster |
| outer | 3 elements | 1,175.7 | 191.5 | 6.14× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 8,081.0 | 1,314.3 | 6.15× faster |
| 3D vector dot product | pre-existing rows | 384.7 | 62.5 | 6.15× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 83,960.0 | 13,640.0 | 6.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,850.0 | 299.9 | 6.17× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,165.0 | 3,430.0 | 6.17× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 9, float64 | 646,324.0 | 104,400.0 | 6.19× faster |
| 2D vector dot product | pre-existing rows | 382.1 | 61.6 | 6.20× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.1 | 500.1 | 6.20× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 249.9 | 6.20× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.1 | 249.9 | 6.20× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.1 | 499.9 | 6.20× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 83,600.0 | 13,480.0 | 6.20× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 769,421.7 | 123,974.2 | 6.21× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 998,660.0 | 160,680.0 | 6.22× faster |
| hstack | 3 elements | 947.7 | 152.4 | 6.22× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,350.0 | 860.0 | 6.22× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,420.0 | 870.0 | 6.23× faster |
| dot | 3 elements | 384.7 | 61.7 | 6.24× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,235.2 | 198.0 | 6.24× faster |
| Arguments: flip axis | 512 × 3, float64 | 1,000.0 | 160.0 | 6.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,261.7 | 201.6 | 6.26× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 84,840.0 | 13,540.0 | 6.27× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,400.1 | 1,500.0 | 6.27× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,549.9 | 2,000.0 | 6.27× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,237,660.0 | 356,000.0 | 6.29× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,568,600.0 | 249,366.7 | 6.29× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 779,563.8 | 123,856.2 | 6.29× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,014.0 | 478.5 | 6.30× faster |
| tile | 1,024 elements | 2,175.5 | 345.3 | 6.30× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, int64 | 561,900.0 | 89,162.0 | 6.30× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,075.0 | 4,920.0 | 6.32× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 40,260.5 | 6,367.7 | 6.32× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 6, float64 | 436,490.0 | 69,006.0 | 6.33× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,241.5 | 196.3 | 6.33× faster |
| random.uniform | 3 elements | 1,107.7 | 175.0 | 6.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,899.9 | 300.1 | 6.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.1 | 300.1 | 6.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,500.0 | 1,499.9 | 6.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,899.9 | 299.9 | 6.34× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,899.9 | 299.9 | 6.34× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 2,947.7 | 464.6 | 6.34× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,700.0 | 2,000.0 | 6.35× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 454,869.0 | 71,460.5 | 6.37× faster |
| expand dims | 1,024 elements | 1,037.8 | 163.0 | 6.37× faster |
| integer divide | 1,024 elements, int64 | 1,691.2 | 265.4 | 6.37× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,231.8 | 663.5 | 6.38× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,525.0 | 4,940.0 | 6.38× faster |
| integer true divide | 1,024 elements, int64 | 1,694.2 | 265.4 | 6.38× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 500.1 | 6.40× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 102,410.5 | 16,003.7 | 6.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,248.5 | 663.8 | 6.40× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 2,944.6 | 460.0 | 6.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 499.9 | 6.40× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 249.9 | 6.40× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 499.9 | 6.40× faster |
| Array method: any | 1,024 elements | 1,223.0 | 190.7 | 6.41× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 102,170.8 | 15,912.5 | 6.42× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 4,190,980.0 | 652,440.0 | 6.42× faster |
| isneginf | 1,024 elements | 1,283.8 | 199.5 | 6.43× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 489,691.5 | 76,039.2 | 6.44× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,341.8 | 363.3 | 6.45× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,900.0 | 2,000.0 | 6.45× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 161,778.0 | 25,020.7 | 6.47× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 77,940.0 | 12,053.5 | 6.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,700.1 | 1,499.9 | 6.47× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 40,225.0 | 6,214.0 | 6.47× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,531,000.0 | 235,666.7 | 6.50× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,999.9 | 2,000.0 | 6.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 1,499.9 | 6.53× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,891.5 | 748.0 | 6.54× faster |
| stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 236,833.3 | 36,200.0 | 6.54× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,931.5 | 753.5 | 6.54× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,360.2 | 207.0 | 6.57× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 5,999.0 | 912.0 | 6.58× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 17,606.7 | 2,671.7 | 6.59× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,231.7 | 641.5 | 6.60× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,650.0 | 249.9 | 6.60× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,800.0 | 4,210.0 | 6.60× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,255.2 | 190.0 | 6.61× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 3,334,640.0 | 503,620.0 | 6.62× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 512 × 9 | 4,390.5 | 661.9 | 6.63× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,600.1 | 2,200.0 | 6.64× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,152.0 | 324.2 | 6.64× faster |
| Arguments: flip axis | 8 × 3, float64 | 979.8 | 147.5 | 6.64× faster |
| cross | 1,024 × 3 | 16,422.0 | 2,472.0 | 6.64× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 330,266.6 | 49,700.0 | 6.65× faster |
| Output reuse: stack | 8 × 3, float64 | 1,547.2 | 232.5 | 6.65× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 300.1 | 6.66× faster |
| Output reuse: prod | 8 × 3, float64 | 1,100.8 | 165.0 | 6.67× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,432.5 | 663.7 | 6.68× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,259.0 | 637.5 | 6.68× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,391,560.0 | 357,700.0 | 6.69× faster |
| meshgrid | two 3-element vectors | 6,442.2 | 961.0 | 6.70× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 14,800.1 | 2,200.0 | 6.73× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,400.0 | 800.0 | 6.75× faster |
| cumsum | 3 elements | 885.8 | 131.0 | 6.76× faster |
| determinant | 3 × 3 | 1,395.9 | 206.2 | 6.77× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 367,300.0 | 54,133.4 | 6.79× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 102,327.2 | 15,078.0 | 6.79× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,393.7 | 205.1 | 6.80× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,699.9 | 249.9 | 6.80× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,714.4 | 251.8 | 6.81× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,565.0 | 4,190.0 | 6.82× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.1 | 2,199.9 | 6.82× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 102,562.3 | 15,032.0 | 6.82× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 3,317,740.0 | 486,000.0 | 6.83× faster |
| broadcast to | 3 elements | 1,495.2 | 219.0 | 6.83× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 102,288.0 | 14,976.0 | 6.83× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,058.7 | 155.0 | 6.83× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 102,274.3 | 14,959.5 | 6.84× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 487,360.7 | 71,283.8 | 6.84× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 7, float64 | 517,516.0 | 75,674.0 | 6.84× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 102,265.3 | 14,947.8 | 6.84× faster |
| broadcast to | 1,024 elements | 1,502.8 | 219.5 | 6.85× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,385.9 | 202.3 | 6.85× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 102,579.5 | 14,972.8 | 6.85× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,880.0 | 420.0 | 6.86× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 377,533.3 | 55,000.0 | 6.86× faster |
| linspace: dtype=int64 | 512 samples | 4,120.0 | 600.0 | 6.87× faster |
| fabs | 1,024 elements | 1,538.5 | 224.0 | 6.87× faster |
| diagflat | 32 elements | 2,584.5 | 376.2 | 6.87× faster |
| 3D vector squared length | pre-existing rows | 417.3 | 60.7 | 6.87× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,499.9 | 800.0 | 6.87× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 4,390.5 | 638.1 | 6.88× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 4,990.0 | 725.0 | 6.88× faster |
| linalg.det | 3 × 3 | 1,418.8 | 206.1 | 6.88× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 880,366.7 | 127,433.3 | 6.91× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 2,121,500.0 | 306,700.0 | 6.92× faster |
| expand dims | 3 elements | 1,043.7 | 150.7 | 6.92× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 333,478.0 | 48,124.3 | 6.93× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 1,646.0 | 237.5 | 6.93× faster |
| stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 301,666.7 | 43,500.1 | 6.93× faster |
| prod | 3 elements | 916.0 | 132.0 | 6.94× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,600.1 | 2,100.1 | 6.95× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,300.0 | 2,200.0 | 6.95× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,171.5 | 886.0 | 6.97× faster |
| isneginf | 3 elements | 871.2 | 125.0 | 6.97× faster |
| Output reuse: radians | 512 × 3, float64 | 1,600.0 | 229.5 | 6.97× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,438.0 | 636.2 | 6.98× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 331,133.3 | 47,466.7 | 6.98× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,000.1 | 2,150.1 | 6.98× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 355,133.3 | 50,900.0 | 6.98× faster |
| squared length | 3 elements | 424.5 | 60.7 | 6.99× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,602.8 | 229.3 | 6.99× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.1 | 300.1 | 7.00× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 1,164,500.0 | 166,400.0 | 7.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,500.1 | 500.1 | 7.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,100.1 | 300.0 | 7.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,270.7 | 324.2 | 7.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,276.2 | 325.0 | 7.00× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,180.0 | 310.0 | 7.03× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 337,101.7 | 47,906.3 | 7.04× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 8, float64 | 564,790.0 | 80,170.0 | 7.04× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 2,402.7 | 340.5 | 7.06× faster |
| Array method: mean | 3 elements | 1,342.0 | 189.7 | 7.07× faster |
| nanmin | 1,024 elements, finite/NaN | 1,735.0 | 245.0 | 7.08× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 396,334.5 | 55,930.0 | 7.09× faster |
| 2D vector squared length | pre-existing rows | 420.2 | 59.3 | 7.09× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,560.0 | 220.0 | 7.09× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 232,740.0 | 32,800.0 | 7.10× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,333.5 | 891.5 | 7.10× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 43,627.3 | 6,139.0 | 7.11× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 83,160.0 | 11,660.0 | 7.13× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 233,980.0 | 32,780.0 | 7.14× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 2,100.1 | 7.14× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 858,766.6 | 120,233.4 | 7.14× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,153.0 | 861.2 | 7.14× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 3,938,340.0 | 550,380.0 | 7.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,150.1 | 300.0 | 7.17× faster |
| linspace: dtype=bool | 512 samples | 3,805.0 | 530.0 | 7.18× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,546,500.0 | 215,233.4 | 7.19× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 862,460.0 | 120,000.0 | 7.19× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 1,869.5 | 260.0 | 7.19× faster |
| nanmax | 1,024 elements, finite/NaN | 1,742.5 | 242.3 | 7.19× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 35,937 × 2 × 3 | 1,128,160.0 | 156,740.0 | 7.20× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 500.1 | 7.20× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 1,874.0 | 260.2 | 7.20× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,599,500.0 | 221,800.0 | 7.21× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,171,700.0 | 716,380.0 | 7.22× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,158,880.0 | 714,460.0 | 7.22× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 83,500.0 | 11,560.0 | 7.22× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,880.0 | 260.0 | 7.23× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,700.0 | 235.0 | 7.23× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,573.7 | 217.5 | 7.24× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 15,433.0 | 2,132.8 | 7.24× faster |
| stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 270,233.3 | 37,300.0 | 7.24× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,580,166.6 | 217,966.7 | 7.25× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,899.9 | 400.0 | 7.25× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,840.5 | 391.5 | 7.26× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,249.9 | 2,100.1 | 7.26× faster |
| isclose | 1,024 elements | 10,584.0 | 1,455.7 | 7.27× faster |
| Output reuse: amax | 8 × 3, float64 | 1,257.5 | 172.5 | 7.29× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 300.1 | 7.33× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 300.0 | 7.33× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 300.0 | 7.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 299.9 | 7.34× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 299.9 | 7.34× faster |
| mean | 1,024 elements | 1,827.0 | 248.8 | 7.34× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,330.0 | 315.0 | 7.40× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 777,049.0 | 104,976.2 | 7.40× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 319,833.3 | 43,166.6 | 7.41× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 3,996,380.0 | 538,180.0 | 7.43× faster |
| Output reuse: any | 8 × 3, float64 | 1,156.7 | 155.5 | 7.44× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,610.0 | 1,690.0 | 7.46× faster |
| Output reuse: all | 8 × 3, float64 | 1,151.0 | 154.3 | 7.46× faster |
| Output reuse: amin | 8 × 3, float64 | 1,252.0 | 167.5 | 7.47× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 86,140.0 | 11,520.0 | 7.48× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,400,500.0 | 588,240.0 | 7.48× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,510.0 | 1,670.0 | 7.49× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,499.9 | 200.0 | 7.50× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,000.1 | 1,999.9 | 7.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.1 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.1 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.1 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.1 | 200.0 | 7.50× faster |
| zeros like | 3 elements | 659.1 | 87.8 | 7.51× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,464.5 | 194.8 | 7.52× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,502.5 | 199.5 | 7.53× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 14,700.0 | 1,950.1 | 7.54× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 68,324.0 | 9,062.0 | 7.54× faster |
| logical or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 69,058.0 | 9,136.0 | 7.56× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,350.0 | 1,630.0 | 7.58× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 1,121,980.0 | 148,020.0 | 7.58× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,492,180.0 | 588,660.0 | 7.63× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,350.1 | 699.9 | 7.64× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 318,124.5 | 41,599.0 | 7.65× faster |
| allclose | 1,024 elements | 11,837.5 | 1,547.7 | 7.65× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 409,004.8 | 53,466.0 | 7.65× faster |
| Output reuse: sum | 8 × 3, float64 | 1,152.3 | 150.2 | 7.67× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,806.0 | 883.8 | 7.70× faster |
| linspace: subnormal scalar endpoints, retstep=True | 512 samples | 3,820.0 | 495.0 | 7.72× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 287,600.0 | 37,233.3 | 7.72× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 337,621.0 | 43,689.5 | 7.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 14,700.0 | 1,900.1 | 7.74× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,250.0 | 420.0 | 7.74× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,550.0 | 200.0 | 7.75× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 1,121,700.0 | 144,620.0 | 7.76× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 322,733.3 | 41,033.4 | 7.87× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,755.0 | 3,390.0 | 7.89× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 2,061,060.0 | 260,500.0 | 7.91× faster |
| indices | 2 × 2 | 1,502.5 | 189.7 | 7.92× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,114,460.0 | 140,240.0 | 7.95× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,100.0 | 1,900.1 | 7.95× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 1,774.7 | 222.3 | 7.99× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,765.0 | 3,350.0 | 7.99× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,599.9 | 200.0 | 8.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,600.1 | 1,200.0 | 8.00× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,119,940.0 | 139,840.0 | 8.01× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 682,560.0 | 85,040.0 | 8.03× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,220.0 | 3,385.0 | 8.04× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,119,000.0 | 139,140.0 | 8.04× faster |
| cumprod | 3 elements | 806.7 | 100.3 | 8.05× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 11,078.9 | 1,375.4 | 8.05× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 201,255.2 | 24,954.3 | 8.06× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 201,133.2 | 24,918.8 | 8.07× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 202,030.5 | 24,978.8 | 8.09× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 201,316.0 | 24,845.5 | 8.10× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,180.0 | 3,350.0 | 8.11× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 337,397.5 | 41,581.7 | 8.11× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 400.0 | 8.12× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,585.0 | 195.0 | 8.13× faster |
| isposinf | 1,024 elements | 1,626.7 | 200.0 | 8.13× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 298,600.0 | 36,500.0 | 8.18× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 203,270.0 | 24,838.5 | 8.18× faster |
| Output reuse: logical and | 8 × 3, float64 | 867.5 | 106.0 | 8.18× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 203,074.8 | 24,813.2 | 8.18× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 285,940.0 | 34,840.0 | 8.21× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 11,317.5 | 1,377.2 | 8.22× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 1,147,560.0 | 139,240.0 | 8.24× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,650.0 | 200.0 | 8.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,299.9 | 400.0 | 8.25× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,299.9 | 400.0 | 8.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.1 | 400.0 | 8.25× faster |
| stack | 3 elements | 1,349.1 | 163.4 | 8.25× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 102,200.0 | 12,380.0 | 8.26× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,289.8 | 155.7 | 8.28× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 1,114,280.0 | 134,500.0 | 8.28× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 436,819.2 | 52,539.5 | 8.31× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,165.5 | 260.0 | 8.33× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 11,252.6 | 1,349.1 | 8.34× faster |
| diagflat | 3 elements | 2,299.8 | 275.0 | 8.36× faster |
| Output reuse: logical xor | 8 × 3, float64 | 846.5 | 101.0 | 8.38× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 1,690.0 | 201.5 | 8.39× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,752.2 | 208.8 | 8.39× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,450.0 | 410.0 | 8.41× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 11,414.0 | 1,356.1 | 8.42× faster |
| array split | 1,024 elements | 3,867.0 | 459.0 | 8.42× faster |
| Arguments: interp period | 8 elements | 5,656.7 | 671.3 | 8.43× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,306.2 | 155.0 | 8.43× faster |
| Arguments: split axis | 512 × 3, float64 | 3,800.0 | 450.0 | 8.44× faster |
| amin | 3 elements | 855.5 | 101.3 | 8.45× faster |
| 3D vector squared distance | pre-existing rows | 660.0 | 77.9 | 8.48× faster |
| isposinf | 3 elements | 1,074.3 | 126.7 | 8.48× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 300,200.0 | 35,360.0 | 8.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,699.9 | 200.0 | 8.50× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,550.0 | 300.0 | 8.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.1 | 200.0 | 8.50× faster |
| squared distance | 3 elements | 664.5 | 78.1 | 8.51× faster |
| amax | 3 elements | 866.8 | 101.7 | 8.52× faster |
| linspace: subnormal scalar endpoints | 512 samples | 3,750.0 | 440.0 | 8.52× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 6,755.0 | 790.0 | 8.55× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 41,187.5 | 4,800.0 | 8.58× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,743.0 | 203.0 | 8.59× faster |
| linspace: dtype=int64 | 8 samples | 3,265.0 | 380.0 | 8.59× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 870,305.7 | 101,086.5 | 8.61× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 1,307,280.0 | 151,380.0 | 8.64× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 18,441.2 | 2,129.5 | 8.66× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 299.9 | 8.67× faster |
| interp.periodic | 3 elements | 5,618.2 | 647.5 | 8.68× faster |
| sum | 3 elements | 886.0 | 101.8 | 8.70× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,180.0 | 2,890.0 | 8.71× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,960.0 | 2,860.0 | 8.73× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 220,888.3 | 25,295.3 | 8.73× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,710.0 | 310.0 | 8.74× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 220,907.7 | 25,233.5 | 8.75× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 220,495.7 | 25,134.7 | 8.77× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 220,468.7 | 25,095.5 | 8.79× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,200.0 | 250.0 | 8.80× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 413,160.0 | 46,920.0 | 8.81× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,740.5 | 197.5 | 8.81× faster |
| Output reuse: isneginf | 8 × 3, float64 | 803.5 | 91.0 | 8.83× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 874,260.0 | 98,980.0 | 8.83× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,650.0 | 299.9 | 8.84× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,872.5 | 663.3 | 8.85× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,337.8 | 1,617.3 | 8.87× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,625.0 | 3,340.0 | 8.87× faster |
| 2D vector squared distance | pre-existing rows | 664.8 | 74.7 | 8.90× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,799.8 | 1,100.1 | 8.91× faster |
| roll | 1,024 elements | 3,909.2 | 438.0 | 8.93× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,795.0 | 2,890.0 | 8.93× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,600.0 | 2,860.0 | 8.95× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,960.8 | 665.5 | 8.96× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 342,866.7 | 38,233.3 | 8.97× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,699.9 | 300.1 | 9.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,699.9 | 300.1 | 9.00× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,900.0 | 1,100.1 | 9.00× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,399.8 | 600.0 | 9.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 400.0 | 9.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 600.0 | 9.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 200.0 | 9.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 400.0 | 9.00× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 224,115.0 | 24,899.5 | 9.00× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,300.0 | 699.9 | 9.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,699.9 | 299.9 | 9.00× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 301,520.0 | 33,480.0 | 9.01× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 1,345,320.0 | 149,220.0 | 9.02× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 224,292.8 | 24,792.2 | 9.05× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,310.0 | 3,350.0 | 9.05× faster |
| split | 1,024 elements | 4,232.8 | 467.0 | 9.06× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,058.0 | 227.0 | 9.07× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 497,120.0 | 54,780.0 | 9.07× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.1 | 1,099.9 | 9.09× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,100.3 | 120.7 | 9.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 350.1 | 9.14× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,079.3 | 118.0 | 9.15× faster |
| any | 3 elements | 1,175.2 | 128.3 | 9.16× faster |
| nanmax | 3 elements, finite/NaN | 1,606.2 | 174.7 | 9.19× faster |
| Arguments: split axis | 8 × 3, float64 | 3,747.0 | 407.5 | 9.20× faster |
| nanmin | 3 elements, finite/NaN | 1,625.5 | 176.7 | 9.20× faster |
| array split | 3 elements | 3,286.0 | 354.3 | 9.28× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 233,300.2 | 25,117.5 | 9.29× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 234,332.7 | 25,224.5 | 9.29× faster |
| distance | 3 elements | 1,073.9 | 115.2 | 9.32× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,975.3 | 640.5 | 9.33× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,149,440.0 | 123,160.0 | 9.33× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 234,230.5 | 25,096.0 | 9.33× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 902,837.5 | 96,679.3 | 9.34× faster |
| 3D vector distance | pre-existing rows | 1,082.2 | 115.8 | 9.34× faster |
| Output reuse: logical or | 8 × 3, float64 | 863.2 | 92.2 | 9.36× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,975.7 | 635.5 | 9.40× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 234,024.5 | 24,875.7 | 9.41× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 6,323.5 | 663.3 | 9.53× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 512 × 3 × 9 | 12,042.9 | 1,257.2 | 9.58× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,201.2 | 125.3 | 9.59× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 1,914.5 | 199.5 | 9.60× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 510,460.0 | 52,780.0 | 9.67× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,225.0 | 230.0 | 9.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 350.1 | 9.71× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 393,775.8 | 40,423.0 | 9.74× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.1 | 400.0 | 9.75× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.1 | 400.0 | 9.75× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 15,770.0 | 1,616.0 | 9.76× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 512 × 3 × 9 | 12,000.0 | 1,228.6 | 9.77× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 371,233.3 | 37,966.7 | 9.78× faster |
| split | 3 elements | 3,666.5 | 374.8 | 9.78× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 399,000.8 | 40,724.3 | 9.80× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,900.0 | 600.0 | 9.83× faster |
| 2D vector distance | pre-existing rows | 1,080.3 | 109.9 | 9.83× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,711.5 | 173.5 | 9.86× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,850.0 | 1,299.9 | 9.89× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,240.0 | 3,360.0 | 9.89× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 330,900.0 | 33,420.0 | 9.90× faster |
| sum | 16,384 values, packed bool | 5,918.5 | 597.5 | 9.91× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 397,171.5 | 40,074.5 | 9.91× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,900.0 | 1,300.0 | 9.92× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 31,191.5 | 3,123.7 | 9.99× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,999.8 | 300.0 | 10.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 300.0 | 10.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 299.9 | 10.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 299.9 | 10.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 299.9 | 10.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 299.9 | 10.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 299.9 | 10.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 299.9 | 10.00× faster |
| argwhere | 3 elements | 1,331.2 | 132.8 | 10.03× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,380.5 | 337.0 | 10.03× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 248,952.5 | 24,792.5 | 10.04× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,675.0 | 3,350.0 | 10.05× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 6,413.0 | 637.7 | 10.06× faster |
| nansum | 1,024 elements, finite/NaN | 4,437.7 | 441.0 | 10.06× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,100.0 | 1,299.9 | 10.08× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 249,273.2 | 24,710.0 | 10.09× faster |
| linspace: dtype=bool | 8 samples | 3,040.0 | 300.0 | 10.13× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 6,923.5 | 681.0 | 10.17× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 6,397.5 | 625.0 | 10.24× faster |
| var | 1,024 elements | 5,608.0 | 546.2 | 10.27× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,570.0 | 250.0 | 10.28× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,099.9 | 300.1 | 10.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,099.9 | 300.1 | 10.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.1 | 300.1 | 10.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,099.9 | 299.9 | 10.34× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,099.9 | 299.9 | 10.34× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,099.9 | 299.9 | 10.34× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 299.9 | 10.34× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.1 | 299.9 | 10.34× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.1 | 299.9 | 10.34× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 7,561.9 | 723.8 | 10.45× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 11,156.1 | 1,066.7 | 10.46× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 7,511,160.0 | 717,960.0 | 10.46× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,150.0 | 300.0 | 10.50× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,990.0 | 760.0 | 10.51× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 7,566.7 | 719.0 | 10.52× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 426,460.5 | 40,462.0 | 10.54× faster |
| stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 268,599.9 | 25,400.0 | 10.57× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 6,595.0 | 623.5 | 10.58× faster |
| 2D tile | 2 × 3, reps (2, 2) | 1,976.0 | 186.7 | 10.58× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,299.9 | 500.1 | 10.60× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,301.3 | 216.7 | 10.62× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 799,906.7 | 75,301.5 | 10.62× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 6,647.5 | 625.0 | 10.64× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 54,998.5 | 5,167.2 | 10.64× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 300.1 | 10.66× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 300.1 | 10.66× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 300.1 | 10.66× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 300.1 | 10.66× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 300.1 | 10.66× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,199.9 | 300.0 | 10.67× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 299.9 | 10.67× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 299.9 | 10.67× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 11,347.4 | 1,063.2 | 10.67× faster |
| Arguments: tile reps | 8 × 3, float64 | 2,054.5 | 192.0 | 10.70× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 377,212.0 | 35,192.0 | 10.72× faster |
| linspace | 1,024 elements | 3,180.2 | 296.5 | 10.73× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,485.0 | 1,250.0 | 10.79× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,699.9 | 249.9 | 10.80× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,699.9 | 249.9 | 10.80× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,920.0 | 270.0 | 10.82× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 436,533.3 | 40,312.8 | 10.83× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 300.0 | 10.83× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 35,133.3 | 3,233.3 | 10.87× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 4,097 × 9 | 31,133.3 | 2,833.3 | 10.99× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,299.9 | 300.1 | 11.00× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,200.1 | 1,200.0 | 11.00× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,006.7 | 91.2 | 11.03× faster |
| std | 1,024 elements | 5,986.7 | 542.3 | 11.04× faster |
| all | 3 elements | 1,078.5 | 97.0 | 11.12× faster |
| linspace: endpoint=False | 512 samples | 2,905.0 | 260.0 | 11.17× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 8,139,580.0 | 727,820.0 | 11.18× faster |
| linalg.norm | 3 elements | 787.3 | 69.9 | 11.26× faster |
| 3D vector length (norm) | pre-existing rows | 791.7 | 70.0 | 11.31× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 4,097 × 3 × 9 | 91,400.0 | 8,066.7 | 11.33× faster |
| linspace: retstep=True | 512 samples | 3,070.0 | 270.0 | 11.37× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 31,133.3 | 2,733.4 | 11.39× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,620.0 | 230.0 | 11.39× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 10,835.1 | 943.9 | 11.48× faster |
| 2D vector length (norm) | pre-existing rows | 788.4 | 68.6 | 11.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 400.0 | 11.50× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,909.5 | 339.5 | 11.52× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 10,856.1 | 940.3 | 11.54× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 99,796.5 | 8,591.0 | 11.62× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 2,795.0 | 240.0 | 11.65× faster |
| tile | 3 elements | 1,669.3 | 143.2 | 11.65× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,280.0 | 710.0 | 11.66× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 300.1 | 11.66× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 828,744.2 | 71,048.5 | 11.66× faster |
| Arguments: size axis | 512 × 3, float64 | 1,400.0 | 120.0 | 11.67× faster |
| Arguments: unique equal nan | 8 elements | 4,593.0 | 391.8 | 11.72× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.2 | 400.0 | 11.75× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 91,233.4 | 7,733.3 | 11.80× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,900.2 | 499.9 | 11.80× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 11,145.6 | 942.1 | 11.83× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,599.8 | 300.1 | 11.99× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 300.0 | 12.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 249.9 | 12.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 499.9 | 12.00× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 13,380.7 | 1,110.5 | 12.05× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,831.8 | 234.8 | 12.06× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 10,763.2 | 891.2 | 12.08× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 33,281.8 | 2,754.5 | 12.08× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 29,608.3 | 2,450.0 | 12.09× faster |
| mean | 3 elements | 1,598.8 | 132.3 | 12.09× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 11,494.7 | 945.6 | 12.16× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,099.9 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,099.9 | 499.9 | 12.20× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 25,258.0 | 2,064.7 | 12.23× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 10,926.3 | 891.2 | 12.26× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 13,545.6 | 1,103.5 | 12.28× faster |
| sum | 128 values, packed bool | 1,264.5 | 102.8 | 12.31× faster |
| linspace: dtype=float64 | 512 samples | 3,330.0 | 270.0 | 12.33× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,200.0 | 499.9 | 12.40× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 4,910.2 | 394.5 | 12.45× faster |
| unique: return counts | 8 elements | 4,825.0 | 385.0 | 12.53× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,336.5 | 106.0 | 12.61× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 11,657.9 | 924.6 | 12.61× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 11,114.0 | 878.9 | 12.64× faster |
| any | 1,024 elements | 1,623.3 | 127.3 | 12.76× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 29,400.0 | 2,275.0 | 12.92× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 4,774.0 | 368.3 | 12.96× faster |
| Arguments: size axis | 8 × 3, float64 | 1,375.2 | 105.2 | 13.07× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 253,720.0 | 19,380.0 | 13.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,550.0 | 499.9 | 13.10× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,318.1 | 176.8 | 13.11× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 253,400.0 | 19,280.0 | 13.14× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 13,229.8 | 1,005.3 | 13.16× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 254,180.0 | 19,300.0 | 13.17× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,600.1 | 500.0 | 13.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,599.9 | 499.9 | 13.20× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 253,920.0 | 19,200.0 | 13.22× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 13,442.1 | 1,008.8 | 13.33× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 13,386.0 | 1,003.5 | 13.34× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,340.0 | 250.0 | 13.36× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,699.9 | 499.9 | 13.40× faster |
| Output reuse: var | 8 × 3, float64 | 5,257.8 | 392.2 | 13.40× faster |
| Output reuse: mean | 8 × 3, float64 | 2,138.5 | 158.5 | 13.49× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,699.9 | 200.0 | 13.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,099.9 | 300.1 | 13.66× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,099.9 | 300.0 | 13.67× faster |
| linspace: endpoint=False | 8 samples | 2,460.0 | 180.0 | 13.67× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 38,681.8 | 2,827.3 | 13.68× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 13,996.5 | 1,022.8 | 13.68× faster |
| roll | 3 elements | 3,516.0 | 255.3 | 13.77× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.1 | 500.1 | 14.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.1 | 500.1 | 14.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.1 | 499.9 | 14.00× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 2,848.0 | 202.8 | 14.05× faster |
| Arguments: randint dtype | 8 Boolean elements | 2,782.5 | 198.0 | 14.05× faster |
| linspace: retstep=True | 8 samples | 2,610.0 | 185.0 | 14.11× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,356.7 | 378.0 | 14.17× faster |
| arange: integer step float dtype | 10,000 elements | 29,891.8 | 2,094.3 | 14.27× faster |
| Arguments: unique options | 8 elements | 8,076.3 | 565.2 | 14.29× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,150.1 | 500.0 | 14.30× faster |
| normalize | 3 elements | 1,204.2 | 84.2 | 14.30× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,585.0 | 12,990.0 | 14.36× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,573,940.0 | 247,720.0 | 14.43× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 363,668.2 | 25,205.3 | 14.43× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.2 | 449.9 | 14.45× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 31,718.5 | 2,181.5 | 14.54× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 368,083.2 | 25,197.3 | 14.61× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 363,438.0 | 24,871.0 | 14.61× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,850.0 | 400.0 | 14.62× faster |
| 3D vector normalization | pre-existing rows | 1,238.8 | 84.1 | 14.72× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 32,545.8 | 2,195.0 | 14.83× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 25,153.3 | 1,694.2 | 14.85× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,950.1 | 400.0 | 14.88× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,699.9 | 449.9 | 14.89× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,999.8 | 400.0 | 15.00× faster |
| Arguments: var correction | 8 × 3, float64 | 5,326.8 | 353.3 | 15.08× faster |
| 2D vector normalization | pre-existing rows | 1,236.1 | 81.8 | 15.10× faster |
| Output reuse: std | 8 × 3, float64 | 5,456.2 | 360.5 | 15.14× faster |
| Array protocol: contains | 3 int64 elements | 875.9 | 57.6 | 15.21× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,050.0 | 200.0 | 15.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,099.9 | 400.0 | 15.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,099.9 | 400.0 | 15.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 400.0 | 15.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.2 | 400.0 | 15.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.2 | 400.0 | 15.25× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 19,287.5 | 1,262.5 | 15.28× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 10,626.3 | 694.7 | 15.30× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,150.1 | 400.0 | 15.38× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,199.8 | 400.0 | 15.50× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,199.9 | 400.0 | 15.50× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 110,362.5 | 7,074.3 | 15.60× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 19,287.5 | 1,225.0 | 15.74× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 10,814.0 | 686.0 | 15.76× faster |
| random.randint | 3 elements | 2,339.2 | 148.3 | 15.78× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 27,413.2 | 1,731.5 | 15.83× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 391,889.3 | 24,742.5 | 15.84× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,629.8 | 354.5 | 15.88× faster |
| Arguments: std correction | 8 × 3, float64 | 5,637.0 | 349.5 | 16.13× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 27,744.5 | 1,718.7 | 16.14× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,305.0 | 328.5 | 16.15× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 400.0 | 16.25× faster |
| arange: float dtype | 10,000 elements | 31,829.3 | 1,948.5 | 16.34× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,082.2 | 739.0 | 16.35× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,599.9 | 400.0 | 16.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,600.1 | 400.0 | 16.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.1 | 400.0 | 16.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.1 | 400.0 | 16.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.1 | 400.0 | 16.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,600.1 | 400.0 | 16.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,600.1 | 400.0 | 16.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.1 | 400.0 | 16.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,600.1 | 400.0 | 16.50× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,624.0 | 158.5 | 16.56× faster |
| linspace: dtype=float64 | 8 samples | 2,840.0 | 170.0 | 16.70× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 28,026.5 | 1,675.5 | 16.73× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,699.9 | 400.0 | 16.75× faster |
| unique: axis=0, return counts | 512 × 2 | 137,240.0 | 8,190.0 | 16.76× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 27,194.2 | 1,619.5 | 16.79× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 10,654.4 | 633.3 | 16.82× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 56,266.6 | 3,333.3 | 16.88× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,058.8 | 655.0 | 16.88× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,600.7 | 327.5 | 17.10× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 3,250.0 | 190.0 | 17.10× faster |
| nansum | 3 elements, finite/NaN | 2,280.8 | 132.7 | 17.18× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.1 | 400.0 | 17.25× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.1 | 400.0 | 17.25× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.2 | 400.0 | 17.25× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,950.0 | 400.0 | 17.37× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,999.8 | 400.0 | 17.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,999.9 | 400.0 | 17.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,999.9 | 400.0 | 17.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.1 | 400.0 | 17.50× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 11,187.7 | 636.8 | 17.57× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,050.0 | 400.0 | 17.62× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 151,630.0 | 8,550.0 | 17.73× faster |
| coplanar: integer points | 576 elements | 18,242.8 | 1,028.2 | 17.74× faster |
| unique: axis=0, return index | 512 × 2 | 143,530.0 | 8,035.0 | 17.86× faster |
| isclose | 16 × 16, strided float64, broadcast column | 10,744.5 | 599.2 | 17.93× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 56,233.3 | 3,033.3 | 18.54× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,899.9 | 350.1 | 19.71× faster |
| random.seed | seed value | 1,422.8 | 72.0 | 19.76× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,938.8 | 197.5 | 19.94× faster |
| linspace | 3 elements | 2,448.6 | 122.3 | 20.02× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 40,379.0 | 1,997.7 | 20.21× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,235.0 | 585.0 | 20.91× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 43,280.0 | 2,019.7 | 21.43× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,380.0 | 330.0 | 22.36× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,000.1 | 300.1 | 23.32× faster |
| var | 3 elements | 4,732.3 | 198.5 | 23.84× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,445.7 | 101.0 | 24.22× faster |
| linspace: subnormal scalar endpoints | 8 samples | 3,165.0 | 130.0 | 24.34× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 40,156.0 | 1,593.0 | 25.21× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 42,956.5 | 1,694.0 | 25.36× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 32,300.0 | 1,260.0 | 25.64× faster |
| allclose | 3 elements | 9,099.7 | 354.0 | 25.71× faster |
| std | 3 elements | 5,069.8 | 194.3 | 26.10× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 43,627.5 | 1,635.7 | 26.67× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 10,103.5 | 374.5 | 26.98× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 36,342.0 | 1,313.8 | 27.66× faster |
| Arguments: allclose atol | 8 × 3, float64 | 9,069.3 | 321.0 | 28.25× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 9,151.3 | 322.2 | 28.40× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 35,420.0 | 1,240.0 | 28.56× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 46,019.0 | 1,609.5 | 28.59× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 37,703.5 | 1,248.5 | 30.20× faster |
| unique: axis=0, return counts | 8 × 2 | 15,845.0 | 520.0 | 30.47× faster |
| unique: axis=0, return index | 8 × 2 | 13,910.0 | 455.0 | 30.57× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 102,780.0 | 3,340.0 | 30.77× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,869.3 | 538.7 | 31.31× faster |
| isclose | 3 elements | 7,864.5 | 246.5 | 31.90× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,390.0 | 605.0 | 32.05× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 8,877.8 | 269.5 | 32.94× faster |
| unique | 3 elements | 5,000.0 | 151.1 | 33.09× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 7,976.0 | 231.3 | 34.49× faster |
| Arguments: isclose atol | 8 × 3, float64 | 7,918.3 | 216.0 | 36.66× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 31,862.2 | 866.2 | 36.78× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 32,351.5 | 870.0 | 37.19× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 64,204.2 | 1,211.0 | 53.02× faster |
| 3D vector cross product | pre-existing rows | 9,729.0 | 88.9 | 109.44× faster |
| cross | 3 elements | 9,817.0 | 89.0 | 110.34× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 22,784.5 | 174.2 | 130.76× faster |
| Array protocol: repr | 3 int64 elements | 11,177.0 | 82.7 | 135.17× faster |
| coplanar | 4 points | 12,374.2 | 87.5 | 141.42× faster |
| coplanar | 1,024 points | 733,435.3 | 1,161.7 | 631.32× faster |
| get vector math | Python setting | — | 54.1 | — |
| set vector math | Python setting | — | 46.3 | — |
| vector math | Python setting | — | 804.3 | — |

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

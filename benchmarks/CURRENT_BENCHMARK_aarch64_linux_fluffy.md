# nvarray full benchmark (aarch64, linux)

**Run started** 2026-12-24 00:00 MST on **fluffy**

Transcendental math: **scalar default**

**10087 benchmark measurements** · **5042 NumPy comparisons**

nvarray faster than NumPy: **4836/5042**
Output reuse at or above 2.0× NumPy: **946/1372**
Median nvarray vs NumPy: **2.52× faster** · Average nvarray vs NumPy: **3.80× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Contour: same column **NumPy wins** | 10,000 × 2, float64 | 195.0 | 1,699.9 | 8.72× slower |
| Contour: column slice add **NumPy wins** | 10,000 × 2, float64 | 2,405.0 | 4,780.0 | 1.99× slower |
| Arguments: sort axis **NumPy wins** | 512 × 3, float64 | 27,185.0 | 52,860.0 | 1.94× slower |
| Arguments: argsort axis **NumPy wins** | 512 × 3, float64 | 28,450.0 | 53,135.0 | 1.87× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 307.0 | 561.0 | 1.83× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,000.0 | 23,620.0 | 1.82× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,080.0 | 23,640.0 | 1.81× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,200.0 | 23,400.0 | 1.77× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,600.0 | 23,560.0 | 1.73× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 360.0 | 620.0 | 1.72× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,360.0 | 24,640.0 | 1.72× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,360.0 | 24,600.0 | 1.71× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,380.0 | 24,580.0 | 1.71× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,460.0 | 24,700.0 | 1.71× slower |
| Contour: same column **NumPy wins** | 1,000 × 2, float64 | 159.0 | 251.0 | 1.58× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,560.0 | 27,639.8 | 1.57× slower |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, float64 | 63,166.0 | 97,298.0 | 1.54× slower |
| Output reuse: divide: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, float64 | 63,912.0 | 97,230.0 | 1.52× slower |
| Output reuse: divide: rank 1, same shape, right **Below 2.0×** | 300,000, float64 | 64,026.0 | 96,928.0 | 1.51× slower |
| Arguments: repeat counts **NumPy wins** | 512 × 3, float64 | 4,060.0 | 6,140.0 | 1.51× slower |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, float64 | 67,126.0 | 101,146.0 | 1.51× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,720.0 | 22,180.0 | 1.51× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,800.0 | 22,160.0 | 1.50× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,880.0 | 23,680.0 | 1.49× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,780.0 | 23,520.0 | 1.49× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,800.0 | 23,540.0 | 1.49× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,780.0 | 22,020.0 | 1.49× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,140.0 | 24,000.0 | 1.49× slower |
| divide: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, float64 | 63,264.0 | 94,024.0 | 1.49× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,380.0 | 21,240.0 | 1.48× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,960.0 | 22,080.0 | 1.48× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,500.0 | 25,720.0 | 1.47× slower |
| Contour: bound column add **NumPy wins** | 10,000 × 2, float64 | 2,110.0 | 3,090.0 | 1.46× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,380.0 | 21,019.8 | 1.46× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,580.0 | 25,620.0 | 1.46× slower |
| divide: rank 1, same shape, in-place **NumPy wins** | 300,000, float64 | 66,406.0 | 96,530.0 | 1.45× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,460.0 | 21,000.0 | 1.45× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,620.0 | 25,560.0 | 1.45× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,460.0 | 20,939.8 | 1.45× slower |
| Output reuse: divide: rank 1, same shape, left **Below 2.0×** | 300,000, float64 | 67,258.0 | 97,142.0 | 1.44× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,600.0 | 21,000.0 | 1.44× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,660.0 | 20,940.0 | 1.43× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,600.0 | 20,820.0 | 1.43× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,740.0 | 20,880.0 | 1.42× slower |
| argmax: axis=0, width 128, float64, reversed, periodic **NumPy wins** | 4,097 × 128 | 516,533.0 | 729,999.7 | 1.41× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 39,460.0 | 55,620.0 | 1.41× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,280.0 | 22,940.0 | 1.41× slower |
| norm: rank 2, int64, contiguous, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 68,260.0 | 96,060.0 | 1.41× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,200.0 | 22,779.8 | 1.41× slower |
| stack: rank 3, bool, contiguous, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 26,400.0 | 37,100.0 | 1.41× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 26,400.0 | 37,033.3 | 1.40× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,220.0 | 22,740.0 | 1.40× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,220.0 | 22,700.0 | 1.40× slower |
| argmax: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 4,097 × 64 | 256,500.0 | 357,266.7 | 1.39× slower |
| argmax: axis=0, width 128, float64, packed, irregular **NumPy wins** | 4,097 × 128 | 523,066.7 | 725,600.0 | 1.39× slower |
| norm: rank 1, int64, contiguous, axis=None, ord=2 **NumPy wins** | 35,937 elements | 23,100.0 | 31,940.0 | 1.38× slower |
| Output reuse: divide: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, float64 | 76,434.0 | 103,242.0 | 1.35× slower |
| argmax: axis=0, width 128, float64, packed, periodic **NumPy wins** | 4,097 × 128 | 556,766.7 | 742,466.3 | 1.33× slower |
| divide: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 74,306.0 | 98,634.0 | 1.33× slower |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, float64 | 1,432.0 | 1,900.0 | 1.33× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 63.5 | 83.8 | 1.32× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 44,380.0 | 58,500.0 | 1.32× slower |
| argmax: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 4,097 × 128 | 502,533.3 | 650,099.7 | 1.29× slower |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, float64 | 1,494.0 | 1,924.0 | 1.29× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 45,020.0 | 57,279.8 | 1.27× slower |
| Contour: read-only buffer **NumPy wins** | 36 × 2, float64 | 376.5 | 479.0 | 1.27× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 38,680.0 | 49,200.0 | 1.27× slower |
| Contour: read-only buffer **NumPy wins** | 1,000 × 2, float64 | 377.5 | 480.0 | 1.27× slower |
| Contour: read-only buffer **NumPy wins** | 100 × 2, float64 | 374.0 | 475.5 | 1.27× slower |
| Contour: read-only buffer **NumPy wins** | 12 × 2, float64 | 374.5 | 475.5 | 1.27× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 67.2 | 84.7 | 1.26× slower |
| logical and: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 9,250.0 | 11,444.0 | 1.24× slower |
| divide: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,398.0 | 1,720.0 | 1.23× slower |
| logical and: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 9,480.0 | 11,372.0 | 1.20× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 685.5 | 821.1 | 1.20× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 76,900.0 | 91,666.7 | 1.19× slower |
| norm: rank 2, int64, reversed, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 80,640.0 | 96,040.0 | 1.19× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 39,040.0 | 46,360.0 | 1.19× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 49,820.0 | 59,120.0 | 1.19× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 13,738.5 | 16,276.5 | 1.18× slower |
| logical and: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 9,946.0 | 11,758.0 | 1.18× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 76,966.7 | 90,966.7 | 1.18× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 77,000.0 | 90,833.3 | 1.18× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first **NumPy wins** | 4,097 × 9 | 26,200.0 | 30,800.0 | 1.18× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 26,300.0 | 30,833.3 | 1.17× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 26,266.7 | 30,766.7 | 1.17× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 39,240.0 | 45,960.0 | 1.17× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 43,380.0 | 50,700.0 | 1.17× slower |
| minimum **NumPy wins** | 512 × 1, float64 | 411.8 | 480.2 | 1.17× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 690.6 | 799.6 | 1.16× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 10,271.4 | 11,885.7 | 1.16× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 10,285.7 | 11,885.7 | 1.16× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 10,285.7 | 11,871.4 | 1.15× slower |
| stack: rank 3, bool, contiguous, axis=1 **NumPy wins** | 576 × 3 × 5 | 5,200.0 | 5,972.7 | 1.15× slower |
| norm: rank 1, int64, contiguous, axis=None, ord=1 **NumPy wins** | 35,937 elements | 18,640.0 | 21,340.0 | 1.14× slower |
| norm: rank 1, int64, reversed, axis=None, ord=2 **NumPy wins** | 35,937 elements | 28,000.0 | 32,000.0 | 1.14× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 5,209.1 | 5,890.9 | 1.13× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 512 × 9 | 3,828.6 | 4,314.3 | 1.13× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 512 × 9 | 3,833.3 | 4,314.3 | 1.13× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first **NumPy wins** | 512 × 9 | 3,842.9 | 4,314.3 | 1.12× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 26,900.0 | 29,680.0 | 1.10× slower |
| argmax: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 4,097 × 64 | 257,533.3 | 283,766.7 | 1.10× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 426.0 | 467.0 | 1.10× slower |
| argmin: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 4,097 × 128 | 502,333.3 | 548,166.7 | 1.09× slower |
| concatenate: rank 4, bool, contiguous, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 4,001.5 | 4,362.5 | 1.09× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 76,933.3 | 83,800.0 | 1.09× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 76,933.3 | 83,600.0 | 1.09× slower |
| argmin: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 4,097 × 64 | 257,200.0 | 279,233.3 | 1.09× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 26,266.7 | 28,433.3 | 1.08× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 412.0 | 445.0 | 1.08× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 26,266.7 | 28,366.7 | 1.08× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 19,120.0 | 20,640.0 | 1.08× slower |
| concatenate: rank 4, bool, stepped, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 4,020.5 | 4,333.0 | 1.08× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 431.5 | 465.0 | 1.08× slower |
| divide: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, float64 | 81,718.0 | 88,006.0 | 1.08× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 436.0 | 469.5 | 1.08× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 433.0 | 464.0 | 1.07× slower |
| Arguments: rollaxis start **NumPy wins** | 8 × 1 × 3, float64 | 561.2 | 601.2 | 1.07× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 10,257.1 | 10,985.7 | 1.07× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 10,271.4 | 10,985.7 | 1.07× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 411.0 | 439.0 | 1.07× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 412.5 | 440.0 | 1.07× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 48,980.0 | 52,220.0 | 1.07× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 59,280.0 | 63,119.8 | 1.06× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 435.0 | 463.0 | 1.06× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 414.5 | 439.0 | 1.06× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 23,040.0 | 24,400.0 | 1.06× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 433.5 | 459.0 | 1.06× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 19,566.7 | 20,700.0 | 1.06× slower |
| bitwise or: rank 1, same shape, allocate **NumPy wins** | 300,000, int64 | 76,224.0 | 80,400.0 | 1.05× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 26,820.0 | 28,280.0 | 1.05× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 417.5 | 440.0 | 1.05× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 512 × 9 | 3,819.0 | 4,023.8 | 1.05× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 512 × 9 | 3,819.0 | 4,023.8 | 1.05× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 440.5 | 463.5 | 1.05× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 9 | 19,433.3 | 20,433.3 | 1.05× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 431.5 | 453.5 | 1.05× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 432.5 | 454.5 | 1.05× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 431.0 | 452.5 | 1.05× slower |
| argmin: axis=0, width 128, float64, packed, periodic **NumPy wins** | 4,097 × 128 | 521,100.0 | 546,933.0 | 1.05× slower |
| Arguments: rollaxis start **NumPy wins** | 512 × 1 × 3, float64 | 620.0 | 650.0 | 1.05× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 19,466.7 | 20,400.0 | 1.05× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 45,340.0 | 47,500.0 | 1.05× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 26,880.0 | 28,060.0 | 1.04× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 433.5 | 452.5 | 1.04× slower |
| divide: rank 1, same shape, allocate **NumPy wins** | 300,000, float64 | 76,760.0 | 79,900.0 | 1.04× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 77,000.0 | 80,066.7 | 1.04× slower |
| bitwise xor: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, bool | 8,050.0 | 8,358.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 66.0 | 68.5 | 1.04× slower |
| argmin: axis=0, width 128, float64, packed, irregular **NumPy wins** | 4,097 × 128 | 506,266.3 | 524,999.7 | 1.04× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 4,097 × 9 | 26,266.7 | 27,200.0 | 1.04× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 437.5 | 453.0 | 1.04× slower |
| Output reuse: divide: rank 1, same shape, separate **Below 2.0×** | 300,000, float64 | 78,990.0 | 81,746.0 | 1.03× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 437.0 | 452.0 | 1.03× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 19,533.3 | 20,200.0 | 1.03× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 434.5 | 449.0 | 1.03× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 43,800.0 | 45,240.0 | 1.03× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 19,533.3 | 20,166.7 | 1.03× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 9 | 19,700.0 | 20,300.0 | 1.03× slower |
| bitwise xor: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, int64 | 78,246.0 | 80,622.0 | 1.03× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 415.0 | 427.5 | 1.03× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 11,100.0 | 11,400.0 | 1.03× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 414.5 | 425.5 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 66.5 | 68.3 | 1.03× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 19,666.7 | 20,166.7 | 1.03× slower |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, float64 | 77,978.0 | 79,906.0 | 1.02× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first **NumPy wins** | 4,097 × 9 | 30,233.3 | 30,966.7 | 1.02× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 27,560.0 | 28,220.0 | 1.02× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 19,766.7 | 20,233.3 | 1.02× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 23,400.0 | 23,940.0 | 1.02× slower |
| divide: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, float64 | 78,812.0 | 80,558.0 | 1.02× slower |
| bitwise and: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, int64 | 74,322.0 | 75,826.0 | 1.02× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 89,166.7 | 90,966.7 | 1.02× slower |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 8,034.0 | 8,194.0 | 1.02× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 89,100.0 | 90,866.7 | 1.02× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 44,780.0 | 45,660.0 | 1.02× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 22,640.0 | 23,080.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 66.7 | 68.0 | 1.02× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first **NumPy wins** | 4,097 × 9 | 30,300.0 | 30,866.7 | 1.02× slower |
| Array method: tolist **NumPy wins** | 3 elements | 128.2 | 130.6 | 1.02× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first **NumPy wins** | 4,097 × 9 | 30,366.7 | 30,900.0 | 1.02× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 435.0 | 442.5 | 1.02× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 89,333.3 | 90,866.7 | 1.02× slower |
| bitwise or: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, bool | 7,676.0 | 7,802.0 | 1.02× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 436.0 | 442.0 | 1.01× slower |
| concatenate: rank 4, int64, reversed, axis=2 **NumPy wins** | 35,937 × 2 × 3 × 3 | 961,379.8 | 974,199.6 | 1.01× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 11,871.4 | 12,028.6 | 1.01× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 22,940.0 | 23,240.0 | 1.01× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first **NumPy wins** | 4,097 × 9 | 30,466.7 | 30,833.3 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.4 | 54.0 | 1.01× slower |
| bitwise and: rank 1, same shape, allocate **NumPy wins** | 300,000, int64 | 75,890.0 | 76,762.0 | 1.01× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 512 × 9 | 3,833.3 | 3,876.2 | 1.01× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 14,766.7 | 14,900.0 | 1.01× slower |
| Contour: column slice add **NumPy wins** | 1,000 × 2, float64 | 747.0 | 753.0 | 1.01× slower |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 7,688.0 | 7,748.0 | 1.01× slower |
| concatenate: rank 4, bool, stepped, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 215,460.0 | 217,120.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.2 | 67.7 | 1.01× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 11,928.6 | 12,014.3 | 1.01× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 449.0 | 451.5 | 1.01× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first **NumPy wins** | 512 × 9 | 4,376.2 | 4,400.0 | 1.01× slower |
| Output reuse: logical xor: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 9,124.0 | 9,166.0 | 1.00× slower |
| Output reuse: logical xor: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 9,108.0 | 9,146.0 | 1.00× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 90,766.7 | 91,133.3 | 1.00× slower |
| bitwise and: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, bool | 7,670.0 | 7,684.0 | 1.00× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 12,028.6 | 12,042.9 | 1.00× slower |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 27,340.0 | 27,340.0 | same speed |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 12,800.0 | 1.00× faster |
| logical or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,200.0 | 9,184.0 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 53.5 | 53.4 | 1.00× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 18,900.0 | 18,860.0 | 1.00× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 9,559.5 | 9,532.0 | 1.00× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 19,340.0 | 19,280.0 | 1.00× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, bool | 7,684.0 | 7,660.0 | 1.00× faster |
| Output reuse: logical and: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 7,778.0 | 7,752.0 | 1.00× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 9,578.0 | 9,522.0 | 1.01× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,886.0 | 1,874.8 | 1.01× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 19,060.0 | 18,920.0 | 1.01× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 3,155.0 | 3,130.0 | 1.01× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 11,537.9 | 11,441.0 | 1.01× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 7,718.0 | 7,650.0 | 1.01× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 1,012.7 | 1,003.5 | 1.01× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 40,066.7 | 39,700.0 | 1.01× faster |
| Output reuse: logical and: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 8,094.0 | 8,006.0 | 1.01× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, int64 | 79,578.0 | 78,700.0 | 1.01× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 12,114.1 | 11,971.4 | 1.01× faster |
| arctan2 | 1,024 elements | 8,421.1 | 8,314.3 | 1.01× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, int64 | 79,142.0 | 78,100.0 | 1.01× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 496,766.7 | 490,033.3 | 1.01× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 27,566.0 | 27,188.5 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 13,900.0 | 1.01× faster |
| Output reuse: logical or: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 7,664.0 | 7,550.0 | 1.02× faster |
| Output reuse: logical and: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 7,728.0 | 7,610.0 | 1.02× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, int64 | 80,216.0 | 78,946.0 | 1.02× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 4,433.3 | 4,361.9 | 1.02× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 11,500.0 | 1.02× faster |
| logical or: rank 2, same shape, allocate | 100,000 × 3, bool | 9,178.0 | 9,018.0 | 1.02× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 216,660.0 | 212,760.0 | 1.02× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 16,400.0 | 16,100.0 | 1.02× faster |
| logical xor: rank 2, same shape, allocate | 100,000 × 3, bool | 9,606.0 | 9,430.0 | 1.02× faster |
| Output reuse: logical xor: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 7,616.0 | 7,474.0 | 1.02× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 10,377.0 | 10,173.5 | 1.02× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 512 × 3 × 9 | 10,814.3 | 10,600.0 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 9,800.0 | 1.02× faster |
| minimum | 35,937 × 1, float64 | 9,095.5 | 8,909.7 | 1.02× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 26,879.8 | 26,320.0 | 1.02× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 22,320.0 | 21,839.8 | 1.02× faster |
| stack: rank 3, bool, inner step, axis=0 | 4,097 × 3 × 5 | 15,333.3 | 15,000.0 | 1.02× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,246.7 | 5,127.5 | 1.02× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, bool | 9,338.0 | 9,124.0 | 1.02× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 27,464.0 | 26,832.0 | 1.02× faster |
| Output reuse: logical xor: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 7,702.0 | 7,522.0 | 1.02× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 11,061.5 | 10,797.0 | 1.02× faster |
| Output reuse: logical or: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 7,684.0 | 7,490.0 | 1.03× faster |
| sinh | 1,024 elements | 6,476.5 | 6,310.2 | 1.03× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,843.8 | 1,796.2 | 1.03× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 8,316.0 | 8,100.0 | 1.03× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 39,600.0 | 38,566.7 | 1.03× faster |
| Output reuse: divide: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, float64 | 78,724.0 | 76,662.0 | 1.03× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 7,331.5 | 7,138.0 | 1.03× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,226.2 | 6,060.2 | 1.03× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 5,503.8 | 5,351.0 | 1.03× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 7,599.5 | 7,382.2 | 1.03× faster |
| arcsinh | 1,024 elements | 6,908.5 | 6,705.2 | 1.03× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 4,500.0 | 4,366.7 | 1.03× faster |
| log10 | 1,024 elements | 5,278.2 | 5,118.7 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,100.0 | 12,700.0 | 1.03× faster |
| expm1 | 1,024 elements | 3,855.7 | 3,736.0 | 1.03× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,954.2 | 1,893.0 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 6,448.0 | 6,245.7 | 1.03× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 7,672.0 | 7,426.0 | 1.03× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 10,956.8 | 10,596.2 | 1.03× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 7,684.0 | 7,430.0 | 1.03× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 27,620.0 | 26,700.0 | 1.03× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 19,160.0 | 18,520.0 | 1.03× faster |
| Output reuse: logical or: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 8,028.0 | 7,752.0 | 1.04× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 19,480.0 | 18,800.0 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,300.0 | 13,800.0 | 1.04× faster |
| Output reuse: logical and: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 9,808.0 | 9,458.0 | 1.04× faster |
| Output reuse: logical and: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 9,410.0 | 9,068.0 | 1.04× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, bool | 9,790.0 | 9,434.0 | 1.04× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 6,482.5 | 6,246.0 | 1.04× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,854.5 | 7,565.0 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 86,503.8 | 83,314.3 | 1.04× faster |
| log1p | 1,024 elements | 5,007.2 | 4,821.2 | 1.04× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 79,332.0 | 76,380.0 | 1.04× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, bool | 9,932.0 | 9,560.0 | 1.04× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 19,140.0 | 18,400.0 | 1.04× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,418.0 | 9,050.0 | 1.04× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 6,217.0 | 5,972.3 | 1.04× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,140.0 | 15,500.0 | 1.04× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 70,660.0 | 67,820.0 | 1.04× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 22,380.0 | 21,480.0 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 11,900.0 | 1.04× faster |
| arcsin | 1,024 elements | 4,116.0 | 3,939.0 | 1.04× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, int64 | 63,368.0 | 60,640.0 | 1.04× faster |
| logical xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,356.0 | 8,952.0 | 1.05× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 1,605.0 | 1,534.5 | 1.05× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 9,354.0 | 8,922.0 | 1.05× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 39,733.3 | 37,866.7 | 1.05× faster |
| Output reuse: logical and: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 8,256.0 | 7,866.0 | 1.05× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 7,829.5 | 7,456.0 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 221.3 | 210.7 | 1.05× faster |
| sin | 1,024 elements | 3,951.6 | 3,761.0 | 1.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,300.0 | 9,800.0 | 1.05× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 22,860.0 | 21,740.0 | 1.05× faster |
| Output reuse: logical or: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 9,370.0 | 8,906.0 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 11,400.0 | 1.05× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 950.0 | 1.05× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,360.0 | 15,540.0 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 74,241.3 | 70,517.5 | 1.05× faster |
| Output reuse: logical xor: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 8,190.0 | 7,772.0 | 1.05× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, int64 | 81,060.0 | 76,916.0 | 1.05× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,418.0 | 8,914.0 | 1.06× faster |
| Output reuse: logical or: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 9,866.0 | 9,338.0 | 1.06× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 5,858.7 | 5,543.0 | 1.06× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 64,294.0 | 60,788.0 | 1.06× faster |
| arctan | 1,024 elements | 3,479.5 | 3,289.5 | 1.06× faster |
| logical or: rank 1, same shape, allocate | 300,000, bool | 9,820.0 | 9,280.0 | 1.06× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,120.0 | 15,220.0 | 1.06× faster |
| logical xor: rank 1, same shape, allocate | 300,000, bool | 9,344.0 | 8,816.0 | 1.06× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, bool | 8,264.0 | 7,792.0 | 1.06× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 7,986.0 | 7,528.0 | 1.06× faster |
| Array method: tolist | 1,024 elements | 15,914.0 | 15,000.0 | 1.06× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, int64 | 64,578.0 | 60,822.0 | 1.06× faster |
| multiply: rank 2, same shape, in-place | 100,000 × 3, float64 | 62,976.0 | 59,298.0 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 11,200.0 | 1.06× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,548.0 | 8,986.0 | 1.06× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, int64 | 63,734.0 | 59,982.0 | 1.06× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 5,851.5 | 5,503.7 | 1.06× faster |
| cos | 1,024 elements | 4,233.4 | 3,978.9 | 1.06× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 9,816.0 | 9,224.0 | 1.06× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 16,240.0 | 15,260.0 | 1.06× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 9,444.0 | 8,872.0 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,800.0 | 12,000.0 | 1.07× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 8,456.0 | 7,922.0 | 1.07× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, bool | 9,448.0 | 8,848.0 | 1.07× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 4,623.8 | 4,323.8 | 1.07× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, int64 | 64,088.0 | 59,868.0 | 1.07× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 11,234.0 | 10,494.1 | 1.07× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 17,840.0 | 16,660.0 | 1.07× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 63,480.0 | 59,280.0 | 1.07× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 64,836.0 | 60,524.0 | 1.07× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 19,300.0 | 18,000.0 | 1.07× faster |
| Output reuse: logical or: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 7,976.0 | 7,430.0 | 1.07× faster |
| stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 23,733.3 | 22,100.0 | 1.07× faster |
| 2D reflected true division | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 2,700.0 | 1.07× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 16,160.0 | 15,020.0 | 1.08× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 45,133.3 | 41,933.3 | 1.08× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, int64 | 65,114.0 | 60,466.0 | 1.08× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,832.0 | 1,700.2 | 1.08× faster |
| Output reuse: logical xor: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 8,016.0 | 7,432.0 | 1.08× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, bool | 9,506.0 | 8,812.0 | 1.08× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 67,554.0 | 62,610.0 | 1.08× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 481,219.8 | 445,719.8 | 1.08× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, bool | 8,370.0 | 7,752.0 | 1.08× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 41,166.7 | 38,100.0 | 1.08× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,841.7 | 1,702.8 | 1.08× faster |
| tan | 1,024 elements | 4,415.6 | 4,079.0 | 1.08× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 24,880.0 | 22,940.0 | 1.08× faster |
| pow | 1,024 elements | 6,894.6 | 6,355.7 | 1.08× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 24,333.3 | 22,400.0 | 1.09× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, int64 | 71,534.0 | 65,850.0 | 1.09× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, bool | 7,948.0 | 7,316.0 | 1.09× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 16,120.0 | 14,820.0 | 1.09× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 28,800.0 | 26,440.0 | 1.09× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,372.5 | 4,013.0 | 1.09× faster |
| sin out **Below 2.0×** | 512 elements | 2,250.0 | 2,060.0 | 1.09× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,150.0 | 1,050.0 | 1.10× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 23,360.0 | 21,320.0 | 1.10× faster |
| stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 24,300.0 | 22,166.7 | 1.10× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 263,566.7 | 240,300.0 | 1.10× faster |
| Arguments: asarray copy | 8 × 3, float64 | 116.0 | 105.5 | 1.10× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,845.5 | 2,584.5 | 1.10× faster |
| subtract: rank 2, same shape, in-place | 100,000 × 3, float64 | 65,950.0 | 59,892.0 | 1.10× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 6,645.5 | 6,004.0 | 1.11× faster |
| Array method: tobytes | 3 elements | 96.3 | 87.0 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,676.0 | 64,682.3 | 1.11× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 476,919.8 | 430,260.0 | 1.11× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 4,361.9 | 3,933.3 | 1.11× faster |
| Arguments: array copy | 8 × 3, float64 | 116.5 | 105.0 | 1.11× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| arccos | 1,024 elements | 4,571.7 | 4,112.8 | 1.11× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 30,333.3 | 27,266.7 | 1.11× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 30,400.0 | 27,300.0 | 1.11× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 89,166.7 | 80,066.7 | 1.11× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 89,233.3 | 80,033.3 | 1.11× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 11,900.0 | 10,671.4 | 1.12× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,428.0 | 3,966.5 | 1.12× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,863.0 | 2,564.5 | 1.12× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 919,299.6 | 823,359.6 | 1.12× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 30,433.0 | 27,233.3 | 1.12× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 25,420.0 | 22,740.0 | 1.12× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 89,566.7 | 80,066.3 | 1.12× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 11,942.9 | 10,671.4 | 1.12× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,965.2 | 1,752.7 | 1.12× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 30,500.0 | 27,200.0 | 1.12× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 4,604.8 | 4,100.0 | 1.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.13× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.13× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 4,428.6 | 3,933.3 | 1.13× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 90,266.7 | 80,133.3 | 1.13× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 12,000.0 | 10,642.9 | 1.13× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 24,600.0 | 21,760.0 | 1.13× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 25,533.3 | 22,566.7 | 1.13× faster |
| add: rank 2, same shape, in-place | 100,000 × 3, float64 | 67,830.0 | 59,860.0 | 1.13× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, bool | 10,452.0 | 9,192.0 | 1.14× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 8,550.0 | 7,512.5 | 1.14× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 8,550.0 | 7,512.5 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 59,166.8 | 51,946.0 | 1.14× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 8,562.5 | 7,512.5 | 1.14× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 8,562.5 | 7,512.5 | 1.14× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 12,100.0 | 10,614.3 | 1.14× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| minimum: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 16,340.0 | 14,280.0 | 1.14× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 2,131.5 | 1,860.5 | 1.15× faster |
| power | 1,024 elements | 6,906.4 | 6,014.4 | 1.15× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 4,504.8 | 3,909.5 | 1.15× faster |
| Arguments: ravel multi index modes | 512 elements | 2,420.0 | 2,100.0 | 1.15× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,139.7 | 8,792.5 | 1.15× faster |
| divide: rank 2, same shape, allocate | 2,048 × 3, float64 | 1,896.0 | 1,642.0 | 1.15× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 25,960.0 | 22,480.0 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 227.5 | 197.0 | 1.15× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 61,700.0 | 53,200.0 | 1.16× faster |
| Contour: bound column add | 1,000 × 2, float64 | 500.5 | 431.0 | 1.16× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 26,133.3 | 22,466.7 | 1.16× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 9,350.0 | 8,037.5 | 1.16× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 936,399.8 | 803,839.6 | 1.16× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 43,466.7 | 37,266.7 | 1.17× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 27,000.0 | 23,140.0 | 1.17× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 9,375.0 | 8,025.0 | 1.17× faster |
| Array method: transpose | 3 elements | 195.5 | 166.7 | 1.17× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 8,978.0 | 7,649.0 | 1.17× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,350.0 | 7,962.5 | 1.17× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 11,700.0 | 9,950.0 | 1.18× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 11,700.0 | 9,950.0 | 1.18× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 11,700.0 | 9,950.0 | 1.18× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 1,277.5 | 1,085.5 | 1.18× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 11,716.7 | 9,950.0 | 1.18× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, float64 | 1,882.0 | 1,598.0 | 1.18× faster |
| minimum: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 14,820.0 | 12,580.0 | 1.18× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 8,969.5 | 7,612.5 | 1.18× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 5,916.7 | 5,016.7 | 1.18× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 401.2 | 340.0 | 1.18× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 4,728.0 | 4,001.0 | 1.18× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,100.0 | 1.18× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,412.5 | 7,962.5 | 1.18× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,040.0 | 12,720.0 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,224.5 | 1,035.3 | 1.18× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 5,925.0 | 5,008.3 | 1.18× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 5,941.7 | 5,016.7 | 1.18× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 5,941.7 | 5,016.6 | 1.18× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 6,463.6 | 5,454.5 | 1.18× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,900.0 | 13,400.0 | 1.19× faster |
| Array method: reshape | 1,024 elements | 167.8 | 141.4 | 1.19× faster |
| Array protocol: reversed | 3 int64 elements | 268.3 | 226.0 | 1.19× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,860.0 | 13,360.0 | 1.19× faster |
| maximum: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 15,940.0 | 13,400.0 | 1.19× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,920.0 | 13,380.0 | 1.19× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 461,519.8 | 387,819.8 | 1.19× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,860.0 | 13,320.0 | 1.19× faster |
| fmax: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 15,820.0 | 13,280.0 | 1.19× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 26,866.7 | 22,533.3 | 1.19× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 512 × 17 | 6,472.7 | 5,427.3 | 1.19× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, int64 | 1,878.0 | 1,574.0 | 1.19× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 44,200.0 | 37,033.3 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 9,300.0 | 1.19× faster |
| fmin: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 15,880.0 | 13,300.0 | 1.19× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, int64 | 1,882.0 | 1,574.0 | 1.20× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, int64 | 1,886.0 | 1,574.0 | 1.20× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 44,500.0 | 37,133.3 | 1.20× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 6,527.3 | 5,445.5 | 1.20× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 44,433.3 | 37,066.7 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 141.5 | 118.0 | 1.20× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 409.8 | 341.0 | 1.20× faster |
| Array method: transpose | 1,024 elements | 199.2 | 165.8 | 1.20× faster |
| logical and: rank 2, same shape, allocate | 2,048 × 3, bool | 414.0 | 344.0 | 1.20× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 44,700.0 | 37,133.3 | 1.20× faster |
| Arguments: identity dtype | 512 × 512, int64 | 19,835.0 | 16,445.0 | 1.21× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 24,440.0 | 20,260.0 | 1.21× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 350.0 | 290.0 | 1.21× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 512 × 17 | 6,554.5 | 5,418.2 | 1.21× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 935,899.6 | 771,899.8 | 1.21× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 27,240.0 | 22,460.0 | 1.21× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,503.0 | 8,646.5 | 1.21× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 7,172.7 | 5,900.0 | 1.22× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 27,240.0 | 22,360.0 | 1.22× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 | 5,575.0 | 4,562.5 | 1.22× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 917,319.8 | 749,559.8 | 1.22× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 234,940.0 | 191,939.8 | 1.22× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 27,180.0 | 22,200.0 | 1.22× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 504,659.4 | 411,593.2 | 1.23× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 5,322.3 | 4,337.0 | 1.23× faster |
| stack: rank 2, bool, inner step, axis=0 | 4,097 × 3 | 4,387.5 | 3,575.0 | 1.23× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,580.5 | 8,619.0 | 1.23× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 51,966.7 | 42,300.0 | 1.23× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,600.0 | 11,880.0 | 1.23× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 4,695.0 | 3,819.0 | 1.23× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 235,060.0 | 191,199.8 | 1.23× faster |
| maximum: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 14,620.0 | 11,880.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,163.6 | 5,809.1 | 1.23× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 9,000.0 | 1.23× faster |
| log2 | 1,024 elements | 3,665.8 | 2,966.8 | 1.24× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 1,353.8 | 1,095.4 | 1.24× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 51,866.7 | 41,933.3 | 1.24× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 4,712.5 | 3,803.0 | 1.24× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 256,300.0 | 206,800.0 | 1.24× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 52,066.7 | 41,966.7 | 1.24× faster |
| fmax: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 15,140.0 | 12,200.0 | 1.24× faster |
| fmin: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 14,460.0 | 11,640.0 | 1.24× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 441.7 | 355.2 | 1.24× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,500.0 | 11,660.0 | 1.24× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 52,300.0 | 42,033.3 | 1.24× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 6,900.0 | 5,545.5 | 1.24× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 24,460.0 | 19,620.0 | 1.25× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 2,110.0 | 1,690.5 | 1.25× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 4,097 × 3 | 5,587.5 | 4,475.0 | 1.25× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 996,479.8 | 797,619.8 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 6,981.8 | 5,581.8 | 1.25× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,840.0 | 11,860.0 | 1.25× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,281.8 | 5,818.2 | 1.25× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 1,436.9 | 1,147.7 | 1.25× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 203.5 | 162.5 | 1.25× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 7,400.0 | 5,909.1 | 1.25× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 256,766.7 | 204,933.3 | 1.25× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 25,020.0 | 19,940.0 | 1.25× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 27,780.0 | 22,100.0 | 1.26× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 432.2 | 343.5 | 1.26× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 21,880.0 | 17,345.0 | 1.26× faster |
| Arguments: ravel multi index modes | 8 elements | 670.3 | 530.2 | 1.26× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 4,425.0 | 3,500.0 | 1.26× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 372.5 | 294.5 | 1.26× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 2,215.0 | 1,744.0 | 1.27× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 367.7 | 289.5 | 1.27× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,100.0 | 1.27× faster |
| Contour: isfinite all | 16,384 elements | 2,750.0 | 2,158.3 | 1.27× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 6,458.3 | 5,066.7 | 1.27× faster |
| log | 1,024 elements | 3,687.0 | 2,890.7 | 1.28× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 45,033.3 | 35,300.0 | 1.28× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 19,700.0 | 15,440.0 | 1.28× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 6,466.7 | 5,066.7 | 1.28× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 23,660.0 | 18,520.0 | 1.28× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 4,097 × 9 | 15,466.7 | 12,100.0 | 1.28× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 66,133.3 | 51,733.0 | 1.28× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 5,321.5 | 4,162.7 | 1.28× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 7,681.8 | 6,009.1 | 1.28× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 947,899.8 | 740,659.8 | 1.28× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 419.7 | 327.5 | 1.28× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 257,666.7 | 200,500.0 | 1.29× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 1,349.2 | 1,049.2 | 1.29× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 19,680.0 | 15,300.0 | 1.29× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 960,799.6 | 746,659.6 | 1.29× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 24,080.0 | 18,700.0 | 1.29× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 2,728.6 | 2,114.3 | 1.29× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 2,723.8 | 2,109.5 | 1.29× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,042,219.6 | 806,519.8 | 1.29× faster |
| stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 6,187.5 | 4,787.5 | 1.29× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 7,736.4 | 5,981.8 | 1.29× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 19,660.0 | 15,200.0 | 1.29× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 1,563.1 | 1,206.2 | 1.30× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,945,519.4 | 1,501,039.6 | 1.30× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 445.5 | 343.0 | 1.30× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 66,033.3 | 50,833.3 | 1.30× faster |
| Arguments: astype copy | 8 × 3, float64 | 132.5 | 102.0 | 1.30× faster |
| stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 6,212.5 | 4,762.5 | 1.30× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,422.0 | 1,090.0 | 1.30× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 4,097 × 9 | 15,533.3 | 11,900.0 | 1.31× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 333.3 | 255.0 | 1.31× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 44,333.3 | 33,900.0 | 1.31× faster |
| Array method: ravel | 3 elements | 113.3 | 86.5 | 1.31× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 19,440.0 | 14,840.0 | 1.31× faster |
| Output reuse: assign int to bool **Below 2.0×** | 576 elements | 333.5 | 254.3 | 1.31× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 19,500.0 | 14,860.0 | 1.31× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,754.5 | 5,909.1 | 1.31× faster |
| subtract: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,394.0 | 1,062.0 | 1.31× faster |
| Array method: ravel | 1,024 elements | 113.3 | 86.3 | 1.31× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 19,420.0 | 14,780.0 | 1.31× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 7,450.0 | 1.32× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 33,033.3 | 25,100.0 | 1.32× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 3,861.9 | 2,933.3 | 1.32× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 437.8 | 332.0 | 1.32× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 14,979.8 | 11,360.0 | 1.32× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 256,433.3 | 194,366.7 | 1.32× faster |
| stack: rank 3, bool, inner step, axis=0 | 576 × 3 × 5 | 3,600.0 | 2,727.3 | 1.32× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 3,861.9 | 2,923.8 | 1.32× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 6,225.0 | 4,712.5 | 1.32× faster |
| exp | 1,024 elements | 3,199.5 | 2,420.7 | 1.32× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 33,000.0 | 24,966.7 | 1.32× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 386.0 | 292.0 | 1.32× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,809.1 | 5,900.0 | 1.32× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 62,500.0 | 47,200.0 | 1.32× faster |
| 2D reflected remainder | 48 × 64 int64, contiguous, scalar 17 | 4,900.0 | 3,700.0 | 1.32× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 18,720.0 | 14,120.0 | 1.33× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 3,871.4 | 2,919.0 | 1.33× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 17,020.0 | 12,800.0 | 1.33× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 8,972.7 | 6,745.5 | 1.33× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 65,433.3 | 49,166.7 | 1.33× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 24,940.0 | 18,720.0 | 1.33× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 6,212.5 | 4,662.5 | 1.33× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 323.5 | 242.8 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 6,400.0 | 4,800.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 9,000.0 | 6,745.5 | 1.33× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 3,895.2 | 2,919.0 | 1.33× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 65,366.7 | 48,966.7 | 1.33× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 36,833.3 | 27,566.7 | 1.34× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,409.8 | 1,054.4 | 1.34× faster |
| minimum: paired column views, reversed, allocate | 35,937 rows, parent width 3, float64 | 14,900.0 | 11,140.0 | 1.34× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 388.0 | 290.0 | 1.34× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 2,975.0 | 2,221.5 | 1.34× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 10,062.5 | 7,512.5 | 1.34× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 10,062.5 | 7,512.5 | 1.34× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 24,780.0 | 18,500.0 | 1.34× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 6,262.5 | 4,675.0 | 1.34× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 3,516.7 | 2,625.0 | 1.34× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 65,200.0 | 48,666.7 | 1.34× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 386.0 | 288.0 | 1.34× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 12,016.5 | 8,959.2 | 1.34× faster |
| add: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,404.0 | 1,046.0 | 1.34× faster |
| multiply: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,404.0 | 1,046.0 | 1.34× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 3,529.2 | 2,629.2 | 1.34× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 4,833.3 | 3,600.0 | 1.34× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 58,866.7 | 43,833.3 | 1.34× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 62,366.7 | 46,433.3 | 1.34× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 6,563.6 | 4,881.8 | 1.34× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 35,036.0 | 26,044.0 | 1.35× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 388.0 | 288.0 | 1.35× faster |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,720.0 | 10,920.0 | 1.35× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 489,295.5 | 362,784.0 | 1.35× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 2,842.5 | 2,107.0 | 1.35× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 5,400.0 | 4,000.0 | 1.35× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,780.0 | 10,940.0 | 1.35× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 7,400.0 | 1.35× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,018.2 | 6,672.7 | 1.35× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,840.0 | 10,980.0 | 1.35× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,981.8 | 6,645.5 | 1.35× faster |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,760.0 | 10,920.0 | 1.35× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 57,400.0 | 42,466.7 | 1.35× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 35,800.0 | 26,466.7 | 1.35× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,780.0 | 10,920.0 | 1.35× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 420.7 | 310.8 | 1.35× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 6,400.0 | 4,725.0 | 1.35× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 3,529.2 | 2,604.2 | 1.36× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 27,200.0 | 20,066.7 | 1.36× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 65,133.3 | 48,033.3 | 1.36× faster |
| fmin: paired column views, reversed, allocate | 35,937 rows, parent width 3, float64 | 14,820.0 | 10,920.0 | 1.36× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 1,900.0 | 1,400.0 | 1.36× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 427.0 | 314.5 | 1.36× faster |
| fmax: paired column views, reversed, allocate | 35,937 rows, parent width 3, float64 | 14,800.0 | 10,900.0 | 1.36× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 3,554.2 | 2,616.7 | 1.36× faster |
| maximum: paired column views, reversed, allocate | 35,937 rows, parent width 3, float64 | 14,780.0 | 10,880.0 | 1.36× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 4,023.8 | 2,961.9 | 1.36× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 16,660.0 | 12,260.0 | 1.36× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 35,937 × 2 × 3 | 180,360.0 | 132,440.0 | 1.36× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,900.0 | 10,940.0 | 1.36× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 262,840.0 | 192,920.0 | 1.36× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 32,433.3 | 23,800.0 | 1.36× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 1,449.2 | 1,063.1 | 1.36× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 28,766.7 | 21,100.0 | 1.36× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 27,233.3 | 19,966.7 | 1.36× faster |
| stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 21,766.7 | 15,933.3 | 1.37× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 16,940.0 | 12,400.0 | 1.37× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,840.0 | 10,860.0 | 1.37× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 4,843.0 | 3,544.0 | 1.37× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 16,920.0 | 12,380.0 | 1.37× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 15,040.0 | 11,000.0 | 1.37× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 1,540.0 | 1,126.2 | 1.37× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 28,766.7 | 21,033.3 | 1.37× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,900.0 | 1.37× faster |
| 2D reflected subtraction | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,900.0 | 1.37× faster |
| Array method: reshape | 3 elements | 168.1 | 122.9 | 1.37× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 16,860.0 | 12,320.0 | 1.37× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,000.0 | 10,960.0 | 1.37× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 302.0 | 220.5 | 1.37× faster |
| nvarray | 1,024 elements | 207.5 | 151.5 | 1.37× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 275,360.0 | 200,980.0 | 1.37× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 743.0 | 542.0 | 1.37× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 63,066.7 | 46,000.0 | 1.37× faster |
| Contour: minimum identical | 16,384 elements | 3,750.0 | 2,733.3 | 1.37× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 75,966.7 | 55,366.7 | 1.37× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 16,780.0 | 12,220.0 | 1.37× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 81,933.3 | 59,666.7 | 1.37× faster |
| zeros | 1,024 elements | 225.2 | 163.9 | 1.37× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 15,140.0 | 11,020.0 | 1.37× faster |
| stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 21,800.0 | 15,866.7 | 1.37× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.37× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.37× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 4,047.6 | 2,942.9 | 1.38× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 26,660.0 | 19,360.0 | 1.38× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,424.0 | 1,034.0 | 1.38× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 512 × 128 | 63,600.0 | 46,133.0 | 1.38× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 4,833.3 | 3,500.0 | 1.38× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,428.0 | 1,034.0 | 1.38× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 65,233.3 | 47,233.3 | 1.38× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 63,000.0 | 45,600.0 | 1.38× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 512 × 17 | 6,581.8 | 4,763.6 | 1.38× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 59,000.0 | 42,700.0 | 1.38× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 32,566.7 | 23,566.7 | 1.38× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,013,799.8 | 733,139.8 | 1.38× faster |
| 2D reflected remainder | 48 × 64 int64, reversed, scalar 17 | 5,400.0 | 3,900.0 | 1.38× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 6,963.6 | 5,027.3 | 1.39× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 32,900.0 | 23,733.3 | 1.39× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 38,866.7 | 28,033.3 | 1.39× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 63,366.3 | 45,666.7 | 1.39× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 59,166.7 | 42,633.3 | 1.39× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 39,233.3 | 28,233.3 | 1.39× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 392.0 | 282.0 | 1.39× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 9,750.0 | 7,012.5 | 1.39× faster |
| stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 21,933.3 | 15,766.7 | 1.39× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 31,366.7 | 22,533.3 | 1.39× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 39,133.3 | 28,100.0 | 1.39× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 396.0 | 284.0 | 1.39× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 970,179.8 | 695,099.8 | 1.40× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 64,166.7 | 45,966.7 | 1.40× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 39,000.0 | 27,933.3 | 1.40× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 74,266.7 | 53,166.7 | 1.40× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 82,000.0 | 58,700.0 | 1.40× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 65,166.3 | 46,633.3 | 1.40× faster |
| Contour: minimum identical | 10,000 elements | 2,400.0 | 1,715.0 | 1.40× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 9,762.5 | 6,975.0 | 1.40× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 32,400.0 | 23,133.3 | 1.40× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 23,280.0 | 16,620.0 | 1.40× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 174,720.0 | 124,720.0 | 1.40× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 3,076.2 | 2,195.2 | 1.40× faster |
| Arguments: empty dtype | 8 × 3, int64 | 200.5 | 143.0 | 1.40× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 17,360.0 | 12,380.0 | 1.40× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 32,800.0 | 23,366.7 | 1.40× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 147,966.7 | 105,333.3 | 1.40× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 14,200.0 | 10,100.0 | 1.41× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 9,954.5 | 7,077.0 | 1.41× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 31,300.0 | 22,233.3 | 1.41× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 306.7 | 217.8 | 1.41× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 64,366.7 | 45,666.7 | 1.41× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 14,200.0 | 10,066.7 | 1.41× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 33,200.0 | 23,533.3 | 1.41× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 14,180.0 | 10,040.0 | 1.41× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 9,825.0 | 6,950.0 | 1.41× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 304.7 | 215.5 | 1.41× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 83,166.7 | 58,766.7 | 1.42× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 83,266.7 | 58,766.7 | 1.42× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 83,066.7 | 58,600.0 | 1.42× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 83,166.7 | 58,666.7 | 1.42× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 3,727.3 | 2,627.3 | 1.42× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 512 × 32 | 16,000.0 | 11,266.7 | 1.42× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,022,399.6 | 719,619.8 | 1.42× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,900.0 | 1.42× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 15,850.0 | 11,150.0 | 1.42× faster |
| stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 4,833.3 | 3,400.0 | 1.42× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 9,862.5 | 6,937.5 | 1.42× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,703.5 | 6,825.5 | 1.42× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 2,486.0 | 1,746.5 | 1.42× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 19,251.5 | 13,522.5 | 1.42× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 2,906.2 | 2,035.4 | 1.43× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 35,666.7 | 24,966.7 | 1.43× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,689.5 | 6,781.0 | 1.43× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 273,059.8 | 191,080.0 | 1.43× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 9,645.5 | 6,745.5 | 1.43× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 2,906.2 | 2,030.8 | 1.43× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 9,645.5 | 6,736.4 | 1.43× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 280,560.0 | 195,880.0 | 1.43× faster |
| logical or: rank 2, same shape, allocate | 2,048 × 3, bool | 404.0 | 282.0 | 1.43× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 6,463.6 | 4,509.1 | 1.43× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 273,800.0 | 190,820.0 | 1.43× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 507,707.5 | 353,802.2 | 1.44× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 36,800.0 | 25,633.3 | 1.44× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 22,400.0 | 15,600.0 | 1.44× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 4,433.3 | 3,085.7 | 1.44× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 3,791.7 | 2,637.5 | 1.44× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 209.0 | 145.3 | 1.44× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 8,562.5 | 5,950.0 | 1.44× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 3,119.0 | 2,166.7 | 1.44× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 1,506.2 | 1,046.2 | 1.44× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,618.2 | 6,672.7 | 1.44× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 13,000.0 | 9,018.2 | 1.44× faster |
| stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 4,718.2 | 3,272.7 | 1.44× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 512 × 17 | 6,472.7 | 4,481.8 | 1.44× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 8,612.5 | 5,962.5 | 1.44× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 3,047.6 | 2,109.5 | 1.44× faster |
| stack: rank 3, bool, contiguous, axis=3 | 4,097 × 3 × 5 | 22,600.0 | 15,633.3 | 1.45× faster |
| stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 4,718.2 | 3,263.6 | 1.45× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,636.4 | 6,663.6 | 1.45× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 4,352.3 | 3,009.5 | 1.45× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 35,633.3 | 24,633.3 | 1.45× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 2,949.2 | 2,036.9 | 1.45× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 90,766.7 | 62,600.0 | 1.45× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 1,450.0 | 1,000.0 | 1.45× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 512 × 64 | 36,833.3 | 25,400.0 | 1.45× faster |
| Contour: minimum identical | 4,096 elements | 831.3 | 572.9 | 1.45× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 70,600.0 | 48,600.0 | 1.45× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 155,300.0 | 106,900.0 | 1.45× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 62,500.0 | 43,000.0 | 1.45× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 12,990.9 | 8,936.4 | 1.45× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 4,097 × 3 × 3 | 20,000.0 | 13,733.3 | 1.46× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 13,209.1 | 9,063.6 | 1.46× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 4,097 × 3 × 3 | 19,833.3 | 13,600.0 | 1.46× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 472,888.5 | 324,217.7 | 1.46× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 158,866.3 | 108,900.0 | 1.46× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 365.0 | 250.0 | 1.46× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 4,442.9 | 3,042.9 | 1.46× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 13,500.0 | 9,240.0 | 1.46× faster |
| arange: bool | 1 elements | 199.5 | 136.5 | 1.46× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 288.8 | 197.5 | 1.46× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 13,263.6 | 9,045.5 | 1.47× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 13,520.0 | 9,220.0 | 1.47× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 750.0 | 1.47× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 15,600.0 | 10,633.3 | 1.47× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,680.0 | 9,320.0 | 1.47× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,680.0 | 9,320.0 | 1.47× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 7,466.7 | 5,085.7 | 1.47× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 512 × 128 | 62,400.0 | 42,500.0 | 1.47× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 7,476.2 | 5,090.5 | 1.47× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 4,700.0 | 3,200.0 | 1.47× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,226.5 | 834.7 | 1.47× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 31,300.0 | 21,300.0 | 1.47× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 4,376.2 | 2,976.2 | 1.47× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 7,495.2 | 5,095.2 | 1.47× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 4,490.5 | 3,052.4 | 1.47× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 576 elements | 329.8 | 224.0 | 1.47× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 296,266.7 | 201,000.0 | 1.47× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 8,550.0 | 5,800.0 | 1.47× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 3,858.3 | 2,616.7 | 1.47× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 3,212.3 | 2,178.5 | 1.47× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 19,050.0 | 12,916.7 | 1.47× faster |
| Contour: add tuple in-place | 36 × 2, float64 | 748.0 | 507.0 | 1.48× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 6,900.0 | 4,672.7 | 1.48× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 299,700.0 | 202,933.3 | 1.48× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,500.0 | 9,140.0 | 1.48× faster |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,500.0 | 9,140.0 | 1.48× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,480.0 | 9,120.0 | 1.48× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,600.0 | 9,200.0 | 1.48× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 30,433.3 | 20,566.7 | 1.48× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 31,433.3 | 21,233.3 | 1.48× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 8,550.0 | 5,775.0 | 1.48× faster |
| minimum: paired column views, reversed, allocate | 35,937 rows, parent width 2, float64 | 13,740.0 | 9,280.0 | 1.48× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 62,433.3 | 42,166.7 | 1.48× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,263.6 | 8,954.5 | 1.48× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 3,209.5 | 2,166.7 | 1.48× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 4,504.8 | 3,038.1 | 1.48× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 7,604.8 | 5,128.6 | 1.48× faster |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,440.0 | 9,060.0 | 1.48× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 4,423.8 | 2,981.0 | 1.48× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 4,736.4 | 3,190.9 | 1.48× faster |
| fmin: paired column views, reversed, allocate | 35,937 rows, parent width 2, float64 | 13,480.0 | 9,080.0 | 1.48× faster |
| maximum: paired column views, reversed, allocate | 35,937 rows, parent width 2, float64 | 13,540.0 | 9,120.0 | 1.48× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 4,672.7 | 3,145.5 | 1.49× faster |
| Contour: add tuple in-place | 40 × 2, float64 | 758.5 | 510.0 | 1.49× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 11,700.0 | 7,866.7 | 1.49× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 376,419.8 | 253,080.0 | 1.49× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 4,442.9 | 2,985.7 | 1.49× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 4,097 × 3 × 3 | 20,200.0 | 13,566.7 | 1.49× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 13,820.0 | 9,280.0 | 1.49× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 324,700.0 | 218,000.0 | 1.49× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 62,566.7 | 42,000.0 | 1.49× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 4,283.3 | 2,875.0 | 1.49× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 18,812.5 | 12,625.0 | 1.49× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 18,812.5 | 12,625.0 | 1.49× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 6,950.0 | 4,662.5 | 1.49× faster |
| Contour: add tuple in-place | 47 × 2, float64 | 759.0 | 509.0 | 1.49× faster |
| fmax: paired column views, reversed, allocate | 35,937 rows, parent width 2, float64 | 13,400.0 | 8,980.0 | 1.49× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,363.6 | 8,954.5 | 1.49× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 18,824.9 | 12,612.5 | 1.49× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 4,291.7 | 2,875.0 | 1.49× faster |
| Contour: same column | 40 × 2, float64 | 159.0 | 106.5 | 1.49× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 11,750.0 | 7,866.7 | 1.49× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 277,700.0 | 185,840.0 | 1.49× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 512 × 32 | 16,016.7 | 10,716.7 | 1.49× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 70,700.0 | 47,300.0 | 1.49× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 90,733.0 | 60,666.7 | 1.50× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 3,904.8 | 2,609.5 | 1.50× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 36,366.7 | 24,300.0 | 1.50× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 5,925.0 | 3,958.3 | 1.50× faster |
| Contour: add tuple in-place | 32 × 3, float64 | 748.5 | 500.0 | 1.50× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 55,200.0 | 36,866.7 | 1.50× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 19,150.0 | 12,783.3 | 1.50× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 7,545.5 | 5,036.4 | 1.50× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 19,087.5 | 12,737.5 | 1.50× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 36,366.7 | 24,266.7 | 1.50× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 32,133.3 | 21,433.3 | 1.50× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 55,133.3 | 36,766.7 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 31,300.0 | 20,866.7 | 1.50× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 4,585.7 | 3,057.1 | 1.50× faster |
| Contour: add tuple in-place | 48 × 2, float64 | 760.0 | 506.5 | 1.50× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 90,833.3 | 60,533.3 | 1.50× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 11,857.1 | 7,900.0 | 1.50× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 512 × 32 | 15,866.7 | 10,566.7 | 1.50× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 31,366.7 | 20,866.7 | 1.50× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 5,958.3 | 3,958.3 | 1.51× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 4,495.2 | 2,985.7 | 1.51× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 55,566.7 | 36,900.0 | 1.51× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 15,866.7 | 10,533.3 | 1.51× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 7,563.6 | 5,018.2 | 1.51× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 3,512.5 | 2,329.2 | 1.51× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 11,914.3 | 7,900.0 | 1.51× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 1,561.5 | 1,035.4 | 1.51× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 19,160.0 | 12,700.0 | 1.51× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 581,660.0 | 385,540.0 | 1.51× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 11,716.7 | 7,750.0 | 1.51× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 55,766.7 | 36,866.7 | 1.51× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 32,066.7 | 21,166.7 | 1.51× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,500.0 | 4,945.5 | 1.52× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,387.5 | 6,187.5 | 1.52× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 11,857.1 | 7,814.3 | 1.52× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 512 × 3 × 9 | 11,971.4 | 7,885.7 | 1.52× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 3,166.7 | 2,085.7 | 1.52× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 19,287.5 | 12,700.0 | 1.52× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,672.0 | 5,710.0 | 1.52× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 4,571.4 | 3,009.5 | 1.52× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 4,485.7 | 2,952.4 | 1.52× faster |
| empty | 1,024 elements | 157.3 | 103.5 | 1.52× faster |
| float64 | scalar 3 | 123.5 | 81.3 | 1.52× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 3,157.1 | 2,076.2 | 1.52× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,536.3 | 4,954.5 | 1.52× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 512 × 9 | 3,904.8 | 2,566.7 | 1.52× faster |
| float64 | scalar 1,024 | 123.3 | 81.0 | 1.52× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 1,675.0 | 1,100.0 | 1.52× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 11,900.0 | 7,814.3 | 1.52× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 512 × 3 × 3 | 2,647.6 | 1,738.1 | 1.52× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 512 × 3 × 9 | 11,971.3 | 7,857.1 | 1.52× faster |
| Contour: add tuple in-place | 31 × 3, float64 | 753.5 | 494.5 | 1.52× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 442.0 | 290.0 | 1.52× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 11,700.0 | 7,666.7 | 1.53× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 30,233.3 | 19,800.0 | 1.53× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 30,400.0 | 19,866.7 | 1.53× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 4,097 × 9 | 30,300.0 | 19,800.0 | 1.53× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 7,804.8 | 5,100.0 | 1.53× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,337.5 | 6,100.0 | 1.53× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 89,766.7 | 58,633.3 | 1.53× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 11,942.9 | 7,800.0 | 1.53× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,580.0 | 9,520.0 | 1.53× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 18,950.0 | 12,366.7 | 1.53× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 90,966.7 | 59,333.3 | 1.53× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 145,600.0 | 94,966.7 | 1.53× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,325.0 | 2,820.8 | 1.53× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 7,187.5 | 4,687.5 | 1.53× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 12,028.6 | 7,842.9 | 1.53× faster |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 442.0 | 288.0 | 1.53× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 11,971.4 | 7,800.0 | 1.53× faster |
| arange: bool | 2 elements | 208.5 | 135.8 | 1.54× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 12,071.4 | 7,857.1 | 1.54× faster |
| sqrt | 1,024 elements | 619.4 | 403.1 | 1.54× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 4,097 × 9 | 30,833.3 | 20,066.7 | 1.54× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 30,733.3 | 20,000.0 | 1.54× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 30,533.3 | 19,866.7 | 1.54× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 30,433.3 | 19,800.0 | 1.54× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 30,233.3 | 19,633.3 | 1.54× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,337.5 | 2,816.7 | 1.54× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 4,097 × 9 | 30,800.0 | 20,000.0 | 1.54× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 19,133.3 | 12,416.7 | 1.54× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 5,933.3 | 3,850.0 | 1.54× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 56,766.7 | 36,833.3 | 1.54× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 30,566.7 | 19,833.3 | 1.54× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 12,000.0 | 7,785.7 | 1.54× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 89,066.7 | 57,766.7 | 1.54× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 512 × 3 × 3 | 2,652.4 | 1,719.0 | 1.54× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 4,097 × 3 × 9 | 90,833.3 | 58,866.7 | 1.54× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 137,300.0 | 88,966.7 | 1.54× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 7,706.0 | 4,991.5 | 1.54× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 4,097 × 3 × 9 | 89,033.3 | 57,633.3 | 1.54× faster |
| nvarray | 3 elements | 128.8 | 83.4 | 1.54× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,317.2 | 852.5 | 1.55× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 138,500.0 | 89,633.3 | 1.55× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 1,647.7 | 1,066.2 | 1.55× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 4,097 × 9 | 30,500.0 | 19,733.3 | 1.55× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 89,133.3 | 57,666.7 | 1.55× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,986.8 | 1,932.3 | 1.55× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 30,400.0 | 19,666.7 | 1.55× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 27,066.7 | 17,500.0 | 1.55× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 3,120.0 | 2,016.9 | 1.55× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 30,333.3 | 19,600.0 | 1.55× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 693,079.8 | 447,659.8 | 1.55× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 90,933.3 | 58,733.3 | 1.55× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 5,950.0 | 3,841.7 | 1.55× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,252.5 | 5,328.0 | 1.55× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 310.0 | 200.0 | 1.55× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 12,114.3 | 7,814.3 | 1.55× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 12,071.4 | 7,785.7 | 1.55× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 4,097 × 3 × 9 | 89,266.7 | 57,566.7 | 1.55× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 145,366.7 | 93,600.0 | 1.55× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 88,966.7 | 57,233.3 | 1.55× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,757.8 | 1,130.5 | 1.55× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,030.0 | 1,948.0 | 1.56× faster |
| Arguments: empty dtype | 512 × 3, int64 | 280.0 | 180.0 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 4,097 × 3 × 3 | 21,366.7 | 13,733.3 | 1.56× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 305.3 | 196.0 | 1.56× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 30,733.3 | 19,733.3 | 1.56× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 89,033.3 | 57,166.7 | 1.56× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 30,533.3 | 19,600.0 | 1.56× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 7,187.5 | 4,612.5 | 1.56× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 9,350.0 | 6,000.0 | 1.56× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 4,704.8 | 3,019.0 | 1.56× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 89,066.7 | 57,133.3 | 1.56× faster |
| empty | 3 elements | 124.5 | 79.8 | 1.56× faster |
| Contour: add row in-place | 32 × 3, float64 | 532.0 | 341.0 | 1.56× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 12,285.7 | 7,871.4 | 1.56× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 18,080.0 | 11,580.0 | 1.56× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 12,114.3 | 7,757.1 | 1.56× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 4,927.3 | 3,154.5 | 1.56× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 27,233.3 | 17,433.3 | 1.56× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 32,000.0 | 20,466.7 | 1.56× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 3,537.5 | 2,262.5 | 1.56× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 7,100.0 | 4,537.5 | 1.56× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 316,366.3 | 202,166.7 | 1.56× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 3,304.8 | 2,109.5 | 1.57× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 4,690.5 | 2,990.5 | 1.57× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 4,071.4 | 2,595.2 | 1.57× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 15,633.3 | 9,950.0 | 1.57× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 9,375.0 | 5,962.5 | 1.57× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 89,800.0 | 57,100.0 | 1.57× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 12,200.0 | 7,757.1 | 1.57× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 4,614.3 | 2,933.3 | 1.57× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 173,579.2 | 110,003.0 | 1.58× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 950.0 | 1.58× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 31,800.0 | 20,133.3 | 1.58× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 81,633.3 | 51,633.3 | 1.58× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 173,790.2 | 109,854.5 | 1.58× faster |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 322.0 | 203.5 | 1.58× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 82,700.0 | 52,200.0 | 1.58× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 5,230.5 | 3,300.0 | 1.58× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 512 × 9 | 3,857.1 | 2,433.3 | 1.59× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 3,881.0 | 2,447.6 | 1.59× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 444.0 | 280.0 | 1.59× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 279.8 | 176.3 | 1.59× faster |
| Contour: add row in-place | 31 × 3, float64 | 529.5 | 333.5 | 1.59× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 27,100.0 | 17,066.7 | 1.59× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 425,139.8 | 267,699.8 | 1.59× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 291.5 | 183.5 | 1.59× faster |
| Contour: isfinite all | 10,000 elements | 1,860.0 | 1,170.0 | 1.59× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 81,866.7 | 51,466.7 | 1.59× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 512 × 32 | 15,833.3 | 9,950.0 | 1.59× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 280.5 | 176.3 | 1.59× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 82,866.7 | 52,066.7 | 1.59× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 4,097 × 3 × 3 | 15,600.0 | 9,800.0 | 1.59× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 7,225.0 | 4,537.5 | 1.59× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 27,133.3 | 17,033.3 | 1.59× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 512 × 8 | 3,487.5 | 2,187.5 | 1.59× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 4,709.5 | 2,952.4 | 1.60× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,202.1 | 1,379.2 | 1.60× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 7,325.0 | 4,587.5 | 1.60× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,054.0 | 4,417.5 | 1.60× faster |
| stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 5,650.0 | 3,537.5 | 1.60× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 15,600.0 | 9,766.7 | 1.60× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 3,504.2 | 2,191.7 | 1.60× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 6,450.0 | 4,033.3 | 1.60× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, bool | 368.0 | 230.0 | 1.60× faster |
| sqrt out **Below 2.0×** | 512 elements | 480.0 | 300.0 | 1.60× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,214.6 | 1,383.3 | 1.60× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 130,700.0 | 81,633.3 | 1.60× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 31,766.7 | 19,833.3 | 1.60× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 7,250.0 | 4,525.0 | 1.60× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 84,266.7 | 52,566.7 | 1.60× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 14,216.7 | 8,866.7 | 1.60× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 31,733.3 | 19,766.7 | 1.61× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 3,319.0 | 2,066.7 | 1.61× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,385.0 | 4,594.5 | 1.61× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 84,333.3 | 52,400.0 | 1.61× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,237.5 | 1,389.6 | 1.61× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 140,733.3 | 87,333.3 | 1.61× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 512 × 128 | 20,200.0 | 12,533.3 | 1.61× faster |
| arange: integer step float dtype | 576 elements | 509.0 | 315.7 | 1.61× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 7,500.0 | 1.61× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 512 × 128 | 20,100.0 | 12,433.3 | 1.62× faster |
| stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 5,700.0 | 3,525.0 | 1.62× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,300.0 | 7,600.0 | 1.62× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,250.0 | 1,389.6 | 1.62× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 176,168.0 | 108,761.0 | 1.62× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 2,780.7 | 1,712.3 | 1.62× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,243.7 | 1,381.3 | 1.62× faster |
| sin out **Below 2.0×** | 8 elements | 325.0 | 200.0 | 1.63× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 351,599.8 | 216,020.0 | 1.63× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 172,656.2 | 105,942.0 | 1.63× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 2,787.7 | 1,710.5 | 1.63× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 13,254.5 | 8,127.3 | 1.63× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 784,379.8 | 480,819.8 | 1.63× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 10,075.0 | 6,175.0 | 1.63× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,796.1 | 1,100.8 | 1.63× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 13,254.5 | 8,118.2 | 1.63× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 4,038.1 | 2,471.4 | 1.63× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 2,910.8 | 1,780.0 | 1.64× faster |
| arcsinh | 3 elements | 256.7 | 157.0 | 1.64× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 2,909.2 | 1,778.4 | 1.64× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 1,646.2 | 1,006.2 | 1.64× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 316.2 | 193.3 | 1.64× faster |
| log1p | 3 elements | 243.8 | 148.8 | 1.64× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 512 × 3 × 3 | 3,114.3 | 1,900.0 | 1.64× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 3,845.8 | 2,345.8 | 1.64× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 6,450.0 | 3,933.3 | 1.64× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,258.3 | 1,377.1 | 1.64× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 84,866.7 | 51,733.3 | 1.64× faster |
| logical xor: rank 2, same shape, allocate | 2,048 × 3, bool | 466.0 | 284.0 | 1.64× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,084.5 | 4,316.0 | 1.64× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,123.0 | 4,337.5 | 1.64× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 2,061.7 | 1,255.0 | 1.64× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 4,097 × 3 × 9 | 45,266.7 | 27,533.3 | 1.64× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,682.4 | 5,273.4 | 1.65× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 325,360.0 | 197,560.0 | 1.65× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 13,345.4 | 8,100.0 | 1.65× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 13,363.6 | 8,109.1 | 1.65× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 14,183.3 | 8,600.0 | 1.65× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 45,300.0 | 27,433.3 | 1.65× faster |
| sinh | 3 elements | 251.0 | 152.0 | 1.65× faster |
| Output reuse: negative **Below 2.0×** | 15 × 9, float64, column-major input and output | 324.5 | 196.5 | 1.65× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 2,909.2 | 1,761.5 | 1.65× faster |
| zeros | 3 elements | 135.5 | 82.1 | 1.65× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 287.5 | 174.0 | 1.65× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 2,913.8 | 1,763.1 | 1.65× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,272.7 | 8,027.3 | 1.65× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, bool | 364.0 | 220.0 | 1.65× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 733,659.8 | 443,179.8 | 1.66× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 326.0 | 196.8 | 1.66× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 284.2 | 171.5 | 1.66× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 7,190.9 | 4,336.4 | 1.66× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 512 × 3 × 9 | 6,657.1 | 4,014.3 | 1.66× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 317.0 | 191.0 | 1.66× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 512 × 3 × 9 | 6,642.9 | 4,000.0 | 1.66× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,272.7 | 7,990.9 | 1.66× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 350.5 | 211.0 | 1.66× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,626,579.6 | 978,399.6 | 1.66× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, bool | 436.0 | 262.0 | 1.66× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,336.4 | 8,009.1 | 1.67× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 7,814.5 | 4,689.0 | 1.67× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 272.5 | 163.5 | 1.67× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 7,200.0 | 4,318.2 | 1.67× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 7,351.5 | 4,408.0 | 1.67× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,327.3 | 7,990.9 | 1.67× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 4,097 × 3 × 3 | 19,300.0 | 11,566.7 | 1.67× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 2,915.4 | 1,743.1 | 1.67× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 22,075.5 | 13,194.0 | 1.67× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 2,906.2 | 1,736.9 | 1.67× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 512 × 3 × 3 | 3,057.1 | 1,823.8 | 1.68× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 8,911.7 | 5,312.9 | 1.68× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 296.5 | 176.5 | 1.68× faster |
| Contour: add row in-place | 40 × 2, float64 | 547.0 | 325.5 | 1.68× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 7,036.3 | 4,177.8 | 1.68× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 590.0 | 350.0 | 1.69× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 87,266.7 | 51,766.7 | 1.69× faster |
| Contour: minimum identical | 2,048 elements | 554.6 | 328.9 | 1.69× faster |
| iterable | 3 elements | 113.5 | 67.2 | 1.69× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 2,972.3 | 1,760.0 | 1.69× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 318.0 | 188.3 | 1.69× faster |
| Contour: add row in-place | 47 × 2, float64 | 551.0 | 326.0 | 1.69× faster |
| arcsin | 3 elements | 244.8 | 144.8 | 1.69× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 3,170.8 | 1,875.0 | 1.69× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 5,862.5 | 3,462.5 | 1.69× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 8,916.0 | 5,264.1 | 1.69× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 743,899.8 | 438,940.0 | 1.69× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 2,984.6 | 1,760.0 | 1.70× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 2,969.2 | 1,750.8 | 1.70× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 4,829.5 | 2,846.0 | 1.70× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 5,750.0 | 3,387.5 | 1.70× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 7,575.0 | 4,462.5 | 1.70× faster |
| Contour: multiply float tuple | 36 × 2, float64 | 794.5 | 468.0 | 1.70× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 6,658.5 | 3,922.0 | 1.70× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,209.1 | 4,245.5 | 1.70× faster |
| arctan | 3 elements | 241.2 | 142.0 | 1.70× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 10,087.5 | 5,937.5 | 1.70× faster |
| log10 | 3 elements | 246.0 | 144.7 | 1.70× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 850.0 | 500.0 | 1.70× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 850.0 | 500.0 | 1.70× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 6,995.5 | 4,114.0 | 1.70× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 333.7 | 196.0 | 1.70× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,236.4 | 4,236.4 | 1.71× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 3,020.0 | 1,767.7 | 1.71× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,033.3 | 1,775.2 | 1.71× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 233,060.0 | 136,280.0 | 1.71× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 512 × 3 × 3 | 3,119.0 | 1,823.8 | 1.71× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 140,233.3 | 81,966.7 | 1.71× faster |
| iterable | 1,024 elements | 115.5 | 67.5 | 1.71× faster |
| Contour: add row in-place | 36 × 2, float64 | 557.5 | 325.5 | 1.71× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 19,700.0 | 11,500.0 | 1.71× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 3,013.8 | 1,758.5 | 1.71× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 4,581.8 | 2,672.7 | 1.71× faster |
| in-place multiply | 1,024 elements | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,815.8 | 1,642.1 | 1.71× faster |
| stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 34,866.7 | 20,333.3 | 1.71× faster |
| Arguments: unravel index order | 512 coordinates, F order | 1,715.0 | 1,000.0 | 1.72× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 35,333.3 | 20,600.0 | 1.72× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 512 × 3 × 3 | 3,185.7 | 1,857.1 | 1.72× faster |
| expm1 | 3 elements | 244.5 | 142.5 | 1.72× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 251,586.0 | 146,446.7 | 1.72× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,824.6 | 1,643.9 | 1.72× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 512 × 64 | 10,600.0 | 6,166.7 | 1.72× faster |
| Output reuse: absolute **Below 2.0×** | 15 × 9, float64, column-major input and output | 316.8 | 184.3 | 1.72× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 147,966.7 | 85,900.0 | 1.72× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,290.2 | 1,328.0 | 1.72× faster |
| stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 35,300.0 | 20,466.7 | 1.72× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 4,387.0 | 2,543.0 | 1.73× faster |
| stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 34,733.3 | 20,133.3 | 1.73× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 4,645.5 | 2,690.9 | 1.73× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 251,523.7 | 145,647.0 | 1.73× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 4,396.0 | 2,543.0 | 1.73× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 3,208.3 | 1,854.2 | 1.73× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 349.2 | 201.7 | 1.73× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 3,195.8 | 1,845.8 | 1.73× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 422.5 | 244.0 | 1.73× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 3,013.8 | 1,740.0 | 1.73× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 8,159.2 | 4,710.2 | 1.73× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 320,800.0 | 185,179.8 | 1.73× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 35,000.0 | 20,200.0 | 1.73× faster |
| exp | 3 elements | 238.2 | 137.5 | 1.73× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 512 × 3 × 3 | 3,228.6 | 1,861.9 | 1.73× faster |
| Contour: add row in-place | 48 × 2, float64 | 568.0 | 327.5 | 1.73× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 2,068.8 | 1,192.8 | 1.73× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,504.2 | 2,595.8 | 1.74× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 3,833.3 | 2,208.3 | 1.74× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 309.0 | 178.0 | 1.74× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,500.0 | 2,591.7 | 1.74× faster |
| stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 34,733.3 | 20,000.0 | 1.74× faster |
| stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 34,800.0 | 20,033.3 | 1.74× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 4,097 × 3 × 3 | 20,166.7 | 11,600.0 | 1.74× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 7,619.0 | 4,381.0 | 1.74× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 3,038.0 | 1,746.0 | 1.74× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 191,466.7 | 110,000.0 | 1.74× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 247,913.7 | 142,319.2 | 1.74× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 41,281.5 | 23,675.5 | 1.74× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 197,800.7 | 113,403.2 | 1.74× faster |
| Array method: copy | 1,024 elements | 329.5 | 188.7 | 1.75× faster |
| stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 34,733.3 | 19,866.7 | 1.75× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 148,266.7 | 84,800.0 | 1.75× faster |
| in-place add | 1,024 elements | 1,050.0 | 600.0 | 1.75× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 3,029.2 | 1,730.8 | 1.75× faster |
| log | 3 elements | 240.3 | 137.3 | 1.75× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 448,520.0 | 256,159.8 | 1.75× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 4,097 × 3 × 3 | 20,200.0 | 11,533.3 | 1.75× faster |
| hstack: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 7,937.0 | 4,530.5 | 1.75× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 144,033.3 | 82,200.0 | 1.75× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,345,999.6 | 767,820.0 | 1.75× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 7,335.5 | 4,177.0 | 1.76× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 1,914.0 | 1,087.7 | 1.76× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 340.2 | 193.2 | 1.76× faster |
| log2 | 3 elements | 241.5 | 137.0 | 1.76× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 27,000.0 | 15,312.5 | 1.76× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 7,619.0 | 4,319.0 | 1.76× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 3,241.7 | 1,837.5 | 1.76× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 7,528.5 | 4,266.7 | 1.76× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,294,439.6 | 733,399.8 | 1.76× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 27,037.5 | 15,312.5 | 1.77× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, bool | 438.0 | 248.0 | 1.77× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 6,000.0 | 1.77× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 4,645.5 | 2,627.3 | 1.77× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 512 × 3 × 3 | 3,185.7 | 1,800.0 | 1.77× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 | 26,987.5 | 15,237.5 | 1.77× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 1,907.7 | 1,076.9 | 1.77× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 195,550.2 | 110,338.7 | 1.77× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 114,033.3 | 64,333.3 | 1.77× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 6,901.2 | 3,893.2 | 1.77× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 6,866.2 | 3,873.0 | 1.77× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 1,913.8 | 1,078.5 | 1.77× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 7,538.1 | 4,247.6 | 1.77× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 39,166.7 | 22,066.7 | 1.77× faster |
| Column-major output: greater equal | 15 × 9, float64, transposed | 347.5 | 195.7 | 1.78× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 3,118.5 | 1,755.4 | 1.78× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 900.0 | 1.78× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 4,683.0 | 2,633.0 | 1.78× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 7,666.7 | 4,309.5 | 1.78× faster |
| Column-major output: add | 16 × 8, float64, transposed | 372.8 | 209.5 | 1.78× faster |
| Column-major output: less | 15 × 9, float64, transposed | 345.3 | 194.0 | 1.78× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 195,262.7 | 109,711.7 | 1.78× faster |
| integer minimum | 1,024 elements, int64 | 456.5 | 256.3 | 1.78× faster |
| Output reuse: floor **Below 2.0×** | 15 × 9, float64, column-major input and output | 326.0 | 183.0 | 1.78× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 512 × 64 | 10,866.7 | 6,100.0 | 1.78× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 40,707.0 | 22,834.5 | 1.78× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 7,461.9 | 4,185.7 | 1.78× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 1,923.1 | 1,078.5 | 1.78× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 441,371.4 | 247,499.0 | 1.78× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 344.3 | 193.0 | 1.78× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 7,671.4 | 4,300.0 | 1.78× faster |
| Contour: multiply float tuple | 40 × 2, float64 | 797.5 | 447.0 | 1.78× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 252,543.5 | 141,537.7 | 1.78× faster |
| logical and: int64 / float scalar first | 10,000 elements | 7,990.2 | 4,477.2 | 1.78× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 7,471.4 | 4,185.7 | 1.78× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 5,382.5 | 3,014.5 | 1.79× faster |
| 2D reflected true division | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 1,400.0 | 1.79× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 1,924.6 | 1,076.9 | 1.79× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 196,699.5 | 110,024.7 | 1.79× faster |
| Column-major output: divide | 15 × 9, float64, transposed | 386.7 | 216.3 | 1.79× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 | 27,262.5 | 15,237.5 | 1.79× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 35,966.7 | 20,100.0 | 1.79× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 6,885.2 | 3,847.5 | 1.79× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 4,048.7 | 2,262.3 | 1.79× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 1,935.4 | 1,080.0 | 1.79× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 1,938.5 | 1,081.5 | 1.79× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 747,719.6 | 417,140.0 | 1.79× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 1,965.5 | 1,096.5 | 1.79× faster |
| Array method: flatten | 1,024 elements | 341.6 | 190.5 | 1.79× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 7,609.5 | 4,242.9 | 1.79× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,016.5 | 1,124.3 | 1.79× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 7,747.6 | 4,314.3 | 1.80× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 7,595.2 | 4,228.6 | 1.80× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,241.7 | 1,247.9 | 1.80× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 36,233.3 | 20,166.7 | 1.80× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 5,150.9 | 2,863.2 | 1.80× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 361.7 | 201.0 | 1.80× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| Column-major output: equal | 15 × 9, float64, transposed | 371.8 | 206.5 | 1.80× faster |
| Column-major output: less equal | 15 × 9, float64, transposed | 366.2 | 203.3 | 1.80× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 2,275.0 | 1,262.5 | 1.80× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 351.3 | 194.8 | 1.80× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 353.8 | 196.0 | 1.80× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 4,563.6 | 2,527.3 | 1.81× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 7,733.3 | 4,276.2 | 1.81× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, bool | 416.0 | 230.0 | 1.81× faster |
| Contour: multiply float tuple | 48 × 2, float64 | 814.0 | 450.0 | 1.81× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 8,975.4 | 4,961.3 | 1.81× faster |
| Column-major output: square | 16 × 8, float64, transposed | 346.5 | 191.5 | 1.81× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 6,889.0 | 3,806.8 | 1.81× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 7,661.9 | 4,233.3 | 1.81× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 4,475.0 | 2,470.8 | 1.81× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 7,412.3 | 4,092.5 | 1.81× faster |
| Contour: multiply float tuple | 47 × 2, float64 | 811.5 | 448.0 | 1.81× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 415.0 | 229.0 | 1.81× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 3,116.9 | 1,718.5 | 1.81× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 414.5 | 228.5 | 1.81× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 3,112.3 | 1,715.4 | 1.81× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 3,115.4 | 1,716.9 | 1.81× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 374.3 | 206.3 | 1.81× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 4,487.5 | 2,470.8 | 1.82× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 39,233.3 | 21,600.0 | 1.82× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 344.8 | 189.8 | 1.82× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 **Below 2.0×** | 4,097 elements | 3,225.0 | 1,775.0 | 1.82× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 **Below 2.0×** | 4,097 elements | 3,225.0 | 1,775.0 | 1.82× faster |
| Contour: multiply float tuple | 31 × 3, float64 | 794.0 | 437.0 | 1.82× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 355.3 | 195.5 | 1.82× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 2,445.8 | 1,345.8 | 1.82× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 3,241.7 | 1,783.3 | 1.82× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 5,228.1 | 2,873.7 | 1.82× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,371.0 | 1,852.0 | 1.82× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 7,681.0 | 4,214.3 | 1.82× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 2,445.8 | 1,341.7 | 1.82× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,398.0 | 1,863.8 | 1.82× faster |
| Output reuse: divide **Below 2.0×** | 15 × 9, float64, column-major input and output | 340.2 | 186.5 | 1.82× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 2,736.0 | 1,499.0 | 1.83× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 440,002.5 | 241,027.7 | 1.83× faster |
| Column-major output: not equal | 15 × 9, float64, transposed | 368.5 | 201.7 | 1.83× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 3,258.3 | 1,783.3 | 1.83× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 5,706.3 | 3,121.5 | 1.83× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,243.7 | 1,227.1 | 1.83× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 354.8 | 194.0 | 1.83× faster |
| Contour: multiply float tuple | 32 × 3, float64 | 793.0 | 433.5 | 1.83× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 424.5 | 232.0 | 1.83× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 5,437.0 | 2,971.0 | 1.83× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,724.1 | 1,488.1 | 1.83× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 256,320.0 | 140,020.0 | 1.83× faster |
| arctan2 | 3 elements | 257.2 | 140.5 | 1.83× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, int64, column-major input and output | 344.3 | 188.0 | 1.83× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 19,000.0 | 10,375.0 | 1.83× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 367.2 | 200.5 | 1.83× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,247.9 | 1,227.1 | 1.83× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 512 × 3 × 3 | 3,333.3 | 1,819.0 | 1.83× faster |
| in-place subtract | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place true divide | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| logical and: int64 / float scalar | 10,000 elements | 8,255.5 | 4,495.5 | 1.84× faster |
| Column-major output: sqrt | 15 × 9, float64, transposed | 379.3 | 206.5 | 1.84× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 2,910.8 | 1,584.6 | 1.84× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 39,066.7 | 21,266.7 | 1.84× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 4,048.7 | 2,203.5 | 1.84× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 423.0 | 230.0 | 1.84× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 449,412.7 | 244,341.0 | 1.84× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 424.0 | 230.5 | 1.84× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 18,787.5 | 10,212.5 | 1.84× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 196,248.5 | 106,664.2 | 1.84× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 4,054.8 | 2,203.0 | 1.84× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 18,800.0 | 10,212.5 | 1.84× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 256,340.0 | 139,140.0 | 1.84× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 19,075.0 | 10,350.0 | 1.84× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 19,137.5 | 10,375.0 | 1.84× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 19,137.5 | 10,375.0 | 1.84× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 7,871.4 | 4,266.7 | 1.84× faster |
| fmax | 1,024 elements | 484.5 | 262.5 | 1.85× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 19,087.5 | 10,337.5 | 1.85× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 4,065.0 | 2,201.2 | 1.85× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 195,943.0 | 106,083.7 | 1.85× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 19,100.0 | 10,337.5 | 1.85× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 2,066.2 | 1,118.3 | 1.85× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 7,876.2 | 4,261.9 | 1.85× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 3,164.6 | 1,712.3 | 1.85× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 29,238.0 | 15,813.5 | 1.85× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 19,150.0 | 10,350.0 | 1.85× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 2,229.7 | 1,205.0 | 1.85× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 19,200.0 | 10,375.0 | 1.85× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 21,287.5 | 11,501.0 | 1.85× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 870.0 | 470.0 | 1.85× faster |
| Array method: flatten | 3 elements | 177.4 | 95.8 | 1.85× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 22,017.0 | 11,891.5 | 1.85× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 342,700.0 | 185,039.8 | 1.85× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 251.0 | 135.5 | 1.85× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 | 5,175.4 | 2,793.0 | 1.85× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 19,250.0 | 10,387.5 | 1.85× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 2,973.8 | 1,604.6 | 1.85× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 512 × 3 × 9 | 8,000.0 | 4,314.3 | 1.85× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 19,162.5 | 10,325.0 | 1.86× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 2,009.1 | 1,081.8 | 1.86× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, float64, column-major input and output | 347.0 | 186.7 | 1.86× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 343.8 | 185.0 | 1.86× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 19,162.5 | 10,312.5 | 1.86× faster |
| Column-major output: less | 16 × 8, float64, transposed | 354.5 | 190.7 | 1.86× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 7,790.5 | 4,190.5 | 1.86× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 7,776.2 | 4,181.0 | 1.86× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 512 × 32 | 5,766.7 | 3,100.0 | 1.86× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 55,133.3 | 29,633.3 | 1.86× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 19,225.0 | 10,325.0 | 1.86× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 361.5 | 194.0 | 1.86× faster |
| fmin | 1,024 elements | 485.3 | 260.2 | 1.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 689.1 | 369.5 | 1.86× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 512 × 3 × 3 | 3,295.2 | 1,766.7 | 1.87× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 347.3 | 186.0 | 1.87× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 36,966.7 | 19,800.0 | 1.87× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 8,342.5 | 4,467.7 | 1.87× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 12,950.0 | 6,934.0 | 1.87× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 418.5 | 224.0 | 1.87× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 38,866.7 | 20,800.0 | 1.87× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 | 5,205.3 | 2,784.2 | 1.87× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 55,466.7 | 29,666.7 | 1.87× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 337.5 | 180.5 | 1.87× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,704.7 | 3,050.7 | 1.87× faster |
| Column-major output: add | 16 × 8, int64, transposed | 363.3 | 194.2 | 1.87× faster |
| maximum | 3 elements | 249.4 | 133.4 | 1.87× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 55,700.0 | 29,766.7 | 1.87× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 55,700.0 | 29,766.7 | 1.87× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 19,275.0 | 10,300.0 | 1.87× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 8,037.0 | 4,294.5 | 1.87× faster |
| Arguments: full dtype | 512 × 3, int64 | 1,020.0 | 545.0 | 1.87× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 55,533.3 | 29,666.7 | 1.87× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 55,666.7 | 29,733.3 | 1.87× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 41,133.3 | 21,966.7 | 1.87× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 55,700.0 | 29,733.3 | 1.87× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 3,190.8 | 1,703.1 | 1.87× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 504.8 | 269.2 | 1.87× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 19,287.5 | 10,287.5 | 1.87× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.87× faster |
| sqrt out **Below 2.0×** | 8 elements | 300.0 | 160.0 | 1.88× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 4,097 × 3 × 9 | 56,400.0 | 30,066.7 | 1.88× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 55,533.3 | 29,600.0 | 1.88× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 19,325.0 | 10,300.0 | 1.88× faster |
| Column-major output: bitwise or | 15 × 9, int64, transposed | 372.5 | 198.5 | 1.88× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 433.5 | 231.0 | 1.88× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 55,800.0 | 29,733.3 | 1.88× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 55,633.3 | 29,633.3 | 1.88× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 19,362.5 | 10,312.5 | 1.88× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 329.3 | 175.3 | 1.88× faster |
| where(condition): 1d | 8 elements | 310.0 | 165.0 | 1.88× faster |
| concatenate | 1,024 elements | 791.2 | 421.0 | 1.88× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 55,733.3 | 29,633.3 | 1.88× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 55,733.3 | 29,633.3 | 1.88× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 55,800.0 | 29,666.7 | 1.88× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 55,866.7 | 29,700.0 | 1.88× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 9,191.8 | 4,884.8 | 1.88× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 55,833.3 | 29,666.7 | 1.88× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 320.0 | 170.0 | 1.88× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 42,233.3 | 22,433.3 | 1.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 886.5 | 470.8 | 1.88× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 55,933.3 | 29,700.0 | 1.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 975.0 | 517.6 | 1.88× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 413.5 | 219.5 | 1.88× faster |
| Column-major output: bitwise xor | 15 × 9, int64, transposed | 390.0 | 207.0 | 1.88× faster |
| Column-major output: subtract | 15 × 9, float64, transposed | 374.5 | 198.7 | 1.88× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 23,954.5 | 12,712.0 | 1.88× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 332.8 | 176.5 | 1.89× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 415.0 | 220.0 | 1.89× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 3,410.2 | 1,807.5 | 1.89× faster |
| Output reuse: invert **Below 2.0×** | 15 × 9, int64, column-major input and output | 330.7 | 175.3 | 1.89× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 56,000.0 | 29,666.7 | 1.89× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 73,000.0 | 38,666.7 | 1.89× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 430,976.5 | 228,126.7 | 1.89× faster |
| integer subtract | 1,024 elements, int64 | 487.2 | 257.8 | 1.89× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 56,066.7 | 29,666.7 | 1.89× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 42,966.7 | 22,733.3 | 1.89× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 362.0 | 191.5 | 1.89× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 417.0 | 220.5 | 1.89× faster |
| divide | 1,024 elements | 481.4 | 254.6 | 1.89× faster |
| integer maximum | 3 elements, int64 | 240.8 | 127.3 | 1.89× faster |
| Column-major output: add | 15 × 9, int64, transposed | 377.0 | 199.0 | 1.89× faster |
| Column-major output: add | 15 × 9, float64, transposed | 375.3 | 198.0 | 1.90× faster |
| Column-major output: bitwise and | 15 × 9, int64, transposed | 394.5 | 208.0 | 1.90× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 2,300.0 | 1,212.5 | 1.90× faster |
| Output reuse: subtract **Below 2.0×** | 15 × 9, float64, column-major input and output | 341.0 | 179.7 | 1.90× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 43,633.3 | 23,000.0 | 1.90× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 421.5 | 222.0 | 1.90× faster |
| Output reuse: bitwise xor **Below 2.0×** | 15 × 9, int64, column-major input and output | 361.2 | 190.3 | 1.90× faster |
| true divide | 1,024 elements | 486.7 | 256.2 | 1.90× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 4,097 × 3 × 9 | 56,500.0 | 29,733.3 | 1.90× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,687.4 | 2,991.7 | 1.90× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 423,500.0 | 222,619.8 | 1.90× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 419.5 | 220.5 | 1.90× faster |
| frombuffer.writable | 3 elements | 190.5 | 100.0 | 1.90× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 74,233.3 | 38,966.7 | 1.91× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 356.8 | 187.3 | 1.91× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 4,097 × 3 × 9 | 56,333.3 | 29,566.3 | 1.91× faster |
| minimum | 3 elements | 244.0 | 128.1 | 1.91× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 365.0 | 191.5 | 1.91× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 388.5 | 203.8 | 1.91× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,216.7 | 1,162.5 | 1.91× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 343.7 | 180.2 | 1.91× faster |
| Array method: copy | 3 elements | 179.3 | 94.0 | 1.91× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, bool | 496.0 | 260.0 | 1.91× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 4,700.0 | 2,463.6 | 1.91× faster |
| Column-major output: logical or | 15 × 9, float64, transposed | 394.0 | 206.5 | 1.91× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 11,200.0 | 5,866.7 | 1.91× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,212.5 | 1,158.3 | 1.91× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 422.5 | 221.0 | 1.91× faster |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,587.8 | 2,922.2 | 1.91× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 8,728.1 | 4,562.9 | 1.91× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 **Below 2.0×** | 4,097 elements | 2,470.8 | 1,291.7 | 1.91× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 345.0 | 180.3 | 1.91× faster |
| frombuffer.writable | 1,024 elements | 191.0 | 99.8 | 1.91× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,301,419.6 | 679,619.8 | 1.91× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 9,209.4 | 4,809.0 | 1.92× faster |
| Column-major output: logical not | 15 × 9, float64, transposed | 385.5 | 201.2 | 1.92× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 512 × 3 × 9 | 8,100.0 | 4,228.6 | 1.92× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 5,960.0 | 3,110.0 | 1.92× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 447.0 | 233.0 | 1.92× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 8,537.5 | 4,450.0 | 1.92× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 201,690.5 | 105,121.0 | 1.92× faster |
| Column-major output: square | 15 × 9, float64, transposed | 366.8 | 191.0 | 1.92× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 43,033.3 | 22,400.0 | 1.92× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 4,097 × 3 × 9 | 56,933.3 | 29,633.3 | 1.92× faster |
| Arguments: empty like shape | 8 × 3, float64 | 293.5 | 152.7 | 1.92× faster |
| deg2rad | 3 elements | 212.7 | 110.7 | 1.92× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,395.0 | 1,765.5 | 1.92× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 8,487.5 | 4,412.5 | 1.92× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 551.3 | 286.5 | 1.92× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 9,343.4 | 4,855.1 | 1.92× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 422.5 | 219.5 | 1.92× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 315.8 | 164.0 | 1.93× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 663.7 | 344.5 | 1.93× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,662.2 | 2,938.8 | 1.93× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 497.7 | 258.3 | 1.93× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 310.0 | 160.8 | 1.93× faster |
| Output reuse: multiply **Below 2.0×** | 15 × 9, float64, column-major input and output | 343.7 | 178.3 | 1.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 959.8 | 497.7 | 1.93× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 8,512.5 | 4,412.5 | 1.93× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 1,953.8 | 1,012.3 | 1.93× faster |
| Output reuse: bitwise or **Below 2.0×** | 15 × 9, int64, column-major input and output | 353.5 | 183.0 | 1.93× faster |
| Column-major output: multiply | 15 × 9, float64, transposed | 396.5 | 205.3 | 1.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,589.4 | 822.7 | 1.93× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 512 × 3 × 9 | 8,171.4 | 4,228.6 | 1.93× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 3,430.5 | 1,774.2 | 1.93× faster |
| Column-major output: negative | 15 × 9, float64, transposed | 367.5 | 190.0 | 1.93× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 1,910.8 | 987.7 | 1.93× faster |
| stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 8,512.5 | 4,400.0 | 1.93× faster |
| integer maximum | 1,024 elements, int64 | 476.2 | 246.2 | 1.93× faster |
| arccos | 3 elements | 218.0 | 112.7 | 1.94× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,333.3 | 2,237.5 | 1.94× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 428,099.8 | 221,000.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 3,083.1 | 1,590.8 | 1.94× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 2,495.8 | 1,287.5 | 1.94× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 1,944.6 | 1,003.1 | 1.94× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 9,323.4 | 4,809.0 | 1.94× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 20,166.7 | 10,400.0 | 1.94× faster |
| stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 8,487.5 | 4,375.0 | 1.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,636.3 | 843.4 | 1.94× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,341.7 | 2,237.5 | 1.94× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 1,961.4 | 1,010.5 | 1.94× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 428.0 | 220.5 | 1.94× faster |
| Arguments: bincount minlength | 8 elements | 319.5 | 164.5 | 1.94× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 449.0 | 231.0 | 1.94× faster |
| Arguments: repeat counts | 8 × 3, float64 | 640.3 | 328.5 | 1.95× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,600.0 | 8,000.0 | 1.95× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 867.0 | 444.5 | 1.95× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 645.0 | 330.0 | 1.95× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 512 × 32 | 5,766.7 | 2,950.0 | 1.95× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 415.5 | 212.5 | 1.96× faster |
| Output reuse: bitwise and **Below 2.0×** | 15 × 9, int64, column-major input and output | 355.0 | 181.5 | 1.96× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 452.0 | 231.0 | 1.96× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,275.0 | 1,162.5 | 1.96× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,725.4 | 4,455.9 | 1.96× faster |
| 2D true divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 549.2 | 280.5 | 1.96× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 7,110.0 | 3,630.0 | 1.96× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 353.0 | 180.0 | 1.96× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 867.0 | 442.0 | 1.96× faster |
| tan | 3 elements | 218.0 | 111.1 | 1.96× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 427.2 | 217.7 | 1.96× faster |
| 2D divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 547.7 | 278.9 | 1.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,603.1 | 816.4 | 1.96× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 11,200.0 | 5,700.0 | 1.96× faster |
| integer multiply | 1,024 elements, int64 | 654.5 | 333.1 | 1.96× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 376.5 | 191.5 | 1.97× faster |
| Output reuse: logical not **Below 2.0×** | 15 × 9, float64, column-major input and output | 357.0 | 181.5 | 1.97× faster |
| Column-major output: invert | 15 × 9, int64, transposed | 369.0 | 187.5 | 1.97× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 20,666.7 | 10,500.0 | 1.97× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,728.1 | 4,432.8 | 1.97× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,082.3 | 1,057.3 | 1.97× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 666.0 | 337.5 | 1.97× faster |
| Column-major output: square | 128 × 256, float64, transposed | 5,733.5 | 2,903.8 | 1.97× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 427.5 | 216.5 | 1.97× faster |
| Output reuse: greater equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 346.8 | 175.5 | 1.98× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,233.6 | 1,130.5 | 1.98× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 675.8 | 341.8 | 1.98× faster |
| cos | 3 elements | 218.0 | 110.2 | 1.98× faster |
| integer minimum | 3 elements, int64 | 242.5 | 122.5 | 1.98× faster |
| fmin.different | 1,024 elements | 465.7 | 235.3 | 1.98× faster |
| Output reuse: greater equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 359.5 | 181.5 | 1.98× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 420.0 | 212.0 | 1.98× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 424.0 | 214.0 | 1.98× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,050.0 | 8,100.0 | 1.98× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,655.5 | 835.2 | 1.98× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 7,533.3 | 3,800.0 | 1.98× faster |
| degrees | 3 elements | 215.0 | 108.3 | 1.98× faster |
| Column-major output: absolute | 15 × 9, float64, transposed | 371.2 | 187.0 | 1.99× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 15,806.0 | 7,958.0 | 1.99× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 512 × 3 × 9 | 8,314.3 | 4,185.7 | 1.99× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 4,097 × 3 × 9 | 56,300.0 | 28,333.3 | 1.99× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 911.0 | 458.0 | 1.99× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 641.0 | 322.3 | 1.99× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 913.0 | 459.0 | 1.99× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,689.5 | 2,859.6 | 1.99× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 427.0 | 214.5 | 1.99× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 144,066.3 | 72,366.7 | 1.99× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 2,027.3 | 1,018.2 | 1.99× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 450.0 | 226.0 | 1.99× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 236,915.0 | 118,978.5 | 1.99× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 534.0 | 268.0 | 1.99× faster |
| rad2deg | 3 elements | 215.9 | 108.4 | 1.99× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 427.5 | 214.5 | 1.99× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,950.0 | 4,489.0 | 1.99× faster |
| Array method: astype | 3 elements | 221.6 | 111.1 | 1.99× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 238,096.0 | 119,389.2 | 1.99× faster |
| Output reuse: logical and **Below 2.0×** | 15 × 9, float64, column-major input and output | 394.5 | 197.8 | 1.99× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,491.3 | 747.5 | 1.99× faster |
| Output reuse: not equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 347.5 | 174.0 | 2.00× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 7,452.4 | 3,728.6 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 800.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 400.0 | 200.0 | 2.00× faster |
| Arguments: fmax zero out **Below 2.0×** | 512 × 3, float64 | 880.0 | 440.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 500.0 | 2.00× faster |
| in-place add | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: empty like shape | 512 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 3,113.8 | 1,556.9 | 2.00× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 4,097 × 3 × 9 | 56,333.3 | 28,166.7 | 2.00× faster |
| Contour: isfinite all | 4,096 elements | 1,083.3 | 541.7 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| in-place subtract | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place multiply | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 30,637.5 | 15,312.5 | 2.00× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 4,097 × 3 × 9 | 56,566.7 | 28,266.7 | 2.00× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 9,312.5 | 4,650.0 | 2.00× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,396.0 | 4,690.5 | 2.00× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 350.7 | 175.0 | 2.00× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 429.0 | 214.0 | 2.00× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,569,579.6 | 782,899.8 | 2.00× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 9,325.0 | 4,650.0 | 2.01× faster |
| Column-major output: logical xor | 15 × 9, float64, transposed | 408.0 | 203.2 | 2.01× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 7,609.5 | 3,790.5 | 2.01× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 380.0 | 189.2 | 2.01× faster |
| Output reuse: less equal | 15 × 9, float64, column-major input and output | 348.0 | 173.2 | 2.01× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 30,662.5 | 15,262.5 | 2.01× faster |
| Output reuse: divmod | 8 × 3, float64 | 716.8 | 356.7 | 2.01× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 12,812.5 | 6,372.5 | 2.01× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 410,140.0 | 203,979.8 | 2.01× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 512 × 3 × 9 | 8,014.3 | 3,985.7 | 2.01× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 237,496.5 | 118,097.0 | 2.01× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 8,973.5 | 4,461.5 | 2.01× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 691.4 | 343.8 | 2.01× faster |
| sin | 3 elements | 230.3 | 114.5 | 2.01× faster |
| Output reuse: equal | 15 × 9, float64, column-major input and output | 344.0 | 171.0 | 2.01× faster |
| integer operator.subtract | 1,024 elements, int64 | 536.6 | 266.7 | 2.01× faster |
| concatenate | 3 elements | 449.3 | 223.2 | 2.01× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 9,337.5 | 4,637.5 | 2.01× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 7,654.5 | 3,800.0 | 2.01× faster |
| Output reuse: less | 15 × 9, float64, column-major input and output | 366.8 | 182.0 | 2.02× faster |
| Output reuse: minimum: paired column views, reversed, left | 512 rows, parent width 3, float64 | 865.5 | 429.5 | 2.02× faster |
| Output reuse: trunc | 512 × 3, float64 | 426.7 | 211.8 | 2.02× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 9,325.0 | 4,625.0 | 2.02× faster |
| Column-major output: floor | 15 × 9, float64, transposed | 355.5 | 176.3 | 2.02× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 235,539.8 | 116,760.0 | 2.02× faster |
| Arguments: full array fill | 8 × 3, float64 | 603.3 | 299.0 | 2.02× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 8,525.0 | 4,225.0 | 2.02× faster |
| radians | 3 elements | 225.2 | 111.6 | 2.02× faster |
| Output reuse: minimum: paired column views, independent, separate | 512 rows, parent width 8, float64 | 448.0 | 222.0 | 2.02× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 5,888.7 | 2,917.5 | 2.02× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 433.0 | 214.5 | 2.02× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 7,690.9 | 3,809.1 | 2.02× faster |
| stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 6,663.6 | 3,300.0 | 2.02× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 235,487.0 | 116,614.5 | 2.02× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 6,627.3 | 3,281.8 | 2.02× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 6,609.1 | 3,272.7 | 2.02× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 10,100.0 | 5,000.0 | 2.02× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 590.2 | 292.2 | 2.02× faster |
| Output reuse: maximum: paired column views, independent, separate | 512 rows, parent width 8, float64 | 451.5 | 223.5 | 2.02× faster |
| Output reuse: floor | 512 × 3, float64 | 425.3 | 210.5 | 2.02× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 398.0 | 197.0 | 2.02× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 436.5 | 216.0 | 2.02× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 512 × 17 | 3,418.2 | 1,690.9 | 2.02× faster |
| Output reuse: rint | 512 × 3, float64 | 422.0 | 208.8 | 2.02× faster |
| Output reuse: logical or | 15 × 9, float64, column-major input and output | 396.0 | 195.7 | 2.02× faster |
| stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 6,663.6 | 3,290.9 | 2.02× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 435.5 | 215.0 | 2.03× faster |
| Output reuse: fmax: paired column views, shared, separate | 512 rows, parent width 3, float64 | 433.5 | 214.0 | 2.03× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 333.3 | 164.5 | 2.03× faster |
| integer operator.power | 3 elements, int64 | 280.7 | 138.5 | 2.03× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 235,460.0 | 116,100.0 | 2.03× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 57,133.3 | 28,166.7 | 2.03× faster |
| Column-major output: subtract | 99 × 331, float64, transposed | 8,488.7 | 4,184.2 | 2.03× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 363.2 | 179.0 | 2.03× faster |
| Output reuse: greater | 15 × 9, float64, column-major input and output | 367.0 | 180.8 | 2.03× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 425.5 | 209.5 | 2.03× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 4,530.5 | 2,230.5 | 2.03× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 684.0 | 336.7 | 2.03× faster |
| isnan | 1,024 elements | 398.8 | 196.2 | 2.03× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 512 × 3 × 9 | 8,042.9 | 3,957.1 | 2.03× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 756.3 | 371.9 | 2.03× faster |
| bitwise and | 1,024 elements | 507.9 | 249.7 | 2.03× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 913.0 | 448.8 | 2.03× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 7,666.7 | 3,766.7 | 2.04× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 428.5 | 210.5 | 2.04× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 367.3 | 180.3 | 2.04× faster |
| arange: float stop | 576 elements | 525.7 | 258.0 | 2.04× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 498.2 | 244.5 | 2.04× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,997.8 | 980.2 | 2.04× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 368.0 | 180.5 | 2.04× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 413.0 | 202.5 | 2.04× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 593,045.3 | 290,763.0 | 2.04× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.2 | 388.3 | 2.04× faster |
| Output reuse: abs | 512 × 3, float64 | 404.5 | 198.2 | 2.04× faster |
| Output reuse: negative | 512 × 3, float64 | 403.0 | 197.5 | 2.04× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,696.5 | 2,791.2 | 2.04× faster |
| Output reuse: fmin: paired column views, reversed, separate | 512 rows, parent width 3, float64 | 412.5 | 202.0 | 2.04× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 3,148,439.2 | 1,541,659.6 | 2.04× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 3,119,259.0 | 1,527,099.6 | 2.04× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 428.0 | 209.5 | 2.04× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 793.8 | 388.3 | 2.04× faster |
| Output reuse: fmax: paired column views, shared, separate | 512 rows, parent width 5, float64 | 415.0 | 203.0 | 2.04× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 850.7 | 416.0 | 2.05× faster |
| Output reuse: logical and | 99 × 331, float64, column-major input and output | 15,464.2 | 7,559.9 | 2.05× faster |
| Arguments: tobytes order | 8 × 3, float64 | 244.5 | 119.5 | 2.05× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 760.9 | 371.9 | 2.05× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,314.0 | 1,130.8 | 2.05× faster |
| multiply | 1,024 elements | 482.1 | 235.6 | 2.05× faster |
| isinf | 1,024 elements | 396.0 | 193.5 | 2.05× faster |
| Output reuse: minimum: paired column views, reversed, left | 512 rows, parent width 2, float64 | 910.0 | 444.5 | 2.05× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 369.8 | 180.5 | 2.05× faster |
| isfinite | 3 elements | 241.8 | 118.0 | 2.05× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 2,962.5 | 1,445.8 | 2.05× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 4,097 elements | 2,962.5 | 1,445.8 | 2.05× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,566,199.6 | 764,299.8 | 2.05× faster |
| signbit | 3 elements | 238.8 | 116.5 | 2.05× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,960.2 | 956.2 | 2.05× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 429.5 | 209.5 | 2.05× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 6,672.7 | 3,254.5 | 2.05× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 8,487.5 | 4,137.5 | 2.05× faster |
| arange: integer step | 576 elements | 548.8 | 267.5 | 2.05× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,190.0 | 580.0 | 2.05× faster |
| add | 1,024 elements | 467.1 | 227.7 | 2.05× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 432.0 | 210.5 | 2.05× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 415.8 | 202.5 | 2.05× faster |
| Output reuse: fmin: paired column views, mixed, separate | 512 rows, parent width 3, float64 | 435.5 | 212.0 | 2.05× faster |
| integer operator.multiply | 1,024 elements, int64 | 666.6 | 324.4 | 2.05× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 403.5 | 196.3 | 2.06× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,126,219.6 | 547,519.8 | 2.06× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 571.5 | 277.7 | 2.06× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 413.2 | 200.8 | 2.06× faster |
| integer less equal | 1,024 elements, int64 | 418.1 | 203.1 | 2.06× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 9, float64 | 171,860.0 | 83,462.0 | 2.06× faster |
| Output reuse: fmin: paired column views, shared, separate | 512 rows, parent width 9, float64 | 417.0 | 202.5 | 2.06× faster |
| Output reuse: fmin: paired column views, shared, separate | 512 rows, parent width 3, float64 | 417.0 | 202.5 | 2.06× faster |
| bitwise or | 1,024 elements | 525.0 | 254.9 | 2.06× faster |
| arange: descending float | 576 elements | 562.5 | 273.0 | 2.06× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,964.1 | 953.1 | 2.06× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 431.0 | 209.0 | 2.06× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 1,961.7 | 950.8 | 2.06× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 366.8 | 177.7 | 2.06× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 4,325.0 | 2,095.8 | 2.06× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 4,316.7 | 2,091.7 | 2.06× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,987.0 | 962.8 | 2.06× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,964.8 | 952.0 | 2.06× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 16,307.5 | 7,899.4 | 2.06× faster |
| Output reuse: ceil | 512 × 3, float64 | 430.0 | 208.2 | 2.06× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 517.3 | 250.5 | 2.06× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 613,599.8 | 297,160.0 | 2.06× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| arange: fractional step | 576 elements | 562.2 | 272.0 | 2.07× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 51,705.5 | 25,005.0 | 2.07× faster |
| Arguments: astype dtype | 8 × 3, float64 | 219.3 | 106.0 | 2.07× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 51,679.0 | 24,981.5 | 2.07× faster |
| Arguments: full like array fill | 8 × 3, float64 | 557.0 | 269.2 | 2.07× faster |
| fmin | 3 elements | 269.0 | 130.0 | 2.07× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 8,487.5 | 4,100.0 | 2.07× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 6,663.6 | 3,218.2 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 3,125.0 | 1,508.3 | 2.07× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 253,720.0 | 122,420.0 | 2.07× faster |
| Output reuse: maximum: paired column views, reversed, left | 512 rows, parent width 2, float64 | 920.5 | 444.0 | 2.07× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,258.8 | 1,089.3 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,350.0 | 2.07× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 5,566.7 | 2,683.3 | 2.07× faster |
| fmax | 3 elements | 268.8 | 129.5 | 2.08× faster |
| Output reuse: fmax: paired column views, shared, separate | 512 rows, parent width 9, float64 | 421.5 | 203.0 | 2.08× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 512 × 3 × 9 | 8,157.1 | 3,928.6 | 2.08× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 512 × 17 | 3,418.2 | 1,645.5 | 2.08× faster |
| Output reuse: fmax: paired column views, reversed, separate | 512 rows, parent width 3, float64 | 414.5 | 199.5 | 2.08× faster |
| integer negative | 1,024 elements, int64 | 416.8 | 200.6 | 2.08× faster |
| Output reuse: fmin: paired column views, shared, separate | 512 rows, parent width 5, float64 | 421.0 | 202.5 | 2.08× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 466.2 | 224.3 | 2.08× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,604.1 | 771.1 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 1,976.6 | 950.0 | 2.08× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 7,771.4 | 3,733.3 | 2.08× faster |
| integer greater | 1,024 elements, int64 | 425.8 | 204.5 | 2.08× faster |
| less | 1,024 elements | 430.9 | 206.9 | 2.08× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 1,900.0 | 912.3 | 2.08× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 707.0 | 339.5 | 2.08× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 19,012.5 | 9,125.0 | 2.08× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,603.1 | 769.1 | 2.08× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 19,075.0 | 9,150.0 | 2.08× faster |
| Output reuse: fmax: paired column views, reversed, separate | 512 rows, parent width 2, float64 | 437.0 | 209.5 | 2.09× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 97,866.7 | 46,900.0 | 2.09× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 422,259.8 | 202,320.0 | 2.09× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 7,818.2 | 3,745.5 | 2.09× faster |
| Output reuse: divide | 512 × 3, float64 | 642.5 | 307.8 | 2.09× faster |
| square | 1,024 elements | 430.7 | 206.3 | 2.09× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 18,800.0 | 9,000.0 | 2.09× faster |
| Output reuse: fmin | 512 × 3, float64 | 754.3 | 360.8 | 2.09× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 664.8 | 318.0 | 2.09× faster |
| Output reuse: logical or | 99 × 331, float64, column-major input and output | 15,308.6 | 7,320.3 | 2.09× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 570.5 | 272.8 | 2.09× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,649.5 | 788.5 | 2.09× faster |
| Arguments: bincount weights | 8 elements | 348.5 | 166.5 | 2.09× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,612.4 | 770.1 | 2.09× faster |
| integer greater equal | 1,024 elements, int64 | 425.9 | 203.4 | 2.09× faster |
| integer remainder | 3 elements, int64 | 241.2 | 115.2 | 2.09× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,610.3 | 768.0 | 2.10× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,615.5 | 770.1 | 2.10× faster |
| in-place bitwise and | 1,024 elements | 1,050.0 | 500.0 | 2.10× faster |
| Arguments: transpose axes | 512 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 459.0 | 218.5 | 2.10× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 220.8 | 105.1 | 2.10× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 16,032.5 | 7,624.6 | 2.10× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 19,162.5 | 9,112.5 | 2.10× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,618.6 | 769.1 | 2.10× faster |
| Output reuse: fmax: paired column views, shared, separate | 512 rows, parent width 4, float64 | 431.5 | 205.0 | 2.10× faster |
| integer mod | 3 elements, int64 | 242.8 | 115.3 | 2.11× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 512 × 3 × 9 | 8,242.9 | 3,914.3 | 2.11× faster |
| Output reuse: invert | 99 × 331, int64, column-major input and output | 5,913.3 | 2,807.3 | 2.11× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 512.3 | 243.0 | 2.11× faster |
| isnan | 3 elements | 242.5 | 115.0 | 2.11× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 5,483.3 | 2,600.0 | 2.11× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 8,924.6 | 4,230.5 | 2.11× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 109,366.7 | 51,840.5 | 2.11× faster |
| greater equal | 1,024 elements | 452.1 | 214.3 | 2.11× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,887.9 | 4,212.5 | 2.11× faster |
| Output reuse: fmin: paired column views, shared, separate | 512 rows, parent width 4, float64 | 412.5 | 195.5 | 2.11× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,017.2 | 955.9 | 2.11× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,341.4 | 1,108.6 | 2.11× faster |
| operator.divmod | 3 elements | 572.6 | 271.0 | 2.11× faster |
| subtract | 1,024 elements | 467.7 | 221.3 | 2.11× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,363.7 | 1,118.0 | 2.11× faster |
| Contour: multiply integer tuple | 32 × 3, float64 | 977.0 | 462.0 | 2.11× faster |
| Output reuse: fmax | 512 × 3, float64 | 764.0 | 361.0 | 2.12× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 19,262.5 | 9,100.0 | 2.12× faster |
| less equal | 1,024 elements | 435.7 | 205.8 | 2.12× faster |
| integer floor divide | 3 elements, int64 | 251.4 | 118.8 | 2.12× faster |
| Array method: readonly_view | 1,024 elements | 189.5 | 89.5 | 2.12× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,387.5 | 1,127.3 | 2.12× faster |
| Output reuse: fmin: paired column views, reversed, separate | 512 rows, parent width 2, float64 | 439.5 | 207.5 | 2.12× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,046.9 | 4,271.1 | 2.12× faster |
| Contour: readonly view | 1,000 × 2, float64 | 196.0 | 92.5 | 2.12× faster |
| square | 3 elements | 240.0 | 113.2 | 2.12× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 55,100.0 | 26,000.0 | 2.12× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 549.9 | 259.5 | 2.12× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 7,863.6 | 3,709.1 | 2.12× faster |
| bitwise xor | 1,024 elements | 533.1 | 251.4 | 2.12× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 246,620.0 | 116,320.0 | 2.12× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 94,800.0 | 44,700.0 | 2.12× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,362.5 | 1,113.7 | 2.12× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 1,929.2 | 909.2 | 2.12× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 6,636.4 | 3,127.3 | 2.12× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 6,636.4 | 3,127.3 | 2.12× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,272.3 | 7,192.7 | 2.12× faster |
| maximum | 1,024 elements | 464.1 | 218.6 | 2.12× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 55,500.0 | 26,133.3 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 663.7 | 312.5 | 2.12× faster |
| trunc | 1,024 elements | 432.7 | 203.8 | 2.12× faster |
| Output reuse: fmax: paired column views, mixed, separate | 512 rows, parent width 3, float64 | 419.5 | 197.5 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 702.0 | 330.5 | 2.12× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 20,192.7 | 9,505.5 | 2.12× faster |
| Array method: readonly_view | 3 elements | 191.3 | 90.0 | 2.12× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 8,847.7 | 4,162.5 | 2.13× faster |
| Column-major output: logical or | 99 × 331, float64, transposed | 15,497.4 | 7,290.2 | 2.13× faster |
| Contour: multiply integer tuple | 31 × 3, float64 | 986.5 | 464.0 | 2.13× faster |
| greater | 1,024 elements | 439.9 | 206.9 | 2.13× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 11,133.3 | 5,233.3 | 2.13× faster |
| isinf | 3 elements | 246.2 | 115.7 | 2.13× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 95,033.3 | 44,666.7 | 2.13× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 55,533.3 | 26,100.0 | 2.13× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 701.6 | 329.7 | 2.13× faster |
| Contour: readonly view | 100 × 2, float64 | 197.0 | 92.5 | 2.13× faster |
| operator.xor | 1,024 elements | 520.1 | 244.2 | 2.13× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 94,733.3 | 44,466.7 | 2.13× faster |
| where(condition): 2d | 8 × 2 | 490.0 | 230.0 | 2.13× faster |
| Output reuse: sign | 512 × 3, float64 | 950.3 | 446.0 | 2.13× faster |
| Output reuse: isfinite | 512 × 3, float64 | 397.5 | 186.5 | 2.13× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,789.3 | 1,776.2 | 2.13× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 110,425.0 | 51,754.0 | 2.13× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 527.2 | 247.0 | 2.13× faster |
| Contour: readonly view | 36 × 2, float64 | 196.5 | 92.0 | 2.14× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 55,800.0 | 26,100.0 | 2.14× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 46,592.1 | 21,776.5 | 2.14× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 55,700.0 | 26,033.3 | 2.14× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 444.0 | 207.5 | 2.14× faster |
| minimum | 1,024 elements | 467.5 | 218.5 | 2.14× faster |
| Output reuse: fmin: paired column views, shared, separate | 512 rows, parent width 8, float64 | 420.5 | 196.5 | 2.14× faster |
| Output reuse: square | 99 × 331, float64, column-major input and output | 5,737.7 | 2,679.2 | 2.14× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 725.0 | 338.3 | 2.14× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 1,947.0 | 908.0 | 2.14× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,344.5 | 1,093.0 | 2.15× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 4,115.7 | 1,917.2 | 2.15× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 691.0 | 321.9 | 2.15× faster |
| logical and | 3 elements | 244.7 | 113.9 | 2.15× faster |
| column stack | 1,024 elements | 1,729.8 | 805.5 | 2.15× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 334,776.7 | 155,814.7 | 2.15× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 423.5 | 197.0 | 2.15× faster |
| Contour: multiply integer tuple | 36 × 2, float64 | 1,010.5 | 470.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,343.7 | 1,089.8 | 2.15× faster |
| Output reuse: fmax: paired column views, shared, separate | 512 rows, parent width 8, float64 | 426.0 | 198.0 | 2.15× faster |
| Output reuse: minimum: paired column views, shared, separate | 512 rows, parent width 2, float64 | 415.5 | 193.0 | 2.15× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 5,198.5 | 2,414.5 | 2.15× faster |
| Contour: multiply integer tuple | 40 × 2, float64 | 984.0 | 457.0 | 2.15× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 1,964.6 | 912.3 | 2.15× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,133.3 | 990.5 | 2.15× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,046.9 | 4,196.9 | 2.16× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,603.5 | 743.9 | 2.16× faster |
| Output reuse: fmin: paired column views, mixed, separate | 512 rows, parent width 2, float64 | 448.5 | 208.0 | 2.16× faster |
| integer divmod | 3 elements, int64 | 543.6 | 251.8 | 2.16× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,237.5 | 1,962.5 | 2.16× faster |
| isfinite | 1,024 elements | 389.8 | 180.5 | 2.16× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 9,400.0 | 2.16× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 20,487.5 | 9,485.5 | 2.16× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 675.4 | 312.5 | 2.16× faster |
| Output reuse: maximum: paired column views, independent, separate | 512 rows, parent width 9, float64 | 487.5 | 225.5 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 508.7 | 235.2 | 2.16× faster |
| empty like | 3 elements | 222.7 | 103.0 | 2.16× faster |
| Output reuse: logical xor | 15 × 9, float64, column-major input and output | 415.3 | 192.0 | 2.16× faster |
| Output reuse: maximum: paired column views, shared, separate | 512 rows, parent width 2, float64 | 417.5 | 193.0 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 508.3 | 234.7 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,348.8 | 1,084.4 | 2.17× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| Output reuse: fmax: paired column views, independent, separate | 512 rows, parent width 9, float64 | 507.0 | 234.0 | 2.17× faster |
| Output reuse: fmax: paired column views, mixed, separate | 512 rows, parent width 2, float64 | 454.0 | 209.5 | 2.17× faster |
| Contour: multiply integer tuple | 48 × 2, float64 | 990.5 | 456.5 | 2.17× faster |
| isscalar | 1,024 elements | 536.2 | 247.0 | 2.17× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 1,975.5 | 909.2 | 2.17× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,237.5 | 1,950.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 510.8 | 235.0 | 2.17× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 9,200.0 | 2.17× faster |
| Output reuse: fmin: paired column views, independent, separate | 512 rows, parent width 9, float64 | 504.5 | 232.0 | 2.17× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 6,645.5 | 3,054.5 | 2.18× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 6,645.5 | 3,054.5 | 2.18× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 711.3 | 327.0 | 2.18× faster |
| equal | 1,024 elements | 452.0 | 207.5 | 2.18× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 5,293.0 | 2,426.5 | 2.18× faster |
| hypot | 3 elements | 253.3 | 116.1 | 2.18× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 720.0 | 330.0 | 2.18× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,062.0 | 945.0 | 2.18× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 215,960.0 | 98,960.0 | 2.18× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,310.0 | 600.0 | 2.18× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 734.7 | 336.5 | 2.18× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 249,080.0 | 114,060.0 | 2.18× faster |
| Contour: readonly view | 12 × 2, float64 | 202.0 | 92.5 | 2.18× faster |
| Output reuse: maximum: paired column views, mixed, separate | 512 rows, parent width 3, float64 | 421.5 | 193.0 | 2.18× faster |
| pow | 3 elements | 259.2 | 118.7 | 2.18× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 632.5 | 289.5 | 2.18× faster |
| integer equal | 1,024 elements, int64 | 445.8 | 204.0 | 2.19× faster |
| Arguments: transpose axes | 8 × 3, float64 | 384.7 | 176.0 | 2.19× faster |
| sign | 1,024 elements | 736.0 | 336.6 | 2.19× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 500.0 | 228.5 | 2.19× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 644.5 | 294.5 | 2.19× faster |
| Column-major output: greater | 15 × 9, float64, transposed | 445.5 | 203.5 | 2.19× faster |
| 2D vector component-wise division | pre-existing rows | 272.0 | 124.2 | 2.19× faster |
| squeeze | 1 × 16 × 64 | 268.3 | 122.5 | 2.19× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 465.5 | 212.5 | 2.19× faster |
| power | 3 elements | 260.3 | 118.7 | 2.19× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 1,932.0 | 881.3 | 2.19× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 2,895.8 | 1,320.8 | 2.19× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,685.9 | 1,225.0 | 2.19× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 478.3 | 218.0 | 2.19× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 242.5 | 110.5 | 2.19× faster |
| Output reuse: maximum: paired column views, shared, separate | 512 rows, parent width 9, float64 | 416.5 | 189.5 | 2.20× faster |
| fromiter | 3 elements | 445.7 | 202.8 | 2.20× faster |
| Contour: multiply integer tuple | 47 × 2, float64 | 1,007.0 | 458.0 | 2.20× faster |
| Output reuse: minimum: paired column views, reversed, separate | 512 rows, parent width 3, float64 | 414.5 | 188.5 | 2.20× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 469.5 | 213.5 | 2.20× faster |
| signbit | 1,024 elements | 371.8 | 169.0 | 2.20× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: minimum: paired column views, independent, separate | 512 rows, parent width 9, float64 | 495.0 | 225.0 | 2.20× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,204.4 | 1,910.5 | 2.20× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 2,916.7 | 1,325.0 | 2.20× faster |
| isscalar | 3 elements | 539.5 | 245.0 | 2.20× faster |
| stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 2,312.5 | 1,049.9 | 2.20× faster |
| rint | 3 elements | 235.7 | 107.0 | 2.20× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 1,517.0 | 688.5 | 2.20× faster |
| rint | 1,024 elements | 424.8 | 192.7 | 2.20× faster |
| integer negative | 3 elements, int64 | 219.8 | 99.7 | 2.20× faster |
| Output reuse: minimum: paired column views, mixed, separate | 512 rows, parent width 3, float64 | 435.5 | 197.5 | 2.21× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 1,503.5 | 681.5 | 2.21× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 4,147.5 | 1,879.2 | 2.21× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 7, float64 | 152,405.9 | 69,014.0 | 2.21× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,860.0 | 6,275.0 | 2.21× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 476.0 | 215.5 | 2.21× faster |
| Array method: astype | 1,024 elements | 500.2 | 226.5 | 2.21× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 680.1 | 307.8 | 2.21× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 490.5 | 222.0 | 2.21× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 2,016.2 | 912.5 | 2.21× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,280.0 | 6,010.0 | 2.21× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,855.0 | 6,270.0 | 2.21× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 784,099.7 | 354,699.7 | 2.21× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 691.0 | 312.5 | 2.21× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 698.0 | 315.6 | 2.21× faster |
| Output reuse: maximum: paired column views, shared, separate | 512 rows, parent width 5, float64 | 417.0 | 188.5 | 2.21× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 478.0 | 216.0 | 2.21× faster |
| integer less | 1,024 elements, int64 | 449.4 | 202.9 | 2.21× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 1,971.1 | 889.8 | 2.22× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,136.5 | 964.2 | 2.22× faster |
| Output reuse: greater | 512 × 3, float64 | 534.0 | 241.0 | 2.22× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 709.8 | 320.3 | 2.22× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 713.3 | 321.9 | 2.22× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 5,740.0 | 2,590.0 | 2.22× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 447,978.5 | 202,107.9 | 2.22× faster |
| Output reuse: minimum: paired column views, mixed, separate | 512 rows, parent width 2, float64 | 438.0 | 197.5 | 2.22× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,783.0 | 3,509.0 | 2.22× faster |
| Arguments: fromiter count | 8 Python integers | 528.0 | 238.0 | 2.22× faster |
| Output reuse: minimum: paired column views, shared, separate | 512 rows, parent width 5, float64 | 414.0 | 186.5 | 2.22× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 1,968.4 | 885.9 | 2.22× faster |
| Arguments: astype dtype | 512 × 3, float64 | 600.0 | 270.0 | 2.22× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,846.7 | 1,730.8 | 2.22× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,488.8 | 669.7 | 2.22× faster |
| Output reuse: maximum: paired column views, reversed, left | 512 rows, parent width 3, float64 | 976.0 | 439.0 | 2.22× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,398.0 | 1,528.2 | 2.22× faster |
| Output reuse: maximum: paired column views, shared, separate | 512 rows, parent width 3, float64 | 412.5 | 185.5 | 2.22× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 475.0 | 213.5 | 2.22× faster |
| abs | 1,024 elements | 406.6 | 182.7 | 2.23× faster |
| Output reuse: greater equal | 512 × 3, float64 | 530.5 | 238.2 | 2.23× faster |
| integer operator.less | 1,024 elements, int64 | 440.6 | 197.8 | 2.23× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 677.0 | 303.9 | 2.23× faster |
| not equal | 1,024 elements | 479.7 | 215.3 | 2.23× faster |
| Output reuse: maximum: paired column views, reversed, separate | 512 rows, parent width 3, float64 | 414.5 | 186.0 | 2.23× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 433.0 | 194.3 | 2.23× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 4,174.0 | 1,872.2 | 2.23× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 1,974.6 | 885.2 | 2.23× faster |
| absolute | 1,024 elements | 408.2 | 182.8 | 2.23× faster |
| Output reuse: add | 1,024 elements, packed float64 | 430.5 | 192.8 | 2.23× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 796,333.0 | 356,366.7 | 2.23× faster |
| Output reuse: minimum: paired column views, shared, separate | 512 rows, parent width 3, float64 | 413.5 | 185.0 | 2.24× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,154.5 | 3,200.0 | 2.24× faster |
| bitwise not | 3 elements | 218.9 | 97.9 | 2.24× faster |
| integer operator.negative | 1,024 elements, int64 | 416.2 | 186.0 | 2.24× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 96,733.3 | 43,233.3 | 2.24× faster |
| Output reuse: minimum: paired column views, shared, separate | 512 rows, parent width 9, float64 | 418.5 | 187.0 | 2.24× faster |
| integer operator.greater | 1,024 elements, int64 | 444.2 | 198.3 | 2.24× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,393.2 | 1,515.2 | 2.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 501.3 | 223.8 | 2.24× faster |
| Output reuse: less equal | 512 × 3, float64 | 535.8 | 239.0 | 2.24× faster |
| Output reuse: maximum: paired column views, reversed, separate | 512 rows, parent width 2, float64 | 435.0 | 194.0 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 9,900.0 | 2.24× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 657.0 | 293.0 | 2.24× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 254.0 | 113.3 | 2.24× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 419.5 | 187.0 | 2.24× faster |
| integer operator.greater equal | 1,024 elements, int64 | 465.8 | 207.5 | 2.24× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,357.4 | 1,049.2 | 2.25× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 97,366.7 | 43,333.3 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,546.1 | 1,132.8 | 2.25× faster |
| Output reuse: less | 512 × 3, float64 | 532.3 | 236.8 | 2.25× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,609.3 | 715.5 | 2.25× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,350.0 | 600.0 | 2.25× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 1,350.0 | 600.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,004.3 | 890.6 | 2.25× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 215,760.0 | 95,860.0 | 2.25× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 774.5 | 344.0 | 2.25× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 248.2 | 110.2 | 2.25× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 251,560.0 | 111,719.8 | 2.25× faster |
| invert | 3 elements | 215.9 | 95.8 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 530.5 | 235.5 | 2.25× faster |
| array | 3 elements | 232.5 | 103.2 | 2.25× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 4,178.2 | 1,854.0 | 2.25× faster |
| bitwise invert | 3 elements | 216.0 | 95.9 | 2.25× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 558.2 | 247.7 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 664.8 | 294.9 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 736.3 | 326.6 | 2.25× faster |
| fabs | 3 elements | 232.2 | 103.0 | 2.25× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,154.5 | 3,172.7 | 2.26× faster |
| integer not equal | 1,024 elements, int64 | 455.6 | 202.0 | 2.26× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 488,912.1 | 216,738.4 | 2.26× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,616.5 | 716.5 | 2.26× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,795.0 | 3,453.0 | 2.26× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,900.0 | 9,700.0 | 2.26× faster |
| Output reuse: equal | 512 × 3, float64 | 534.8 | 236.5 | 2.26× faster |
| Column-major output: logical and | 99 × 331, float64, transposed | 15,485.2 | 6,846.6 | 2.26× faster |
| absolute | 3 elements | 217.9 | 96.4 | 2.26× faster |
| integer operator.remainder | 3 elements, int64 | 259.8 | 114.9 | 2.26× faster |
| integer operator.less equal | 1,024 elements, int64 | 446.9 | 197.6 | 2.26× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,082.8 | 920.5 | 2.26× faster |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 8,828.2 | 3,900.9 | 2.26× faster |
| integer abs | 3 elements, int64 | 218.8 | 96.6 | 2.26× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 541.4 | 239.1 | 2.26× faster |
| Output reuse: degrees | 8 × 3, float64 | 232.8 | 102.8 | 2.27× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 4,362.5 | 1,925.0 | 2.27× faster |
| unravel index | 3 elements | 548.5 | 242.0 | 2.27× faster |
| Arguments: eye dtype | 512 × 3, int64 | 975.0 | 430.0 | 2.27× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 18,855.2 | 8,313.7 | 2.27× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 542.2 | 239.1 | 2.27× faster |
| integer operator.equal | 1,024 elements, int64 | 448.1 | 197.6 | 2.27× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 694.9 | 306.3 | 2.27× faster |
| integer add | 1,024 elements, int64 | 499.9 | 220.2 | 2.27× faster |
| Output reuse: radians | 8 × 3, float64 | 230.5 | 101.5 | 2.27× faster |
| trunc | 3 elements | 238.5 | 105.0 | 2.27× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 665.6 | 293.0 | 2.27× faster |
| Output reuse: add | 512 × 3, float64 | 574.0 | 252.5 | 2.27× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 955.0 | 420.0 | 2.27× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,046.5 | 900.0 | 2.27× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 4,350.0 | 1,912.5 | 2.27× faster |
| Output reuse: negative | 99 × 331, float64, column-major input and output | 5,743.9 | 2,524.7 | 2.28× faster |
| Output reuse: floor | 99 × 331, float64, column-major input and output | 5,891.0 | 2,586.8 | 2.28× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,022.3 | 887.5 | 2.28× faster |
| Output reuse: clip | 512 × 3, float64 | 1,734.2 | 760.7 | 2.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 520.0 | 228.0 | 2.28× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 425.5 | 186.5 | 2.28× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 620.3 | 271.9 | 2.28× faster |
| size | 1,024 elements | 204.3 | 89.5 | 2.28× faster |
| Output reuse: maximum: paired column views, mixed, separate | 512 rows, parent width 2, float64 | 452.0 | 198.0 | 2.28× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 554.7 | 243.0 | 2.28× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 15,453.2 | 6,768.7 | 2.28× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 699.6 | 306.3 | 2.28× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 355.5 | 155.5 | 2.29× faster |
| sqrt | 3 elements | 209.8 | 91.7 | 2.29× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 7,006.0 | 3,063.0 | 2.29× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,136.4 | 3,118.2 | 2.29× faster |
| empty like | 1,024 elements | 256.5 | 112.0 | 2.29× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 304,538.5 | 132,957.7 | 2.29× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,163.6 | 3,127.3 | 2.29× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 305.5 | 2.29× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,763.0 | 1,641.0 | 2.29× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 13,186.5 | 5,750.2 | 2.29× faster |
| Output reuse: minimum: paired column views, shared, separate | 512 rows, parent width 4, float64 | 414.0 | 180.5 | 2.29× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,819.9 | 1,665.3 | 2.29× faster |
| negative | 1,024 elements | 410.7 | 179.0 | 2.29× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 1,377.5 | 599.8 | 2.30× faster |
| Column-major output: square | 99 × 331, float64, transposed | 6,026.6 | 2,622.9 | 2.30× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 424.0 | 184.5 | 2.30× faster |
| Output reuse: minimum: paired column views, reversed, separate | 512 rows, parent width 2, float64 | 435.5 | 189.5 | 2.30× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 14,834.5 | 6,452.7 | 2.30× faster |
| Output reuse: maximum: paired column views, shared, separate | 512 rows, parent width 4, float64 | 415.0 | 180.5 | 2.30× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 1,150.0 | 500.0 | 2.30× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,150.0 | 500.0 | 2.30× faster |
| floor | 1,024 elements | 409.1 | 177.8 | 2.30× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,081,419.6 | 469,959.8 | 2.30× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 703.1 | 305.5 | 2.30× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 542.2 | 235.5 | 2.30× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 990.0 | 430.0 | 2.30× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,250.0 | 1,845.8 | 2.30× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 1,995.8 | 866.7 | 2.30× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,054.7 | 892.2 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 4,600.0 | 2.30× faster |
| copysign | 1,024 elements | 748.0 | 324.5 | 2.31× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 5,746.0 | 2,492.7 | 2.31× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 356.6 | 154.7 | 2.31× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,300.0 | 4,900.0 | 2.31× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 3,133.3 | 1,358.3 | 2.31× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,258.3 | 1,845.8 | 2.31× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 428.0 | 185.5 | 2.31× faster |
| Output reuse: concatenate | 8 × 3, float64 | 469.2 | 203.3 | 2.31× faster |
| Contour: multiply row | 31 × 3, float64 | 582.0 | 252.0 | 2.31× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 698.4 | 302.3 | 2.31× faster |
| Column-major output: floor | 99 × 331, float64, transposed | 6,070.2 | 2,627.2 | 2.31× faster |
| Output reuse: subtract | 512 × 3, float64 | 567.2 | 245.5 | 2.31× faster |
| Contour: multiply row | 32 × 3, float64 | 583.5 | 252.5 | 2.31× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 16,373.0 | 7,085.0 | 2.31× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 449.5 | 194.5 | 2.31× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.0 | 4,500.0 | 2.31× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 571.5 | 247.3 | 2.31× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 430.0 | 186.0 | 2.31× faster |
| Output reuse: maximum: paired column views, shared, separate | 512 rows, parent width 8, float64 | 418.5 | 181.0 | 2.31× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 629.7 | 271.9 | 2.32× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 424.0 | 183.0 | 2.32× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 735.2 | 317.2 | 2.32× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 448.5 | 193.5 | 2.32× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 251.5 | 108.5 | 2.32× faster |
| Column-major output: negative | 99 × 331, float64, transposed | 6,036.6 | 2,603.2 | 2.32× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 701.2 | 302.3 | 2.32× faster |
| right shift | 1,024 elements | 584.7 | 252.1 | 2.32× faster |
| stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 2,045.5 | 881.8 | 2.32× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 696.9 | 300.4 | 2.32× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 416.5 | 179.5 | 2.32× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 425.0 | 183.0 | 2.32× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 449.5 | 193.5 | 2.32× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 749.6 | 322.7 | 2.32× faster |
| sign | 3 elements | 219.2 | 94.3 | 2.32× faster |
| Arguments: unravel index order | 8 coordinates, F order | 694.0 | 298.5 | 2.32× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 299,110.7 | 128,636.7 | 2.33× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 432.5 | 186.0 | 2.33× faster |
| Arguments: ones dtype | 512 × 3, int64 | 1,000.0 | 430.0 | 2.33× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,167,019.4 | 931,459.6 | 2.33× faster |
| Output reuse: isnan | 512 × 3, float64 | 413.8 | 177.7 | 2.33× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,602.3 | 3,265.0 | 2.33× faster |
| Output reuse: isinf | 512 × 3, float64 | 413.5 | 177.5 | 2.33× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,076,619.6 | 462,019.8 | 2.33× faster |
| Output reuse: greater | 99 × 331, float64, column-major input and output | 6,565.6 | 2,816.8 | 2.33× faster |
| Output reuse: multiply | 512 × 3, float64 | 572.3 | 245.5 | 2.33× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 830,633.0 | 356,333.3 | 2.33× faster |
| integer absolute | 3 elements, int64 | 214.4 | 91.9 | 2.33× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 372,969.3 | 159,869.4 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 428.5 | 183.5 | 2.34× faster |
| Output reuse: absolute | 99 × 331, float64, column-major input and output | 5,894.7 | 2,523.3 | 2.34× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 681.2 | 291.4 | 2.34× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 10,954.5 | 4,684.5 | 2.34× faster |
| ceil | 1,024 elements | 408.3 | 174.6 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 552.5 | 236.3 | 2.34× faster |
| operator.floordiv | 3 elements | 266.2 | 113.8 | 2.34× faster |
| Output reuse: vecdot | 8 × 3, float64 | 462.7 | 197.7 | 2.34× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 1,990.5 | 850.5 | 2.34× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 539.5 | 230.5 | 2.34× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,340.8 | 3,563.4 | 2.34× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 675.0 | 288.3 | 2.34× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 542.2 | 231.3 | 2.34× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,174,399.4 | 927,139.6 | 2.35× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 8, float64 | 174,964.0 | 74,596.0 | 2.35× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 434.0 | 185.0 | 2.35× faster |
| Column-major output: divide | 99 × 331, float64, transposed | 8,441.9 | 3,598.5 | 2.35× faster |
| Contour: column slice add | 40 × 2, float64 | 570.5 | 243.0 | 2.35× faster |
| Output reuse: minimum: paired column views, shared, separate | 512 rows, parent width 8, float64 | 421.5 | 179.5 | 2.35× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 635.9 | 270.7 | 2.35× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,861.6 | 2,494.5 | 2.35× faster |
| column stack | 3 elements | 1,150.3 | 489.5 | 2.35× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,060.0 | 450.0 | 2.36× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 424.0 | 180.0 | 2.36× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 550.4 | 233.6 | 2.36× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 6,544.3 | 2,776.8 | 2.36× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 651.2 | 276.2 | 2.36× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,916.0 | 2,084.5 | 2.36× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 748.4 | 317.2 | 2.36× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,089.8 | 885.2 | 2.36× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 577.3 | 244.5 | 2.36× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,350.0 | 995.0 | 2.36× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 638.7 | 270.3 | 2.36× faster |
| integer absolute | 1,024 elements, int64 | 468.5 | 198.2 | 2.36× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 546.9 | 231.3 | 2.36× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 632.0 | 267.2 | 2.37× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 446.0 | 188.5 | 2.37× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 3,925.0 | 1,658.3 | 2.37× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 541.8 | 228.9 | 2.37× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 710.2 | 300.0 | 2.37× faster |
| Arguments: randint dtype | 512 Boolean elements | 3,625.0 | 1,530.0 | 2.37× faster |
| operator.right shift | 1,024 elements | 595.1 | 251.1 | 2.37× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 2,370.0 | 1,000.0 | 2.37× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 448.0 | 189.0 | 2.37× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 572.3 | 241.4 | 2.37× faster |
| nanmax | 1,024 elements, finite/NaN | 1,813.5 | 765.0 | 2.37× faster |
| left shift | 1,024 elements | 584.1 | 246.3 | 2.37× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 13,000.0 | 5,481.8 | 2.37× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 831,766.7 | 350,733.0 | 2.37× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 4,097 elements | 3,933.3 | 1,658.3 | 2.37× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 449.5 | 189.5 | 2.37× faster |
| copysign | 3 elements | 261.0 | 110.0 | 2.37× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 580.5 | 244.5 | 2.37× faster |
| Column-major output: absolute | 99 × 331, float64, transposed | 5,895.9 | 2,483.6 | 2.37× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 79,933.3 | 33,666.7 | 2.37× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 4,097 elements | 3,937.5 | 1,658.3 | 2.37× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 427.5 | 180.0 | 2.38× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 11,291.7 | 4,751.8 | 2.38× faster |
| Arguments: array dtype | 8 × 3, int64 | 1,677.8 | 706.0 | 2.38× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,573.1 | 3,607.2 | 2.38× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 13,245.5 | 5,572.7 | 2.38× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 366,420.0 | 154,160.0 | 2.38× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 1,109.5 | 466.8 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 678.1 | 285.2 | 2.38× faster |
| Array method: min | 1,024 elements | 502.9 | 211.5 | 2.38× faster |
| Array protocol: unpickle | 3 int64 elements | 2,482.2 | 1,043.4 | 2.38× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 540.0 | 227.0 | 2.38× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 537.1 | 225.8 | 2.38× faster |
| size | 3 elements | 214.7 | 90.3 | 2.38× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 451.0 | 189.5 | 2.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,176.6 | 1,334.4 | 2.38× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,721.5 | 1,562.2 | 2.38× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 536.0 | 225.0 | 2.38× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,370.0 | 575.0 | 2.38× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 538.5 | 226.0 | 2.38× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 3,941.7 | 1,654.2 | 2.38× faster |
| logical not | 3 elements | 216.4 | 90.8 | 2.38× faster |
| Arguments: eye dtype | 8 × 3, int64 | 754.5 | 316.5 | 2.38× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,851.0 | 2,454.3 | 2.38× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 557.0 | 233.6 | 2.38× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,603.1 | 672.2 | 2.38× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,935.5 | 2,068.5 | 2.39× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 79,933.3 | 33,500.0 | 2.39× faster |
| integer positive | 3 elements, int64 | 215.9 | 90.5 | 2.39× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 430.0 | 180.0 | 2.39× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 556.3 | 232.8 | 2.39× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 390.7 | 163.5 | 2.39× faster |
| Output reuse: multiply | 99 × 331, float64, column-major input and output | 8,748.7 | 3,660.4 | 2.39× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 431.5 | 180.5 | 2.39× faster |
| Array method: max | 1,024 elements | 526.9 | 220.1 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.0 | 4,300.0 | 2.40× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 557.8 | 232.8 | 2.40× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 543.0 | 226.6 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 363.3 | 151.6 | 2.40× faster |
| Output reuse: floor divide | 8 × 3, float64 | 431.5 | 180.0 | 2.40× faster |
| Column-major output: add | 99 × 331, int64, transposed | 8,537.5 | 3,560.4 | 2.40× faster |
| logical and | 1,024 elements | 814.1 | 339.3 | 2.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,320.0 | 550.0 | 2.40× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,501.5 | 3,541.7 | 2.40× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,496.6 | 3,538.2 | 2.40× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 551.6 | 229.7 | 2.40× faster |
| 3D vector absolute value | pre-existing rows | 217.3 | 90.5 | 2.40× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 564.8 | 235.2 | 2.40× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 19,300.0 | 8,033.3 | 2.40× faster |
| result type | 1,024 elements | 167.5 | 69.7 | 2.40× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 425.5 | 177.0 | 2.40× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 5,979.2 | 2,485.0 | 2.41× faster |
| reshape | 1,024 elements | 530.0 | 220.2 | 2.41× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,033.2 | 2,090.3 | 2.41× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 12,981.8 | 5,390.9 | 2.41× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 433.5 | 180.0 | 2.41× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 81,100.0 | 33,666.7 | 2.41× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,974.7 | 2,480.2 | 2.41× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 37,901.0 | 15,732.5 | 2.41× faster |
| Column-major output: multiply | 99 × 331, float64, transposed | 8,595.3 | 3,566.7 | 2.41× faster |
| Column-major output: equal | 99 × 331, float64, transposed | 6,679.8 | 2,770.8 | 2.41× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 760.9 | 315.6 | 2.41× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,595.9 | 661.9 | 2.41× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 545.0 | 226.0 | 2.41× faster |
| Arguments: tobytes order | 512 × 3, float64 | 820.0 | 340.0 | 2.41× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 567.2 | 235.2 | 2.41× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 12,981.8 | 5,381.8 | 2.41× faster |
| Column-major output: invert | 99 × 331, int64, transposed | 5,987.5 | 2,479.6 | 2.41× faster |
| abs | 3 elements | 217.6 | 90.1 | 2.42× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,198.4 | 909.8 | 2.42× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 1,200.0 | 2.42× faster |
| ndim | 1,024 elements | 175.2 | 72.5 | 2.42× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 10,233.3 | 4,233.3 | 2.42× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 734.8 | 303.9 | 2.42× faster |
| Output reuse: signbit | 512 × 3, float64 | 370.0 | 153.0 | 2.42× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 144,300.0 | 59,666.7 | 2.42× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 1,926.3 | 796.5 | 2.42× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,182.4 | 902.3 | 2.42× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 441.5 | 182.5 | 2.42× faster |
| frombuffer | 3 elements | 225.0 | 93.0 | 2.42× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 1,879,579.6 | 776,799.6 | 2.42× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 2,173.7 | 898.2 | 2.42× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 732.4 | 302.3 | 2.42× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,187.9 | 902.3 | 2.42× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 735.2 | 303.1 | 2.43× faster |
| stack: rank 3, bool, inner step, axis=3 | 4,097 × 3 × 5 | 38,566.7 | 15,900.0 | 2.43× faster |
| positive | 3 elements | 217.8 | 89.8 | 2.43× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,257.0 | 1,342.8 | 2.43× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,067.5 | 852.0 | 2.43× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 696.1 | 286.7 | 2.43× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 1,665.5 | 686.0 | 2.43× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 36,761.5 | 15,141.5 | 2.43× faster |
| logical or | 1,024 elements | 774.4 | 318.9 | 2.43× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,397.4 | 3,457.5 | 2.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 614.8 | 253.1 | 2.43× faster |
| result type | 3 elements | 169.4 | 69.7 | 2.43× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,401.7 | 3,456.5 | 2.43× faster |
| fmin.different | 3 elements | 248.0 | 102.0 | 2.43× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 513.8 | 211.2 | 2.43× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 439.0 | 180.5 | 2.43× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 369.7 | 152.0 | 2.43× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 432.0 | 177.5 | 2.43× faster |
| frombuffer | 1,024 elements | 225.8 | 92.8 | 2.43× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 5, float64 | 120,336.0 | 49,440.0 | 2.43× faster |
| where(condition): 1d | 512 elements | 1,120.0 | 460.0 | 2.43× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,604.1 | 658.8 | 2.44× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 400.0 | 164.3 | 2.44× faster |
| integer operator.add | 1,024 elements, int64 | 536.0 | 220.0 | 2.44× faster |
| integer operator.not equal | 1,024 elements, int64 | 482.8 | 198.2 | 2.44× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 10,233.3 | 4,200.0 | 2.44× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,605.2 | 658.8 | 2.44× faster |
| arange | 3 elements | 291.7 | 119.7 | 2.44× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 539.1 | 221.1 | 2.44× faster |
| negative | 3 elements | 229.6 | 94.2 | 2.44× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 566.0 | 232.0 | 2.44× faster |
| integer floor divide | 1,024 elements, int64 | 1,238.2 | 507.5 | 2.44× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,198.8 | 900.8 | 2.44× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,549.0 | 1,453.5 | 2.44× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,666.7 | 682.5 | 2.44× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 450.0 | 2.44× faster |
| operator.left shift | 1,024 elements | 572.4 | 234.0 | 2.45× faster |
| Contour: multiply row | 36 × 2, float64 | 594.5 | 243.0 | 2.45× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 737.9 | 301.6 | 2.45× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 | 4,097 × 3 × 5 | 38,500.0 | 15,733.3 | 2.45× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 2,182.5 | 891.2 | 2.45× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 618.0 | 252.3 | 2.45× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 925.2 | 377.7 | 2.45× faster |
| logical xor | 3 elements | 242.5 | 99.0 | 2.45× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 462.0 | 188.5 | 2.45× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 555.5 | 226.6 | 2.45× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,864,559.0 | 1,167,279.6 | 2.45× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,008.8 | 411.0 | 2.45× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,680.5 | 3,536.4 | 2.45× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 6,616.6 | 2,694.6 | 2.46× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 2,436.8 | 991.2 | 2.46× faster |
| stack: rank 3, bool, reversed, axis=3 | 4,097 × 3 × 5 | 38,533.3 | 15,666.7 | 2.46× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 613.3 | 249.2 | 2.46× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 62,971.5 | 25,587.5 | 2.46× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 544.1 | 221.1 | 2.46× faster |
| Output reuse: divide | 99 × 331, float64, column-major input and output | 8,690.7 | 3,531.1 | 2.46× faster |
| atleast 2d | 3 elements | 417.2 | 169.5 | 2.46× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,467.2 | 2,626.9 | 2.46× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 82,833.3 | 33,633.3 | 2.46× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 425.0 | 172.5 | 2.46× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 659.4 | 267.6 | 2.46× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 575.8 | 233.6 | 2.46× faster |
| Contour: multiply row | 40 × 2, float64 | 606.5 | 246.0 | 2.47× faster |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 8,769.5 | 3,556.7 | 2.47× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 644.5 | 261.3 | 2.47× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 4, float64 | 117,840.0 | 47,760.0 | 2.47× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 426.0 | 172.5 | 2.47× faster |
| Column-major output: greater | 99 × 331, float64, transposed | 6,466.6 | 2,616.1 | 2.47× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 8,373.6 | 3,387.5 | 2.47× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 684.0 | 276.6 | 2.47× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 616.4 | 249.2 | 2.47× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 554.7 | 224.2 | 2.47× faster |
| unravel index | 1,024 elements | 1,852.8 | 748.7 | 2.47× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 | 4,097 × 3 × 5 | 38,566.7 | 15,566.7 | 2.48× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 19,333.3 | 7,800.0 | 2.48× faster |
| Output reuse: bitwise xor | 99 × 331, int64, column-major input and output | 8,760.9 | 3,534.1 | 2.48× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,826.9 | 3,559.7 | 2.48× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,573.5 | 1,441.0 | 2.48× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 616.4 | 248.4 | 2.48× faster |
| Arguments: interp boundaries | 512 elements | 1,985.0 | 800.0 | 2.48× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 688.3 | 277.3 | 2.48× faster |
| Column-major output: less equal | 99 × 331, float64, transposed | 6,462.9 | 2,603.2 | 2.48× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 437.0 | 176.0 | 2.48× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 8,535.7 | 3,437.5 | 2.48× faster |
| atleast 2d | 1,024 elements | 418.0 | 168.2 | 2.48× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 616.4 | 248.0 | 2.49× faster |
| Output reuse: bitwise or | 99 × 331, int64, column-major input and output | 8,476.2 | 3,410.3 | 2.49× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 450.0 | 181.0 | 2.49× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 428.0 | 172.0 | 2.49× faster |
| Output reuse: add | 99 × 331, int64, column-major input and output | 8,770.8 | 3,519.1 | 2.49× faster |
| integer divmod | 1,024 elements, int64 | 2,009.1 | 806.1 | 2.49× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 2,466.7 | 989.5 | 2.49× faster |
| Output reuse: not equal | 512 × 3, float64 | 591.7 | 237.3 | 2.49× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,133.7 | 4,462.5 | 2.49× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 423.0 | 169.5 | 2.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 609.4 | 244.1 | 2.50× faster |
| searchsorted | 1,024 elements | 9,309.7 | 3,729.0 | 2.50× faster |
| add | 3 elements | 243.4 | 97.5 | 2.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 544.5 | 218.0 | 2.50× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,336.9 | 2,535.7 | 2.50× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 610.2 | 244.1 | 2.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 699.2 | 279.7 | 2.50× faster |
| diag | 32 elements | 991.2 | 396.5 | 2.50× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 16,503.5 | 6,600.3 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,402.0 | 960.5 | 2.50× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,391.0 | 1,355.5 | 2.50× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,467.2 | 2,984.7 | 2.50× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 433.0 | 173.0 | 2.50× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 6,640.2 | 2,652.5 | 2.50× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 23,240.7 | 9,281.2 | 2.50× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 491.0 | 196.0 | 2.51× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,123.8 | 847.6 | 2.51× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 5,072.3 | 2,024.3 | 2.51× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 428.5 | 171.0 | 2.51× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,401.2 | 958.2 | 2.51× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,660.5 | 2,656.8 | 2.51× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 8,722.9 | 3,478.7 | 2.51× faster |
| bincount | 3 elements | 266.0 | 106.0 | 2.51× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 576.6 | 229.7 | 2.51× faster |
| equal | 3 elements | 246.1 | 98.0 | 2.51× faster |
| Output reuse: minimum | 512 × 3, float64 | 756.5 | 301.2 | 2.51× faster |
| Output reuse: less | 99 × 331, float64, column-major input and output | 6,602.7 | 2,626.4 | 2.51× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 624.6 | 248.4 | 2.51× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,527.3 | 1,005.1 | 2.51× faster |
| 2D vector unary plus | pre-existing rows | 233.3 | 92.7 | 2.52× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 3,879.2 | 1,541.7 | 2.52× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 683.6 | 271.5 | 2.52× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 432.0 | 171.5 | 2.52× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 47,223.5 | 18,745.0 | 2.52× faster |
| copy | 1,024 elements | 493.3 | 195.7 | 2.52× faster |
| operator.divmod | 1,024 elements | 1,991.1 | 789.9 | 2.52× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 447.5 | 177.5 | 2.52× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 3,887.5 | 1,541.7 | 2.52× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 3,866.7 | 1,533.3 | 2.52× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,227.8 | 4,452.0 | 2.52× faster |
| Output reuse: remainder | 8 × 3, float64 | 427.5 | 169.5 | 2.52× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 4,400.0 | 2.52× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 9, float64 | 195,260.0 | 77,360.0 | 2.52× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,672.3 | 1,058.6 | 2.52× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,410.5 | 954.7 | 2.52× faster |
| round.decimals | 3 elements | 1,614.2 | 639.3 | 2.53× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 558.6 | 221.1 | 2.53× faster |
| Column-major output: bitwise xor | 99 × 331, int64, transposed | 8,748.3 | 3,460.7 | 2.53× faster |
| Column-major output: less | 99 × 331, float64, transposed | 6,597.4 | 2,609.8 | 2.53× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 677.7 | 268.0 | 2.53× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 110,380.2 | 43,637.2 | 2.53× faster |
| Output reuse: maximum | 512 × 3, float64 | 762.8 | 301.5 | 2.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 676.8 | 267.5 | 2.53× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,419.2 | 2,536.2 | 2.53× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,000.0 | 790.0 | 2.53× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,413.3 | 952.7 | 2.53× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,520.0 | 600.0 | 2.53× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 560.2 | 221.1 | 2.53× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 702.7 | 277.3 | 2.53× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 3,895.8 | 1,537.5 | 2.53× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 639.5 | 252.3 | 2.53× faster |
| atleast 1d | 1,024 elements | 237.0 | 93.5 | 2.53× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 555.5 | 219.1 | 2.53× faster |
| atleast 1d | 3 elements | 235.7 | 93.0 | 2.53× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,426.2 | 957.0 | 2.54× faster |
| 3D vector unary plus | pre-existing rows | 237.5 | 93.6 | 2.54× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 623.4 | 245.7 | 2.54× faster |
| Output reuse: add | 99 × 331, float64, column-major input and output | 8,657.1 | 3,410.4 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 574,599.8 | 226,299.8 | 2.54× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,198.0 | 2,440.7 | 2.54× faster |
| Column-major output: bitwise or | 99 × 331, int64, transposed | 8,691.7 | 3,422.3 | 2.54× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 8,903.8 | 3,505.4 | 2.54× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 3,819,059.0 | 1,503,099.6 | 2.54× faster |
| divmod | 1,024 elements | 5,480.3 | 2,156.9 | 2.54× faster |
| Contour: multiply row | 47 × 2, float64 | 628.0 | 247.0 | 2.54× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 632.0 | 248.4 | 2.54× faster |
| 2D vector absolute value | pre-existing rows | 230.0 | 90.4 | 2.54× faster |
| Contour: fill rows | 40 × 2, float64 | 427.5 | 168.0 | 2.54× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,267.6 | 1,284.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 437.5 | 171.9 | 2.55× faster |
| Output reuse: not equal | 99 × 331, float64, column-major input and output | 6,618.1 | 2,599.8 | 2.55× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 809.0 | 317.5 | 2.55× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,467,459.6 | 575,879.8 | 2.55× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 731.6 | 287.1 | 2.55× faster |
| Output reuse: subtract | 99 × 331, float64, column-major input and output | 8,382.9 | 3,289.5 | 2.55× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 555.5 | 218.0 | 2.55× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,386,599.4 | 543,799.8 | 2.55× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 13,962.5 | 5,475.3 | 2.55× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 546.1 | 214.1 | 2.55× faster |
| Output reuse: equal | 99 × 331, float64, column-major input and output | 6,402.5 | 2,508.8 | 2.55× faster |
| Arguments: tile reps | 512 × 3, float64 | 7,840.0 | 3,070.0 | 2.55× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 672.7 | 263.3 | 2.55× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 560.9 | 219.5 | 2.56× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,069.3 | 809.7 | 2.56× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 8,379.2 | 3,278.3 | 2.56× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 92,633.3 | 36,233.3 | 2.56× faster |
| floor | 3 elements | 215.9 | 84.4 | 2.56× faster |
| integer positive | 1,024 elements, int64 | 465.8 | 182.2 | 2.56× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,501.0 | 2,542.2 | 2.56× faster |
| arange: integer step float dtype | 10,000 elements | 3,734.0 | 1,459.5 | 2.56× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 657.8 | 257.0 | 2.56× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 17,645.3 | 6,890.3 | 2.56× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 545.3 | 212.9 | 2.56× faster |
| integer operator.negative | 3 elements, int64 | 234.5 | 91.6 | 2.56× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,599.8 | 1,014.5 | 2.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,265.6 | 884.0 | 2.56× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 92,100.0 | 35,933.3 | 2.56× faster |
| logical or | 3 elements | 253.9 | 99.1 | 2.56× faster |
| Column-major output: logical and | 15 × 9, float64, transposed | 544.8 | 212.5 | 2.56× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 659.8 | 257.0 | 2.57× faster |
| operator.floordiv | 1,024 elements | 1,256.8 | 489.5 | 2.57× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,460.5 | 957.8 | 2.57× faster |
| divide | 3 elements | 235.7 | 91.7 | 2.57× faster |
| Contour: multiply row | 48 × 2, float64 | 637.5 | 248.0 | 2.57× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 904.3 | 351.5 | 2.57× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,073.7 | 1,971.7 | 2.57× faster |
| Output reuse: sqrt | 8 × 3, float64 | 200.7 | 78.0 | 2.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 625.4 | 243.0 | 2.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 543.0 | 210.9 | 2.57× faster |
| Output reuse: square | 8 × 3, float64 | 216.3 | 84.0 | 2.57× faster |
| Column-major output: greater equal | 99 × 331, float64, transposed | 6,509.5 | 2,527.0 | 2.58× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 6,643.3 | 2,578.7 | 2.58× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 630.1 | 244.5 | 2.58× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 642.2 | 249.2 | 2.58× faster |
| bool | scalar 3 | 183.0 | 71.0 | 2.58× faster |
| Output reuse: greater equal | 99 × 331, float64, column-major input and output | 6,385.5 | 2,477.2 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 3,800.0 | 2.58× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 6,691.5 | 2,594.4 | 2.58× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 546.1 | 211.7 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,746.1 | 677.0 | 2.58× faster |
| bool | scalar 1,024 | 182.5 | 70.7 | 2.58× faster |
| Column-major output: not equal | 99 × 331, float64, transposed | 6,512.7 | 2,524.0 | 2.58× faster |
| integer operator.invert | 3 elements, int64 | 239.9 | 92.9 | 2.58× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,110.0 | 430.0 | 2.58× faster |
| nanmin | 1,024 elements, finite/NaN | 1,840.8 | 713.0 | 2.58× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 120,516.8 | 46,651.8 | 2.58× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 446.1 | 172.7 | 2.58× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 8,803.7 | 3,405.5 | 2.59× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,341.0 | 905.5 | 2.59× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,843,859.2 | 1,099,219.8 | 2.59× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 2,533.3 | 978.9 | 2.59× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,099.0 | 811.0 | 2.59× faster |
| true divide | 3 elements | 240.0 | 92.6 | 2.59× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 548.4 | 211.7 | 2.59× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 2,201.2 | 848.8 | 2.59× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 2,543.9 | 980.7 | 2.59× faster |
| ndim | 3 elements | 185.5 | 71.5 | 2.59× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 630.5 | 243.0 | 2.59× faster |
| bitwise not | 1,024 elements | 488.5 | 188.2 | 2.60× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,985.0 | 1,150.0 | 2.60× faster |
| integer abs | 1,024 elements, int64 | 489.0 | 188.4 | 2.60× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,343.7 | 902.3 | 2.60× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 3,850.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 625.4 | 240.6 | 2.60× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 109,589.7 | 42,157.2 | 2.60× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 500.0 | 2.60× faster |
| around.decimals | 1,024 elements | 2,232.5 | 857.7 | 2.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 677.3 | 260.2 | 2.60× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 4,300.0 | 2.60× faster |
| round.decimals | 1,024 elements | 2,235.5 | 858.3 | 2.60× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 8,545.0 | 3,279.0 | 2.61× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,314.8 | 887.5 | 2.61× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,606.7 | 2,530.4 | 2.61× faster |
| where(condition): 2d | 512 × 2 | 4,100.0 | 1,570.0 | 2.61× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,953.1 | 1,130.5 | 2.61× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 102,488.4 | 39,204.1 | 2.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,380.0 | 910.0 | 2.62× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 2,166.7 | 828.1 | 2.62× faster |
| around.decimals | 3 elements | 1,661.5 | 635.0 | 2.62× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 6, float64 | 152,024.0 | 58,082.0 | 2.62× faster |
| Arguments: array dtype | 512 × 3, int64 | 83,320.0 | 31,830.0 | 2.62× faster |
| Arguments: diag offset | 512 × 3, float64 | 760.0 | 290.0 | 2.62× faster |
| multiply | 3 elements | 241.5 | 92.1 | 2.62× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,261.7 | 862.9 | 2.62× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 649.2 | 247.7 | 2.62× faster |
| Column-major output: bitwise and | 99 × 331, int64, transposed | 8,684.2 | 3,309.7 | 2.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,353.5 | 896.9 | 2.62× faster |
| Contour: assign row | 40 × 2, float64 | 189.0 | 72.0 | 2.62× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 1,991.7 | 758.3 | 2.63× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 9,162.5 | 3,487.5 | 2.63× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 554.3 | 210.9 | 2.63× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,300.0 | 4,300.0 | 2.63× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 8,200.0 | 3,120.0 | 2.63× faster |
| Output reuse: logical not | 8 × 3, float64 | 222.7 | 84.7 | 2.63× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 684.0 | 260.2 | 2.63× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 3,800.0 | 2.63× faster |
| arange: fractional step | 10,000 elements | 3,742.7 | 1,421.8 | 2.63× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 4,599.5 | 1,747.0 | 2.63× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,800.0 | 4,100.0 | 2.63× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,894.0 | 719.0 | 2.63× faster |
| Output reuse: less equal | 99 × 331, float64, column-major input and output | 6,346.8 | 2,409.0 | 2.63× faster |
| Array protocol: pickle | 3 int64 elements | 3,809.0 | 1,445.5 | 2.64× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 9,125.0 | 3,462.5 | 2.64× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 361,619.8 | 137,140.0 | 2.64× faster |
| subtract | 3 elements | 243.9 | 92.5 | 2.64× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 653.1 | 247.7 | 2.64× faster |
| integer power | 3 elements, int64 | 240.3 | 91.1 | 2.64× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,443.7 | 926.6 | 2.64× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 479,439.8 | 181,659.8 | 2.64× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,397.0 | 1,287.0 | 2.64× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 560.9 | 212.5 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 700.4 | 265.2 | 2.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,100.0 | 4,200.0 | 2.64× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 196,699.2 | 74,337.7 | 2.65× faster |
| integer operator.positive | 3 elements, int64 | 234.0 | 88.4 | 2.65× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 102,770.2 | 38,815.0 | 2.65× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 558.6 | 210.9 | 2.65× faster |
| diag | 3 elements | 775.0 | 292.5 | 2.65× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 1,000.0 | 2.65× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 6,732.0 | 2,539.7 | 2.65× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 566.4 | 213.7 | 2.65× faster |
| full | 1,024 elements | 761.5 | 287.3 | 2.65× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,400.0 | 4,300.0 | 2.65× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,025.3 | 763.7 | 2.65× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 691.0 | 260.5 | 2.65× faster |
| Output reuse: bitwise and | 99 × 331, int64, column-major input and output | 8,591.0 | 3,239.1 | 2.65× faster |
| Column-major output: add | 99 × 331, float64, transposed | 8,563.8 | 3,228.2 | 2.65× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 103,711.0 | 39,086.5 | 2.65× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 74,500.0 | 28,066.7 | 2.65× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 473.3 | 178.2 | 2.65× faster |
| integer less equal | 3 elements, int64 | 240.5 | 90.6 | 2.66× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 15,815.5 | 5,955.5 | 2.66× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 923.8 | 347.7 | 2.66× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,906.0 | 717.0 | 2.66× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 657.0 | 246.9 | 2.66× faster |
| Output reuse: add | 32,768 elements, packed float64 | 8,709.3 | 3,269.9 | 2.66× faster |
| Contour: isfinite all | 2,048 elements | 904.1 | 339.2 | 2.67× faster |
| arange: descending float | 10,000 elements | 3,786.5 | 1,420.3 | 2.67× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,040.0 | 390.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 4,652.5 | 1,744.5 | 2.67× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,049.5 | 2.67× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 1,947.4 | 729.8 | 2.67× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 47,530.5 | 17,811.0 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,720.7 | 644.5 | 2.67× faster |
| integer greater | 3 elements, int64 | 254.8 | 95.4 | 2.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,750.0 | 4,400.0 | 2.67× faster |
| integer less | 3 elements, int64 | 241.4 | 90.3 | 2.67× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,500.0 | 4,300.0 | 2.67× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 195,107.5 | 72,920.0 | 2.68× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,378.7 | 2,384.0 | 2.68× faster |
| invert | 1,024 elements | 477.9 | 178.5 | 2.68× faster |
| 3D vector negation | pre-existing rows | 236.4 | 88.3 | 2.68× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 101,984.7 | 38,057.2 | 2.68× faster |
| Output reuse: sign | 8 × 3, float64 | 229.3 | 85.5 | 2.68× faster |
| integer not equal | 3 elements, int64 | 241.3 | 90.0 | 2.68× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 9,187.5 | 3,425.0 | 2.68× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,152.2 | 2,664.2 | 2.68× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,507.5 | 1,678.7 | 2.69× faster |
| greater | 3 elements | 248.9 | 92.7 | 2.69× faster |
| less | 3 elements | 248.8 | 92.6 | 2.69× faster |
| integer greater equal | 3 elements, int64 | 243.9 | 90.7 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,500.0 | 4,650.0 | 2.69× faster |
| integer pow | 3 elements, int64 | 244.7 | 91.0 | 2.69× faster |
| bitwise invert | 1,024 elements | 479.9 | 178.4 | 2.69× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,300.0 | 4,200.0 | 2.69× faster |
| Column-major output: sqrt | 99 × 331, float64, transposed | 11,006.2 | 4,089.2 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,891.2 | 1,073.7 | 2.69× faster |
| less equal | 3 elements | 247.9 | 92.0 | 2.69× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 3,600.0 | 2.69× faster |
| Output reuse: sqrt | 99 × 331, float64, column-major input and output | 10,899.5 | 4,044.2 | 2.70× faster |
| floor divide | 3 elements | 252.7 | 93.7 | 2.70× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 9,137.5 | 3,387.5 | 2.70× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,600.0 | 4,300.0 | 2.70× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 551.7 | 204.5 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,200.0 | 6,000.0 | 2.70× faster |
| greater equal | 3 elements | 249.5 | 92.2 | 2.70× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 653.1 | 241.4 | 2.71× faster |
| eye | 2 × 2 | 864.5 | 319.5 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 850.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 850.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 850.0 | 2.71× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,217.2 | 37,775.5 | 2.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 659.8 | 243.7 | 2.71× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,750.0 | 3,600.0 | 2.71× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 655.1 | 241.8 | 2.71× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 197,980.7 | 73,065.2 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,400.0 | 4,200.0 | 2.71× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,140.0 | 420.0 | 2.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 657.4 | 242.2 | 2.71× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 2,659.4 | 978.9 | 2.72× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,600.0 | 3,900.0 | 2.72× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 2,921.1 | 1,073.7 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 689.1 | 253.1 | 2.72× faster |
| Arguments: sort axis | 8 × 3, float64 | 800.0 | 293.5 | 2.73× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 36,800.0 | 13,500.0 | 2.73× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,000.0 | 4,400.0 | 2.73× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,100.0 | 4,800.0 | 2.73× faster |
| arange: integer step | 10,000 elements | 3,361.5 | 1,231.5 | 2.73× faster |
| Contour: flatnonzero sparse | 10,000 elements | 2,130.0 | 780.0 | 2.73× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 683.2 | 250.0 | 2.73× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,786.0 | 1,019.3 | 2.73× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 662.1 | 242.2 | 2.73× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 7, float64 | 158,283.9 | 57,826.0 | 2.74× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,150.0 | 420.0 | 2.74× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 691.3 | 252.2 | 2.74× faster |
| ones | 1,024 elements | 782.8 | 285.3 | 2.74× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 125,294.1 | 45,639.3 | 2.75× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 194,562.5 | 70,823.2 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,392.6 | 870.3 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 1,000.0 | 2.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 657.4 | 239.1 | 2.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 6,981.8 | 2,536.4 | 2.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 376.6 | 136.7 | 2.75× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 268,210.2 | 97,338.0 | 2.76× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 458.6 | 166.4 | 2.76× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 293.5 | 106.5 | 2.76× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,200.0 | 3,700.0 | 2.76× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 605.5 | 219.5 | 2.76× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,359.0 | 855.0 | 2.76× faster |
| integer operator.positive | 1,024 elements, int64 | 501.5 | 181.7 | 2.76× faster |
| Output reuse: floor | 8 × 3, float64 | 218.7 | 79.2 | 2.76× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 670.7 | 243.0 | 2.76× faster |
| ceil | 3 elements | 228.4 | 82.7 | 2.76× faster |
| Output reuse: negative | 8 × 3, float64 | 208.5 | 75.5 | 2.76× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 268,620.2 | 97,259.7 | 2.76× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 2,254.5 | 816.0 | 2.76× faster |
| bitwise xor | 3 elements | 249.7 | 90.4 | 2.76× faster |
| Contour: flatnonzero sparse | 16,384 elements | 2,950.0 | 1,066.7 | 2.77× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 14,980.7 | 5,414.7 | 2.77× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,190.0 | 430.0 | 2.77× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 5, float64 | 129,366.0 | 46,730.0 | 2.77× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,831.6 | 1,022.8 | 2.77× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 621.1 | 224.2 | 2.77× faster |
| Output reuse: abs | 8 × 3, float64 | 208.5 | 75.3 | 2.77× faster |
| integer equal | 3 elements, int64 | 254.3 | 91.7 | 2.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,200.0 | 4,400.0 | 2.77× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,336.7 | 842.6 | 2.77× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 70,902.0 | 25,558.5 | 2.77× faster |
| Arguments: unique equal nan | 512 elements | 7,175.0 | 2,585.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 900.0 | 2.78× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 196,275.0 | 70,637.5 | 2.78× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,254,018.8 | 1,530,659.4 | 2.78× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,107,539.4 | 758,199.8 | 2.78× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 656.3 | 235.9 | 2.78× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,150.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,150.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,150.0 | 2.78× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 5,566.7 | 2,000.0 | 2.78× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 25,251.0 | 9,071.5 | 2.78× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 7,518.2 | 2,700.0 | 2.78× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,170.0 | 420.0 | 2.79× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,850.0 | 4,250.0 | 2.79× faster |
| integer operator.absolute | 1,024 elements, int64 | 519.1 | 186.2 | 2.79× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,089.7 | 1,466.2 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,000.0 | 4,300.0 | 2.79× faster |
| Array method: max | 3 elements | 359.0 | 128.6 | 2.79× faster |
| Array method: all | 1,024 elements | 807.9 | 289.3 | 2.79× faster |
| transpose | 16 × 64 | 330.5 | 118.3 | 2.79× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 5,900.0 | 2.80× faster |
| integer add | 3 elements, int64 | 253.5 | 90.6 | 2.80× faster |
| Output reuse: rint | 8 × 3, float64 | 213.3 | 76.3 | 2.80× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,956.5 | 699.5 | 2.80× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,545.0 | 1,623.8 | 2.80× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 382.8 | 136.7 | 2.80× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 2,385.5 | 851.8 | 2.80× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 25,038.0 | 8,938.0 | 2.80× faster |
| Array method: prod | 3 elements | 434.3 | 155.0 | 2.80× faster |
| bitwise or | 3 elements | 242.1 | 86.4 | 2.80× faster |
| Output reuse: invert | 512 × 3, int64 | 509.2 | 181.7 | 2.80× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 2,143.9 | 764.9 | 2.80× faster |
| 3D vector subtraction | pre-existing rows | 264.6 | 94.4 | 2.80× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 3,518.2 | 1,254.5 | 2.80× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,150.0 | 410.0 | 2.80× faster |
| integer operator.absolute | 3 elements, int64 | 250.1 | 89.1 | 2.81× faster |
| 2D vector subtraction | pre-existing rows | 265.7 | 94.7 | 2.81× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 646.9 | 230.5 | 2.81× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,555.1 | 910.2 | 2.81× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 73,000.0 | 26,000.0 | 2.81× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,079.2 | 740.2 | 2.81× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 5,079.0 | 1,808.0 | 2.81× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,259.8 | 2,939.3 | 2.81× faster |
| eye | 32 × 32 | 1,119.5 | 398.3 | 2.81× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,539.1 | 903.1 | 2.81× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 712.7 | 253.5 | 2.81× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 672.7 | 239.1 | 2.81× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 4, float64 | 107,472.0 | 38,190.0 | 2.81× faster |
| reshape | 3 elements | 561.5 | 199.5 | 2.81× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 198,307.5 | 70,399.7 | 2.82× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,537.5 | 1,610.8 | 2.82× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 711.0 | 252.2 | 2.82× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 6,972.7 | 2,472.7 | 2.82× faster |
| floor divide | 1,024 elements | 4,892.1 | 1,734.4 | 2.82× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 665.6 | 235.9 | 2.82× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,546.2 | 1,256.7 | 2.82× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 7,387.5 | 2,618.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 850.0 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,545.7 | 901.6 | 2.82× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 212,500.0 | 75,219.8 | 2.83× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 2,156.1 | 763.2 | 2.83× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,075,978.8 | 1,442,059.6 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 704.7 | 249.2 | 2.83× faster |
| remainder | 3 elements | 253.2 | 89.5 | 2.83× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,091.7 | 1,445.8 | 2.83× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,091.7 | 1,445.8 | 2.83× faster |
| Output reuse: isnan | 8 × 3, float64 | 220.7 | 78.0 | 2.83× faster |
| not equal | 3 elements | 260.1 | 91.9 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,691.0 | 950.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| Array method: min | 3 elements | 359.5 | 126.7 | 2.84× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 384,920.0 | 135,620.0 | 2.84× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 3,605.0 | 1,270.0 | 2.84× faster |
| mod | 3 elements | 252.5 | 88.9 | 2.84× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,500.0 | 4,400.0 | 2.84× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,559.4 | 900.8 | 2.84× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 950.0 | 2.84× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 661.7 | 232.8 | 2.84× faster |
| Output reuse: signbit | 8 × 3, float64 | 213.2 | 75.0 | 2.84× faster |
| Arguments: interp boundaries | 8 elements | 956.2 | 336.2 | 2.84× faster |
| bitwise and | 3 elements | 245.7 | 86.4 | 2.84× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,886.3 | 3,827.8 | 2.84× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,350.5 | 1,528.8 | 2.85× faster |
| nonzero | 3 elements | 430.5 | 151.2 | 2.85× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,496.9 | 877.0 | 2.85× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 10,066.7 | 3,533.3 | 2.85× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 7,045.5 | 2,472.7 | 2.85× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 2,339.8 | 821.0 | 2.85× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 718.5 | 252.0 | 2.85× faster |
| Output reuse: ceil | 8 × 3, float64 | 218.2 | 76.5 | 2.85× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,260.7 | 441.8 | 2.85× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,101,979.4 | 736,159.8 | 2.86× faster |
| diagonal | 32 × 32 | 538.3 | 188.5 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,910.0 | 668.0 | 2.86× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 10,200.0 | 3,566.7 | 2.86× faster |
| integer operator.invert | 1,024 elements, int64 | 498.6 | 174.3 | 2.86× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,300.0 | 4,300.0 | 2.86× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,579.3 | 901.6 | 2.86× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,466.0 | 861.7 | 2.86× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 223,899.8 | 78,220.0 | 2.86× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 5,583.3 | 1,950.0 | 2.86× faster |
| vstack | 1,024 elements | 1,777.5 | 620.7 | 2.86× faster |
| Output reuse: isfinite | 8 × 3, float64 | 220.5 | 77.0 | 2.86× faster |
| Output reuse: isinf | 8 × 3, float64 | 221.8 | 77.3 | 2.87× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 38,766.3 | 13,500.0 | 2.87× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,494.9 | 868.7 | 2.87× faster |
| outer | 1,024 elements | 6,530.7 | 2,273.3 | 2.87× faster |
| divide: rank 2, column divisor, in-place | 100,000 × 3, float64 | 293,123.9 | 101,986.0 | 2.87× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 617.6 | 214.8 | 2.87× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.87× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 4,312.5 | 1,500.0 | 2.87× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,613.3 | 1,602.7 | 2.88× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,355.5 | 1,165.8 | 2.88× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 20,166.7 | 7,000.0 | 2.88× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 704.7 | 244.5 | 2.88× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 65,920.5 | 22,873.5 | 2.88× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 3,400.0 | 2.88× faster |
| diagonal | 1 × 3 | 537.8 | 186.5 | 2.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 900.0 | 2.89× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 900.0 | 2.89× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,925.0 | 666.0 | 2.89× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,445.7 | 1,192.0 | 2.89× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,002.3 | 692.0 | 2.89× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 5,303.5 | 1,832.5 | 2.89× faster |
| left shift | 3 elements | 247.7 | 85.6 | 2.89× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,048.2 | 707.5 | 2.90× faster |
| right shift | 3 elements | 246.5 | 85.1 | 2.90× faster |
| integer subtract | 3 elements, int64 | 244.7 | 84.5 | 2.90× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 15,166.7 | 5,233.3 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| Arguments: diag offset | 8 × 3, float64 | 726.5 | 250.5 | 2.90× faster |
| Output reuse: invert | 8 × 3, int64 | 205.3 | 70.7 | 2.90× faster |
| shape | 1,024 elements | 201.0 | 69.2 | 2.90× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,200.0 | 4,200.0 | 2.90× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,500.0 | 4,300.0 | 2.91× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 5,101.0 | 1,754.0 | 2.91× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 5,456.0 | 1,876.0 | 2.91× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,186.7 | 751.7 | 2.91× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,321.5 | 1,829.3 | 2.91× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 115,238.2 | 39,609.7 | 2.91× faster |
| integer multiply | 3 elements, int64 | 246.9 | 84.9 | 2.91× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,921.1 | 1,003.5 | 2.91× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 11,166.3 | 3,833.3 | 2.91× faster |
| 2D vector negation | pre-existing rows | 250.0 | 85.8 | 2.91× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 11,166.7 | 3,833.3 | 2.91× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 2,913.8 | 1,000.0 | 2.91× faster |
| Output reuse: positive | 8 × 3, float64 | 212.0 | 72.8 | 2.91× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,500.0 | 2.91× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,500.0 | 2.91× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 15,066.3 | 5,166.7 | 2.92× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 21,500.0 | 7,366.7 | 2.92× faster |
| count nonzero | 3 elements | 227.0 | 77.7 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 384.3 | 131.4 | 2.92× faster |
| Output reuse: copysign | 512 × 3, float64 | 979.0 | 334.0 | 2.93× faster |
| full like | 1,024 elements | 929.2 | 317.0 | 2.93× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 194,004.7 | 66,137.7 | 2.93× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,603.7 | 1,565.7 | 2.94× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,657.0 | 563.5 | 2.94× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,724.5 | 926.5 | 2.94× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 18,756.0 | 6,376.7 | 2.94× faster |
| integer operator.greater equal | 3 elements, int64 | 266.3 | 90.5 | 2.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 930.9 | 316.4 | 2.94× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 387.0 | 131.5 | 2.94× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,397.9 | 475.0 | 2.94× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 3,600.0 | 2.94× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,369.8 | 1,483.5 | 2.95× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,578.0 | 1,553.2 | 2.95× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,150.0 | 390.0 | 2.95× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,379.2 | 1,483.3 | 2.95× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 2,933.3 | 993.0 | 2.95× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,000.0 | 4,400.0 | 2.95× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 2,136.7 | 723.0 | 2.96× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,550.0 | 1,200.0 | 2.96× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 35,650.0 | 12,034.5 | 2.96× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,580.9 | 871.1 | 2.96× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 194,953.0 | 65,743.7 | 2.97× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 382,559.8 | 128,939.8 | 2.97× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 2,207.0 | 743.9 | 2.97× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 194,740.2 | 65,631.0 | 2.97× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,600.0 | 1,550.0 | 2.97× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,937.2 | 1,323.8 | 2.97× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,400.0 | 4,500.0 | 2.98× faster |
| transpose | 1 × 3 | 349.2 | 117.2 | 2.98× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 117,371.7 | 39,401.2 | 2.98× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,389.7 | 1,137.3 | 2.98× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,124.6 | 712.3 | 2.98× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 4,325.0 | 1,450.0 | 2.98× faster |
| logical and: int64 / float scalar | 576 elements | 1,142.7 | 382.8 | 2.99× faster |
| Arguments: reshape copy | 8 × 3, float64 | 772.0 | 258.5 | 2.99× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 18,772.0 | 6,285.4 | 2.99× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 393.5 | 131.7 | 2.99× faster |
| interp.periodic | 1,024 elements | 24,812.5 | 8,304.0 | 2.99× faster |
| arange: float dtype | 576 elements | 508.0 | 170.0 | 2.99× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 18,825.7 | 6,297.2 | 2.99× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 3,258.5 | 1,089.2 | 2.99× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,135.1 | 712.3 | 3.00× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,099.5 | 1,033.5 | 3.00× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 18,282.7 | 6,095.0 | 3.00× faster |
| in-place true divide | 3 elements | 900.0 | 300.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 396.0 | 132.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| Arguments: bincount minlength | 512 elements | 870.0 | 290.0 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,600.0 | 4,200.0 | 3.00× faster |
| Arguments: bincount weights | 512 elements | 960.0 | 320.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 205,299.8 | 68,380.0 | 3.00× faster |
| Output reuse: logical xor | 99 × 331, float64, column-major input and output | 18,951.1 | 6,309.6 | 3.00× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 25,875.0 | 8,612.5 | 3.00× faster |
| copy | 3 elements | 309.5 | 103.0 | 3.00× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 14,637.8 | 4,865.0 | 3.01× faster |
| int64 | scalar 1,024 | 211.5 | 70.3 | 3.01× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,800.0 | 4,250.0 | 3.01× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 25,800.0 | 8,562.5 | 3.01× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 685.2 | 227.3 | 3.01× faster |
| Output reuse: trunc | 8 × 3, float64 | 218.5 | 72.5 | 3.01× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,745.8 | 579.2 | 3.01× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,522.8 | 836.8 | 3.01× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 196,518.2 | 65,081.7 | 3.02× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 3,545.5 | 1,172.7 | 3.02× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,124.0 | 2,686.7 | 3.02× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,350.0 | 2,100.0 | 3.02× faster |
| Output reuse: fmin | 8 × 3, float64 | 344.0 | 113.7 | 3.02× faster |
| normalize | 1,024 elements | 1,908.0 | 630.6 | 3.03× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 25,875.0 | 8,550.0 | 3.03× faster |
| Column-major output: logical xor | 99 × 331, float64, transposed | 19,092.0 | 6,306.5 | 3.03× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 688.3 | 227.3 | 3.03× faster |
| Array method: any | 3 elements | 729.7 | 241.0 | 3.03× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,754.2 | 579.2 | 3.03× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 14,688.0 | 4,847.5 | 3.03× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 25,887.5 | 8,537.5 | 3.03× faster |
| sort | 3 elements, non-monotonic | 583.8 | 192.5 | 3.03× faster |
| 2D vector component-wise multiplication | pre-existing rows | 270.9 | 89.3 | 3.03× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 12,084.7 | 3,980.9 | 3.04× faster |
| flip | 3 elements | 358.2 | 118.0 | 3.04× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,414.5 | 1,124.5 | 3.04× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,252.3 | 412.3 | 3.04× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,150.0 | 4,000.0 | 3.04× faster |
| int64 | scalar 3 | 212.0 | 69.8 | 3.04× faster |
| Output reuse: fmax | 8 × 3, float64 | 346.5 | 114.0 | 3.04× faster |
| frombuffer.offset | 1,024 elements | 415.0 | 136.5 | 3.04× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 2,400.0 | 3.04× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,224.6 | 1,717.6 | 3.04× faster |
| intp | scalar 1,024 | 211.5 | 69.5 | 3.04× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 9, float64 | 173,776.0 | 57,068.0 | 3.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,816.0 | 596.1 | 3.05× faster |
| shape | 3 elements | 209.5 | 68.8 | 3.05× faster |
| intp | scalar 3 | 215.0 | 70.5 | 3.05× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,029.2 | 1,320.8 | 3.05× faster |
| isclose | 128 × 128, strided int64, broadcast column | 46,970.8 | 15,388.8 | 3.05× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,543.9 | 833.3 | 3.05× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 11,036.0 | 3,614.0 | 3.05× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,491.5 | 488.2 | 3.05× faster |
| 2D vector addition | pre-existing rows | 277.6 | 90.9 | 3.06× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 206,479.8 | 67,580.0 | 3.06× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 408.0 | 133.5 | 3.06× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 110,462.5 | 36,137.2 | 3.06× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 109,456.5 | 35,802.0 | 3.06× faster |
| Arguments: interp period | 512 elements | 9,785.0 | 3,200.0 | 3.06× faster |
| flip | 1,024 elements | 354.8 | 116.0 | 3.06× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,037.7 | 665.5 | 3.06× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,399.0 | 1,109.7 | 3.06× faster |
| 3D vector addition | pre-existing rows | 278.4 | 90.9 | 3.06× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,812.3 | 917.5 | 3.07× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,600.0 | 1,500.0 | 3.07× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,041.7 | 1,316.7 | 3.07× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,819.3 | 917.5 | 3.07× faster |
| integer operator.equal | 3 elements, int64 | 263.9 | 85.8 | 3.08× faster |
| integer operator.greater | 3 elements, int64 | 263.6 | 85.7 | 3.08× faster |
| arange | 1,024 elements | 657.4 | 213.7 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,000.0 | 1,300.0 | 3.08× faster |
| integer operator.not equal | 3 elements, int64 | 264.8 | 85.9 | 3.08× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,419.0 | 1,109.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,277.7 | 737.9 | 3.09× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 538.3 | 174.2 | 3.09× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 572.3 | 185.2 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 2,514.5 | 813.3 | 3.09× faster |
| stack: rank 2, bool, column, axis=0 | 576 × 3 | 1,643.9 | 531.6 | 3.09× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 650.0 | 210.2 | 3.09× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 361,679.8 | 116,900.0 | 3.09× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 8,200.0 | 2,650.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| Output reuse: fabs | 8 × 3, float64 | 238.5 | 77.0 | 3.10× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,139.8 | 690.6 | 3.10× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 540.2 | 174.2 | 3.10× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 3,192.8 | 1,029.0 | 3.10× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,483.3 | 1,766.7 | 3.10× faster |
| frombuffer.offset | 3 elements | 424.5 | 136.7 | 3.10× faster |
| integer operator.less equal | 3 elements, int64 | 277.1 | 89.3 | 3.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,869.1 | 601.6 | 3.11× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 206,080.0 | 66,300.0 | 3.11× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,043.0 | 657.0 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 205,940.0 | 66,180.0 | 3.11× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,300.0 | 3,949.5 | 3.11× faster |
| integer pow | 1,024 elements, int64 | 1,516.1 | 486.7 | 3.11× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,402.0 | 1,091.5 | 3.12× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 539.1 | 172.7 | 3.12× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,466.7 | 1,750.0 | 3.12× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 800.0 | 3.12× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,508.2 | 1,442.0 | 3.13× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 14,618.2 | 4,672.7 | 3.13× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,184.0 | 378.3 | 3.13× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 14,627.3 | 4,672.7 | 3.13× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,150.0 | 3.13× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,082.5 | 345.4 | 3.13× faster |
| Arguments: fromiter count | 512 Python integers | 6,960.0 | 2,220.0 | 3.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,347.3 | 1,704.9 | 3.14× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 681.3 | 217.2 | 3.14× faster |
| integer operator.power | 1,024 elements, int64 | 1,632.0 | 520.2 | 3.14× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 9,852.0 | 3,135.5 | 3.14× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 550.8 | 175.0 | 3.15× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 385,280.0 | 122,340.0 | 3.15× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 8, float64 | 188,468.0 | 59,840.0 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,000.0 | 3.15× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,300.0 | 3,900.0 | 3.15× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 547.7 | 173.4 | 3.16× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,900.0 | 3.16× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 400,060.0 | 126,620.0 | 3.16× faster |
| 3D vector component-wise multiplication | pre-existing rows | 284.5 | 90.0 | 3.16× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 14,663.6 | 4,636.4 | 3.16× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,380.0 | 1,068.5 | 3.16× faster |
| Output reuse: hypot | 8 × 3, float64 | 414.5 | 131.0 | 3.16× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 420.3 | 132.8 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,330.0 | 420.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,935.8 | 1,558.5 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 725.0 | 228.9 | 3.17× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,237.1 | 706.2 | 3.17× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,078.8 | 656.2 | 3.17× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 586.7 | 185.2 | 3.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 547.3 | 172.7 | 3.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,402.0 | 441.5 | 3.18× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,650.9 | 833.3 | 3.18× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,661.4 | 835.1 | 3.19× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,345.4 | 421.9 | 3.19× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,527,618.4 | 1,419,719.6 | 3.19× faster |
| squeeze | 1 × 3 | 260.0 | 81.5 | 3.19× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 210,899.8 | 66,060.0 | 3.19× faster |
| count nonzero | 1,024 elements | 511.2 | 160.0 | 3.20× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 210,520.0 | 65,840.0 | 3.20× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 2,154.8 | 673.5 | 3.20× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 144,448.5 | 45,123.0 | 3.20× faster |
| fromiter | 1,024 elements | 13,455.8 | 4,198.5 | 3.20× faster |
| trace | 32 × 32 | 765.0 | 238.5 | 3.21× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,255,219.4 | 703,059.8 | 3.21× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,700.0 | 2,400.0 | 3.21× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 551.6 | 171.9 | 3.21× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,314.1 | 721.1 | 3.21× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,342.0 | 418.0 | 3.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,790.2 | 557.4 | 3.21× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 145,170.2 | 45,149.7 | 3.22× faster |
| integer operator.less | 3 elements, int64 | 276.1 | 85.9 | 3.22× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,820.3 | 877.0 | 3.22× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 584.4 | 181.6 | 3.22× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 646.5 | 200.8 | 3.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,698.0 | 837.5 | 3.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,057.8 | 638.3 | 3.22× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 12,612.3 | 3,911.6 | 3.22× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,934.4 | 909.4 | 3.23× faster |
| divide: rank 3, column divisor, in-place | 1,000 × 100 × 3, float64 | 281,775.9 | 87,228.0 | 3.23× faster |
| random.randint | 1,024 elements | 8,821.0 | 2,727.5 | 3.23× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,957.0 | 914.1 | 3.24× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 25,687.5 | 7,937.5 | 3.24× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 15,127.3 | 4,672.7 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,800.0 | 2,100.0 | 3.24× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,816.0 | 869.1 | 3.24× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,824.6 | 871.5 | 3.24× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 548.8 | 169.1 | 3.24× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,218.7 | 683.6 | 3.25× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 266,800.5 | 82,194.0 | 3.25× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| array equal | 1,024 elements | 1,164.0 | 358.0 | 3.25× faster |
| Array protocol: repr | 1,024 int64 elements | 17,682.0 | 5,436.6 | 3.25× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,284.4 | 701.6 | 3.26× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,810.2 | 862.5 | 3.26× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,770.6 | 543.3 | 3.26× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,102.0 | 644.8 | 3.26× faster |
| 3D vector component-wise division | pre-existing rows | 272.5 | 83.6 | 3.26× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,406.7 | 1,044.7 | 3.26× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 114,774.8 | 35,172.0 | 3.26× faster |
| broadcast arrays | 3 elements | 951.2 | 291.5 | 3.26× faster |
| logical and: int64 / float scalar first | 576 elements | 1,246.0 | 381.8 | 3.26× faster |
| array equiv | 1,024 elements | 1,378.8 | 422.0 | 3.27× faster |
| operator.left shift | 3 elements | 270.8 | 82.9 | 3.27× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 74,782.5 | 22,880.5 | 3.27× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 11,804.2 | 3,611.5 | 3.27× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 549.2 | 168.0 | 3.27× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,120.3 | 953.9 | 3.27× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,950.4 | 902.0 | 3.27× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 14,872.7 | 4,545.5 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,200.0 | 3.27× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,144.5 | 655.3 | 3.27× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 25,775.0 | 7,862.5 | 3.28× faster |
| fliplr | 1,024 elements | 303.2 | 92.5 | 3.28× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,226.8 | 1,592.3 | 3.28× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 2,968.0 | 903.9 | 3.28× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 14,836.4 | 4,518.2 | 3.28× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 38,174.0 | 11,619.0 | 3.29× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 2,550.0 | 775.0 | 3.29× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,609.0 | 489.0 | 3.29× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,954.7 | 897.7 | 3.29× faster |
| operator.xor | 3 elements | 270.2 | 82.1 | 3.29× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 529.5 | 160.8 | 3.29× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 850.0 | 3.29× faster |
| integer power | 1,024 elements, int64 | 1,589.9 | 482.1 | 3.30× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 878,099.8 | 266,160.0 | 3.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 1,966.7 | 595.8 | 3.30× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,622.0 | 491.0 | 3.30× faster |
| integer operator.add | 3 elements, int64 | 266.0 | 80.5 | 3.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 857.5 | 259.5 | 3.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,910.2 | 577.7 | 3.31× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 2,242.8 | 678.3 | 3.31× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,256.6 | 682.4 | 3.31× faster |
| integer mod | 1,024 elements, int64 | 1,651.2 | 499.3 | 3.31× faster |
| trace | 1 × 3 | 754.0 | 228.0 | 3.31× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 114,608.0 | 34,642.8 | 3.31× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 7, float64 | 146,202.0 | 44,182.0 | 3.31× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 25,612.5 | 7,737.5 | 3.31× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 25,625.0 | 7,737.5 | 3.31× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,400.0 | 4,650.0 | 3.31× faster |
| Output reuse: copysign | 8 × 3, float64 | 337.0 | 101.7 | 3.31× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,056.0 | 620.2 | 3.31× faster |
| Output reuse: add | 8 × 3, float64 | 344.8 | 104.0 | 3.31× faster |
| fliplr | 3 elements | 307.5 | 92.8 | 3.32× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,050.0 | 3.32× faster |
| Arguments: full dtype | 8 × 3, int64 | 609.0 | 183.5 | 3.32× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,230.0 | 370.5 | 3.32× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 8,300.0 | 2,500.0 | 3.32× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,569.5 | 773.4 | 3.32× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,135.5 | 341.8 | 3.32× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,150.0 | 1,850.0 | 3.32× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,300.0 | 4,900.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 2,940.6 | 882.8 | 3.33× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 267,722.7 | 80,325.7 | 3.33× faster |
| mean: empty rows | 10,000 elements | 7,821.5 | 2,346.5 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,009.8 | 902.3 | 3.34× faster |
| integer operator.multiply | 3 elements, int64 | 283.2 | 84.9 | 3.34× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,154.4 | 645.6 | 3.34× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 3, float64 | 105,854.0 | 31,706.0 | 3.34× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,795.0 | 836.8 | 3.34× faster |
| vstack | 3 elements | 1,349.5 | 404.0 | 3.34× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,350.0 | 2,200.0 | 3.34× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,240.0 | 670.0 | 3.34× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 119,855.5 | 35,847.5 | 3.34× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,953.9 | 584.4 | 3.34× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,701.6 | 807.0 | 3.35× faster |
| Array protocol: iter | 3 int64 elements | 447.9 | 133.8 | 3.35× faster |
| matmul | 3 elements | 448.7 | 134.0 | 3.35× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,210.0 | 660.0 | 3.35× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 120,061.3 | 35,851.8 | 3.35× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,006.8 | 598.2 | 3.35× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 260,913.0 | 77,767.7 | 3.36× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 134,060.0 | 39,940.0 | 3.36× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,327.3 | 990.9 | 3.36× faster |
| integer operator.subtract | 3 elements, int64 | 273.6 | 81.4 | 3.36× faster |
| Arguments: take clip | 512 × 3, float64 | 2,050.0 | 610.0 | 3.36× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,376.6 | 1,004.7 | 3.36× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,050.0 | 1,800.0 | 3.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,951.2 | 580.5 | 3.36× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,340.0 | 695.0 | 3.37× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,886.3 | 560.2 | 3.37× faster |
| integer remainder | 1,024 elements, int64 | 1,659.5 | 492.8 | 3.37× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 950.0 | 3.37× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,161.7 | 641.8 | 3.37× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,512.3 | 745.6 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.37× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,161.4 | 640.4 | 3.38× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 8,400.0 | 2,488.5 | 3.38× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 10,499.7 | 3,108.5 | 3.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,049.2 | 902.7 | 3.38× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,100.0 | 2,100.0 | 3.38× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,256.2 | 667.2 | 3.38× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,860.0 | 550.0 | 3.38× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,860.0 | 550.0 | 3.38× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,802,919.8 | 532,939.8 | 3.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,900.0 | 4,700.0 | 3.38× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,105.0 | 622.0 | 3.38× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 284,785.2 | 84,074.0 | 3.39× faster |
| operator.right shift | 3 elements | 277.9 | 82.0 | 3.39× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,014.0 | 1,478.5 | 3.39× faster |
| diff | 1,024 elements | 1,636.5 | 482.3 | 3.39× faster |
| integer operator.bitwise and | 3 elements, int64 | 274.5 | 80.9 | 3.39× faster |
| integer operator.bitwise or | 3 elements, int64 | 275.3 | 81.1 | 3.39× faster |
| random.rand | 3 elements | 461.0 | 135.7 | 3.40× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,530.0 | 1,333.7 | 3.40× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,104.8 | 619.0 | 3.40× faster |
| isclose | 128 × 128, strided float64, broadcast column | 45,567.6 | 13,398.0 | 3.40× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,309.1 | 972.7 | 3.40× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,787.5 | 525.0 | 3.40× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 45,580.0 | 13,380.0 | 3.41× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,000.0 | 4,400.0 | 3.41× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,750.0 | 1,100.0 | 3.41× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 287,400.3 | 84,272.3 | 3.41× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 268,841.5 | 78,805.2 | 3.41× faster |
| random.rand | 1,024 elements | 3,841.2 | 1,125.5 | 3.41× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 285,990.3 | 83,772.8 | 3.41× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 268,375.5 | 78,610.5 | 3.41× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,834.0 | 830.1 | 3.41× faster |
| logical xor | 1,024 elements | 919.8 | 269.3 | 3.42× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 1,200.0 | 3.42× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,542.1 | 743.9 | 3.42× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,250.0 | 950.0 | 3.42× faster |
| broadcast arrays | 1,024 elements | 967.0 | 282.5 | 3.42× faster |
| logical not | 1,024 elements | 723.3 | 211.3 | 3.42× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 286,860.6 | 83,732.0 | 3.43× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,600.0 | 4,550.0 | 3.43× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 2,640.0 | 770.0 | 3.43× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 267,631.0 | 78,047.2 | 3.43× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,276.7 | 954.3 | 3.43× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,159.7 | 627.7 | 3.44× faster |
| cumprod | 1,024 elements | 4,541.6 | 1,320.0 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,550.0 | 4,800.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,783.3 | 516.7 | 3.45× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,173,119.6 | 339,799.8 | 3.45× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 6, float64 | 159,936.0 | 46,286.0 | 3.46× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,362.5 | 1,262.5 | 3.46× faster |
| allclose | 128 × 128, strided float64, broadcast column | 47,063.8 | 13,612.3 | 3.46× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,933.0 | 559.0 | 3.46× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 40,212.5 | 11,626.5 | 3.46× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,618.8 | 467.8 | 3.46× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 2,028.0 | 586.0 | 3.46× faster |
| positive | 1,024 elements | 633.5 | 182.7 | 3.47× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 468.3 | 135.0 | 3.47× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 890.0 | 256.5 | 3.47× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 38,386.0 | 11,050.5 | 3.47× faster |
| vecdot | 3 elements | 418.2 | 120.3 | 3.48× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,350.0 | 1,250.0 | 3.48× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 44,866.0 | 12,886.0 | 3.48× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 840.8 | 241.3 | 3.48× faster |
| Output reuse: divide | 8 × 3, float64 | 337.2 | 96.8 | 3.49× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 14,336.4 | 4,109.1 | 3.49× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,353,679.2 | 674,459.8 | 3.49× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,944.0 | 557.0 | 3.49× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 413,760.0 | 118,440.0 | 3.49× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 5,014.0 | 1,435.1 | 3.49× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 389,159.8 | 111,380.0 | 3.49× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,091.7 | 2,029.2 | 3.49× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 14,300.0 | 4,090.9 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 8, float64 | 176,769.9 | 50,468.0 | 3.50× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 11,742.5 | 3,349.5 | 3.51× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 5,014.0 | 1,429.8 | 3.51× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 3,829.0 | 1,091.5 | 3.51× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 723.8 | 206.3 | 3.51× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,955.0 | 557.0 | 3.51× faster |
| Array method: sum | 1,024 elements | 564.2 | 160.6 | 3.51× faster |
| Output reuse: subtract | 8 × 3, float64 | 339.3 | 96.5 | 3.52× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,420,519.2 | 688,439.8 | 3.52× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,518.0 | 715.6 | 3.52× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 10,838.5 | 3,077.5 | 3.52× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,347.5 | 666.5 | 3.52× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,400.4 | 681.2 | 3.52× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 11,833.8 | 3,356.2 | 3.53× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 1,954.2 | 554.2 | 3.53× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,968.0 | 558.0 | 3.53× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,667.2 | 1,038.8 | 3.53× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,190.8 | 903.5 | 3.53× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,200.0 | 4,300.0 | 3.53× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 730.1 | 206.3 | 3.54× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,031.8 | 1,420.0 | 3.54× faster |
| Output reuse: multiply | 8 × 3, float64 | 341.3 | 96.3 | 3.55× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,114.0 | 1,442.1 | 3.55× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,082.0 | 586.5 | 3.55× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,550.0 | 1,000.0 | 3.55× faster |
| Array method: prod | 1,024 elements | 1,693.0 | 476.8 | 3.55× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,114.3 | 595.2 | 3.55× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 1,770.0 | 498.0 | 3.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| Output reuse: sum | 512 × 3, float64 | 5,815.5 | 1,634.7 | 3.56× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,779.0 | 500.0 | 3.56× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,830.0 | 514.0 | 3.56× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,456.6 | 689.8 | 3.56× faster |
| ones like | 1,024 elements | 1,042.0 | 292.5 | 3.56× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,850.0 | 800.0 | 3.56× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,850.0 | 800.0 | 3.56× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,133.3 | 1,440.4 | 3.56× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,525.8 | 708.6 | 3.56× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,350.0 | 4,300.0 | 3.57× faster |
| identity | 32 × 32 | 1,510.2 | 423.0 | 3.57× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,125.0 | 875.0 | 3.57× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,209,499.6 | 338,599.8 | 3.57× faster |
| divide: rank 2, column divisor, allocate | 2,048 × 3, float64 | 6,504.0 | 1,820.0 | 3.57× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 1,837.0 | 514.0 | 3.57× faster |
| remainder | 1,024 elements | 4,922.5 | 1,377.1 | 3.57× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 1,631.0 | 456.0 | 3.58× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,835.0 | 513.0 | 3.58× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,531.3 | 707.0 | 3.58× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,133.3 | 875.0 | 3.58× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,150.0 | 600.0 | 3.58× faster |
| Output reuse: logical not | 512 × 3, float64 | 921.0 | 257.0 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| Output reuse: maximum | 8 × 3, float64 | 347.5 | 96.8 | 3.59× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 5, float64 | 116,648.0 | 32,464.0 | 3.59× faster |
| Arguments: take clip | 8 × 3, float64 | 772.8 | 215.0 | 3.59× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,567.3 | 714.0 | 3.60× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 1,647.0 | 458.0 | 3.60× faster |
| ix | 1,024 elements | 1,757.2 | 488.6 | 3.60× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 131,779,556.7 | 36,626,125.8 | 3.60× faster |
| random.uniform | 1,024 elements | 4,872.8 | 1,354.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,639.5 | 3,508.0 | 3.60× faster |
| diff | 3 elements | 1,390.2 | 385.5 | 3.61× faster |
| Output reuse: minimum | 8 × 3, float64 | 349.0 | 96.8 | 3.61× faster |
| Output reuse: right shift | 512 × 3, int64 | 713.0 | 197.5 | 3.61× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 3,886.5 | 1,076.5 | 3.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| Output reuse: divide: rank 3, column divisor, separate | 1,000 × 100 × 3, float64 | 295,397.9 | 81,800.0 | 3.61× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 790.0 | 218.8 | 3.61× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 11,397.2 | 3,155.2 | 3.61× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 1,850.0 | 512.0 | 3.61× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,137.0 | 590.8 | 3.62× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,698.2 | 745.6 | 3.62× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 8,548.5 | 2,360.5 | 3.62× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| ravel multi index | 3 elements | 648.2 | 178.8 | 3.63× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 38,304,309.3 | 10,561,581.3 | 3.63× faster |
| mod | 1,024 elements | 4,959.8 | 1,366.9 | 3.63× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,659.0 | 457.0 | 3.63× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 106,299.3 | 29,271.5 | 3.63× faster |
| Array method: any | 1,024 elements | 902.5 | 248.5 | 3.63× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 504.6 | 138.9 | 3.63× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 708.8 | 195.0 | 3.63× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 386,900.0 | 106,440.0 | 3.63× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 8,107.5 | 2,229.5 | 3.64× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,379.2 | 379.2 | 3.64× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,755.0 | 1,306.8 | 3.64× faster |
| arange: float stop | 10,000 elements | 3,729.8 | 1,024.5 | 3.64× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 20,327.5 | 5,583.0 | 3.64× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 508.0 | 139.5 | 3.64× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 44,819.5 | 12,308.0 | 3.64× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 20,360.5 | 5,591.0 | 3.64× faster |
| Output reuse: positive | 512 × 3, float64 | 754.7 | 207.3 | 3.64× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 2,096.9 | 575.0 | 3.65× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 850.0 | 3.65× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,000.0 | 3.65× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 2,000.0 | 3.65× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 42,997.0 | 11,779.0 | 3.65× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,300.0 | 630.0 | 3.65× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,305.2 | 357.5 | 3.65× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,658.7 | 1,275.8 | 3.65× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,001.8 | 274.3 | 3.65× faster |
| Arguments: argsort axis | 8 × 3, float64 | 1,082.0 | 296.0 | 3.66× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,667.0 | 456.0 | 3.66× faster |
| argmax | 1,024 elements | 1,082.8 | 296.0 | 3.66× faster |
| take | 1,024 elements | 1,404.0 | 383.5 | 3.66× faster |
| array equiv | 3 elements | 1,101.5 | 300.5 | 3.67× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,733.3 | 745.6 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,150.0 | 585.0 | 3.68× faster |
| ix | 3 elements | 1,697.0 | 461.7 | 3.68× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 873.5 | 237.5 | 3.68× faster |
| Arguments: index range | 512 × 3, float64 | 17,080.0 | 4,640.0 | 3.68× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,050.0 | 1,100.0 | 3.68× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 1,882.0 | 511.0 | 3.68× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 22,384.8 | 6,076.5 | 3.68× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 34,034.5 | 9,226.5 | 3.69× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,574.0 | 697.7 | 3.69× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 120,583.3 | 32,680.0 | 3.69× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 177,539.0 | 48,112.7 | 3.69× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 5,024.6 | 1,361.4 | 3.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,700.4 | 460.2 | 3.70× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 126,517.8 | 34,212.8 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,344.0 | 1,442.5 | 3.70× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 5,056.1 | 1,361.4 | 3.71× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,050.0 | 3.71× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 127,328.8 | 34,280.5 | 3.71× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 1,708.0 | 459.7 | 3.72× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,038.0 | 2,422.2 | 3.73× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 493.0 | 132.1 | 3.73× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 9,335.0 | 2,500.0 | 3.73× faster |
| divide: rank 2, column divisor, in-place | 2,048 × 3, float64 | 6,094.0 | 1,632.0 | 3.73× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,830.0 | 490.0 | 3.73× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 1,988.7 | 532.0 | 3.74× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,075.2 | 287.6 | 3.74× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 2,082.4 | 557.0 | 3.74× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 184,378.2 | 49,312.2 | 3.74× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,010.0 | 270.0 | 3.74× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,372.9 | 366.7 | 3.74× faster |
| Output reuse: logical not | 99 × 331, float64, column-major input and output | 13,630.3 | 3,638.6 | 3.75× faster |
| Output reuse: left shift | 512 × 3, int64 | 715.5 | 191.0 | 3.75× faster |
| array equal | 3 elements | 880.7 | 235.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,223.1 | 326.2 | 3.75× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,136.8 | 1,368.4 | 3.75× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 5,718.3 | 1,523.2 | 3.75× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 16,984.5 | 4,522.0 | 3.76× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,140.4 | 1,368.4 | 3.76× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 500.4 | 133.1 | 3.76× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 620.3 | 164.8 | 3.76× faster |
| divide: rank 2, column divisor, allocate | 100,000 × 3, float64 | 310,217.9 | 82,414.0 | 3.76× faster |
| Output reuse: divide: rank 2, column divisor, separate | 2,048 × 3, float64 | 6,408.0 | 1,702.0 | 3.76× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,647.7 | 1,233.5 | 3.77× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,981.2 | 1,321.5 | 3.77× faster |
| Arguments: take wrap | 8 × 3, float64 | 780.5 | 207.0 | 3.77× faster |
| 2D vector addition | indexed row, tuple as left operand | 532.9 | 141.1 | 3.78× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,030.5 | 537.5 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,419.7 | 1,169.8 | 3.78× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 48,698.5 | 12,885.0 | 3.78× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,683.0 | 445.0 | 3.78× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,984.0 | 1,317.0 | 3.78× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 623.8 | 164.8 | 3.78× faster |
| identity | 2 × 2 | 1,183.5 | 312.5 | 3.79× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 507.9 | 134.1 | 3.79× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 453.8 | 119.7 | 3.79× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,671.0 | 441.0 | 3.79× faster |
| Contour: flatnonzero sparse | 4,096 elements | 1,429.2 | 377.1 | 3.79× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 729.3 | 192.2 | 3.79× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,421.1 | 1,164.8 | 3.80× faster |
| squared length | 128 values, packed bool | 205.0 | 54.0 | 3.80× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 125,409.3 | 33,016.0 | 3.80× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,689.8 | 1,234.3 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| squared length | 16,384 values, packed bool | 826.0 | 217.3 | 3.80× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 9,144.5 | 2,404.5 | 3.80× faster |
| divide: rank 3, column divisor, allocate | 1,000 × 100 × 3, float64 | 298,033.9 | 78,366.0 | 3.80× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 108,904.7 | 28,620.5 | 3.81× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 8,312.0 | 2,184.0 | 3.81× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 639.5 | 168.0 | 3.81× faster |
| 2D vector addition | indexed row, tuple as right operand | 505.1 | 132.6 | 3.81× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 506.7 | 133.1 | 3.81× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,221.5 | 320.5 | 3.81× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,441.4 | 1,164.8 | 3.81× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,719.3 | 712.3 | 3.82× faster |
| divmod | 3 elements | 555.9 | 145.6 | 3.82× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 13,589.1 | 3,555.7 | 3.82× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 1,953.5 | 511.0 | 3.82× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,050.0 | 535.9 | 3.83× faster |
| stack | 1,024 elements | 1,888.7 | 493.7 | 3.83× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 517.4 | 135.2 | 3.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,202.3 | 574.2 | 3.84× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 7,638.1 | 1,990.5 | 3.84× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 737.5 | 192.2 | 3.84× faster |
| integer divide | 3 elements, int64 | 532.8 | 138.8 | 3.84× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 694.5 | 180.9 | 3.84× faster |
| 2D vector subtraction | existing row, tuple as left operand | 424.5 | 110.5 | 3.84× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,680.5 | 437.3 | 3.84× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 526.3 | 136.9 | 3.85× faster |
| linalg.norm | 1,024 elements | 1,226.9 | 318.8 | 3.85× faster |
| squared distance | 1,024 elements | 1,349.5 | 350.5 | 3.85× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 2,014.0 | 522.5 | 3.85× faster |
| Output reuse: divide: rank 2, column divisor, separate | 100,000 × 3, float64 | 309,493.9 | 80,290.0 | 3.85× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 526.7 | 136.6 | 3.86× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,669.7 | 5,880.2 | 3.86× faster |
| 3D vector addition | indexed row, tuple as left operand | 524.4 | 136.0 | 3.86× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,561.0 | 404.8 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,080.0 | 280.0 | 3.86× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,735.1 | 708.8 | 3.86× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 13,624.1 | 3,529.2 | 3.86× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 634.4 | 164.1 | 3.87× faster |
| where | 1,024 elements | 1,134.9 | 293.2 | 3.87× faster |
| rollaxis | 1 × 3 | 521.8 | 134.8 | 3.87× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 3, float64 | 107,140.0 | 27,656.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.87× faster |
| Arguments: full like array fill | 512 × 3, float64 | 2,170.0 | 560.0 | 3.88× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,858.5 | 1,253.8 | 3.88× faster |
| Column-major output: logical not | 99 × 331, float64, transposed | 13,914.3 | 3,589.3 | 3.88× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,298.0 | 592.2 | 3.88× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 522.8 | 134.6 | 3.88× faster |
| 3D vector addition | indexed row, tuple as right operand | 520.5 | 133.9 | 3.89× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,780.0 | 1,230.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 523.5 | 134.6 | 3.89× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,473.2 | 5,776.8 | 3.89× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,926.0 | 495.0 | 3.89× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 111,250.0 | 28,579.0 | 3.89× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,617.2 | 672.3 | 3.89× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 7,657.1 | 1,966.7 | 3.89× faster |
| Arguments: full like dtype | 8 × 3, int64 | 812.5 | 208.5 | 3.90× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,990.0 | 510.0 | 3.90× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,698.7 | 1,203.2 | 3.91× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,601.3 | 1,177.8 | 3.91× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 9,054.5 | 2,317.5 | 3.91× faster |
| squared length | 128 values, stepped bool | 228.7 | 58.5 | 3.91× faster |
| integer operator.matmul | 3 elements, int64 | 457.8 | 117.0 | 3.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,828.5 | 466.4 | 3.92× faster |
| count nonzero | 16,384 values, packed bool | 846.0 | 215.5 | 3.93× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 872.7 | 222.3 | 3.93× faster |
| where | 3 elements | 516.7 | 131.6 | 3.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,726.2 | 439.5 | 3.93× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 632.4 | 160.9 | 3.93× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,332.0 | 846.5 | 3.94× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 4, float64 | 105,408.0 | 26,766.0 | 3.94× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 420,659.8 | 106,800.0 | 3.94× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 543.3 | 137.9 | 3.94× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,713.0 | 942.0 | 3.94× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 632.0 | 160.2 | 3.95× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,050.0 | 1,530.0 | 3.95× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,670.5 | 1,181.0 | 3.95× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 4,068.7 | 1,027.5 | 3.96× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,218.0 | 559.8 | 3.96× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 5,757.3 | 1,453.0 | 3.96× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 1,498.0 | 378.0 | 3.96× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 700.0 | 176.6 | 3.96× faster |
| integer true divide | 3 elements, int64 | 523.1 | 131.8 | 3.97× faster |
| Array method: sum | 3 elements | 365.2 | 92.0 | 3.97× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 681.3 | 171.5 | 3.97× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,947.0 | 490.0 | 3.97× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,339.5 | 840.2 | 3.97× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,210.2 | 555.5 | 3.98× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,988.7 | 750.4 | 3.98× faster |
| Arguments: ones dtype | 8 × 3, int64 | 603.5 | 151.5 | 3.98× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,362.5 | 341.7 | 3.99× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 109,343.5 | 27,405.7 | 3.99× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 110,092.2 | 27,591.0 | 3.99× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 11,314.2 | 2,834.5 | 3.99× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 109,885.0 | 27,504.2 | 4.00× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 417.2 | 104.4 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| Arguments: searchsorted right | 512 elements | 840.0 | 210.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 109,866.2 | 27,458.7 | 4.00× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 735.5 | 183.8 | 4.00× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,518.0 | 379.0 | 4.01× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 109,667.7 | 27,336.7 | 4.01× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 985.2 | 245.5 | 4.01× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 426.1 | 106.0 | 4.02× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 17,033.7 | 4,235.5 | 4.02× faster |
| rollaxis | 16 × 64 | 539.2 | 134.0 | 4.02× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 6, float64 | 154,397.9 | 38,362.0 | 4.02× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,687.0 | 1,164.5 | 4.02× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,059.4 | 510.9 | 4.03× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,008.5 | 250.0 | 4.03× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 2,355.5 | 583.5 | 4.04× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,105.0 | 1,760.0 | 4.04× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,457.2 | 855.0 | 4.04× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 641.4 | 158.6 | 4.04× faster |
| 2D vector addition | existing row, tuple as left operand | 448.8 | 110.8 | 4.05× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 681.2 | 168.0 | 4.06× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,511.0 | 3,325.0 | 4.06× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,120.0 | 1,260.0 | 4.06× faster |
| matmul | 1,024 elements | 883.4 | 217.3 | 4.07× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,105.0 | 1,255.0 | 4.07× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 740.6 | 182.0 | 4.07× faster |
| Arguments: full like shape | 8 × 3, float64 | 808.8 | 198.8 | 4.07× faster |
| full like | 3 elements | 619.5 | 152.0 | 4.08× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,049.2 | 502.7 | 4.08× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,229.2 | 301.5 | 4.08× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D vector subtraction | existing row, tuple as right operand | 428.9 | 105.2 | 4.08× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,850.0 | 453.0 | 4.08× faster |
| 2D vector addition | existing row, tuple as right operand | 429.6 | 105.1 | 4.09× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 2,032.2 | 496.8 | 4.09× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,863.0 | 455.0 | 4.09× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,121.8 | 273.7 | 4.10× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,476.2 | 847.0 | 4.10× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 60,378.2 | 14,697.0 | 4.11× faster |
| hstack | 1,024 elements | 1,406.0 | 342.1 | 4.11× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 850.0 | 4.12× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,237.5 | 2,967.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.13× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 420.2 | 101.8 | 4.13× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 735.9 | 178.1 | 4.13× faster |
| count nonzero | 128 values, packed bool | 202.5 | 49.0 | 4.13× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,741.5 | 1,147.3 | 4.13× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 788.3 | 190.6 | 4.14× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,681.0 | 1,131.7 | 4.14× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,116.7 | 511.7 | 4.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,745.3 | 421.9 | 4.14× faster |
| Output reuse: mean | 512 × 3, float64 | 6,931.7 | 1,673.5 | 4.14× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 790.6 | 190.6 | 4.15× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 735.9 | 177.3 | 4.15× faster |
| 3D vector addition | existing row, tuple as left operand | 462.3 | 111.4 | 4.15× faster |
| repeat | 1,024 elements | 1,913.5 | 461.0 | 4.15× faster |
| 3D vector subtraction | existing row, tuple as left operand | 440.8 | 106.1 | 4.15× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,587.5 | 622.5 | 4.16× faster |
| interp.unordered | 3 elements | 610.0 | 146.7 | 4.16× faster |
| zeros like: dtype=bool | 8 elements | 790.0 | 190.0 | 4.16× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 809.2 | 194.5 | 4.16× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 754.7 | 181.3 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,750.0 | 900.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,347.3 | 563.3 | 4.17× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,905.0 | 1,176.5 | 4.17× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 444.7 | 106.6 | 4.17× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 906.5 | 217.2 | 4.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,150.0 | 4.17× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 734.8 | 175.8 | 4.18× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 1,689.0 | 404.0 | 4.18× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,689.0 | 404.0 | 4.18× faster |
| interp | 3 elements | 703.8 | 168.3 | 4.18× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,721.2 | 1,128.0 | 4.19× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 729.3 | 174.2 | 4.19× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 25,750.0 | 6,150.0 | 4.19× faster |
| Arguments: ones like shape | 8 × 3, float64 | 820.7 | 196.0 | 4.19× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 27,020.2 | 6,451.7 | 4.19× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 25,775.0 | 6,150.0 | 4.19× faster |
| 3D vector subtraction | existing row, tuple as right operand | 444.8 | 106.0 | 4.19× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 222,520.0 | 53,000.0 | 4.20× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,410.0 | 1,050.0 | 4.20× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 8,316.0 | 1,980.0 | 4.20× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,471,739.6 | 350,380.0 | 4.20× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,691.0 | 402.0 | 4.21× faster |
| integer operator.true divide | 3 elements, int64 | 534.8 | 127.1 | 4.21× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,918.8 | 1,168.7 | 4.21× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 447.8 | 106.3 | 4.21× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 184.4 | 43.7 | 4.21× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,855.0 | 440.0 | 4.22× faster |
| 3D vector addition | existing row, tuple as right operand | 447.3 | 106.0 | 4.22× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| arange: float dtype | 10,000 elements | 3,749.5 | 887.3 | 4.23× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 3,016,139.4 | 713,480.0 | 4.23× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 901.0 | 213.0 | 4.23× faster |
| radians | 1,024 elements | 1,210.6 | 286.2 | 4.23× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,929.0 | 1,165.0 | 4.23× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,477.5 | 1,057.5 | 4.23× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 8,755.5 | 2,067.0 | 4.24× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,412.9 | 568.7 | 4.24× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,606.7 | 1,085.0 | 4.25× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 185.9 | 43.7 | 4.25× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,447.5 | 811.0 | 4.25× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,579.5 | 606.3 | 4.25× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 105,369.5 | 24,761.0 | 4.26× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,342.6 | 550.0 | 4.26× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,191.4 | 749.2 | 4.26× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 742.6 | 174.2 | 4.26× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 1,722.0 | 404.0 | 4.26× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,363.7 | 1,022.5 | 4.27× faster |
| rad2deg | 1,024 elements | 1,265.8 | 296.4 | 4.27× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 26,228.0 | 6,140.0 | 4.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,700.0 | 1,100.0 | 4.27× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,582.0 | 5,281.8 | 4.28× faster |
| Output reuse: amax | 512 × 3, float64 | 8,464.7 | 1,979.7 | 4.28× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 3,507.0 | 819.7 | 4.28× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 4,425.0 | 1,033.5 | 4.28× faster |
| operator.matmul | 3 elements | 439.2 | 102.5 | 4.29× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 50,616.5 | 11,808.0 | 4.29× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 8,922.0 | 2,080.0 | 4.29× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 4,441.5 | 1,035.0 | 4.29× faster |
| Output reuse: round | 512 × 3, float64 | 887.2 | 206.7 | 4.29× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,320.3 | 540.6 | 4.29× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,321.5 | 773.8 | 4.29× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 3,022,959.4 | 703,540.0 | 4.30× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,850.0 | 430.0 | 4.30× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,514,639.4 | 351,659.8 | 4.31× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 747.3 | 173.4 | 4.31× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 747.7 | 173.4 | 4.31× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,314.5 | 536.7 | 4.31× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 211,499.8 | 49,000.0 | 4.32× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.4 | 544.5 | 4.32× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,887.0 | 436.0 | 4.33× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 50,350.0 | 11,627.5 | 4.33× faster |
| degrees | 1,024 elements | 1,218.4 | 281.3 | 4.33× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 2, float64 | 91,108.0 | 21,028.0 | 4.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 182.8 | 42.2 | 4.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 755.5 | 174.2 | 4.34× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,558.2 | 589.8 | 4.34× faster |
| array | 1,024 elements | 19,537.0 | 4,503.1 | 4.34× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,913.0 | 1,131.7 | 4.34× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 2,011.3 | 463.2 | 4.34× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 457.9 | 105.4 | 4.34× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 457.1 | 105.2 | 4.35× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,252.0 | 518.0 | 4.35× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 4,507.0 | 1,036.0 | 4.35× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 4,507.0 | 1,036.0 | 4.35× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 4,490.0 | 1,032.0 | 4.35× faster |
| Arguments: searchsorted right | 8 elements | 729.0 | 167.5 | 4.35× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,413.7 | 554.3 | 4.35× faster |
| integer true divide | 1,024 elements, int64 | 1,333.6 | 306.2 | 4.36× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 190.6 | 43.7 | 4.36× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,756.1 | 631.6 | 4.36× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 19,037.5 | 4,362.5 | 4.36× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 26,737.4 | 6,125.0 | 4.37× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,559.5 | 356.5 | 4.37× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,740.4 | 626.3 | 4.38× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 26,750.0 | 6,112.5 | 4.38× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 108,952.2 | 24,894.2 | 4.38× faster |
| Output reuse: divide: rank 2, column divisor, left | 2,048 × 3, float64 | 6,128.0 | 1,400.0 | 4.38× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,680.0 | 840.0 | 4.38× faster |
| cumsum | 1,024 elements | 4,492.0 | 1,025.2 | 4.38× faster |
| indices | 32 × 32 | 2,417.3 | 551.5 | 4.38× faster |
| flatnonzero | 3 elements | 757.3 | 172.8 | 4.38× faster |
| full | 3 elements | 504.2 | 115.0 | 4.38× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,592.2 | 819.2 | 4.38× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,912.0 | 436.0 | 4.39× faster |
| Output reuse: greater equal | 8 × 3, float64 | 353.3 | 80.5 | 4.39× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,550.0 | 1,036.7 | 4.39× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,913.0 | 435.0 | 4.40× faster |
| linalg.det | 32 × 32 | 6,783.1 | 1,541.7 | 4.40× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 2,032.7 | 462.0 | 4.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| in-place mod | 1,024 elements | 2,200.0 | 500.0 | 4.40× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 185.9 | 42.2 | 4.41× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,921.0 | 435.0 | 4.42× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,068.0 | 241.2 | 4.43× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 323.3 | 73.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,223.7 | 727.8 | 4.43× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 19,162.5 | 4,325.0 | 4.43× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 8,768.5 | 1,979.0 | 4.43× faster |
| Array protocol: iter | 1,024 int64 elements | 22,057.0 | 4,975.5 | 4.43× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 500,400.0 | 112,659.8 | 4.44× faster |
| deg2rad | 1,024 elements | 1,273.8 | 286.6 | 4.44× faster |
| broadcast shapes | 1,024 elements | 930.2 | 209.3 | 4.45× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,391.0 | 987.5 | 4.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,076.2 | 691.4 | 4.45× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 25,996.5 | 5,842.0 | 4.45× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,750.0 | 6,235.0 | 4.45× faster |
| zeros like: dtype=int | 512 elements | 980.0 | 220.0 | 4.45× faster |
| Output reuse: not equal | 8 × 3, float64 | 352.0 | 79.0 | 4.46× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,388.0 | 984.7 | 4.46× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 4,636.5 | 1,040.5 | 4.46× faster |
| Output reuse: equal | 8 × 3, float64 | 353.5 | 79.2 | 4.46× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,235.4 | 276.9 | 4.46× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,236.8 | 725.0 | 4.46× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,082.5 | 242.3 | 4.47× faster |
| broadcast shapes | 3 elements | 936.8 | 209.5 | 4.47× faster |
| Output reuse: greater | 8 × 3, float64 | 352.2 | 78.8 | 4.47× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,754.2 | 1,062.8 | 4.47× faster |
| Output reuse: less | 8 × 3, float64 | 355.7 | 79.5 | 4.47× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,327.7 | 743.5 | 4.48× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,428.0 | 988.0 | 4.48× faster |
| vecdot | 1,024 elements | 859.3 | 191.2 | 4.49× faster |
| Output reuse: less equal | 8 × 3, float64 | 354.3 | 78.7 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,249.5 | 500.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 466.2 | 103.4 | 4.51× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,120.0 | 470.0 | 4.51× faster |
| zeros like: dtype=bool | 512 elements | 860.0 | 190.0 | 4.53× faster |
| clip | 1,024 elements | 1,688.8 | 372.9 | 4.53× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 53,932.7 | 11,887.5 | 4.54× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,426.5 | 753.8 | 4.55× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 108,702.0 | 23,881.0 | 4.55× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,368.0 | 959.3 | 4.55× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,294.7 | 722.7 | 4.56× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 133,838.7 | 29,348.0 | 4.56× faster |
| Contour: flatnonzero sparse | 2,048 elements | 1,072.2 | 235.1 | 4.56× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 1,777.0 | 389.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| zeros like: dtype=float | 8 elements | 800.0 | 175.0 | 4.57× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,783.0 | 390.0 | 4.57× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 133,271.7 | 29,120.5 | 4.58× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,785.0 | 390.0 | 4.58× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 35,259.5 | 7,702.5 | 4.58× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 1,801.0 | 393.0 | 4.58× faster |
| determinant | 32 × 32 | 6,832.8 | 1,490.7 | 4.58× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,359.8 | 2,475.4 | 4.59× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,825.8 | 833.6 | 4.59× faster |
| integer divide | 1,024 elements, int64 | 1,368.0 | 298.0 | 4.59× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,422.3 | 2,487.9 | 4.59× faster |
| distance | 1,024 elements | 1,804.7 | 392.8 | 4.59× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,890.6 | 628.9 | 4.60× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,600.0 | 1,000.0 | 4.60× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 385.3 | 83.8 | 4.60× faster |
| around | 1,024 elements | 947.7 | 206.0 | 4.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,709.0 | 806.0 | 4.60× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,895.7 | 628.9 | 4.60× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,052.7 | 1,097.3 | 4.60× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,136.2 | 679.8 | 4.61× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,370.0 | 730.2 | 4.61× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 35,294.0 | 7,627.5 | 4.63× faster |
| zeros like: dtype=float | 512 elements | 950.0 | 205.0 | 4.63× faster |
| Output reuse: divide: rank 3, column divisor, left | 1,000 × 100 × 3, float64 | 297,941.9 | 64,234.0 | 4.64× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 2, float64 | 95,370.0 | 20,548.0 | 4.64× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,116.8 | 456.0 | 4.64× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 109,761.7 | 23,627.0 | 4.65× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,650.0 | 1,000.0 | 4.65× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,059.8 | 442.7 | 4.65× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,589.5 | 2,488.3 | 4.66× faster |
| argsort | 64 × 64, bool, strided axis 0 | 26,533.8 | 5,693.5 | 4.66× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,600.0 | 1,200.0 | 4.67× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,985.0 | 6,210.0 | 4.67× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,190.2 | 683.2 | 4.67× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 3, float64 | 104,502.0 | 22,370.0 | 4.67× faster |
| repeat | 3 elements | 641.5 | 137.2 | 4.67× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 1,554.0 | 332.0 | 4.68× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,071,799.6 | 228,660.0 | 4.69× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,750.0 | 800.0 | 4.69× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,750.0 | 800.0 | 4.69× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,700.0 | 1,000.0 | 4.70× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,779.3 | 803.9 | 4.70× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,773.0 | 802.3 | 4.70× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,120.2 | 663.5 | 4.70× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,646.5 | 775.4 | 4.70× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 882.0 | 187.5 | 4.70× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,715.0 | 364.0 | 4.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 880.1 | 186.7 | 4.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,256.5 | 689.3 | 4.72× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 403.0 | 85.3 | 4.73× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,579.0 | 334.0 | 4.73× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,887.0 | 399.0 | 4.73× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 55,500.0 | 11,733.3 | 4.73× faster |
| all | 1,024 elements | 1,410.8 | 298.1 | 4.73× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 25,875.0 | 5,462.5 | 4.74× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 1,729.0 | 365.0 | 4.74× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,341.8 | 704.8 | 4.74× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,904.0 | 401.0 | 4.75× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 302,637.8 | 63,731.5 | 4.75× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,875.0 | 5,870.0 | 4.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,805.0 | 380.0 | 4.75× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 109,624.7 | 23,058.5 | 4.75× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 55,633.3 | 11,700.0 | 4.75× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 301,108.1 | 63,305.0 | 4.76× faster |
| zeros like: dtype=int | 8 elements | 810.0 | 170.0 | 4.76× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 134,329.0 | 28,178.5 | 4.77× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 193.8 | 40.6 | 4.77× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 109,743.0 | 23,000.2 | 4.77× faster |
| 2D vector dot product | pre-existing rows | 365.9 | 76.7 | 4.77× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,594.2 | 5,572.5 | 4.77× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,250.0 | 1,100.0 | 4.77× faster |
| Output reuse: stack | 8 × 3, float64 | 1,570.0 | 328.5 | 4.78× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,351.3 | 700.7 | 4.78× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,357.8 | 493.0 | 4.78× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 25,837.5 | 5,400.0 | 4.78× faster |
| hypot | 1,024 elements | 4,444.4 | 928.7 | 4.79× faster |
| operator.matmul | 1,024 elements | 876.5 | 182.7 | 4.80× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,140.5 | 654.2 | 4.80× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 48,923.5 | 10,190.2 | 4.80× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 110,141.2 | 22,933.3 | 4.80× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,394.1 | 498.4 | 4.80× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,481.6 | 515.6 | 4.81× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 3,945.0 | 819.5 | 4.81× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 134,448.0 | 27,928.2 | 4.81× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,709.0 | 354.7 | 4.82× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,056.6 | 1,049.2 | 4.82× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,615.0 | 6,140.0 | 4.82× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 759.3 | 157.3 | 4.83× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,690.0 | 350.0 | 4.83× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 208,041.4 | 43,042.2 | 4.83× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,357.1 | 280.6 | 4.84× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,361.5 | 900.3 | 4.84× faster |
| stack | 3 elements | 1,316.5 | 271.7 | 4.85× faster |
| unique: return index | 512 elements | 8,680.0 | 1,790.0 | 4.85× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,155.2 | 650.5 | 4.85× faster |
| 2D vector cross product | pre-existing rows | 352.8 | 72.7 | 4.86× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 747.7 | 153.9 | 4.86× faster |
| Output reuse: radians | 512 × 3, float64 | 1,706.7 | 351.0 | 4.86× faster |
| Output reuse: prod | 512 × 3, float64 | 4,291.7 | 882.5 | 4.86× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,349.0 | 894.0 | 4.86× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 800.0 | 4.87× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.87× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 800.0 | 4.87× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,333.5 | 683.7 | 4.88× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,472.7 | 507.0 | 4.88× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,256.6 | 667.2 | 4.88× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 5,035.0 | 1,030.0 | 4.89× faster |
| ptp | 1,024 elements | 1,688.8 | 344.8 | 4.90× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 699.0 | 142.5 | 4.91× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,080.0 | 220.0 | 4.91× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,671.0 | 340.0 | 4.91× faster |
| argwhere | 1,024 elements | 3,810.9 | 775.1 | 4.92× faster |
| Arguments: index range | 8 × 3, float64 | 1,406.2 | 286.0 | 4.92× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 795.3 | 161.7 | 4.92× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 9,315.0 | 1,890.0 | 4.93× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,682.0 | 341.2 | 4.93× faster |
| Output reuse: divide: rank 2, column divisor, left | 100,000 × 3, float64 | 292,525.9 | 59,348.0 | 4.93× faster |
| meshgrid | two 32-element vectors | 9,233.3 | 1,872.2 | 4.93× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 112,222.5 | 22,729.8 | 4.94× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 115,420.0 | 23,360.8 | 4.94× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,894.5 | 585.7 | 4.94× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,676.5 | 339.3 | 4.94× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,150.3 | 637.3 | 4.94× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,382.0 | 2,502.7 | 4.95× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,150.2 | 838.3 | 4.95× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 435.0 | 87.5 | 4.97× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,353.5 | 673.8 | 4.98× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,200.0 | 2,250.0 | 4.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,605.2 | 724.0 | 4.98× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 25,837.5 | 5,187.5 | 4.98× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,201.8 | 642.5 | 4.98× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 13,682.0 | 2,740.5 | 4.99× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 297,135.8 | 59,500.5 | 4.99× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,413.5 | 283.0 | 4.99× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,692.8 | 338.7 | 5.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 900.0 | 5.00× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 403.8 | 80.8 | 5.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 900.0 | 5.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,660.9 | 732.0 | 5.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,626.0 | 724.8 | 5.00× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,460.0 | 691.3 | 5.01× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 112,683.5 | 22,482.5 | 5.01× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,313.0 | 660.3 | 5.02× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,362.8 | 670.0 | 5.02× faster |
| broadcast to | 1,024 elements | 1,630.5 | 324.7 | 5.02× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 167,972.5 | 33,444.3 | 5.02× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 407.0 | 81.0 | 5.02× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,370.0 | 670.3 | 5.03× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,020.0 | 600.0 | 5.03× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 347.5 | 69.0 | 5.04× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,100.0 | 2,200.0 | 5.05× faster |
| 3D vector dot product | pre-existing rows | 377.8 | 74.8 | 5.05× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,175.5 | 628.2 | 5.05× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 26,036.6 | 5,150.8 | 5.05× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 1,970.5 | 389.7 | 5.06× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,525.3 | 696.7 | 5.06× faster |
| Output reuse: argmax | 8 × 3, float64 | 704.3 | 139.0 | 5.07× faster |
| round | 1,024 elements | 905.2 | 178.6 | 5.07× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 25,862.5 | 5,100.0 | 5.07× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,910.5 | 771.1 | 5.07× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,773.3 | 1,529.5 | 5.08× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,600.0 | 1,100.0 | 5.09× faster |
| broadcast to | 3 elements | 1,655.0 | 325.0 | 5.09× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 33,242.7 | 6,526.7 | 5.09× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 114,442.0 | 22,467.3 | 5.09× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,324.5 | 652.5 | 5.10× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 9,268.0 | 1,816.8 | 5.10× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,368.0 | 464.1 | 5.10× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 295,776.1 | 57,955.7 | 5.10× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 20,803.5 | 4,074.5 | 5.11× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,240.0 | 634.5 | 5.11× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 900.0 | 5.11× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,851.0 | 362.0 | 5.11× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,172.0 | 620.3 | 5.11× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,267.5 | 638.2 | 5.12× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 112,783.3 | 22,027.8 | 5.12× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,226.3 | 1,215.8 | 5.12× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,679.3 | 523.0 | 5.12× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,357.8 | 655.5 | 5.12× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,368.8 | 1,047.3 | 5.13× faster |
| Output reuse: argmin | 8 × 3, float64 | 718.5 | 140.0 | 5.13× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 103,208.5 | 20,089.7 | 5.14× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,863.0 | 362.0 | 5.15× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,387.1 | 1,046.1 | 5.15× faster |
| interp | 1,024 elements | 3,540.3 | 687.3 | 5.15× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 118,566.0 | 23,007.8 | 5.15× faster |
| Arguments: allclose atol | 512 × 3, float64 | 12,685.0 | 2,460.0 | 5.16× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 196,456.6 | 38,072.5 | 5.16× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 114,389.8 | 22,164.3 | 5.16× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,016.4 | 584.4 | 5.16× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 12,700.0 | 2,460.0 | 5.16× faster |
| inner | 1,024 elements | 932.0 | 180.5 | 5.16× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 6,128.0 | 1,184.8 | 5.17× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 769.5 | 148.8 | 5.17× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,400.0 | 850.0 | 5.18× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 1,100.0 | 5.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,399.8 | 848.8 | 5.18× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,279.8 | 1,211.3 | 5.18× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,310.0 | 445.0 | 5.19× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,659.2 | 704.0 | 5.20× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 102,684.0 | 19,721.7 | 5.21× faster |
| moveaxis | 16 × 64 | 2,071.5 | 397.7 | 5.21× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,939.1 | 564.1 | 5.21× faster |
| inner | 3 elements | 488.5 | 93.7 | 5.21× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 318.0 | 60.9 | 5.22× faster |
| moveaxis | 1 × 3 | 2,085.3 | 398.8 | 5.23× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 318.8 | 60.9 | 5.23× faster |
| bincount | 1,024 elements | 1,264.0 | 241.5 | 5.23× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 826.2 | 157.8 | 5.24× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,345.7 | 257.0 | 5.24× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,935.0 | 560.0 | 5.24× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 241,550.0 | 46,071.8 | 5.24× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,122.7 | 595.5 | 5.24× faster |
| prod | 1,024 elements | 2,252.2 | 428.7 | 5.25× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 10,855.5 | 2,065.0 | 5.26× faster |
| dot | 1,024 elements | 834.9 | 158.6 | 5.26× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 352,019.8 | 66,880.0 | 5.26× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 504,960.0 | 95,920.0 | 5.26× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 25,475.0 | 4,837.5 | 5.27× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 290,867.6 | 55,200.0 | 5.27× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,950.0 | 370.0 | 5.27× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 25,487.5 | 4,825.0 | 5.28× faster |
| 3D vector squared length | pre-existing rows | 392.9 | 74.4 | 5.28× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,457.4 | 275.8 | 5.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,775.0 | 1,281.8 | 5.29× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,136.7 | 592.6 | 5.29× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 354,119.8 | 66,860.0 | 5.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,495.3 | 471.1 | 5.30× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,682.5 | 883.2 | 5.30× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 194,927.9 | 36,725.7 | 5.31× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,673.3 | 878.5 | 5.32× faster |
| Array method: mean | 1,024 elements | 1,603.0 | 301.2 | 5.32× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,699.7 | 882.8 | 5.32× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,880.0 | 1,104.3 | 5.32× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 2,937.9 | 551.6 | 5.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 741.0 | 139.1 | 5.33× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,698.7 | 880.0 | 5.34× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,820.0 | 340.0 | 5.35× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,311.7 | 244.5 | 5.36× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,067.2 | 571.5 | 5.37× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,254.8 | 605.8 | 5.37× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 294,411.7 | 54,785.7 | 5.37× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 5,057.9 | 940.4 | 5.38× faster |
| Arguments: isclose atol | 512 × 3, float64 | 11,410.0 | 2,120.0 | 5.38× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 295,406.6 | 54,774.3 | 5.39× faster |
| linspace: dtype=int64 | 512 samples | 3,995.0 | 740.0 | 5.40× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 576 × 3 | 5,373.7 | 994.7 | 5.40× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 299,843.1 | 55,440.3 | 5.41× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 277,879.1 | 51,344.5 | 5.41× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 291,018.4 | 53,759.5 | 5.41× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,317.6 | 243.4 | 5.41× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 344,120.0 | 63,540.0 | 5.42× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,187.0 | 1,142.0 | 5.42× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 5,098.2 | 940.4 | 5.42× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,158.7 | 767.0 | 5.42× faster |
| Output reuse: right shift | 8 × 3, int64 | 404.0 | 74.5 | 5.42× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,898.0 | 1,087.5 | 5.42× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 11,455.0 | 2,110.0 | 5.43× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 293,622.1 | 54,027.0 | 5.43× faster |
| Output reuse: left shift | 8 × 3, int64 | 406.3 | 74.8 | 5.43× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 16,740.0 | 3,080.0 | 5.44× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 900.0 | 5.44× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 900.0 | 5.44× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,180.0 | 400.0 | 5.45× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 300,674.7 | 55,143.2 | 5.45× faster |
| dot | 3 elements | 403.9 | 74.0 | 5.46× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,807.4 | 514.1 | 5.46× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,237.5 | 592.8 | 5.46× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 272,741.4 | 49,909.7 | 5.46× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,160.0 | 395.0 | 5.47× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 305,686.6 | 55,898.0 | 5.47× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 295,780.1 | 54,037.5 | 5.47× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,365.0 | 1,162.7 | 5.47× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 2,010.7 | 366.5 | 5.49× faster |
| Arguments: split axis | 512 × 3, float64 | 4,500.0 | 820.0 | 5.49× faster |
| array split | 1,024 elements | 4,445.0 | 808.2 | 5.50× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 206,585.2 | 37,498.7 | 5.51× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 576 × 3 | 5,122.8 | 929.8 | 5.51× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 301,856.7 | 54,746.5 | 5.51× faster |
| nonzero | 1,024 elements | 2,367.0 | 428.5 | 5.52× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,509.7 | 1,721.5 | 5.52× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,819.3 | 1,051.2 | 5.54× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 301,342.1 | 54,320.8 | 5.55× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 35,040.0 | 6,310.5 | 5.55× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,527.3 | 274.2 | 5.57× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| squared length | 1,024 elements | 867.6 | 155.6 | 5.58× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 354,619.8 | 63,480.0 | 5.59× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,599.2 | 286.3 | 5.59× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,670.3 | 477.7 | 5.59× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 33,143.5 | 5,927.0 | 5.59× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,677.2 | 1,193.5 | 5.59× faster |
| diagflat | 32 elements | 2,624.7 | 468.7 | 5.60× faster |
| mean: empty rows | 576 elements | 4,560.7 | 813.5 | 5.61× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,428.5 | 254.7 | 5.61× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 1,922,979.2 | 341,800.0 | 5.63× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,008,498.8 | 712,379.8 | 5.63× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 6,816.8 | 1,209.5 | 5.64× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,997.0 | 354.0 | 5.64× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 870.3 | 153.9 | 5.65× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,496.5 | 441.4 | 5.66× faster |
| split | 1,024 elements | 4,996.7 | 883.2 | 5.66× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 304,253.5 | 53,774.7 | 5.66× faster |
| Arguments: split axis | 8 × 3, float64 | 4,441.7 | 783.0 | 5.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,346.5 | 236.7 | 5.69× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,952.2 | 694.7 | 5.69× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 3,863.5 | 679.0 | 5.69× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 3,867.5 | 679.5 | 5.69× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,682.0 | 295.3 | 5.70× faster |
| 2D vector squared length | pre-existing rows | 399.5 | 70.1 | 5.70× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,046.5 | 1,587.1 | 5.70× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 877.3 | 153.9 | 5.70× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 10,338.0 | 1,812.3 | 5.70× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,343.5 | 585.8 | 5.71× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 3,879.5 | 679.0 | 5.71× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 8,000.0 | 1,400.0 | 5.71× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,830.0 | 320.0 | 5.72× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,830.0 | 320.0 | 5.72× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 26,387.5 | 4,612.5 | 5.72× faster |
| ravel multi index | 1,024 elements | 3,734.0 | 652.5 | 5.72× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,194,279.2 | 383,019.8 | 5.73× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,731.7 | 999.8 | 5.73× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 2, float64 | 90,464.0 | 15,768.0 | 5.74× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,470.0 | 430.0 | 5.74× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,070.0 | 360.0 | 5.75× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,080.7 | 709.2 | 5.75× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 6,226.2 | 1,081.3 | 5.76× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,107,199.6 | 192,220.0 | 5.76× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 3,913.0 | 679.0 | 5.76× faster |
| Array method: mean | 3 elements | 1,427.2 | 247.3 | 5.77× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,752.5 | 1,169.5 | 5.77× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,689.3 | 292.5 | 5.78× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,133.7 | 542.5 | 5.78× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,212.2 | 555.8 | 5.78× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 279,048.8 | 48,265.0 | 5.78× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,170,399.6 | 202,320.0 | 5.78× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,161.5 | 546.3 | 5.79× faster |
| isneginf | 1,024 elements | 1,219.5 | 210.3 | 5.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,527.0 | 435.2 | 5.81× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 27,012.5 | 4,650.0 | 5.81× faster |
| linspace: dtype=bool | 512 samples | 3,660.0 | 630.0 | 5.81× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 886.3 | 152.3 | 5.82× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 886.3 | 152.3 | 5.82× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,275.0 | 390.0 | 5.83× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 5,059.6 | 866.7 | 5.84× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,544.7 | 607.0 | 5.84× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,547.0 | 605.7 | 5.86× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,142.5 | 536.5 | 5.86× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 372,680.0 | 63,620.0 | 5.86× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 5,087.7 | 868.4 | 5.86× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,141.7 | 536.0 | 5.86× faster |
| coplanar: integer points | 10,000 elements | 76,487.0 | 13,037.0 | 5.87× faster |
| meshgrid | two 3-element vectors | 7,355.5 | 1,253.0 | 5.87× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,750.3 | 979.5 | 5.87× faster |
| array split | 3 elements | 3,884.2 | 659.5 | 5.89× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,065.0 | 690.0 | 5.89× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 10,202.0 | 1,731.0 | 5.89× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 65,677.0 | 11,142.0 | 5.89× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,699.0 | 627.2 | 5.90× faster |
| Arguments: flip axis | 512 × 3, float64 | 1,180.0 | 200.0 | 5.90× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,224.5 | 545.2 | 5.91× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,165.0 | 535.0 | 5.92× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 209,960.0 | 35,400.0 | 5.93× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 343.0 | 57.8 | 5.93× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,148.7 | 530.5 | 5.94× faster |
| split | 3 elements | 4,475.0 | 753.3 | 5.94× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,820.0 | 306.2 | 5.94× faster |
| Output reuse: stack | 512 × 3, float64 | 4,701.2 | 790.5 | 5.95× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 275,019.1 | 46,214.8 | 5.95× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,260.5 | 546.8 | 5.96× faster |
| around | 3 elements | 719.3 | 120.5 | 5.97× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 350.0 | 58.6 | 5.97× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,330.0 | 390.0 | 5.97× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 38,046.0 | 6,367.5 | 5.98× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,164.5 | 529.5 | 5.98× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 275,060.6 | 46,013.2 | 5.98× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,455.1 | 243.4 | 5.98× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,331,299.4 | 389,339.8 | 5.99× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 38,346.5 | 6,401.5 | 5.99× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 7,171.0 | 1,195.5 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,080.0 | 180.0 | 6.00× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 210,839.8 | 35,080.0 | 6.01× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,647.5 | 772.0 | 6.02× faster |
| Arguments: unique options | 512 elements | 16,875.0 | 2,800.0 | 6.03× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 19,846.0 | 3,290.0 | 6.03× faster |
| flatnonzero | 1,024 elements | 2,677.2 | 443.3 | 6.04× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,684.5 | 774.0 | 6.05× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 350.0 | 57.8 | 6.05× faster |
| Array protocol: contains | 1,024 int64 elements | 1,233.2 | 203.7 | 6.06× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 277,174.0 | 45,755.0 | 6.06× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 19,928.5 | 3,289.5 | 6.06× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,311.8 | 546.2 | 6.06× faster |
| outer | 3 elements | 1,100.2 | 181.3 | 6.07× faster |
| squared length | 3 elements | 428.8 | 70.6 | 6.07× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,453.7 | 568.5 | 6.08× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 6,293.5 | 1,035.2 | 6.08× faster |
| isclose | 1,024 elements | 10,607.0 | 1,744.7 | 6.08× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 29,299.5 | 4,816.0 | 6.08× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 1,000.0 | 6.10× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,050.0 | 500.0 | 6.10× faster |
| Arguments: stack axis | 512 × 3, float64 | 4,035.0 | 660.0 | 6.11× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,615.0 | 427.5 | 6.12× faster |
| Output reuse: take | 512 × 3, float64 | 2,057.2 | 336.2 | 6.12× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,278.3 | 535.2 | 6.12× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 281,368.5 | 45,922.0 | 6.13× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,145.0 | 350.0 | 6.13× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 276,498.0 | 45,111.3 | 6.13× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,452.8 | 562.8 | 6.14× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 11,854.9 | 1,932.2 | 6.14× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 281,230.0 | 45,816.3 | 6.14× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,369.7 | 709.2 | 6.16× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 279,783.4 | 45,373.0 | 6.17× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,330.0 | 540.0 | 6.17× faster |
| amax | 1,024 elements | 1,076.0 | 174.5 | 6.17× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 8,157.0 | 1,321.8 | 6.17× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 217,980.0 | 35,320.0 | 6.17× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,156.0 | 672.7 | 6.18× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,450.5 | 556.7 | 6.20× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,200.0 | 1,000.0 | 6.20× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,399.5 | 548.2 | 6.20× faster |
| take | 3 elements | 701.0 | 113.0 | 6.20× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,949.9 | 1,120.0 | 6.21× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,882.2 | 625.0 | 6.21× faster |
| argmin | 1,024 elements | 1,075.3 | 173.0 | 6.22× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,295.5 | 208.0 | 6.23× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,026.7 | 646.0 | 6.23× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 273,486.5 | 43,867.2 | 6.23× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,085.0 | 2,740.0 | 6.24× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 867.2 | 139.1 | 6.24× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,428.8 | 709.7 | 6.24× faster |
| random.uniform | 3 elements | 1,137.8 | 182.3 | 6.24× faster |
| zeros like | 1,024 elements | 945.1 | 151.3 | 6.25× faster |
| sort | 64 × 64, bool, strided axis 0 | 24,973.3 | 3,995.8 | 6.25× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 7,806.0 | 1,246.5 | 6.26× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 7,386.5 | 1,179.5 | 6.26× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,341.8 | 214.1 | 6.27× faster |
| amin | 1,024 elements | 1,092.2 | 174.1 | 6.27× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 353.1 | 56.3 | 6.28× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,606.7 | 733.0 | 6.28× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,681.2 | 902.7 | 6.29× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,720.0 | 430.0 | 6.33× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 1,585.0 | 250.5 | 6.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,497.3 | 393.7 | 6.34× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 277,866.5 | 43,760.0 | 6.35× faster |
| ones | 3 elements | 536.2 | 84.4 | 6.36× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,124.3 | 646.0 | 6.38× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,966.7 | 463.0 | 6.41× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 52,805.2 | 8,238.7 | 6.41× faster |
| linspace: endpoint=False | 512 samples | 2,885.0 | 450.0 | 6.41× faster |
| expand dims | 1,024 elements | 1,237.5 | 193.0 | 6.41× faster |
| Output reuse: amin | 512 × 3, float64 | 8,590.0 | 1,339.5 | 6.41× faster |
| expand dims | 3 elements | 1,212.5 | 189.0 | 6.42× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,850.0 | 600.0 | 6.42× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 938.7 | 146.1 | 6.43× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 2,506.5 | 389.7 | 6.43× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 2,125.0 | 329.0 | 6.46× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 5,080.7 | 784.2 | 6.48× faster |
| linspace: retstep=True | 512 samples | 3,110.0 | 480.0 | 6.48× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 383,177.8 | 59,118.0 | 6.48× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,385.0 | 830.0 | 6.49× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 600.0 | 6.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 281,929.8 | 43,223.5 | 6.52× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 8,480.0 | 1,300.0 | 6.52× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,747.5 | 573.7 | 6.53× faster |
| hstack | 3 elements | 942.5 | 144.2 | 6.54× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,208.6 | 490.6 | 6.54× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 281,268.7 | 42,971.5 | 6.55× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 5,091.2 | 775.4 | 6.57× faster |
| diagflat | 3 elements | 2,330.2 | 354.8 | 6.57× faster |
| searchsorted | 3 elements | 676.7 | 103.0 | 6.57× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,946.0 | 600.5 | 6.57× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 8,124.0 | 1,236.0 | 6.57× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 275,231.7 | 41,866.5 | 6.57× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,250.0 | 1,100.0 | 6.59× faster |
| ones like | 3 elements | 767.0 | 116.2 | 6.60× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,395.0 | 1,120.0 | 6.60× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,335.0 | 1,110.0 | 6.61× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 380,936.7 | 57,573.0 | 6.62× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,300.0 | 1,100.0 | 6.64× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 380,795.7 | 57,315.8 | 6.64× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,320.2 | 498.2 | 6.66× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 281,190.2 | 42,180.2 | 6.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,280.5 | 491.8 | 6.67× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 288,138.3 | 43,083.2 | 6.69× faster |
| argsort | 3 elements, non-monotonic | 895.3 | 133.7 | 6.69× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,382.5 | 654.2 | 6.70× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,755.0 | 2,350.0 | 6.70× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,178.2 | 473.3 | 6.72× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 384,118.3 | 57,175.0 | 6.72× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,648.3 | 244.7 | 6.73× faster |
| Output reuse: nansum | 512 × 3, float64 | 8,015.2 | 1,189.0 | 6.74× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,667.3 | 543.2 | 6.75× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,173.7 | 469.0 | 6.77× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 413,363.5 | 61,082.3 | 6.77× faster |
| logical and: int64 / int scalar first | 10,000 elements | 7,933.0 | 1,172.2 | 6.77× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 416,047.2 | 61,282.0 | 6.79× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 8,226.0 | 1,211.5 | 6.79× faster |
| Arguments: flip axis | 8 × 3, float64 | 1,134.3 | 167.0 | 6.79× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,659.2 | 244.2 | 6.79× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,162.8 | 612.5 | 6.80× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,360.0 | 200.0 | 6.80× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,657.2 | 242.5 | 6.83× faster |
| Output reuse: var | 512 × 3, float64 | 16,522.0 | 2,412.2 | 6.85× faster |
| argmax | 3 elements | 772.3 | 112.7 | 6.85× faster |
| Contour: bound column add | 40 × 2, float64 | 325.5 | 47.5 | 6.85× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,157.4 | 1,334.8 | 6.86× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,614.0 | 525.3 | 6.88× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,797.2 | 840.8 | 6.90× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 8,238.7 | 1,190.5 | 6.92× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 21,340.0 | 3,080.0 | 6.93× faster |
| Array method: all | 3 elements | 608.5 | 87.7 | 6.93× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,950.0 | 1,000.0 | 6.95× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,650.0 | 1,100.0 | 6.95× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 5,271.9 | 756.1 | 6.97× faster |
| Output reuse: std | 512 × 3, float64 | 16,991.0 | 2,434.5 | 6.98× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,231.7 | 176.0 | 7.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,000.0 | 1,000.0 | 7.00× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 5,280.7 | 754.4 | 7.00× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 61,040.0 | 8,720.0 | 7.00× faster |
| linspace | 1,024 elements | 3,280.2 | 468.5 | 7.00× faster |
| round | 3 elements | 671.9 | 95.8 | 7.02× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 500.3 | 71.2 | 7.02× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 500.8 | 71.2 | 7.03× faster |
| isneginf | 3 elements | 828.0 | 117.8 | 7.03× faster |
| logical and: int64 / int scalar | 10,000 elements | 8,254.5 | 1,168.3 | 7.07× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 5,245.0 | 740.0 | 7.09× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,800.0 | 1,100.0 | 7.09× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,280.0 | 180.0 | 7.11× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,059.5 | 568.3 | 7.14× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,266.4 | 317.2 | 7.15× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,646.8 | 229.8 | 7.17× faster |
| tile | 1,024 elements | 2,466.8 | 342.5 | 7.20× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 206,797.1 | 28,707.2 | 7.20× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,250.0 | 1,700.0 | 7.21× faster |
| linspace: dtype=int64 | 8 samples | 3,315.0 | 460.0 | 7.21× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 5,050.9 | 700.0 | 7.22× faster |
| allclose | 1,024 elements | 11,877.7 | 1,645.0 | 7.22× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,250.0 | 1,000.0 | 7.25× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,900.0 | 400.0 | 7.25× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,294,479.2 | 315,979.8 | 7.26× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,905.0 | 400.0 | 7.26× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 8,620.7 | 1,186.3 | 7.27× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 1,723.0 | 237.0 | 7.27× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 5,050.9 | 694.7 | 7.27× faster |
| cumsum | 3 elements | 1,010.2 | 138.0 | 7.32× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,632,279.2 | 632,639.8 | 7.32× faster |
| Arguments: std dtype | 512 × 3, float64 | 17,440.0 | 2,380.0 | 7.33× faster |
| linspace: dtype=float64 | 512 samples | 3,300.0 | 450.0 | 7.33× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 200,146.6 | 27,238.0 | 7.35× faster |
| logical and: int64 / int scalar | 576 elements | 1,161.8 | 158.0 | 7.35× faster |
| Arguments: std correction | 512 × 3, float64 | 17,520.0 | 2,380.0 | 7.36× faster |
| Arguments: var correction | 512 × 3, float64 | 16,945.0 | 2,300.0 | 7.37× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 255,519.8 | 34,680.0 | 7.37× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 255,920.0 | 34,660.0 | 7.38× faster |
| isposinf | 1,024 elements | 1,542.0 | 208.5 | 7.40× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,400.0 | 1,000.0 | 7.40× faster |
| argmin | 3 elements | 794.0 | 107.2 | 7.40× faster |
| Arguments: var dtype | 512 × 3, float64 | 16,925.0 | 2,280.0 | 7.42× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 1,923.5 | 259.0 | 7.43× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,715.0 | 365.0 | 7.44× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,680.0 | 360.0 | 7.44× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 39,668.0 | 5,328.0 | 7.45× faster |
| logical and: int64 / int scalar first | 576 elements | 1,257.5 | 168.8 | 7.45× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 468.0 | 62.5 | 7.49× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 78,010.0 | 10,415.0 | 7.49× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,027.3 | 137.0 | 7.50× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,741.7 | 499.0 | 7.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,750.0 | 500.0 | 7.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,605.7 | 474.0 | 7.61× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,783.2 | 234.3 | 7.61× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 200,275.7 | 26,250.2 | 7.63× faster |
| linspace: dtype=bool | 8 samples | 3,130.0 | 410.0 | 7.63× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 196,321.5 | 25,649.2 | 7.65× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 495,727.9 | 64,715.6 | 7.66× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 203,622.2 | 26,556.7 | 7.67× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,281.5 | 167.0 | 7.67× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 382,997.5 | 49,910.2 | 7.67× faster |
| Arguments: var ddof | 512 × 3, float64 | 17,990.0 | 2,340.0 | 7.69× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 805.5 | 104.8 | 7.69× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 468.8 | 60.9 | 7.69× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 382,147.2 | 49,678.3 | 7.69× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,901.8 | 505.8 | 7.71× faster |
| Arguments: std ddof | 512 × 3, float64 | 18,535.0 | 2,400.0 | 7.72× faster |
| unique: return index | 8 elements | 2,860.0 | 370.0 | 7.73× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 208,855.4 | 26,993.2 | 7.74× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,254.9 | 3,390.0 | 7.74× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 1,844.3 | 238.0 | 7.75× faster |
| indices | 2 × 2 | 1,678.3 | 216.3 | 7.76× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 351,620.3 | 45,302.5 | 7.76× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,886.5 | 243.0 | 7.76× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 353,071.4 | 45,397.0 | 7.78× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 475.0 | 60.9 | 7.79× faster |
| Output reuse: sum | 8 × 3, float64 | 1,241.8 | 159.3 | 7.80× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 1,837.5 | 235.5 | 7.80× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 475.8 | 60.9 | 7.81× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 354,711.2 | 45,419.2 | 7.81× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 355,915.6 | 45,461.8 | 7.83× faster |
| sum | 1,024 elements | 1,231.0 | 156.7 | 7.85× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,294.0 | 164.3 | 7.88× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,985.0 | 3,550.0 | 7.88× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,212.8 | 153.5 | 7.90× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 469.5 | 59.4 | 7.91× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 201,229.7 | 25,409.5 | 7.92× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,291.0 | 414.8 | 7.93× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 205,155.1 | 25,817.2 | 7.95× faster |
| linspace: endpoint=False | 8 samples | 2,505.0 | 315.0 | 7.95× faster |
| linspace: subnormal scalar endpoints, retstep=True | 512 samples | 3,820.0 | 480.0 | 7.96× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 800.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 800.0 | 8.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 500.0 | 8.00× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,000.0 | 1,500.0 | 8.00× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 1,844.2 | 230.5 | 8.00× faster |
| linspace: retstep=True | 8 samples | 2,685.0 | 335.0 | 8.01× faster |
| zeros like | 3 elements | 690.6 | 86.2 | 8.02× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 205,263.9 | 25,534.2 | 8.04× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 240,938.0 | 29,963.5 | 8.04× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 242,136.0 | 29,947.5 | 8.09× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 481.3 | 59.4 | 8.11× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.13× faster |
| Output reuse: prod | 8 × 3, float64 | 1,152.5 | 141.8 | 8.13× faster |
| Output reuse: amax | 8 × 3, float64 | 1,278.0 | 156.2 | 8.18× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 28,345.0 | 3,465.0 | 8.18× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,990.0 | 3,410.0 | 8.21× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,875.0 | 3,390.0 | 8.22× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 2,721.5 | 330.0 | 8.25× faster |
| any | 3 elements | 1,216.0 | 147.3 | 8.26× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,315.0 | 3,540.0 | 8.28× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,210.0 | 3,385.0 | 8.33× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,477.5 | 176.5 | 8.37× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,975.0 | 3,330.0 | 8.40× faster |
| Output reuse: round | 8 × 3, float64 | 660.5 | 78.3 | 8.44× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,320.0 | 1,220.0 | 8.46× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 41,829.7 | 4,942.8 | 8.46× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,074.9 | 1,190.0 | 8.47× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,685.0 | 1,260.0 | 8.48× faster |
| interp.unordered | 1,024 elements | 42,928.3 | 5,044.5 | 8.51× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 2,006.5 | 235.5 | 8.52× faster |
| ptp | 3 elements | 1,420.7 | 166.8 | 8.52× faster |
| 3D vector squared distance | pre-existing rows | 623.0 | 73.0 | 8.53× faster |
| Output reuse: logical and | 8 × 3, float64 | 843.0 | 98.5 | 8.56× faster |
| Output reuse: logical xor | 8 × 3, float64 | 826.0 | 96.5 | 8.56× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,850.0 | 800.0 | 8.56× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,372.3 | 160.2 | 8.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,352.3 | 157.8 | 8.57× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 700.0 | 8.57× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,281.5 | 149.5 | 8.57× faster |
| cumprod | 3 elements | 999.4 | 116.3 | 8.59× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 104,134.0 | 12,104.0 | 8.60× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 104,592.0 | 12,150.5 | 8.61× faster |
| Arguments: interp period | 8 elements | 5,871.5 | 682.0 | 8.61× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.63× faster |
| 2D vector squared distance | pre-existing rows | 626.7 | 72.5 | 8.65× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 202,062.7 | 23,313.2 | 8.67× faster |
| interp.periodic | 3 elements | 5,706.7 | 655.0 | 8.71× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 700.0 | 8.71× faster |
| prod | 3 elements | 948.5 | 108.7 | 8.72× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 106,888.5 | 12,248.5 | 8.73× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 193,405.2 | 22,074.5 | 8.76× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 204,847.7 | 23,291.0 | 8.80× faster |
| Output reuse: any | 8 × 3, float64 | 1,207.3 | 137.2 | 8.80× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 202,622.3 | 22,997.3 | 8.81× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 195,810.5 | 22,165.2 | 8.83× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 106,710.5 | 12,068.8 | 8.84× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 189,129.7 | 21,356.0 | 8.86× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,485.0 | 1,520.0 | 8.87× faster |
| Output reuse: amin | 8 × 3, float64 | 1,293.3 | 145.8 | 8.87× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,327.5 | 149.5 | 8.88× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 105,189.5 | 11,844.8 | 8.88× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 473.0 | 53.3 | 8.88× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 189,986.0 | 21,361.7 | 8.89× faster |
| isposinf | 3 elements | 1,046.0 | 117.5 | 8.90× faster |
| Output reuse: all | 8 × 3, float64 | 1,195.2 | 134.0 | 8.92× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,381.8 | 22,423.3 | 8.94× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 105,984.0 | 11,852.7 | 8.94× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,247.5 | 139.5 | 8.94× faster |
| squared distance | 3 elements | 651.1 | 72.8 | 8.95× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 210,101.2 | 23,454.2 | 8.96× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 190,546.7 | 21,219.5 | 8.98× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 462.8 | 51.5 | 8.99× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 800.0 | 9.00× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,327.0 | 147.0 | 9.03× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,350.0 | 370.0 | 9.05× faster |
| mean | 1,024 elements | 1,870.5 | 206.5 | 9.06× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 207,277.8 | 22,860.0 | 9.07× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 201,577.3 | 22,222.3 | 9.07× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 204,751.7 | 22,559.5 | 9.08× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 201,945.0 | 22,207.7 | 9.09× faster |
| linspace: dtype=float64 | 8 samples | 2,910.0 | 320.0 | 9.09× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,577.3 | 173.4 | 9.09× faster |
| Output reuse: logical or | 8 × 3, float64 | 838.0 | 92.0 | 9.11× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 800.0 | 9.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 7,300.0 | 800.0 | 9.13× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,210.5 | 132.5 | 9.14× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,499.0 | 163.3 | 9.18× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 196,808.5 | 21,383.8 | 9.20× faster |
| var | 1,024 elements | 5,657.8 | 613.5 | 9.22× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,490.0 | 270.0 | 9.22× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,591.0 | 171.9 | 9.26× faster |
| std | 1,024 elements | 6,057.5 | 651.3 | 9.30× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 186,263.4 | 19,995.5 | 9.32× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,680.0 | 180.0 | 9.33× faster |
| squared length | 16,384 values, stepped bool | 5,171.2 | 550.8 | 9.39× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 182,646.0 | 19,449.0 | 9.39× faster |
| cross | 1,024 × 3 | 16,669.0 | 1,773.9 | 9.40× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,584.0 | 168.0 | 9.43× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 182,341.4 | 19,329.2 | 9.43× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 29,060.0 | 3,080.0 | 9.44× faster |
| 3D vector length (norm) | pre-existing rows | 743.0 | 78.7 | 9.45× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 181,006.5 | 19,116.0 | 9.47× faster |
| any | 1,024 elements | 1,410.0 | 148.8 | 9.48× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,650.0 | 700.0 | 9.50× faster |
| 2D vector length (norm) | pre-existing rows | 781.2 | 81.9 | 9.54× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,627.2 | 170.5 | 9.54× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 2,006.0 | 209.5 | 9.58× faster |
| clip | 3 elements | 1,392.9 | 144.4 | 9.65× faster |
| 2D vector distance | pre-existing rows | 1,038.6 | 107.1 | 9.70× faster |
| 3D vector distance | pre-existing rows | 1,037.7 | 106.9 | 9.71× faster |
| linalg.norm | 3 elements | 772.9 | 78.7 | 9.82× faster |
| roll | 1,024 elements | 4,638.7 | 472.0 | 9.83× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,045.8 | 106.0 | 9.87× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 3,260.0 | 330.0 | 9.88× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,756.0 | 176.5 | 9.95× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,149.7 | 114.8 | 10.02× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,510.0 | 250.0 | 10.04× faster |
| amax | 3 elements | 923.3 | 92.0 | 10.04× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,882.0 | 577.0 | 10.19× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 224,487.3 | 21,997.5 | 10.21× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,833.8 | 1,932.8 | 10.26× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 224,346.3 | 21,649.3 | 10.36× faster |
| distance | 3 elements | 1,066.8 | 102.6 | 10.40× faster |
| amin | 3 elements | 942.2 | 90.6 | 10.40× faster |
| linspace: subnormal scalar endpoints | 512 samples | 3,700.0 | 355.0 | 10.42× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,873.3 | 178.5 | 10.49× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,300.0 | 600.0 | 10.50× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,300.0 | 600.0 | 10.50× faster |
| sum | 3 elements | 1,020.9 | 97.1 | 10.51× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,739.5 | 164.5 | 10.57× faster |
| Output reuse: isneginf | 8 × 3, float64 | 754.0 | 71.3 | 10.58× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,449.5 | 231.3 | 10.59× faster |
| Output reuse: take | 8 × 3, float64 | 1,017.0 | 95.0 | 10.71× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 196,398.2 | 18,295.7 | 10.73× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 256,648.5 | 23,814.0 | 10.78× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 256,223.7 | 23,674.8 | 10.82× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 5,837.3 | 537.8 | 10.85× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,035.2 | 187.1 | 10.88× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 13,220.0 | 1,210.0 | 10.93× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,043.0 | 186.7 | 10.94× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 188,962.0 | 17,257.8 | 10.95× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,763.0 | 161.0 | 10.95× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 182,976.2 | 16,667.7 | 10.98× faster |
| Output reuse: any | 512 × 3, float64 | 4,854.2 | 441.2 | 11.00× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 33,680.0 | 3,060.0 | 11.01× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 193,094.0 | 17,503.7 | 11.03× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,778.3 | 1,698.2 | 11.06× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 183,459.2 | 16,557.0 | 11.08× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,380.2 | 124.3 | 11.11× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,010.0 | 180.0 | 11.17× faster |
| Arguments: randint dtype | 8 Boolean elements | 3,244.2 | 288.2 | 11.25× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 98,220.0 | 8,720.0 | 11.26× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 186,929.7 | 16,592.0 | 11.27× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,800.0 | 600.0 | 11.33× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,530.0 | 740.0 | 11.53× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,135.5 | 98.5 | 11.53× faster |
| fabs | 1,024 elements | 2,202.3 | 191.0 | 11.53× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,950.0 | 600.0 | 11.58× faster |
| Arguments: size axis | 512 × 3, float64 | 1,855.0 | 160.0 | 11.59× faster |
| all | 3 elements | 1,149.5 | 99.1 | 11.60× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,711.2 | 147.5 | 11.60× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 181,162.5 | 15,592.3 | 11.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,067.6 | 176.6 | 11.71× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 186,281.0 | 15,834.8 | 11.76× faster |
| random.randint | 3 elements | 2,741.3 | 229.7 | 11.93× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,310.0 | 1,020.0 | 12.07× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 92,892.7 | 7,691.2 | 12.08× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 7,109.0 | 578.0 | 12.30× faster |
| mean | 3 elements | 1,713.0 | 138.5 | 12.37× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 242,275.6 | 19,477.5 | 12.44× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 241,705.6 | 19,386.0 | 12.47× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 235,865.2 | 18,885.0 | 12.49× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 7,389.5 | 589.0 | 12.55× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 7,662.5 | 609.5 | 12.57× faster |
| nansum | 1,024 elements, finite/NaN | 4,478.2 | 356.0 | 12.58× faster |
| Output reuse: all | 512 × 3, float64 | 5,002.2 | 397.5 | 12.58× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 237,349.5 | 18,825.7 | 12.61× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,977.9 | 154.4 | 12.81× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 116,817.5 | 9,084.5 | 12.86× faster |
| Arguments: tile reps | 8 × 3, float64 | 2,226.0 | 173.0 | 12.87× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,414.0 | 109.5 | 12.91× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,310.0 | 178.0 | 12.98× faster |
| determinant | 3 × 3 | 1,601.0 | 123.2 | 12.99× faster |
| linalg.det | 3 × 3 | 1,515.9 | 116.0 | 13.06× faster |
| Output reuse: clip | 8 × 3, float64 | 1,345.8 | 101.7 | 13.23× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 8,026.0 | 606.5 | 13.23× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 576 × 3 | 5,150.9 | 387.7 | 13.29× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,810.0 | 136.0 | 13.31× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,640.0 | 2,220.0 | 13.35× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 2,982.3 | 220.5 | 13.52× faster |
| 3D vector normalization | pre-existing rows | 1,167.0 | 86.3 | 13.53× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 175,535.7 | 12,957.0 | 13.55× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 91,966.7 | 6,766.7 | 13.59× faster |
| normalize | 3 elements | 1,166.8 | 85.5 | 13.65× faster |
| Arguments: size axis | 8 × 3, float64 | 1,747.0 | 127.0 | 13.76× faster |
| 2D vector normalization | pre-existing rows | 1,183.7 | 86.0 | 13.76× faster |
| Output reuse: isposinf | 8 × 3, float64 | 982.0 | 71.0 | 13.83× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 92,033.3 | 6,633.3 | 13.87× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 206,718.3 | 14,794.8 | 13.97× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 175,057.0 | 12,507.8 | 14.00× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 206,826.3 | 14,659.3 | 14.11× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 93,600.0 | 6,633.3 | 14.11× faster |
| Output reuse: mean | 8 × 3, float64 | 2,228.0 | 157.5 | 14.15× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,257.4 | 159.4 | 14.16× faster |
| linspace | 3 elements | 2,537.8 | 179.0 | 14.18× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,259.8 | 159.0 | 14.21× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 180,192.2 | 12,649.8 | 14.24× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 179,566.2 | 12,542.2 | 14.32× faster |
| roll | 3 elements | 4,269.0 | 297.5 | 14.35× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 200,228.3 | 13,921.0 | 14.38× faster |
| sum | 128 values, packed bool | 1,311.8 | 90.8 | 14.45× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 14,481.8 | 1,000.0 | 14.48× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,835.0 | 2,060.0 | 14.48× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 2,514.1 | 173.4 | 14.50× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 14,418.2 | 990.9 | 14.55× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 201,463.8 | 13,841.5 | 14.56× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 212,484.5 | 14,595.0 | 14.56× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,595.0 | 2,100.0 | 14.57× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 56,217.5 | 3,855.7 | 14.58× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 200,578.0 | 13,756.2 | 14.58× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 191,727.3 | 13,090.8 | 14.65× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 212,708.7 | 14,480.8 | 14.69× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 202,459.5 | 13,767.0 | 14.71× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 193,154.8 | 13,123.3 | 14.72× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 14,527.3 | 981.8 | 14.80× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 191,863.1 | 12,934.8 | 14.83× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,760.0 | 2,070.0 | 14.86× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 194,882.5 | 13,030.5 | 14.96× faster |
| unique: return counts | 8 elements | 5,085.0 | 340.0 | 14.96× faster |
| Output reuse: var | 8 × 3, float64 | 5,168.5 | 345.5 | 14.96× faster |
| linspace: subnormal scalar endpoints | 8 samples | 3,170.0 | 210.0 | 15.10× faster |
| random.seed | seed value | 1,415.0 | 93.5 | 15.13× faster |
| argwhere | 3 elements | 1,639.4 | 108.3 | 15.14× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 14,690.9 | 963.6 | 15.25× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 187,210.8 | 12,229.2 | 15.31× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 329,600.0 | 21,500.0 | 15.33× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 227,772.5 | 14,855.5 | 15.33× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 331,759.8 | 21,540.0 | 15.40× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 182,224.8 | 11,827.8 | 15.41× faster |
| Array protocol: contains | 3 int64 elements | 998.4 | 64.7 | 15.44× faster |
| Output reuse: std | 8 × 3, float64 | 5,424.0 | 351.3 | 15.44× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 180,887.6 | 11,624.8 | 15.56× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 224,735.0 | 14,442.5 | 15.56× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 93,233.3 | 5,966.7 | 15.63× faster |
| nanmax | 3 elements, finite/NaN | 1,688.8 | 108.0 | 15.64× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,222.7 | 206.0 | 15.64× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 25,825.0 | 1,645.0 | 15.70× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,950.0 | 505.0 | 15.74× faster |
| mean method: out | 512 × 4 × 3, float64 | 25,825.0 | 1,640.0 | 15.75× faster |
| nanmin | 3 elements, finite/NaN | 1,681.5 | 106.5 | 15.79× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,588.6 | 11,312.5 | 15.88× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,947.6 | 11,331.5 | 15.88× faster |
| tile | 3 elements | 2,329.3 | 146.5 | 15.90× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 182,312.3 | 11,438.0 | 15.94× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 183,155.8 | 11,462.0 | 15.98× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 186,700.8 | 11,641.5 | 16.04× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,945.6 | 11,204.8 | 16.06× faster |
| mean function: out | 512 × 4 × 3, float64 | 26,365.0 | 1,635.0 | 16.13× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 182,512.8 | 11,254.5 | 16.22× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 26,300.0 | 1,610.0 | 16.34× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,685.7 | 466.8 | 16.47× faster |
| Arguments: unique equal nan | 8 elements | 4,967.5 | 299.5 | 16.59× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,845.0 | 530.0 | 16.69× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,753.0 | 104.2 | 16.82× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 222,443.7 | 13,197.7 | 16.85× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 366,780.0 | 21,559.8 | 17.01× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,864.5 | 166.8 | 17.18× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 371,339.8 | 21,580.0 | 17.21× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,667.8 | 328.2 | 17.27× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,355.0 | 1,460.0 | 17.37× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,637.2 | 150.7 | 17.49× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,785.0 | 1,470.0 | 18.22× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 16,650.0 | 910.0 | 18.30× faster |
| Arguments: unique options | 8 elements | 8,828.0 | 465.5 | 18.96× faster |
| Arguments: var correction | 8 × 3, float64 | 5,615.7 | 290.3 | 19.35× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,006.3 | 309.5 | 19.41× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 14,365.0 | 730.0 | 19.68× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,675.0 | 1,350.0 | 19.76× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,755.0 | 1,350.0 | 19.82× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 206,328.5 | 10,371.5 | 19.89× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 206,166.8 | 10,284.0 | 20.05× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,471.8 | 618.3 | 20.17× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,935.8 | 194.5 | 20.24× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,824.0 | 183.0 | 20.90× faster |
| nansum | 3 elements, finite/NaN | 2,316.3 | 110.2 | 21.01× faster |
| unique | 1,024 elements | 8,709.3 | 411.3 | 21.18× faster |
| Output reuse: ptp | 512 × 3, float64 | 17,141.0 | 794.8 | 21.57× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,597.5 | 258.2 | 21.67× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,581.5 | 256.5 | 21.76× faster |
| Arguments: full array fill | 512 × 3, float64 | 12,705.0 | 580.0 | 21.91× faster |
| Arguments: std correction | 8 × 3, float64 | 5,944.2 | 263.2 | 22.58× faster |
| unique: return counts | 512 elements | 7,295.0 | 320.0 | 22.80× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,346.5 | 470.5 | 24.12× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 23,863.8 | 966.2 | 24.70× faster |
| coplanar: integer points | 576 elements | 19,657.7 | 790.0 | 24.88× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,457.0 | 444.2 | 25.79× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 26,975.0 | 975.0 | 27.67× faster |
| unique | 3 elements | 5,000.0 | 171.1 | 29.22× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 8,614.2 | 290.3 | 29.68× faster |
| Arguments: isclose atol | 8 × 3, float64 | 8,593.2 | 287.3 | 29.92× faster |
| unique: axis=0, return counts | 512 × 2 | 134,285.0 | 4,250.0 | 31.60× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,695.0 | 5,880.0 | 31.92× faster |
| sum | 16,384 values, packed bool | 8,081.0 | 251.8 | 32.10× faster |
| std | 3 elements | 5,173.3 | 157.5 | 32.85× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 148,505.0 | 4,515.0 | 32.89× faster |
| unique: axis=0, return index | 8 × 2 | 16,310.0 | 470.0 | 34.70× faster |
| isclose | 3 elements | 8,422.7 | 240.5 | 35.02× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 9,554.0 | 272.3 | 35.09× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,827.5 | 547.0 | 36.25× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,190.0 | 610.0 | 36.38× faster |
| unique: axis=0, return index | 512 × 2 | 139,755.0 | 3,810.0 | 36.68× faster |
| unique: axis=0, return counts | 8 × 2 | 18,145.0 | 470.0 | 38.61× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 71,769.5 | 1,784.8 | 40.21× faster |
| var | 3 elements | 4,783.5 | 118.0 | 40.54× faster |
| Arguments: allclose atol | 8 × 3, float64 | 9,647.2 | 210.0 | 45.94× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 9,619.7 | 209.0 | 46.03× faster |
| allclose | 3 elements | 9,476.0 | 152.0 | 62.34× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 10,582.0 | 169.0 | 62.62× faster |
| Array protocol: repr | 3 int64 elements | 13,009.0 | 103.6 | 125.53× faster |
| cross | 3 elements | 11,543.5 | 91.0 | 126.91× faster |
| 3D vector cross product | pre-existing rows | 11,637.0 | 90.0 | 129.26× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 22,300.5 | 165.5 | 134.74× faster |
| coplanar | 4 points | 13,630.5 | 56.3 | 242.32× faster |
| coplanar | 1,024 points | 725,911.4 | 985.0 | 736.97× faster |
| get vector math | Python setting | — | 57.7 | — |
| set vector math | Python setting | — | 59.4 | — |
| vector math | Python setting | — | 972.1 | — |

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

# nvarray full benchmark (arm64, windows)

**Run started** 2026-12-22 15:33 Mountain Standard Time on **fred**

Transcendental math: **scalar default**

**9005 benchmark measurements** · **4501 NumPy comparisons**

nvarray faster than NumPy: **4227/4501**
Output reuse at or above 2.0× NumPy: **800/1118**
Median nvarray vs NumPy: **2.72× faster** · Average nvarray vs NumPy: **4.01× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| stack: rank 3, bool, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 4,900.0 | 18,000.0 | 3.67× slower |
| argmin: axis=0, width 128, float64, stepped, irregular **NumPy wins** | 4,097 × 128 | 857,666.7 | 2,689,833.3 | 3.14× slower |
| Arguments: sort axis **NumPy wins** | 512 × 3, float64 | 16,570.0 | 51,345.0 | 3.10× slower |
| 2D reflected true division **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 3,100.0 | 8,400.1 | 2.71× slower |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,186.2 | 3,183.8 | 2.68× slower |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,205.0 | 3,211.5 | 2.67× slower |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,199.8 | 3,178.3 | 2.65× slower |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,212.7 | 3,210.8 | 2.65× slower |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,215.0 | 3,200.7 | 2.63× slower |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,215.2 | 3,196.0 | 2.63× slower |
| Arguments: argsort axis **NumPy wins** | 512 × 3, float64 | 20,000.0 | 51,340.0 | 2.57× slower |
| argmax: axis=0, width 128, float64, stepped, periodic **NumPy wins** | 4,097 × 128 | 1,032,766.7 | 2,524,166.7 | 2.44× slower |
| argmax: axis=0, width 128, float64, stepped, irregular **NumPy wins** | 4,097 × 128 | 1,125,300.0 | 2,560,033.3 | 2.27× slower |
| argmin: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 4,097 × 64 | 322,966.7 | 689,633.3 | 2.14× slower |
| argmin: axis=0, width 128, float64, packed, periodic **NumPy wins** | 4,097 × 128 | 637,100.0 | 1,356,500.0 | 2.13× slower |
| argmax: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 4,097 × 128 | 626,466.7 | 1,301,133.3 | 2.08× slower |
| argmax: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 4,097 × 64 | 327,200.0 | 657,833.3 | 2.01× slower |
| argmin: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 4,097 × 128 | 636,133.3 | 1,267,966.7 | 1.99× slower |
| argmax: axis=0, width 128, float64, packed, periodic **NumPy wins** | 4,097 × 128 | 640,666.7 | 1,244,600.0 | 1.94× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 13,113.3 | 25,269.2 | 1.93× slower |
| argmin: axis=0, width 128, float64, stepped, periodic **NumPy wins** | 4,097 × 128 | 1,312,800.0 | 2,506,866.7 | 1.91× slower |
| Arguments: repeat counts **NumPy wins** | 512 × 3, float64 | 3,580.0 | 6,690.0 | 1.87× slower |
| argmax: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 4,097 × 64 | 321,766.7 | 593,800.0 | 1.85× slower |
| argmin: axis=0, width 128, float64, reversed, periodic **NumPy wins** | 4,097 × 128 | 623,100.0 | 1,138,533.3 | 1.83× slower |
| argmax: axis=0, width 128, float64, reversed, periodic **NumPy wins** | 4,097 × 128 | 625,566.7 | 1,132,000.0 | 1.81× slower |
| stack: rank 3, float64, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 23,766.7 | 42,800.0 | 1.80× slower |
| argmin: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 4,097 × 64 | 317,300.0 | 567,000.0 | 1.79× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 320.0 | 570.0 | 1.78× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 23,866.7 | 41,733.3 | 1.75× slower |
| stack: rank 3, bool, contiguous, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 24,066.7 | 41,733.3 | 1.73× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 307.8 | 529.5 | 1.72× slower |
| stack: rank 1, bool, column, axis=0 **NumPy wins** | 4,097 elements | 1,795.8 | 2,850.0 | 1.59× slower |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 1,758.3 | 2,775.0 | 1.58× slower |
| Output reuse: stack: rank 1, bool, column, axis=0 **Below 2.0×** | 4,097 elements | 1,766.7 | 2,787.5 | 1.58× slower |
| stack: rank 1, bool, contiguous, axis=0 **NumPy wins** | 4,097 elements | 1,816.7 | 2,845.8 | 1.57× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 53.3 | 83.5 | 1.57× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 53.5 | 82.0 | 1.53× slower |
| argmax: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 512 × 128 | 79,833.4 | 117,200.0 | 1.47× slower |
| argmax: axis=0, width 128, float64, packed, irregular **NumPy wins** | 512 × 128 | 79,933.3 | 117,066.7 | 1.46× slower |
| argmax: axis=0, width 128, float64, reversed, periodic **NumPy wins** | 512 × 128 | 79,666.7 | 115,533.3 | 1.45× slower |
| argmin: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 512 × 64 | 40,933.3 | 59,333.4 | 1.45× slower |
| argmax: axis=0, width 128, float64, packed, periodic **NumPy wins** | 512 × 128 | 80,200.0 | 115,366.7 | 1.44× slower |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 6,541.0 | 9,262.5 | 1.42× slower |
| argmin: axis=0, width 17, float64, packed, irregular **NumPy wins** | 512 × 17 | 9,100.0 | 12,800.0 | 1.41× slower |
| logical and: int64 / float scalar first **NumPy wins** | 10,000 elements | 6,604.8 | 9,252.7 | 1.40× slower |
| logical and: int64 / float scalar **NumPy wins** | 10,000 elements | 6,611.5 | 9,241.7 | 1.40× slower |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro **NumPy wins** | 35,937 × 3 × 3 | 306,520.0 | 426,840.0 | 1.39× slower |
| argmin: axis=0, width 128, float64, stepped, irregular **NumPy wins** | 512 × 128 | 83,566.7 | 116,100.0 | 1.39× slower |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 6,763.0 | 9,270.3 | 1.37× slower |
| argmin: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 512 × 64 | 41,100.0 | 56,233.3 | 1.37× slower |
| argmin: axis=0, width 17, float64, packed, periodic **NumPy wins** | 512 × 17 | 9,154.5 | 12,500.0 | 1.37× slower |
| argmin: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 9,500.0 | 12,909.1 | 1.36× slower |
| argmax: axis=0, width 17, float64, packed, irregular **NumPy wins** | 512 × 17 | 9,109.1 | 12,318.2 | 1.35× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 1,456.5 | 1,955.3 | 1.34× slower |
| argmax: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 9,127.3 | 12,227.3 | 1.34× slower |
| argmax: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 512 × 64 | 41,000.0 | 54,866.7 | 1.34× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 4,827.3 | 6,436.4 | 1.33× slower |
| argmin: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 9,490.9 | 12,609.1 | 1.33× slower |
| stack: rank 3, bool, contiguous, axis=1 **NumPy wins** | 576 × 3 × 5 | 4,945.5 | 6,490.9 | 1.31× slower |
| argmax: axis=0, width 128, float64, stepped, irregular **NumPy wins** | 512 × 128 | 84,866.7 | 111,066.7 | 1.31× slower |
| argmax: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 9,500.0 | 12,418.2 | 1.31× slower |
| argmax: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 512 × 64 | 40,966.7 | 53,466.7 | 1.31× slower |
| argmax: axis=0, width 17, float64, packed, periodic **NumPy wins** | 512 × 17 | 9,154.6 | 11,936.4 | 1.30× slower |
| argmax: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 512 × 17 | 9,218.2 | 11,954.6 | 1.30× slower |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 8,897.0 | 11,506.0 | 1.29× slower |
| argmax: axis=0, width 128, float64, stepped, periodic **NumPy wins** | 512 × 128 | 85,000.0 | 108,833.3 | 1.28× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 657.0 | 837.5 | 1.27× slower |
| argmax: axis=0, width 2, float64, reversed, irregular **NumPy wins** | 4,097 × 2 | 8,141.7 | 10,333.3 | 1.27× slower |
| argmax: axis=0, width 2, float64, packed, periodic **NumPy wins** | 4,097 × 2 | 8,166.7 | 10,358.3 | 1.27× slower |
| argmax: axis=0, width 2, float64, packed, irregular **NumPy wins** | 4,097 × 2 | 8,150.0 | 10,333.3 | 1.27× slower |
| argmax: axis=0, width 2, float64, reversed, periodic **NumPy wins** | 4,097 × 2 | 8,175.0 | 10,333.3 | 1.26× slower |
| argmax: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 9,509.1 | 12,009.1 | 1.26× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 655.9 | 824.6 | 1.26× slower |
| argmin: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 4,097 × 17 | 81,100.0 | 99,400.0 | 1.23× slower |
| argmin: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 4,097 × 17 | 80,833.3 | 98,800.0 | 1.22× slower |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 26,365.0 | 32,133.0 | 1.22× slower |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,345.0 | 8,886.0 | 1.21× slower |
| argmax: axis=0, width 2, float64, stepped, irregular **NumPy wins** | 4,097 × 2 | 8,683.3 | 10,400.0 | 1.20× slower |
| argmax: axis=0, width 2, float64, stepped, periodic **NumPy wins** | 4,097 × 2 | 8,691.7 | 10,408.3 | 1.20× slower |
| argmax: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 4,097 × 17 | 80,400.0 | 95,433.3 | 1.19× slower |
| argmax: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 12,062.5 | 14,275.0 | 1.18× slower |
| argmax: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 12,062.5 | 14,262.5 | 1.18× slower |
| argmax: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 12,087.5 | 14,287.5 | 1.18× slower |
| argmax: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 12,112.5 | 14,300.0 | 1.18× slower |
| 2D reflected addition **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,400.0 | 1.17× slower |
| argmax: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 4,097 × 17 | 80,800.0 | 94,200.0 | 1.17× slower |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro **NumPy wins** | 576 × 2 × 3 × 3 | 12,100.5 | 14,006.0 | 1.16× slower |
| argmax: axis=0, width 4, float64, packed, irregular **NumPy wins** | 4,097 × 4 | 15,966.7 | 18,400.0 | 1.15× slower |
| argmax: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 15,983.3 | 18,400.0 | 1.15× slower |
| argmax: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 15,916.7 | 18,300.0 | 1.15× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,839.5 | 10,128.9 | 1.15× slower |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,647.5 | 3,029.0 | 1.14× slower |
| argmax: axis=0, width 17, float64, packed, irregular **NumPy wins** | 4,097 × 17 | 83,400.0 | 95,333.3 | 1.14× slower |
| argmax: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 4,097 × 4 | 15,983.3 | 18,266.7 | 1.14× slower |
| argmin: axis=0, width 64, float64, reversed, periodic **NumPy wins** | 4,097 × 64 | 319,633.3 | 364,866.7 | 1.14× slower |
| argmax: axis=0, width 17, float64, packed, periodic **NumPy wins** | 4,097 × 17 | 83,466.7 | 94,566.6 | 1.13× slower |
| 2D reflected subtraction **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,350.0 | 1.12× slower |
| stack: rank 3, bool, contiguous, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 39,133.4 | 43,666.7 | 1.12× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,066.7 | 101,400.0 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,166.7 | 101,500.0 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 91,233.3 | 101,466.7 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,200.0 | 101,400.0 | 1.11× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,966.7 | 102,233.3 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 91,300.0 | 101,466.7 | 1.11× slower |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 8,379.9 | 9,300.2 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 91,433.4 | 101,433.3 | 1.11× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,500.0 | 101,500.0 | 1.11× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,500.0 | 101,466.7 | 1.11× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 91,633.3 | 101,533.3 | 1.11× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 91,700.0 | 101,533.3 | 1.11× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,666.7 | 101,466.7 | 1.11× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,700.0 | 101,433.3 | 1.11× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 91,733.3 | 101,466.7 | 1.11× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,733.3 | 101,466.7 | 1.11× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 91,733.3 | 101,466.7 | 1.11× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 91,733.3 | 101,466.7 | 1.11× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,866.7 | 101,566.7 | 1.11× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,766.7 | 101,433.4 | 1.11× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 91,833.3 | 101,466.7 | 1.10× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 91,900.0 | 101,433.4 | 1.10× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 91,933.3 | 101,466.7 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 31,066.7 | 34,266.7 | 1.10× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 92,866.6 | 102,166.7 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first **NumPy wins** | 4,097 × 9 | 31,100.0 | 34,200.0 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 31,166.6 | 34,266.7 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 31,133.3 | 34,200.0 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 4,097 × 9 | 31,133.3 | 34,200.0 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 31,133.3 | 34,200.0 | 1.10× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 92,500.0 | 101,600.0 | 1.10× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 93,000.0 | 101,900.0 | 1.10× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,000.0 | 13,142.9 | 1.10× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 12,014.3 | 13,157.1 | 1.10× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 12,014.3 | 13,157.1 | 1.10× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 12,014.3 | 13,157.1 | 1.10× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 92,866.7 | 101,666.7 | 1.09× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,014.3 | 13,142.9 | 1.09× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 12,014.3 | 13,142.9 | 1.09× slower |
| stack: rank 3, bool, reversed, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 38,833.4 | 42,466.7 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 31,366.7 | 34,300.0 | 1.09× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 93,200.0 | 101,766.7 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first **NumPy wins** | 4,097 × 9 | 31,433.3 | 34,300.0 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first **NumPy wins** | 4,097 × 9 | 31,433.3 | 34,300.0 | 1.09× slower |
| argmin: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 4,097 × 17 | 91,333.3 | 99,600.0 | 1.09× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first **NumPy wins** | 4,097 × 9 | 31,466.7 | 34,300.0 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 31,466.7 | 34,300.0 | 1.09× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 31,500.0 | 34,300.0 | 1.09× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 31,500.0 | 34,266.7 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 31,533.3 | 34,300.0 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 31,533.3 | 34,300.0 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 31,566.7 | 34,333.3 | 1.09× slower |
| argmin: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 4,097 × 17 | 91,500.0 | 99,466.7 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first **NumPy wins** | 4,097 × 9 | 31,533.3 | 34,266.7 | 1.09× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first **NumPy wins** | 4,097 × 9 | 31,533.3 | 34,266.7 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 31,566.6 | 34,300.0 | 1.09× slower |
| argmin: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 4,097 × 32 | 165,033.3 | 179,266.7 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first **NumPy wins** | 4,097 × 9 | 31,566.7 | 34,266.7 | 1.09× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 95,166.7 | 103,266.7 | 1.09× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 94,000.0 | 101,966.7 | 1.08× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first **NumPy wins** | 4,097 × 9 | 31,633.3 | 34,300.0 | 1.08× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 31,633.3 | 34,266.7 | 1.08× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 31,666.6 | 34,266.7 | 1.08× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 31,700.0 | 34,300.0 | 1.08× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 31,700.0 | 34,300.0 | 1.08× slower |
| argmax: axis=0, width 3, float64, stepped, irregular **NumPy wins** | 4,097 × 3 | 13,225.0 | 14,300.0 | 1.08× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 31,700.0 | 34,266.7 | 1.08× slower |
| argmax: axis=0, width 3, float64, stepped, periodic **NumPy wins** | 4,097 × 3 | 13,200.0 | 14,262.5 | 1.08× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first **NumPy wins** | 4,097 × 9 | 31,733.3 | 34,266.7 | 1.08× slower |
| argmax: axis=0, width 32, float64, packed, irregular **NumPy wins** | 512 × 32 | 20,500.0 | 22,116.7 | 1.08× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 31,800.0 | 34,300.0 | 1.08× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 31,800.0 | 34,300.0 | 1.08× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 94,633.3 | 102,066.7 | 1.08× slower |
| argmin: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 4,097 × 8 | 35,300.0 | 38,066.7 | 1.08× slower |
| argmax: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 512 × 32 | 20,350.0 | 21,933.3 | 1.08× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 31,766.7 | 34,233.3 | 1.08× slower |
| norm: rank 2, int64, reversed, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 88,300.0 | 95,120.0 | 1.08× slower |
| argmax: axis=0, width 32, float64, reversed, periodic **NumPy wins** | 512 × 32 | 20,083.3 | 21,633.3 | 1.08× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,328.6 | 13,257.1 | 1.08× slower |
| 2D reflected power **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 5,400.0 | 5,800.0 | 1.07× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 12,357.1 | 13,271.4 | 1.07× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 12,385.7 | 13,285.7 | 1.07× slower |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 39,500.0 | 42,366.7 | 1.07× slower |
| 2D reflected power **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 4,950.0 | 5,300.0 | 1.07× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 12,385.7 | 13,242.9 | 1.07× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 12,414.3 | 13,257.1 | 1.07× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 512 × 9 | 4,419.0 | 4,719.1 | 1.07× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 512 × 9 | 4,414.3 | 4,709.5 | 1.07× slower |
| argmax: axis=0, width 64, float64, reversed, irregular **NumPy wins** | 512 × 64 | 41,433.3 | 44,200.0 | 1.07× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,414.3 | 13,242.9 | 1.07× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 12,428.6 | 13,257.1 | 1.07× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first **NumPy wins** | 512 × 9 | 4,414.3 | 4,704.8 | 1.07× slower |
| concatenate: rank 4, float64, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 9,551.5 | 10,179.5 | 1.07× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 512 × 9 | 4,419.0 | 4,709.5 | 1.07× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 512 × 9 | 4,419.0 | 4,709.5 | 1.07× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,414.3 | 13,228.6 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 76.8 | 81.8 | 1.07× slower |
| concatenate: rank 4, int64, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 9,594.0 | 10,211.0 | 1.06× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,442.9 | 13,242.9 | 1.06× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 12,442.9 | 13,242.9 | 1.06× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 512 × 9 | 4,423.8 | 4,704.8 | 1.06× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 12,457.1 | 13,242.9 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 76.8 | 81.5 | 1.06× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 12,485.7 | 13,257.1 | 1.06× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 12,485.7 | 13,257.1 | 1.06× slower |
| argmax: axis=0, width 32, float64, packed, periodic **NumPy wins** | 512 × 32 | 20,233.3 | 21,466.7 | 1.06× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,500.0 | 13,228.6 | 1.06× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,500.0 | 13,228.6 | 1.06× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 40,166.7 | 42,433.3 | 1.06× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 12,528.6 | 13,228.6 | 1.06× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 12,557.1 | 13,257.1 | 1.06× slower |
| norm: rank 2, int64, contiguous, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 90,080.0 | 95,060.0 | 1.06× slower |
| argmin: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 4,097 × 9 | 40,666.7 | 42,666.7 | 1.05× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 12,614.3 | 13,228.6 | 1.05× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 12,628.6 | 13,242.8 | 1.05× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,628.6 | 13,242.9 | 1.05× slower |
| stack: rank 3, float64, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 4,863.6 | 5,100.0 | 1.05× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,628.6 | 13,228.6 | 1.05× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 12,685.7 | 13,285.7 | 1.05× slower |
| argmax: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 4,097 × 17 | 91,133.3 | 95,433.3 | 1.05× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 12,671.4 | 13,242.9 | 1.05× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 12,671.4 | 13,228.6 | 1.04× slower |
| argmax: axis=0, width 32, float64, reversed, periodic **NumPy wins** | 4,097 × 32 | 164,700.0 | 171,866.7 | 1.04× slower |
| argmin: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 4,097 × 9 | 40,600.0 | 42,300.0 | 1.04× slower |
| stack: rank 3, int64, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 4,881.8 | 5,081.8 | 1.04× slower |
| argmax: axis=0, width 64, float64, reversed, periodic **NumPy wins** | 512 × 64 | 41,500.0 | 43,200.0 | 1.04× slower |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 6,808.8 | 7,079.2 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 76.5 | 79.5 | 1.04× slower |
| norm: rank 1, int64, reversed, axis=None, ord=2 **NumPy wins** | 35,937 elements | 30,660.0 | 31,860.0 | 1.04× slower |
| argmin: axis=0, width 4, float64, stepped, periodic **NumPy wins** | 4,097 × 4 | 18,366.7 | 19,066.7 | 1.04× slower |
| argmin: axis=0, width 4, float64, stepped, irregular **NumPy wins** | 4,097 × 4 | 18,300.0 | 18,983.3 | 1.04× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 9,044.1 | 9,375.8 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.5 | 79.3 | 1.04× slower |
| argmin: axis=0, width 9, float64, packed, irregular **NumPy wins** | 4,097 × 9 | 40,566.7 | 41,966.7 | 1.03× slower |
| argmin: axis=0, width 9, float64, packed, periodic **NumPy wins** | 4,097 × 9 | 40,566.7 | 41,966.7 | 1.03× slower |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 390.0 | 403.3 | 1.03× slower |
| argmin: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 512 × 9 | 5,338.1 | 5,519.0 | 1.03× slower |
| argmin: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 512 × 9 | 5,338.1 | 5,514.3 | 1.03× slower |
| argmax: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 4,097 × 17 | 91,466.7 | 94,433.4 | 1.03× slower |
| argmax: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 4,097 × 8 | 35,233.3 | 36,300.0 | 1.03× slower |
| log10 **NumPy wins** | 1,024 elements | 4,727.2 | 4,865.0 | 1.03× slower |
| stack: rank 3, bool, inner step, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 41,333.3 | 42,533.3 | 1.03× slower |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 399.0 | 409.8 | 1.03× slower |
| argmax: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 4,097 × 8 | 35,366.7 | 36,300.0 | 1.03× slower |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 9,791.0 | 10,040.5 | 1.03× slower |
| hstack: rank 4, bool, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 9,440.5 | 9,680.5 | 1.03× slower |
| argmin: axis=0, width 32, float64, packed, irregular **NumPy wins** | 4,097 × 32 | 175,633.4 | 179,266.7 | 1.02× slower |
| arcsinh **NumPy wins** | 1,024 elements | 6,731.5 | 6,847.7 | 1.02× slower |
| norm: rank 1, int64, contiguous, axis=None, ord=2 **NumPy wins** | 35,937 elements | 31,340.0 | 31,860.0 | 1.02× slower |
| argmin: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 512 × 8 | 4,854.2 | 4,929.2 | 1.02× slower |
| argmin: axis=0, width 9, float64, packed, irregular **NumPy wins** | 512 × 9 | 5,323.8 | 5,404.8 | 1.02× slower |
| Column-major output: absolute **NumPy wins** | 99 × 331, float64, transposed | 5,843.0 | 5,927.8 | 1.01× slower |
| argmin: axis=0, width 32, float64, packed, periodic **NumPy wins** | 4,097 × 32 | 175,566.7 | 178,000.0 | 1.01× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first **NumPy wins** | 512 × 9 | 4,695.2 | 4,757.1 | 1.01× slower |
| Output reuse: invert **Below 2.0×** | 99 × 331, int64, column-major input and output | 5,545.5 | 5,617.4 | 1.01× slower |
| argmin: axis=0, width 9, float64, packed, periodic **NumPy wins** | 512 × 9 | 5,338.1 | 5,404.8 | 1.01× slower |
| argmin: axis=0, width 8, float64, packed, irregular **NumPy wins** | 512 × 8 | 4,837.5 | 4,895.8 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 6,866.8 | 6,949.0 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 6,863.7 | 6,942.4 | 1.01× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first **NumPy wins** | 512 × 9 | 4,695.2 | 4,747.6 | 1.01× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 475,267.3 | 480,407.2 | 1.01× slower |
| argmin: axis=0, width 8, float64, packed, periodic **NumPy wins** | 512 × 8 | 4,845.8 | 4,891.7 | 1.01× slower |
| argmin: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 512 × 8 | 4,883.3 | 4,929.2 | 1.01× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 477,471.2 | 481,628.7 | 1.01× slower |
| concatenate: rank 3, float64, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 | 3,002.0 | 3,028.0 | 1.01× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first **NumPy wins** | 512 × 9 | 4,785.7 | 4,823.8 | 1.01× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 42,366.6 | 42,666.7 | 1.01× slower |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 398.5 | 399.7 | 1.00× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first **NumPy wins** | 512 × 9 | 4,747.6 | 4,761.9 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.4 | 51.5 | 1.00× slower |
| argmax: axis=0, width 4, float64, stepped, irregular **NumPy wins** | 4,097 × 4 | 18,366.7 | 18,400.0 | 1.00× slower |
| Slice assignment **NumPy wins** | 64 × 48 × 8, int64 to float64, reversed middle axis | 14,574.6 | 14,592.0 | 1.00× slower |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 7,133.3 | 7,139.7 | 1.00× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first **NumPy wins** | 512 × 9 | 4,814.3 | 4,814.3 | 1.00× slower |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 6,499.9 | 1.00× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 4,738.1 | 4,728.6 | 1.00× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,229.0 | 7,213.0 | 1.00× faster |
| Output reuse: sum Boolean rows **Below 2.0×** | 512 × 64, bool | 10,634.8 | 10,609.0 | 1.00× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 40,566.7 | 40,466.7 | 1.00× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 40,533.3 | 40,433.3 | 1.00× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 4,757.1 | 4,742.9 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 51.5 | 51.3 | 1.00× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 40,566.7 | 40,433.3 | 1.00× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 35,266.7 | 35,133.3 | 1.00× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 40,633.3 | 40,466.7 | 1.00× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 18,433.3 | 18,333.3 | 1.01× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,236.0 | 7,195.5 | 1.01× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 4,838.1 | 4,804.8 | 1.01× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,122.0 | 10,047.2 | 1.01× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 360,166.7 | 357,333.3 | 1.01× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 4,776.2 | 4,738.1 | 1.01× faster |
| sinh | 1,024 elements | 4,938.3 | 4,890.5 | 1.01× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 4,329.2 | 4,287.3 | 1.01× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 35,937 × 2 × 3 | 155,300.0 | 153,780.0 | 1.01× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 7,040.0 | 6,966.0 | 1.01× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,456.5 | 4,407.2 | 1.01× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,142.2 | 6,074.3 | 1.01× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,471.4 | 5,409.5 | 1.01× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 486,667.7 | 481,156.0 | 1.01× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,162.5 | 5,103.7 | 1.01× faster |
| Arguments: rollaxis start | 8 × 1 × 3, float64 | 578.3 | 570.5 | 1.01× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 488,495.7 | 481,618.2 | 1.01× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,498.2 | 4,432.7 | 1.01× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,490.5 | 5,409.5 | 1.01× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 3,058.0 | 3,009.5 | 1.02× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 26,570.0 | 26,142.5 | 1.02× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 4,895.2 | 4,814.3 | 1.02× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 4,814.3 | 4,728.6 | 1.02× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 35,333.3 | 34,666.7 | 1.02× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 11,341.5 | 11,112.2 | 1.02× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 4,909.5 | 4,809.5 | 1.02× faster |
| log1p | 1,024 elements | 4,868.5 | 4,767.5 | 1.02× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 174,633.3 | 170,933.3 | 1.02× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 4,838.1 | 4,733.3 | 1.02× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 3,202.3 | 3,131.7 | 1.02× faster |
| arcsin | 1,024 elements | 4,249.3 | 4,153.5 | 1.02× faster |
| arctan2 | 1,024 elements | 8,693.5 | 8,497.5 | 1.02× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 4,838.1 | 4,728.6 | 1.02× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 4,838.1 | 4,728.6 | 1.02× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 388.5 | 379.5 | 1.02× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,333.3 | 5,209.5 | 1.02× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,333.3 | 5,209.5 | 1.02× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,338.1 | 5,209.5 | 1.02× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 404.3 | 394.5 | 1.02× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 174,700.0 | 170,366.7 | 1.03× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,342.9 | 5,209.5 | 1.03× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 23,633.4 | 23,033.4 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 199.2 | 194.1 | 1.03× faster |
| 2D reflected remainder | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 3,800.0 | 1.03× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 7,274.0 | 7,081.5 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 11,000.0 | 1.03× faster |
| arctan | 1,024 elements | 3,618.0 | 3,521.8 | 1.03× faster |
| log | 1,024 elements | 3,164.0 | 3,077.5 | 1.03× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 4,890.5 | 4,747.6 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 11,150.0 | 1.03× faster |
| log2 | 1,024 elements | 3,164.0 | 3,063.5 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 5,470.8 | 5,294.0 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.1 | 8,900.0 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 8,800.0 | 1.03× faster |
| Arguments: rollaxis start | 512 × 1 × 3, float64 | 600.0 | 580.0 | 1.03× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 188,700.0 | 182,400.0 | 1.03× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 4,961.9 | 4,795.2 | 1.03× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 4,890.5 | 4,719.0 | 1.04× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 9,262.5 | 8,937.5 | 1.04× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 4,141.5 | 3,990.3 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,199.9 | 7,899.9 | 1.04× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 4,542.5 | 4,375.0 | 1.04× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,750.0 | 6,500.0 | 1.04× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 4,487.3 | 4,319.3 | 1.04× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 184,366.6 | 177,433.3 | 1.04× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 4,110.0 | 3,955.0 | 1.04× faster |
| stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 2,145.5 | 2,063.6 | 1.04× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 39,433.4 | 37,900.0 | 1.04× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 182,500.0 | 175,266.7 | 1.04× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,108.3 | 4,900.0 | 1.04× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 4,883.3 | 4,679.2 | 1.04× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,116.7 | 4,895.8 | 1.05× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,250.0 | 8,850.0 | 1.05× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 9,325.0 | 8,912.5 | 1.05× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 213,873.0 | 204,349.2 | 1.05× faster |
| expm1 | 1,024 elements | 3,019.8 | 2,885.3 | 1.05× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 4,097 × 9 | 20,633.3 | 19,700.0 | 1.05× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 187,133.3 | 178,666.7 | 1.05× faster |
| exp | 1,024 elements | 2,329.0 | 2,223.0 | 1.05× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,471.4 | 5,219.0 | 1.05× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,485.7 | 5,228.6 | 1.05× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 4,097 × 9 | 20,566.7 | 19,600.0 | 1.05× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 24,033.3 | 22,900.0 | 1.05× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,916.7 | 4,683.3 | 1.05× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 45,966.7 | 43,766.7 | 1.05× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 4,947.6 | 4,709.5 | 1.05× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 5,033.3 | 4,790.5 | 1.05× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 4,097 × 9 | 20,666.7 | 19,666.7 | 1.05× faster |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 95.0 | 1.05× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 4,985.7 | 4,723.8 | 1.06× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 9,325.0 | 8,825.0 | 1.06× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 398.5 | 377.0 | 1.06× faster |
| Output reuse: clip **Below 2.0×** | 512 × 3, float64 | 2,250.5 | 2,128.0 | 1.06× faster |
| sin | 1,024 elements | 4,126.6 | 3,898.7 | 1.06× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 4,097 × 9 | 20,833.3 | 19,666.7 | 1.06× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 5,009.5 | 4,728.6 | 1.06× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 40,466.7 | 38,166.7 | 1.06× faster |
| Array method: tolist | 3 elements | 104.3 | 98.4 | 1.06× faster |
| minimum | 35,937 × 1, float64 | 9,510.7 | 8,966.8 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,550.0 | 9,000.0 | 1.06× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 40,500.0 | 38,166.7 | 1.06× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 5,085.7 | 4,790.5 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,350.0 | 8,800.0 | 1.06× faster |
| tan | 1,024 elements | 3,733.2 | 3,504.3 | 1.07× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,215.2 | 3,017.2 | 1.07× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 7,425.0 | 6,965.8 | 1.07× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 9,157.0 | 8,586.5 | 1.07× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 6,102.0 | 5,721.0 | 1.07× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 464.0 | 434.7 | 1.07× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,501,366.7 | 1,406,233.3 | 1.07× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 7,449.0 | 6,974.5 | 1.07× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 9,500.0 | 8,887.5 | 1.07× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 4,097 × 9 | 20,566.7 | 19,233.3 | 1.07× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 4,097 × 9 | 20,566.7 | 19,233.3 | 1.07× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,450.0 | 7,900.1 | 1.07× faster |
| sin out **Below 2.0×** | 512 elements | 2,740.0 | 2,560.0 | 1.07× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 702.8 | 656.3 | 1.07× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 218,796.7 | 204,016.8 | 1.07× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 5,066.7 | 4,723.8 | 1.07× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 4,825.0 | 4,495.8 | 1.07× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 4,820.8 | 4,491.7 | 1.07× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 7,489.2 | 6,977.0 | 1.07× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 4,097 × 9 | 20,633.3 | 19,200.0 | 1.07× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,521.0 | 7,922.5 | 1.08× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 23,816.7 | 22,133.3 | 1.08× faster |
| 2D reflected remainder | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 3,900.0 | 1.08× faster |
| cos | 1,024 elements | 2,859.3 | 2,652.0 | 1.08× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 7,642.0 | 7,083.0 | 1.08× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 9,487.5 | 8,787.5 | 1.08× faster |
| Array method: tobytes | 3 elements | 84.5 | 78.2 | 1.08× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 4,097 × 9 | 20,766.7 | 19,200.0 | 1.08× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 46,000.0 | 42,500.0 | 1.08× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 45,566.7 | 42,000.0 | 1.08× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,909.1 | 6,363.6 | 1.09× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 45,566.7 | 41,966.7 | 1.09× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 17,143.3 | 15,771.2 | 1.09× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 374,400.0 | 343,633.3 | 1.09× faster |
| arccos | 1,024 elements | 4,440.8 | 4,071.7 | 1.09× faster |
| Arguments: ravel multi index modes | 512 elements | 2,260.0 | 2,070.0 | 1.09× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 24,700.0 | 22,600.0 | 1.09× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,296.0 | 9,416.0 | 1.09× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,296.5 | 9,408.5 | 1.09× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 999.5 | 912.0 | 1.10× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 379,066.6 | 345,866.7 | 1.10× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,312.3 | 2,109.2 | 1.10× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 24,666.7 | 22,433.3 | 1.10× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 550.0 | 500.0 | 1.10× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 6,440.0 | 5,809.0 | 1.11× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 3,929.0 | 3,541.5 | 1.11× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 23,850.0 | 21,466.7 | 1.11× faster |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,081.8 | 6,372.7 | 1.11× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,767.5 | 92,469.8 | 1.11× faster |
| stack: rank 3, bool, inner step, axis=0 | 4,097 × 3 × 5 | 40,933.3 | 36,800.0 | 1.11× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 3,919.5 | 3,522.0 | 1.11× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 7,136.4 | 6,409.1 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 93.0 | 83.5 | 1.11× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,828.7 | 92,316.2 | 1.11× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,576.5 | 92,067.0 | 1.11× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,361.5 | 2,107.7 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 49,438.8 | 44,068.5 | 1.12× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,349.2 | 2,093.8 | 1.12× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 7,200.0 | 6,409.1 | 1.12× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 45,533.3 | 40,466.7 | 1.13× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,662.7 | 3,251.7 | 1.13× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 45,600.0 | 40,466.7 | 1.13× faster |
| Arguments: array copy | 8 × 3, float64 | 95.0 | 84.3 | 1.13× faster |
| Array method: transpose | 3 elements | 185.0 | 164.0 | 1.13× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,095.8 | 4,495.8 | 1.13× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,095.8 | 4,487.5 | 1.14× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 7,136.4 | 6,281.8 | 1.14× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,548,966.7 | 1,359,300.0 | 1.14× faster |
| stack: rank 2, bool, inner step, axis=0 | 4,097 × 3 | 9,237.5 | 8,087.5 | 1.14× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,321.5 | 2,032.3 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,467.3 | 48,511.5 | 1.14× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,175.0 | 8,000.0 | 1.15× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 43,866.7 | 38,233.3 | 1.15× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,032.5 | 3,509.0 | 1.15× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,037.5 | 3,509.0 | 1.15× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 40,500.0 | 35,166.7 | 1.15× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,227.3 | 6,272.7 | 1.15× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 40,533.3 | 35,133.3 | 1.15× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,344.6 | 2,030.8 | 1.15× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,344.6 | 2,029.2 | 1.16× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,914.6 | 2,520.8 | 1.16× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,742.5 | 3,235.8 | 1.16× faster |
| Array method: tolist | 1,024 elements | 11,411.0 | 9,863.7 | 1.16× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 198,840.0 | 171,660.0 | 1.16× faster |
| Array method: reshape | 1,024 elements | 150.9 | 130.0 | 1.16× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,927.1 | 2,520.8 | 1.16× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,929.2 | 2,518.7 | 1.16× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,641.6 | 9,145.3 | 1.16× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,251.3 | 7,083.8 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 214.4 | 183.9 | 1.17× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,399.9 | 7,199.9 | 1.17× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,939.6 | 2,516.7 | 1.17× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 238,559.0 | 204,116.7 | 1.17× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,299.9 | 7,100.0 | 1.17× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 438,964.8 | 374,837.0 | 1.17× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 45,833.3 | 39,100.0 | 1.17× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 239,416.7 | 204,108.5 | 1.17× faster |
| stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 47,933.3 | 40,833.3 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 161.0 | 137.0 | 1.18× faster |
| Array method: transpose | 1,024 elements | 176.7 | 150.2 | 1.18× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 194.0 | 164.8 | 1.18× faster |
| stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 48,066.7 | 40,800.0 | 1.18× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,975.0 | 2,520.8 | 1.18× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,989.6 | 2,522.9 | 1.18× faster |
| stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 48,000.0 | 40,500.0 | 1.19× faster |
| arange: integer step | 10,000 elements | 2,028.3 | 1,707.5 | 1.19× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 442,571.0 | 372,195.5 | 1.19× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,867.0 | 1,569.1 | 1.19× faster |
| stack: rank 3, bool, inner step, axis=0 | 576 × 3 × 5 | 7,036.4 | 5,909.1 | 1.19× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 265,071.3 | 222,540.3 | 1.19× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,920.8 | 2,452.1 | 1.19× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,870.1 | 1,569.1 | 1.19× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 265,306.5 | 222,483.2 | 1.19× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,323.1 | 1,946.2 | 1.19× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,935.4 | 2,454.2 | 1.20× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,327.7 | 1,944.6 | 1.20× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 2,700.0 | 2,250.0 | 1.20× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 360.0 | 300.0 | 1.20× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,329.2 | 1,938.5 | 1.20× faster |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,288.7 | 6,895.7 | 1.20× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,947.5 | 1,617.2 | 1.20× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,929.2 | 2,431.2 | 1.20× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,333.8 | 1,936.9 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 120.0 | 99.5 | 1.21× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,958.0 | 1,621.8 | 1.21× faster |
| Arguments: identity dtype | 512 × 512, int64 | 19,760.0 | 16,350.0 | 1.21× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 9,687.5 | 7,975.0 | 1.21× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,612.5 | 7,912.5 | 1.21× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,977.5 | 2,449.5 | 1.22× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,522.1 | 7,007.9 | 1.22× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,363.1 | 1,943.1 | 1.22× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,118.2 | 5,845.5 | 1.22× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,361.5 | 1,936.9 | 1.22× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 50,833.3 | 41,666.7 | 1.22× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 50,900.0 | 41,700.0 | 1.22× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 272,738.0 | 223,005.0 | 1.22× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 51,066.7 | 41,733.3 | 1.22× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 51,033.3 | 41,700.0 | 1.22× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 9,800.0 | 8,000.0 | 1.22× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,725.0 | 7,925.0 | 1.23× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 3,905.0 | 3,175.0 | 1.23× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,991.7 | 2,431.3 | 1.23× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 3,022.9 | 2,454.2 | 1.23× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 46,400.0 | 37,633.3 | 1.23× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 44,933.3 | 36,400.0 | 1.23× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,263.0 | 8,290.5 | 1.24× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 46,133.3 | 37,266.6 | 1.24× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 3,041.7 | 2,454.2 | 1.24× faster |
| Column-major output: add | 99 × 331, float64, transposed | 8,561.0 | 6,904.1 | 1.24× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 2,055.5 | 1,648.0 | 1.25× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,236.4 | 5,781.8 | 1.25× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 361.7 | 289.0 | 1.25× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,480.3 | 2,773.3 | 1.25× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 4,401.5 | 3,504.0 | 1.26× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 249,327.5 | 198,444.0 | 1.26× faster |
| isclose | 128 × 128, strided float64, broadcast column | 50,361.5 | 39,756.5 | 1.27× faster |
| Array method: ravel | 3 elements | 100.1 | 79.0 | 1.27× faster |
| Array method: ravel | 1,024 elements | 100.0 | 78.9 | 1.27× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 249,383.0 | 196,743.2 | 1.27× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 7,294.2 | 5,752.0 | 1.27× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 2,237.0 | 1,763.0 | 1.27× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 5,320.0 | 4,190.0 | 1.27× faster |
| minimum | 512 × 1, float64 | 459.3 | 361.5 | 1.27× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,869.1 | 1,471.1 | 1.27× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,363.6 | 5,790.9 | 1.27× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 7,319.8 | 5,755.5 | 1.27× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 7,305.2 | 5,741.3 | 1.27× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 27,420.0 | 21,540.0 | 1.27× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,873.2 | 1,471.1 | 1.27× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,876.3 | 1,470.1 | 1.28× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,876.3 | 1,470.1 | 1.28× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,137.9 | 4,002.1 | 1.28× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,867.0 | 1,453.6 | 1.28× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,918.0 | 8,490.5 | 1.29× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 7,518.2 | 5,845.5 | 1.29× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,868.0 | 1,451.5 | 1.29× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 6,900.1 | 1.29× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,948.5 | 8,486.0 | 1.29× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 4,778.0 | 3,702.0 | 1.29× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 7,527.3 | 5,827.3 | 1.29× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 45,800.0 | 35,433.3 | 1.29× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,875.3 | 1,450.5 | 1.29× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,875.3 | 1,450.5 | 1.29× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 4,773.5 | 3,691.0 | 1.29× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,876.3 | 1,450.5 | 1.29× faster |
| allclose | 128 × 128, strided float64, broadcast column | 51,587.7 | 39,844.8 | 1.29× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 255,575.5 | 197,223.0 | 1.30× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 27,920.0 | 21,520.0 | 1.30× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,883.5 | 1,450.5 | 1.30× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 317.5 | 244.0 | 1.30× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 314.8 | 241.7 | 1.30× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,822.5 | 6,775.4 | 1.30× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 54,666.7 | 41,966.7 | 1.30× faster |
| Arguments: astype copy | 8 × 3, float64 | 104.2 | 80.0 | 1.30× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 54,933.4 | 42,000.0 | 1.31× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,149.1 | 19,203.5 | 1.31× faster |
| Arguments: unravel index order | 512 coordinates, F order | 1,640.0 | 1,250.0 | 1.31× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 50,872.5 | 38,706.8 | 1.31× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 222,890.2 | 169,564.3 | 1.31× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 292,877.5 | 222,280.5 | 1.32× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,983.0 | 4,537.3 | 1.32× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 6,899.9 | 1.32× faster |
| Array method: reshape | 3 elements | 150.4 | 114.0 | 1.32× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,724.2 | 2,062.4 | 1.32× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 55,366.7 | 41,866.6 | 1.32× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,998.7 | 4,533.5 | 1.32× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 47,031.8 | 35,533.0 | 1.32× faster |
| Output reuse: maximum **Below 2.0×** | 512 × 3, float64 | 882.5 | 665.5 | 1.33× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 434.3 | 327.3 | 1.33× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 700,320.0 | 527,340.0 | 1.33× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 6,700.1 | 1.33× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 224,450.8 | 168,900.5 | 1.33× faster |
| Arguments: ravel multi index modes | 8 elements | 652.5 | 490.5 | 1.33× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 1,910.0 | 1,434.7 | 1.33× faster |
| Output reuse: minimum **Below 2.0×** | 512 × 3, float64 | 882.3 | 662.5 | 1.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 799.9 | 600.0 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 120.0 | 90.0 | 1.33× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 1,918.0 | 1,435.5 | 1.34× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,247.7 | 19,614.5 | 1.34× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,627.3 | 6,445.5 | 1.34× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 310.5 | 231.5 | 1.34× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 4,514.7 | 3,362.0 | 1.34× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,732.5 | 2,776.0 | 1.34× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 439.0 | 326.5 | 1.34× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 4,524.8 | 3,364.3 | 1.34× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 350.0 | 260.0 | 1.35× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,378.0 | 1,023.0 | 1.35× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 8,745.4 | 6,490.9 | 1.35× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,690.9 | 6,436.4 | 1.35× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 321.3 | 237.8 | 1.35× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 270,420.0 | 200,000.0 | 1.35× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 4,733.3 | 3,500.0 | 1.35× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 803,580.0 | 593,280.0 | 1.35× faster |
| arange: integer step float dtype | 10,000 elements | 3,431.7 | 2,533.5 | 1.35× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 6,237.5 | 4,600.0 | 1.36× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 6,237.5 | 4,600.0 | 1.36× faster |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 294.0 | 216.5 | 1.36× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,100.0 | 6,700.1 | 1.36× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 4,588.5 | 3,377.8 | 1.36× faster |
| stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 6,437.5 | 4,737.5 | 1.36× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 8,827.3 | 6,490.9 | 1.36× faster |
| stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 6,462.5 | 4,737.5 | 1.36× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 743.3 | 542.5 | 1.37× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 295.3 | 215.2 | 1.37× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 549.9 | 400.0 | 1.37× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,396.9 | 1,013.9 | 1.38× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 6,450.0 | 4,675.0 | 1.38× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 6,437.5 | 4,662.5 | 1.38× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 234,140.0 | 169,560.0 | 1.38× faster |
| float64 | scalar 3 | 108.7 | 78.8 | 1.38× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 295.5 | 213.7 | 1.38× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 234,080.0 | 168,980.0 | 1.39× faster |
| float64 | scalar 1,024 | 108.7 | 78.5 | 1.39× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 205,867.8 | 148,164.8 | 1.39× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 267.5 | 192.2 | 1.39× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 282.5 | 202.8 | 1.39× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 61,233.3 | 43,866.7 | 1.40× faster |
| arange: fractional step | 10,000 elements | 3,502.0 | 2,504.8 | 1.40× faster |
| arange: descending float | 10,000 elements | 3,502.7 | 2,496.3 | 1.40× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 4,611.5 | 3,281.3 | 1.41× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 60,900.0 | 43,266.7 | 1.41× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 61,633.3 | 43,533.3 | 1.42× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 61,266.7 | 43,100.0 | 1.42× faster |
| negative | 1,024 elements | 436.1 | 306.5 | 1.42× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 4,933.3 | 3,466.7 | 1.42× faster |
| Output reuse: subtract **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,240.8 | 5,788.5 | 1.42× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 786,280.0 | 551,900.0 | 1.42× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 21,460.0 | 15,055.0 | 1.43× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 4,671.8 | 3,271.5 | 1.43× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,372.7 | 6,545.5 | 1.43× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,372.7 | 6,545.5 | 1.43× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 4,703.0 | 3,276.3 | 1.44× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 274.5 | 191.0 | 1.44× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 230.0 | 160.0 | 1.44× faster |
| Column-major output: negative | 99 × 331, float64, transposed | 5,906.9 | 4,097.9 | 1.44× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 7,699.9 | 1.44× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 174,533.3 | 120,833.4 | 1.44× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 433.3 | 299.7 | 1.45× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 9,554.5 | 6,609.1 | 1.45× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 9,545.5 | 6,600.0 | 1.45× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 324.0 | 224.0 | 1.45× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 74,233.3 | 51,233.3 | 1.45× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 74,266.7 | 51,233.3 | 1.45× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 74,266.7 | 51,233.3 | 1.45× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 74,433.3 | 51,333.3 | 1.45× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 74,433.4 | 51,300.0 | 1.45× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 74,466.7 | 51,300.0 | 1.45× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 246,855.0 | 169,719.8 | 1.45× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 343.5 | 236.0 | 1.46× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 4,150.0 | 2,845.8 | 1.46× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 4,120.8 | 2,825.0 | 1.46× faster |
| iterable | 1,024 elements | 110.5 | 75.7 | 1.46× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,066.7 | 2,787.5 | 1.46× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 24,939.0 | 17,080.5 | 1.46× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 2,112.5 | 1,446.2 | 1.46× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 25,031.0 | 17,089.5 | 1.46× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 255.2 | 174.0 | 1.47× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, float64, column-major input and output | 332.0 | 226.2 | 1.47× faster |
| Arguments: ones dtype | 512 × 3, int64 | 910.0 | 620.0 | 1.47× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,079.2 | 2,779.2 | 1.47× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 179,100.0 | 122,000.0 | 1.47× faster |
| zeros | 1,024 elements | 246.0 | 167.1 | 1.47× faster |
| Arguments: empty dtype | 8 × 3, int64 | 190.0 | 129.0 | 1.47× faster |
| sin out **Below 2.0×** | 8 elements | 280.0 | 190.0 | 1.47× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,627,680.0 | 1,103,160.0 | 1.48× faster |
| arange: integer step float dtype | 576 elements | 492.5 | 333.7 | 1.48× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 178,400.0 | 120,866.7 | 1.48× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 233,500.0 | 158,000.0 | 1.48× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 44,900.0 | 30,366.7 | 1.48× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 193.0 | 130.5 | 1.48× faster |
| iterable | 3 elements | 111.0 | 75.0 | 1.48× faster |
| Output reuse: assign int to bool **Below 2.0×** | 576 elements | 344.0 | 232.0 | 1.48× faster |
| Output reuse: multiply **Below 2.0×** | 15 × 9, float64, column-major input and output | 329.5 | 222.0 | 1.48× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 2,984.6 | 2,004.6 | 1.49× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 2,975.4 | 1,996.9 | 1.49× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 76,533.3 | 51,300.0 | 1.49× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 45,166.7 | 30,266.7 | 1.49× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 139,573.7 | 93,529.0 | 1.49× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 327.2 | 219.2 | 1.49× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 2,973.8 | 1,992.3 | 1.49× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 2,972.3 | 1,989.2 | 1.49× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 2,972.3 | 1,989.2 | 1.49× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 139,509.3 | 93,289.2 | 1.50× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 76,733.3 | 51,300.0 | 1.50× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 2,976.9 | 1,989.2 | 1.50× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 2,975.4 | 1,987.7 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 45,000.0 | 30,000.0 | 1.50× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 1,410.0 | 940.0 | 1.50× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 2,978.5 | 1,984.6 | 1.50× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 2,976.9 | 1,983.1 | 1.50× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 215.5 | 143.5 | 1.50× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 2,980.0 | 1,983.1 | 1.50× faster |
| Output reuse: bitwise and **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,266.7 | 5,497.5 | 1.50× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,600.0 | 7,700.1 | 1.51× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 2,995.4 | 1,987.7 | 1.51× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 7,581.0 | 5,023.8 | 1.51× faster |
| Arguments: allclose atol | 512 × 3, float64 | 13,190.0 | 8,740.0 | 1.51× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 7,600.0 | 5,033.3 | 1.51× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 7,595.2 | 5,023.8 | 1.51× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 7,600.0 | 5,023.8 | 1.51× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 7,595.2 | 5,019.0 | 1.51× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 7,604.8 | 5,023.8 | 1.51× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 77,800.0 | 51,366.7 | 1.51× faster |
| Output reuse: square **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,590.6 | 3,687.0 | 1.52× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,972.7 | 6,572.7 | 1.52× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 183,600.0 | 120,900.0 | 1.52× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 4,709.1 | 3,100.0 | 1.52× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 4,249.0 | 2,793.5 | 1.52× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 182,700.0 | 119,933.3 | 1.52× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,488.0 | 1,632.3 | 1.52× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 4,736.4 | 3,100.0 | 1.53× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 4,881.8 | 3,190.9 | 1.53× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 13,295.0 | 8,686.0 | 1.53× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 7,895.2 | 5,157.1 | 1.53× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,027.3 | 6,545.5 | 1.53× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 11,954.6 | 7,800.0 | 1.53× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 2,300.0 | 1,500.0 | 1.53× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 56,266.7 | 36,666.7 | 1.53× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 56,333.3 | 36,700.0 | 1.53× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 11,945.5 | 7,781.8 | 1.54× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 7,885.7 | 5,133.3 | 1.54× faster |
| nvarray | 1,024 elements | 245.9 | 160.0 | 1.54× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 56,300.0 | 36,633.3 | 1.54× faster |
| nvarray | 3 elements | 134.8 | 87.7 | 1.54× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 3,049.2 | 1,983.1 | 1.54× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,300.0 | 36,600.0 | 1.54× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 7,823.8 | 5,085.7 | 1.54× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,750.0 | 6,987.5 | 1.54× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 56,266.7 | 36,566.7 | 1.54× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 19,300.0 | 12,537.5 | 1.54× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 19,287.5 | 12,525.0 | 1.54× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 19,287.5 | 12,525.0 | 1.54× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 56,566.7 | 36,733.3 | 1.54× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,599.3 | 1,038.2 | 1.54× faster |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,526.1 | 3,586.7 | 1.54× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 19,300.0 | 12,525.0 | 1.54× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 3,058.5 | 1,984.6 | 1.54× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 56,566.7 | 36,700.0 | 1.54× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 56,466.7 | 36,633.3 | 1.54× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 3,061.5 | 1,986.2 | 1.54× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 19,500.0 | 12,650.0 | 1.54× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 19,312.5 | 12,525.0 | 1.54× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 3,055.4 | 1,981.5 | 1.54× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,775.0 | 6,987.5 | 1.54× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 12,118.2 | 7,854.5 | 1.54× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 81,566.7 | 52,866.6 | 1.54× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 19,325.0 | 12,525.0 | 1.54× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,633.3 | 36,700.0 | 1.54× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 56,633.3 | 36,700.0 | 1.54× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,633.3 | 36,700.0 | 1.54× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 303.2 | 196.5 | 1.54× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 56,700.0 | 36,733.3 | 1.54× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 10,218.2 | 6,618.2 | 1.54× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 56,766.7 | 36,766.7 | 1.54× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 19,512.5 | 12,637.5 | 1.54× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 56,666.7 | 36,700.0 | 1.54× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 56,666.7 | 36,700.0 | 1.54× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 3,069.2 | 1,987.7 | 1.54× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 19,575.0 | 12,675.0 | 1.54× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 3,067.7 | 1,986.2 | 1.54× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 56,700.0 | 36,700.0 | 1.54× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 13,434.5 | 8,694.5 | 1.55× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 850.0 | 550.0 | 1.55× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 850.0 | 550.0 | 1.55× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 19,512.5 | 12,625.0 | 1.55× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 56,733.3 | 36,700.0 | 1.55× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 56,733.3 | 36,700.0 | 1.55× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,733.3 | 36,700.0 | 1.55× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 10,218.2 | 6,609.1 | 1.55× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 12,036.4 | 7,781.8 | 1.55× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 3,084.6 | 1,993.8 | 1.55× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 7,809.5 | 5,047.6 | 1.55× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 12,154.5 | 7,854.5 | 1.55× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 56,800.0 | 36,700.0 | 1.55× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 19,562.5 | 12,637.5 | 1.55× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 12,172.7 | 7,863.6 | 1.55× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 56,833.3 | 36,700.0 | 1.55× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 56,866.7 | 36,700.0 | 1.55× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 56,866.7 | 36,700.0 | 1.55× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 19,562.5 | 12,625.0 | 1.55× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,833.3 | 36,666.7 | 1.55× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 19,575.0 | 12,625.0 | 1.55× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 56,966.7 | 36,733.3 | 1.55× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 3,100.0 | 1,998.5 | 1.55× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 7,800.1 | 1.55× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 56,966.6 | 36,700.0 | 1.55× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 19,587.5 | 12,612.5 | 1.55× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 19,612.5 | 12,625.0 | 1.55× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 7,976.2 | 5,133.3 | 1.55× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,097.7 | 1,349.3 | 1.55× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 19,650.0 | 12,637.5 | 1.55× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 19,625.0 | 12,612.5 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 19,687.5 | 12,650.0 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 57,066.7 | 36,666.7 | 1.56× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 11,012.5 | 7,075.0 | 1.56× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 7,899.9 | 1.56× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 4,954.5 | 3,181.8 | 1.56× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 1,504.6 | 966.2 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 19,662.5 | 12,625.0 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 19,662.5 | 12,625.0 | 1.56× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 15,918.0 | 10,218.5 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 7,976.2 | 5,119.0 | 1.56× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 10,987.5 | 7,050.0 | 1.56× faster |
| Column-major output: divide | 99 × 331, float64, transposed | 8,478.9 | 5,432.1 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 57,233.3 | 36,666.7 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 19,687.5 | 12,600.0 | 1.56× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,395.8 | 2,812.5 | 1.56× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 2,000.3 | 1,279.7 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 7,890.5 | 5,047.6 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 19,800.0 | 12,650.0 | 1.57× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 7,909.5 | 5,052.4 | 1.57× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 8,038.1 | 5,133.3 | 1.57× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,429.2 | 2,825.0 | 1.57× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 19,775.0 | 12,612.5 | 1.57× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 19,775.0 | 12,612.5 | 1.57× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 8,019.0 | 5,114.3 | 1.57× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 3,086.2 | 1,967.7 | 1.57× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 7,947.6 | 5,066.7 | 1.57× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 19,787.5 | 12,612.5 | 1.57× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 7,928.6 | 5,052.4 | 1.57× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 4,520.8 | 2,879.2 | 1.57× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 3,087.7 | 1,966.2 | 1.57× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 19,775.0 | 12,587.5 | 1.57× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,787.5 | 6,225.0 | 1.57× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 4,393.5 | 2,793.5 | 1.57× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 19,837.5 | 12,612.5 | 1.57× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 4,529.2 | 2,875.0 | 1.58× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 19,837.5 | 12,587.5 | 1.58× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,850.0 | 6,250.0 | 1.58× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,280.5 | 812.3 | 1.58× faster |
| interp.periodic | 1,024 elements | 25,842.5 | 16,379.8 | 1.58× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 7,952.4 | 5,038.1 | 1.58× faster |
| integer add | 1,024 elements, int64 | 501.7 | 317.5 | 1.58× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 28,359.5 | 17,920.5 | 1.58× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 8,542.9 | 5,398.0 | 1.58× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 1,900.0 | 1,200.0 | 1.58× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 7,995.2 | 5,047.6 | 1.58× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 12,518.2 | 7,900.0 | 1.58× faster |
| empty | 3 elements | 134.9 | 85.0 | 1.59× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 13,160.0 | 8,290.0 | 1.59× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 12,545.5 | 7,900.0 | 1.59× faster |
| zeros | 3 elements | 134.8 | 84.9 | 1.59× faster |
| Column-major output: square | 128 × 256, float64, transposed | 5,822.9 | 3,662.8 | 1.59× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 8,033.3 | 5,052.4 | 1.59× faster |
| Column-major output: less | 128 × 256, float64, transposed | 8,768.8 | 5,513.9 | 1.59× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,933.2 | 1,214.1 | 1.59× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 10,100.0 | 6,337.5 | 1.59× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 8,138.1 | 5,100.0 | 1.60× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 83,433.3 | 52,266.7 | 1.60× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 12,727.3 | 7,972.7 | 1.60× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 12,727.3 | 7,972.7 | 1.60× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 2,683.5 | 1,679.5 | 1.60× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 8,057.1 | 5,038.1 | 1.60× faster |
| Column-major output: square | 99 × 331, float64, transposed | 5,845.2 | 3,653.7 | 1.60× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 2,666.7 | 1,666.7 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| Output reuse: subtract **Below 2.0×** | 15 × 9, float64, column-major input and output | 324.2 | 202.5 | 1.60× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 8,076.2 | 5,033.3 | 1.60× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 8,109.5 | 5,047.6 | 1.61× faster |
| Arguments: empty dtype | 512 × 3, int64 | 225.0 | 140.0 | 1.61× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 8,114.3 | 5,047.6 | 1.61× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 8,219.0 | 5,109.5 | 1.61× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,934.4 | 1,202.0 | 1.61× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 2,231.5 | 1,386.3 | 1.61× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 8,095.2 | 5,028.6 | 1.61× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,940.2 | 1,203.1 | 1.61× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 3,178.5 | 1,970.8 | 1.61× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 14,975.3 | 9,281.5 | 1.61× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 3,186.2 | 1,973.8 | 1.61× faster |
| arange: bool | 1 elements | 215.5 | 133.5 | 1.61× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 84,233.3 | 52,166.7 | 1.61× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,944.9 | 1,203.5 | 1.62× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 111,469.3 | 68,960.3 | 1.62× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 2,716.5 | 1,680.0 | 1.62× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 6,724.0 | 4,156.0 | 1.62× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,532.0 | 5,270.5 | 1.62× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,944.9 | 1,201.2 | 1.62× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 3,196.9 | 1,973.8 | 1.62× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 2,085.5 | 1,287.2 | 1.62× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 3,187.7 | 1,966.2 | 1.62× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 16,907.0 | 10,423.5 | 1.62× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 3,189.2 | 1,966.2 | 1.62× faster |
| stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 10,625.0 | 6,550.0 | 1.62× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,533.5 | 5,260.5 | 1.62× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,136.4 | 5,009.1 | 1.62× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 2,251.7 | 1,385.0 | 1.63× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 84,600.0 | 52,033.3 | 1.63× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 3,200.0 | 1,967.7 | 1.63× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 301.5 | 185.3 | 1.63× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,300.0 | 4,481.8 | 1.63× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 3, float64/float64 | 112,164.0 | 68,783.7 | 1.63× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 309.8 | 189.7 | 1.63× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,318.2 | 4,481.8 | 1.63× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 4,598.0 | 2,813.0 | 1.63× faster |
| stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 10,775.0 | 6,587.5 | 1.64× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 286.3 | 175.0 | 1.64× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 195,640.0 | 119,580.0 | 1.64× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,218.2 | 5,018.2 | 1.64× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 7,092.5 | 4,330.5 | 1.64× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,602.8 | 1,588.8 | 1.64× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 10,362.5 | 6,325.0 | 1.64× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 10,675.0 | 6,512.5 | 1.64× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 197,360.0 | 120,360.0 | 1.64× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 280.5 | 171.0 | 1.64× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,974.6 | 1,202.3 | 1.64× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 328.5 | 200.0 | 1.64× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 3,244.6 | 1,973.8 | 1.64× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 576 elements | 342.0 | 207.8 | 1.65× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,338.3 | 1,419.5 | 1.65× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 4,636.0 | 2,811.5 | 1.65× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 10,862.5 | 6,587.5 | 1.65× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,209.5 | 1,339.5 | 1.65× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 7,500.0 | 4,545.4 | 1.65× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 1,513.8 | 916.9 | 1.65× faster |
| abs | 1,024 elements | 439.9 | 266.3 | 1.65× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 8,327.3 | 5,036.4 | 1.65× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,758,320.0 | 1,062,500.0 | 1.65× faster |
| frombuffer.writable | 1,024 elements | 169.2 | 102.2 | 1.66× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 8,381.8 | 5,063.6 | 1.66× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 7,140.5 | 4,313.0 | 1.66× faster |
| sqrt | 1,024 elements | 645.8 | 390.0 | 1.66× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,090.9 | 7,890.9 | 1.66× faster |
| frombuffer.writable | 3 elements | 170.3 | 102.5 | 1.66× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 7,536.4 | 4,536.4 | 1.66× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 13,263.6 | 7,972.7 | 1.66× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 13,318.2 | 8,000.0 | 1.66× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,154.5 | 7,900.0 | 1.67× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 263,460.0 | 158,140.0 | 1.67× faster |
| absolute | 1,024 elements | 443.3 | 266.0 | 1.67× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 1,589.2 | 952.3 | 1.67× faster |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 12,177.8 | 7,293.9 | 1.67× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 2,489.5 | 1,489.5 | 1.67× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,673.7 | 1,598.2 | 1.67× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,332.4 | 1,393.4 | 1.67× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 410.8 | 245.2 | 1.67× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,338.3 | 1,395.3 | 1.68× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 1,998.2 | 1,192.0 | 1.68× faster |
| integer operator.add | 1,024 elements, int64 | 509.5 | 303.5 | 1.68× faster |
| arange: bool | 2 elements | 224.2 | 133.5 | 1.68× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,343.0 | 1,393.7 | 1.68× faster |
| Column-major output: add | 15 × 9, float64, transposed | 374.2 | 222.5 | 1.68× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 324.0 | 192.3 | 1.69× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,345.7 | 1,391.0 | 1.69× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 2,555.5 | 1,515.2 | 1.69× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,346.5 | 1,389.1 | 1.69× faster |
| Arguments: isclose atol | 512 × 3, float64 | 11,860.0 | 7,020.0 | 1.69× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 3,166.7 | 1,871.4 | 1.69× faster |
| Column-major output: multiply | 15 × 9, float64, transposed | 372.0 | 219.7 | 1.69× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 267,840.0 | 158,180.0 | 1.69× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, int64, column-major input and output | 326.0 | 192.5 | 1.69× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 324,868.7 | 191,520.0 | 1.70× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 4,876.0 | 2,871.5 | 1.70× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 22,949.5 | 13,467.0 | 1.70× faster |
| frombuffer | 3 elements | 171.5 | 100.5 | 1.71× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 7,525.0 | 4,400.0 | 1.71× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 4,998.0 | 2,919.5 | 1.71× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 4,097 × 3 | 7,262.5 | 4,237.5 | 1.71× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,538.7 | 1,480.5 | 1.71× faster |
| Output reuse: negative **Below 2.0×** | 15 × 9, float64, column-major input and output | 293.5 | 171.0 | 1.72× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 1,500.0 | 873.8 | 1.72× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 279,280.0 | 162,660.0 | 1.72× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 371.0 | 216.0 | 1.72× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 8,150.0 | 1.72× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 292.7 | 170.3 | 1.72× faster |
| Output reuse: absolute **Below 2.0×** | 15 × 9, float64, column-major input and output | 294.7 | 171.3 | 1.72× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 289.2 | 168.0 | 1.72× faster |
| Arguments: full dtype | 512 × 3, int64 | 930.0 | 540.0 | 1.72× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,288.5 | 4,231.0 | 1.72× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,724.6 | 1,580.7 | 1.72× faster |
| frombuffer | 1,024 elements | 172.3 | 99.7 | 1.73× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,850.8 | 2,228.5 | 1.73× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 8,500.0 | 1.73× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,096.7 | 2,946.5 | 1.73× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,286.0 | 4,208.0 | 1.73× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 8,199.9 | 1.73× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,233.8 | 4,754.7 | 1.73× faster |
| integer floor divide | 3 elements, int64 | 268.1 | 154.6 | 1.73× faster |
| Column-major output: add | 16 × 8, float64, transposed | 375.0 | 216.0 | 1.74× faster |
| Output reuse: floor **Below 2.0×** | 15 × 9, float64, column-major input and output | 294.0 | 169.3 | 1.74× faster |
| Column-major output: square | 15 × 9, float64, transposed | 336.2 | 193.3 | 1.74× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,080.0 | 620.0 | 1.74× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 258.3 | 148.2 | 1.74× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 295,768.8 | 169,731.0 | 1.74× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 257,320.0 | 147,620.0 | 1.74× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 8,599.9 | 1.74× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 19,149.0 | 10,971.5 | 1.75× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 7,725.0 | 4,425.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 690.2 | 395.3 | 1.75× faster |
| arcsinh | 3 elements | 297.0 | 170.0 | 1.75× faster |
| Arguments: interp boundaries | 512 elements | 1,940.0 | 1,110.0 | 1.75× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,726.3 | 1,559.6 | 1.75× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 576 elements | 1,135.0 | 649.0 | 1.75× faster |
| 2D reflected subtraction | 48 × 64 int64, reversed, scalar 17 | 2,450.0 | 1,400.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 700.0 | 400.0 | 1.75× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 2,738.6 | 1,564.9 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 952.3 | 544.1 | 1.75× faster |
| logical and: int64 / float scalar first | 576 elements | 1,139.0 | 648.5 | 1.76× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 297.7 | 169.5 | 1.76× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 337,101.5 | 191,753.8 | 1.76× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 866.0 | 492.5 | 1.76× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 3,166.7 | 1,800.0 | 1.76× faster |
| arctan | 3 elements | 287.0 | 162.8 | 1.76× faster |
| logical and: int64 / float scalar | 576 elements | 1,136.7 | 644.5 | 1.76× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 576 elements | 1,155.0 | 654.7 | 1.76× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,020.3 | 1,712.0 | 1.76× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 7,437.5 | 4,212.5 | 1.77× faster |
| Output reuse: amax **Below 2.0×** | 512 × 3, float64 | 9,257.5 | 5,242.5 | 1.77× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 712.1 | 402.3 | 1.77× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 1,540.0 | 870.0 | 1.77× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 1,612.3 | 910.8 | 1.77× faster |
| Output reuse: divide **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,161.6 | 4,604.8 | 1.77× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 530.2 | 299.0 | 1.77× faster |
| integer remainder | 3 elements, int64 | 265.9 | 149.8 | 1.78× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 262,100.0 | 147,580.0 | 1.78× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 19,841.5 | 11,164.0 | 1.78× faster |
| sqrt out **Below 2.0×** | 512 elements | 480.0 | 270.0 | 1.78× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 19,870.0 | 11,168.0 | 1.78× faster |
| Arguments: full array fill | 8 × 3, float64 | 505.5 | 284.0 | 1.78× faster |
| integer maximum | 1,024 elements, int64 | 534.4 | 299.6 | 1.78× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,400.0 | 1.79× faster |
| sinh | 3 elements | 292.0 | 163.5 | 1.79× faster |
| ones | 1,024 elements | 770.5 | 431.4 | 1.79× faster |
| Arguments: searchsorted right | 512 elements | 680.0 | 380.0 | 1.79× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 2,073.7 | 1,158.8 | 1.79× faster |
| arange: integer step | 576 elements | 464.0 | 259.2 | 1.79× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 319.2 | 178.3 | 1.79× faster |
| integer minimum | 1,024 elements, int64 | 534.9 | 298.6 | 1.79× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 74,566.7 | 41,566.7 | 1.79× faster |
| log1p | 3 elements | 292.7 | 163.0 | 1.80× faster |
| Output reuse: invert **Below 2.0×** | 15 × 9, int64, column-major input and output | 290.0 | 161.2 | 1.80× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,684.8 | 2,048.5 | 1.80× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,108.3 | 2,283.3 | 1.80× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,108.3 | 2,283.3 | 1.80× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 16,327.5 | 9,074.5 | 1.80× faster |
| arcsin | 3 elements | 289.7 | 161.0 | 1.80× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 899.9 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 7,499.9 | 1.80× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 74,466.7 | 41,366.7 | 1.80× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 900.0 | 499.9 | 1.80× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,896.5 | 1,607.0 | 1.80× faster |
| empty | 1,024 elements | 159.6 | 88.5 | 1.80× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 74,700.0 | 41,433.3 | 1.80× faster |
| Arguments: repeat counts | 8 × 3, float64 | 582.0 | 322.5 | 1.80× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 382,820.0 | 211,940.0 | 1.81× faster |
| Output reuse: divide **Below 2.0×** | 15 × 9, float64, column-major input and output | 326.5 | 180.8 | 1.81× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 7,587.5 | 4,200.0 | 1.81× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 11,880.0 | 6,570.0 | 1.81× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 576 × 3 | 2,731.6 | 1,507.0 | 1.81× faster |
| arctan2 | 3 elements | 288.0 | 158.6 | 1.82× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 **Below 2.0×** | 4,097 elements | 4,145.8 | 2,283.3 | 1.82× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 1,509.2 | 830.8 | 1.82× faster |
| integer mod | 3 elements, int64 | 272.7 | 150.0 | 1.82× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 3,008.8 | 1,654.4 | 1.82× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 4,145.8 | 2,279.2 | 1.82× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 412.3 | 226.5 | 1.82× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 3,028.1 | 1,663.2 | 1.82× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 1,593.8 | 875.4 | 1.82× faster |
| expm1 | 3 elements | 289.0 | 158.5 | 1.82× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 289.3 | 158.5 | 1.82× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 1,713.8 | 938.5 | 1.83× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,700.0 | 7,500.1 | 1.83× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 1,929.3 | 1,056.0 | 1.83× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,931.6 | 1,603.5 | 1.83× faster |
| log2 | 3 elements | 287.3 | 157.0 | 1.83× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 724.2 | 395.3 | 1.83× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 9,764.0 | 5,329.5 | 1.83× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 393,780.0 | 214,800.0 | 1.83× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,104.2 | 2,237.5 | 1.83× faster |
| size | 3 elements | 185.0 | 100.8 | 1.84× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 127,925.2 | 69,525.8 | 1.84× faster |
| Column-major output: square | 16 × 8, float64, transposed | 344.2 | 187.0 | 1.84× faster |
| exp | 3 elements | 282.5 | 153.3 | 1.84× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 576 × 3 | 2,729.8 | 1,480.7 | 1.84× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 413.5 | 224.2 | 1.84× faster |
| arange: fractional step | 576 elements | 543.0 | 294.3 | 1.85× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 5,472.5 | 2,965.5 | 1.85× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,137.5 | 2,241.7 | 1.85× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 43,266.7 | 23,433.4 | 1.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 708.6 | 383.6 | 1.85× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 272,680.0 | 147,560.0 | 1.85× faster |
| add | 1,024 elements | 512.0 | 277.0 | 1.85× faster |
| subtract | 1,024 elements | 509.4 | 275.4 | 1.85× faster |
| size | 1,024 elements | 185.5 | 100.3 | 1.85× faster |
| arange: descending float | 576 elements | 545.0 | 294.2 | 1.85× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 42,800.0 | 23,100.0 | 1.85× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,075.0 | 580.0 | 1.85× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,997.0 | 2,696.0 | 1.85× faster |
| multiply | 1,024 elements | 515.6 | 278.1 | 1.85× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,981.5 | 7,000.0 | 1.85× faster |
| log10 | 3 elements | 287.7 | 155.0 | 1.86× faster |
| 2D vector component-wise division | pre-existing rows | 279.2 | 150.4 | 1.86× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,364.0 | 734.5 | 1.86× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,157.4 | 1,161.7 | 1.86× faster |
| Column-major output: greater | 99 × 331, float64, transposed | 8,564.5 | 4,611.4 | 1.86× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 3, float64/float64 | 2,162.3 | 1,163.8 | 1.86× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 | 23,587.5 | 12,687.5 | 1.86× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,998.0 | 2,688.0 | 1.86× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 6,328.5 | 3,403.5 | 1.86× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 23,662.5 | 12,725.0 | 1.86× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 | 23,612.5 | 12,687.5 | 1.86× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 576 × 3 | 2,763.2 | 1,484.2 | 1.86× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 660.2 | 354.5 | 1.86× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 23,750.0 | 12,750.0 | 1.86× faster |
| Column-major output: subtract | 15 × 9, float64, transposed | 376.7 | 202.2 | 1.86× faster |
| square | 3 elements | 281.8 | 151.2 | 1.86× faster |
| Column-major output: subtract | 99 × 331, float64, transposed | 8,540.3 | 4,581.9 | 1.86× faster |
| Output reuse: bitwise and **Below 2.0×** | 15 × 9, int64, column-major input and output | 321.0 | 172.0 | 1.87× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 5,529.5 | 2,962.5 | 1.87× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,119.8 | 7,562.0 | 1.87× faster |
| Output reuse: square **Below 2.0×** | 8 × 3, float64 | 215.7 | 115.5 | 1.87× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 685.9 | 367.2 | 1.87× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,862.5 | 2,600.0 | 1.87× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,404.2 | 2,354.2 | 1.87× faster |
| Output reuse: amin **Below 2.0×** | 512 × 3, float64 | 9,272.5 | 4,953.7 | 1.87× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 43,066.7 | 23,000.0 | 1.87× faster |
| copysign | 1,024 elements | 742.5 | 396.2 | 1.87× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 43,133.4 | 23,000.0 | 1.88× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 42,833.3 | 22,833.3 | 1.88× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 406.7 | 216.7 | 1.88× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 695,900.0 | 370,700.0 | 1.88× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 303,646.5 | 161,495.8 | 1.88× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,420.8 | 2,350.0 | 1.88× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 854.3 | 453.7 | 1.88× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,225.0 | 4,900.0 | 1.88× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,212.5 | 2,237.5 | 1.88× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 331,740.0 | 176,160.0 | 1.88× faster |
| integer operator.power | 3 elements, int64 | 287.9 | 152.8 | 1.88× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 4,097 × 9 | 20,433.3 | 10,833.3 | 1.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,985.5 | 1,052.3 | 1.89× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,152.7 | 1,140.6 | 1.89× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 278,720.0 | 147,620.0 | 1.89× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 3,312.5 | 1,754.2 | 1.89× faster |
| log | 3 elements | 284.3 | 150.5 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 956.3 | 506.3 | 1.89× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,262.5 | 4,900.0 | 1.89× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,895.0 | 2,059.9 | 1.89× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 540.3 | 285.5 | 1.89× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 43,233.3 | 22,833.4 | 1.89× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 121,552.2 | 64,149.0 | 1.89× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,416.5 | 747.0 | 1.90× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 413.0 | 217.8 | 1.90× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 3,400.0 | 1,791.7 | 1.90× faster |
| Output reuse: bitwise xor **Below 2.0×** | 15 × 9, int64, column-major input and output | 323.7 | 170.5 | 1.90× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 2,150.5 | 1,132.5 | 1.90× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,241.7 | 2,233.3 | 1.90× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 5,695.5 | 2,998.5 | 1.90× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,156.3 | 1,135.2 | 1.90× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 570.0 | 300.0 | 1.90× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 131,815.5 | 69,373.0 | 1.90× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 3,420.8 | 1,800.0 | 1.90× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 4,097 × 3 × 3 | 20,466.7 | 10,766.7 | 1.90× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 8,555.7 | 4,500.7 | 1.90× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 322.7 | 169.8 | 1.90× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 3,391.7 | 1,783.3 | 1.90× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,837.5 | 2,541.7 | 1.90× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 3,416.7 | 1,791.7 | 1.91× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 4,097 × 3 × 3 | 20,533.3 | 10,766.7 | 1.91× faster |
| Array method: prod | 1,024 elements | 1,747.3 | 916.0 | 1.91× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,167.2 | 1,135.9 | 1.91× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 4,097 × 3 × 3 | 20,633.3 | 10,800.0 | 1.91× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,155.9 | 1,128.1 | 1.91× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 9,487.5 | 4,962.5 | 1.91× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,170.3 | 1,135.2 | 1.91× faster |
| Output reuse: bitwise or **Below 2.0×** | 15 × 9, int64, column-major input and output | 326.0 | 170.5 | 1.91× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 892,080.0 | 466,480.0 | 1.91× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 27,954,866.7 | 14,609,933.3 | 1.91× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 746.1 | 389.8 | 1.91× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 322.5 | 168.5 | 1.91× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,340.5 | 1,222.5 | 1.91× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 3,329.2 | 1,737.5 | 1.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 690.2 | 360.2 | 1.92× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 304,920.0 | 159,060.0 | 1.92× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 **Below 2.0×** | 4,097 elements | 3,291.7 | 1,716.7 | 1.92× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 419.0 | 218.5 | 1.92× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 771.1 | 402.0 | 1.92× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 384.8 | 200.5 | 1.92× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 9,525.0 | 4,962.5 | 1.92× faster |
| Column-major output: less | 99 × 331, float64, transposed | 8,531.2 | 4,441.1 | 1.92× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 **Below 2.0×** | 4,097 elements | 3,316.7 | 1,725.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 324.8 | 168.7 | 1.92× faster |
| isnan | 1,024 elements | 454.7 | 236.3 | 1.92× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 2,029.5 | 1,054.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,350.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,350.0 | 1.93× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 2,425.8 | 1,258.5 | 1.93× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 542.8 | 281.2 | 1.93× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 5,465.0 | 2,830.0 | 1.93× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 4,097 × 3 × 3 | 20,733.3 | 10,733.3 | 1.93× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,180,180.0 | 610,800.0 | 1.93× faster |
| Column-major output: less equal | 99 × 331, float64, transposed | 8,572.0 | 4,436.4 | 1.93× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 768.7 | 397.7 | 1.93× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 121,111.8 | 62,603.0 | 1.93× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 7,475.0 | 3,862.5 | 1.94× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 1,428.0 | 737.2 | 1.94× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 2,400.0 | 1,237.5 | 1.94× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 4,950.0 | 2,550.0 | 1.94× faster |
| isscalar | 1,024 elements | 438.8 | 226.0 | 1.94× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 12,163.6 | 6,263.6 | 1.94× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 3,542.9 | 1,823.8 | 1.94× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,225.0 | 1,145.3 | 1.94× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 8,036.4 | 4,136.4 | 1.94× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 12,363.6 | 6,363.6 | 1.94× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,395,720.0 | 1,232,820.0 | 1.94× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 12,172.7 | 6,263.6 | 1.94× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 685,966.7 | 352,866.6 | 1.94× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 12,372.7 | 6,363.6 | 1.94× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 8,045.5 | 4,136.4 | 1.95× faster |
| isscalar | 3 elements | 447.5 | 229.8 | 1.95× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,227.0 | 1,143.0 | 1.95× faster |
| Output reuse: logical not **Below 2.0×** | 15 × 9, float64, column-major input and output | 342.5 | 175.5 | 1.95× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,233.6 | 1,144.1 | 1.95× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,232.4 | 1,141.8 | 1.96× faster |
| isinf | 1,024 elements | 460.5 | 235.5 | 1.96× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,394.1 | 1,223.0 | 1.96× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 411.7 | 210.3 | 1.96× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,237.5 | 1,142.2 | 1.96× faster |
| signbit | 3 elements | 279.5 | 142.5 | 1.96× faster |
| Output reuse: equal **Below 2.0×** | 512 × 3, float64 | 752.7 | 383.5 | 1.96× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,650.0 | 1,350.0 | 1.96× faster |
| Array method: flatten | 3 elements | 180.2 | 91.8 | 1.96× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 3,507.2 | 1,786.3 | 1.96× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,043.0 | 1,039.5 | 1.97× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,050.0 | 10,200.0 | 1.97× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 4,684.2 | 2,380.7 | 1.97× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,682.0 | 2,376.5 | 1.97× faster |
| Column-major output: add | 15 × 9, int64, transposed | 367.0 | 186.3 | 1.97× faster |
| isfinite | 3 elements | 284.2 | 144.3 | 1.97× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 7,687.5 | 3,900.0 | 1.97× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,682.5 | 2,375.5 | 1.97× faster |
| Output reuse: greater equal **Below 2.0×** | 512 × 3, float64 | 753.0 | 382.0 | 1.97× faster |
| divmod | 1,024 elements | 7,879.9 | 3,997.1 | 1.97× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 338.7 | 171.8 | 1.97× faster |
| ndim | 1,024 elements | 155.0 | 78.5 | 1.97× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 383.7 | 194.3 | 1.98× faster |
| Arguments: empty like shape | 8 × 3, float64 | 283.5 | 143.5 | 1.98× faster |
| 2D multiply with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 547.3 | 277.0 | 1.98× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 4,700.0 | 2,377.2 | 1.98× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 716.8 | 362.5 | 1.98× faster |
| Output reuse: less equal **Below 2.0×** | 512 × 3, float64 | 753.7 | 381.0 | 1.98× faster |
| Output reuse: greater **Below 2.0×** | 512 × 3, float64 | 753.5 | 380.7 | 1.98× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,584.5 | 800.5 | 1.98× faster |
| full | 1,024 elements | 717.8 | 362.5 | 1.98× faster |
| Output reuse: not equal **Below 2.0×** | 512 × 3, float64 | 753.5 | 380.5 | 1.98× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 1,712.3 | 864.6 | 1.98× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 732.4 | 369.5 | 1.98× faster |
| Output reuse: logical and **Below 2.0×** | 15 × 9, float64, column-major input and output | 374.7 | 189.0 | 1.98× faster |
| Output reuse: less **Below 2.0×** | 512 × 3, float64 | 755.5 | 381.0 | 1.98× faster |
| Arguments: divmod partial out **Below 2.0×** | 8 × 3, float64 | 964.8 | 486.5 | 1.98× faster |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 2,005.9 | 1,010.2 | 1.99× faster |
| Output reuse: logical and **Below 2.0×** | 16 × 8, float64, column-major input and output | 374.0 | 188.3 | 1.99× faster |
| Array method: copy | 3 elements | 175.8 | 88.4 | 1.99× faster |
| Array method: astype | 3 elements | 221.7 | 111.5 | 1.99× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 3,504.8 | 1,761.9 | 1.99× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 733.6 | 368.8 | 1.99× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,393.8 | 1,202.3 | 1.99× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,389.1 | 1,199.6 | 1.99× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 7,400.0 | 3,712.5 | 1.99× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 4,933.3 | 2,475.0 | 1.99× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,397.3 | 1,202.3 | 1.99× faster |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,995.7 | 1,000.8 | 1.99× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 4,097 × 9 | 20,166.7 | 10,100.0 | 2.00× faster |
| Column-major output: sqrt | 15 × 9, float64, transposed | 350.0 | 175.2 | 2.00× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 1,327.7 | 664.0 | 2.00× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 1,612.3 | 806.2 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,399.9 | 10,200.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| in-place multiply | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.0 | 160.0 | 2.00× faster |
| ndim | 3 elements | 156.0 | 78.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,250.0 | 2.00× faster |
| sqrt out | 8 elements | 250.0 | 125.0 | 2.00× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 849.9 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,394.1 | 1,196.1 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,402.3 | 1,200.0 | 2.00× faster |
| squared length | 128 values, packed bool | 209.3 | 104.5 | 2.00× faster |
| Output reuse: Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 44,021.5 | 21,982.0 | 2.00× faster |
| stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 8,109.1 | 4,045.5 | 2.00× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 4,097 × 3 × 9 | 58,866.7 | 29,333.4 | 2.01× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 8,027.3 | 4,000.0 | 2.01× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 275,400.0 | 137,100.0 | 2.01× faster |
| stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 8,127.3 | 4,045.5 | 2.01× faster |
| empty like | 3 elements | 227.2 | 113.0 | 2.01× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 4,516.7 | 2,245.8 | 2.01× faster |
| true divide | 1,024 elements | 513.0 | 255.0 | 2.01× faster |
| arange: float stop | 10,000 elements | 3,450.5 | 1,714.2 | 2.01× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,755.1 | 1,368.7 | 2.01× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 4,520.8 | 2,245.8 | 2.01× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,752.7 | 1,367.2 | 2.01× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 733.6 | 364.1 | 2.02× faster |
| Output reuse: degrees | 8 × 3, float64 | 231.3 | 114.8 | 2.02× faster |
| Output reuse: isnan | 512 × 3, float64 | 396.0 | 196.5 | 2.02× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,736,860.0 | 860,820.0 | 2.02× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 8,054.5 | 3,990.9 | 2.02× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,284.8 | 1,132.0 | 2.02× faster |
| divide | 1,024 elements | 515.0 | 255.0 | 2.02× faster |
| Array method: copy | 1,024 elements | 359.9 | 178.2 | 2.02× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 4,707.0 | 2,329.8 | 2.02× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 761.3 | 376.6 | 2.02× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 4,703.5 | 2,324.6 | 2.02× faster |
| arccos | 3 elements | 251.4 | 124.2 | 2.02× faster |
| Column-major output: absolute | 15 × 9, float64, transposed | 341.2 | 168.5 | 2.03× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 4,097 × 3 × 9 | 58,966.7 | 29,100.0 | 2.03× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 4,097 × 3 × 9 | 59,066.7 | 29,133.3 | 2.03× faster |
| Column-major output: negative | 15 × 9, float64, transposed | 343.7 | 169.5 | 2.03× faster |
| tan | 3 elements | 250.7 | 123.4 | 2.03× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 2,312.5 | 1,137.5 | 2.03× faster |
| Output reuse: isinf | 512 × 3, float64 | 395.5 | 194.5 | 2.03× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 3,466.7 | 1,704.8 | 2.03× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 4,097 × 3 × 9 | 59,166.7 | 29,066.7 | 2.04× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 741.4 | 364.1 | 2.04× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 59,200.0 | 29,066.7 | 2.04× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 703.5 | 345.3 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,800.0 | 5,300.0 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,800.0 | 5,300.0 | 2.04× faster |
| stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 9,425.0 | 4,625.0 | 2.04× faster |
| degrees | 3 elements | 242.8 | 119.1 | 2.04× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 94,200.0 | 46,200.0 | 2.04× faster |
| isinf | 3 elements | 284.5 | 139.5 | 2.04× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,216.5 | 4,510.5 | 2.04× faster |
| Column-major output: add | 16 × 8, int64, transposed | 374.5 | 183.3 | 2.04× faster |
| square | 1,024 elements | 479.2 | 234.5 | 2.04× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 2,118.2 | 1,036.4 | 2.04× faster |
| Column-major output: bitwise xor | 99 × 331, int64, transposed | 8,715.9 | 4,261.8 | 2.05× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,100.0 | 2.05× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 44,203.0 | 21,593.0 | 2.05× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 280,560.0 | 137,040.0 | 2.05× faster |
| rad2deg | 3 elements | 242.4 | 118.4 | 2.05× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 550.8 | 268.7 | 2.05× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 341.7 | 166.8 | 2.05× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,238.5 | 4,504.0 | 2.05× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 752,400.0 | 366,733.3 | 2.05× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 559.0 | 272.3 | 2.05× faster |
| Column-major output: less | 16 × 8, float64, transposed | 361.5 | 176.0 | 2.05× faster |
| stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 9,475.0 | 4,612.5 | 2.05× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 7,550.0 | 3,675.0 | 2.05× faster |
| cos | 3 elements | 246.6 | 119.9 | 2.06× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 748.8 | 364.1 | 2.06× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 557.8 | 271.1 | 2.06× faster |
| Array method: flatten | 1,024 elements | 370.1 | 179.8 | 2.06× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 351.5 | 170.7 | 2.06× faster |
| radians | 3 elements | 242.5 | 117.7 | 2.06× faster |
| Column-major output: multiply | 99 × 331, float64, transposed | 8,548.2 | 4,148.7 | 2.06× faster |
| isnan | 3 elements | 288.0 | 139.7 | 2.06× faster |
| deg2rad | 3 elements | 242.6 | 117.7 | 2.06× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 721.1 | 349.2 | 2.06× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 3,747.6 | 1,814.3 | 2.07× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 723.0 | 350.0 | 2.07× faster |
| sin | 3 elements | 256.1 | 123.9 | 2.07× faster |
| logical and | 3 elements | 273.5 | 132.2 | 2.07× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 376.7 | 182.0 | 2.07× faster |
| minimum | 1,024 elements | 513.8 | 248.1 | 2.07× faster |
| where(condition): 1d | 8 elements | 290.0 | 140.0 | 2.07× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 41,116.0 | 19,837.0 | 2.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,912.5 | 922.7 | 2.07× faster |
| Column-major output: divide | 15 × 9, float64, transposed | 370.0 | 178.5 | 2.07× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 371,433.3 | 179,133.3 | 2.07× faster |
| maximum | 1,024 elements | 514.7 | 248.2 | 2.07× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 559.0 | 269.5 | 2.07× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,602.2 | 772.0 | 2.08× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 1,981.8 | 954.6 | 2.08× faster |
| Output reuse: logical or | 15 × 9, float64, column-major input and output | 383.8 | 184.7 | 2.08× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,089.3 | 1,005.7 | 2.08× faster |
| Column-major output: bitwise and | 99 × 331, int64, transposed | 8,697.8 | 4,184.4 | 2.08× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,947.0 | 936.5 | 2.08× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 364,378.5 | 175,092.2 | 2.08× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 41,260.0 | 19,825.0 | 2.08× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 276.0 | 132.5 | 2.08× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 563.5 | 270.5 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 2,666.4 | 1,279.7 | 2.08× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 330,120.0 | 158,340.0 | 2.08× faster |
| hypot | 3 elements | 270.3 | 129.6 | 2.09× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 368.7 | 176.7 | 2.09× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 208,800.0 | 100,033.3 | 2.09× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 734.0 | 351.6 | 2.09× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 344.0 | 164.7 | 2.09× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 740.6 | 354.7 | 2.09× faster |
| Output reuse: radians | 8 × 3, float64 | 227.2 | 108.7 | 2.09× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,450.0 | 4,999.9 | 2.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 920.0 | 440.0 | 2.09× faster |
| Column-major output: less | 15 × 9, float64, transposed | 368.0 | 176.0 | 2.09× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 733.6 | 350.8 | 2.09× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 360.5 | 172.2 | 2.09× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 721.5 | 344.5 | 2.09× faster |
| operator.divmod | 3 elements | 593.6 | 283.3 | 2.10× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 200,260.3 | 95,454.0 | 2.10× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 744,633.3 | 354,900.0 | 2.10× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 600.0 | 285.8 | 2.10× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 1,049.9 | 500.0 | 2.10× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 5,000.0 | 2.10× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 840.0 | 400.0 | 2.10× faster |
| Output reuse: copysign | 512 × 3, float64 | 939.7 | 447.2 | 2.10× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,002.3 | 952.5 | 2.10× faster |
| right shift | 1,024 elements | 552.0 | 262.6 | 2.10× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 551.0 | 262.0 | 2.10× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 748.4 | 355.9 | 2.10× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 90,233.4 | 42,900.0 | 2.10× faster |
| operator.floordiv | 3 elements | 280.8 | 133.5 | 2.10× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 350.3 | 166.5 | 2.10× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 693.8 | 329.7 | 2.10× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 | 7,237.5 | 3,437.5 | 2.11× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 3,419.1 | 1,623.8 | 2.11× faster |
| squeeze | 1 × 16 × 64 | 259.0 | 123.0 | 2.11× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 3,590.5 | 1,704.8 | 2.11× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 307.5 | 146.0 | 2.11× faster |
| Arguments: unravel index order | 8 coordinates, F order | 689.3 | 327.0 | 2.11× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 361.7 | 171.5 | 2.11× faster |
| Column-major output: logical and | 15 × 9, float64, transposed | 395.5 | 187.5 | 2.11× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 4,097 × 3 × 9 | 58,800.0 | 27,866.7 | 2.11× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 209,000.0 | 99,033.3 | 2.11× faster |
| Output reuse: logical and | 99 × 331, float64, column-major input and output | 16,532.8 | 7,831.1 | 2.11× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 5,554.2 | 2,629.6 | 2.11× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 94,766.7 | 44,833.4 | 2.11× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 3,695.2 | 1,747.6 | 2.11× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,311.3 | 1,093.0 | 2.11× faster |
| array | 3 elements | 235.6 | 111.3 | 2.12× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 170.0 | 2.12× faster |
| Output reuse: signbit | 512 × 3, float64 | 363.3 | 171.5 | 2.12× faster |
| Column-major output: bitwise or | 15 × 9, int64, transposed | 371.2 | 175.3 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 702.0 | 331.2 | 2.12× faster |
| Column-major output: not equal | 15 × 9, float64, transposed | 367.0 | 173.0 | 2.12× faster |
| nanmin | 1,024 elements, finite/NaN | 1,925.3 | 907.5 | 2.12× faster |
| sort | 16 × 64, bool, strided axis 0 | 15,084.3 | 7,108.2 | 2.12× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 575.8 | 271.2 | 2.12× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 15,703.5 | 7,397.0 | 2.12× faster |
| Output reuse: greater | 15 × 9, float64, column-major input and output | 357.3 | 168.2 | 2.12× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 90,966.7 | 42,833.3 | 2.12× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 363.7 | 171.3 | 2.12× faster |
| Column-major output: bitwise and | 15 × 9, int64, transposed | 380.2 | 179.0 | 2.12× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 7,590.9 | 3,572.7 | 2.12× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 4,097 × 3 × 9 | 58,900.0 | 27,700.0 | 2.13× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 7,790.9 | 3,663.6 | 2.13× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 840.0 | 395.0 | 2.13× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 15,746.2 | 7,404.0 | 2.13× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 365.6 | 171.9 | 2.13× faster |
| Column-major output: floor | 15 × 9, float64, transposed | 336.8 | 158.3 | 2.13× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 276.3 | 129.7 | 2.13× faster |
| full like | 1,024 elements | 872.5 | 409.8 | 2.13× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,750.7 | 5,987.5 | 2.13× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 344.5 | 161.8 | 2.13× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 4,097 × 3 × 9 | 58,966.7 | 27,666.7 | 2.13× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 7,790.9 | 3,654.6 | 2.13× faster |
| Output reuse: less equal | 15 × 9, float64, column-major input and output | 350.8 | 164.5 | 2.13× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 248.5 | 116.5 | 2.13× faster |
| Output reuse: invert | 512 × 3, int64 | 428.3 | 200.7 | 2.13× faster |
| Arguments: empty like shape | 512 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| Output reuse: not equal | 15 × 9, float64, column-major input and output | 346.2 | 162.2 | 2.13× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,032.0 | 952.0 | 2.13× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 347.0 | 162.5 | 2.14× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 363,060.0 | 170,020.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 712.5 | 333.6 | 2.14× faster |
| Column-major output: greater equal | 15 × 9, float64, transposed | 369.0 | 172.8 | 2.14× faster |
| fmax | 1,024 elements | 562.0 | 263.0 | 2.14× faster |
| Column-major output: less equal | 15 × 9, float64, transposed | 369.7 | 173.0 | 2.14× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 15,877.5 | 7,427.2 | 2.14× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 7,618.2 | 3,563.6 | 2.14× faster |
| Column-major output: equal | 15 × 9, float64, transposed | 367.3 | 171.7 | 2.14× faster |
| fmin | 1,024 elements | 558.7 | 261.0 | 2.14× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 345.7 | 161.5 | 2.14× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 367.7 | 171.8 | 2.14× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 805.3 | 376.0 | 2.14× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 346.0 | 161.5 | 2.14× faster |
| Column-major output: bitwise xor | 15 × 9, int64, transposed | 370.7 | 173.0 | 2.14× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 348.3 | 162.5 | 2.14× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 15,901.3 | 7,415.3 | 2.14× faster |
| Output reuse: add | 99 × 331, float64, column-major input and output | 8,205.3 | 3,826.3 | 2.14× faster |
| mean: empty rows | 10,000 elements | 7,081.2 | 3,300.3 | 2.15× faster |
| Output reuse: greater equal | 15 × 9, float64, column-major input and output | 349.7 | 163.0 | 2.15× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 700.8 | 326.6 | 2.15× faster |
| arange: float dtype | 10,000 elements | 3,439.5 | 1,602.7 | 2.15× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 275.2 | 128.3 | 2.15× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,960.7 | 913.2 | 2.15× faster |
| Column-major output: logical not | 15 × 9, float64, transposed | 360.2 | 167.8 | 2.15× faster |
| nanmax | 1,024 elements, finite/NaN | 1,948.3 | 906.7 | 2.15× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,528.7 | 5,824.7 | 2.15× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 16,870.3 | 7,837.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 280.0 | 130.0 | 2.15× faster |
| Output reuse: less | 15 × 9, float64, column-major input and output | 352.8 | 163.8 | 2.15× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 749.2 | 347.7 | 2.16× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 752.7 | 349.2 | 2.16× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 366.5 | 170.0 | 2.16× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 6,658.3 | 3,085.7 | 2.16× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,457.4 | 1,138.3 | 2.16× faster |
| logical and: int64 / int scalar first | 10,000 elements | 6,679.2 | 3,093.2 | 2.16× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 14,815.0 | 6,857.8 | 2.16× faster |
| copysign | 3 elements | 299.2 | 138.5 | 2.16× faster |
| logical and: int64 / int scalar | 10,000 elements | 6,672.0 | 3,087.8 | 2.16× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 6,703.3 | 3,100.3 | 2.16× faster |
| integer operator.remainder | 3 elements, int64 | 277.6 | 128.4 | 2.16× faster |
| Column-major output: greater | 15 × 9, float64, transposed | 372.5 | 172.2 | 2.16× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 390.0 | 180.2 | 2.16× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 367,780.0 | 169,760.0 | 2.17× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 650.0 | 300.0 | 2.17× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,939.0 | 894.7 | 2.17× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 398.0 | 183.5 | 2.17× faster |
| Output reuse: logical xor | 15 × 9, float64, column-major input and output | 394.8 | 182.0 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 706.6 | 325.8 | 2.17× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 378.0 | 174.2 | 2.17× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,565.0 | 721.0 | 2.17× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 359.3 | 165.5 | 2.17× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,869.9 | 2,702.5 | 2.17× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 2,260.0 | 1,040.0 | 2.17× faster |
| Output reuse: equal | 15 × 9, float64, column-major input and output | 353.2 | 162.5 | 2.17× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 1,566.0 | 720.0 | 2.18× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 270.3 | 124.3 | 2.18× faster |
| unravel index | 3 elements | 528.0 | 242.8 | 2.18× faster |
| Column-major output: greater equal | 99 × 331, float64, transposed | 8,577.6 | 3,943.3 | 2.18× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,380.9 | 1,094.5 | 2.18× faster |
| pow | 3 elements | 284.4 | 130.4 | 2.18× faster |
| Output reuse: absolute | 99 × 331, float64, column-major input and output | 5,571.8 | 2,553.9 | 2.18× faster |
| Column-major output: invert | 15 × 9, int64, transposed | 342.0 | 156.5 | 2.19× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,935.9 | 885.2 | 2.19× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 8,300.8 | 3,793.4 | 2.19× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 3,533.3 | 1,614.3 | 2.19× faster |
| where(condition): 2d | 8 × 2 | 460.0 | 210.0 | 2.19× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,300.0 | 1,050.0 | 2.19× faster |
| power | 3 elements | 286.2 | 130.6 | 2.19× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 746.5 | 340.6 | 2.19× faster |
| left shift | 1,024 elements | 533.4 | 243.3 | 2.19× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 5,522.6 | 2,518.3 | 2.19× faster |
| Output reuse: floor divide | 8 × 3, float64 | 590.5 | 269.3 | 2.19× faster |
| Output reuse: sign | 512 × 3, float64 | 961.8 | 438.5 | 2.19× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 374.0 | 170.5 | 2.19× faster |
| Output reuse: fmax | 512 × 3, float64 | 785.5 | 358.0 | 2.19× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,912.8 | 871.5 | 2.19× faster |
| rint | 3 elements | 276.5 | 125.8 | 2.20× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 550.0 | 250.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 660.0 | 300.0 | 2.20× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 512 × 3 × 9 | 8,714.3 | 3,957.1 | 2.20× faster |
| Column-major output: logical or | 15 × 9, float64, transposed | 408.0 | 185.2 | 2.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 719.5 | 326.6 | 2.20× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 512 × 64 | 101,666.7 | 46,133.3 | 2.20× faster |
| integer negative | 3 elements, int64 | 243.1 | 110.2 | 2.21× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 531.8 | 241.0 | 2.21× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 187,840.0 | 85,120.0 | 2.21× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,280.0 | 580.0 | 2.21× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 722.7 | 327.3 | 2.21× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 22,053.5 | 9,989.5 | 2.21× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 56,847.3 | 25,746.7 | 2.21× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 373.2 | 169.0 | 2.21× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 5,601.5 | 2,535.8 | 2.21× faster |
| Output reuse: multiply | 99 × 331, float64, column-major input and output | 8,249.3 | 3,734.5 | 2.21× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 709.4 | 321.1 | 2.21× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 187,860.0 | 85,020.0 | 2.21× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 390.8 | 176.7 | 2.21× faster |
| Output reuse: fmin | 512 × 3, float64 | 786.0 | 355.5 | 2.21× faster |
| concatenate | 3 elements | 447.7 | 202.3 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,099.9 | 1,400.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| Output reuse: floor | 99 × 331, float64, column-major input and output | 5,585.0 | 2,521.2 | 2.22× faster |
| ones like | 1,024 elements | 1,019.8 | 460.3 | 2.22× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,532.4 | 1,143.0 | 2.22× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 789.5 | 356.2 | 2.22× faster |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 8,264.6 | 3,728.5 | 2.22× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 719.1 | 324.2 | 2.22× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,535.9 | 1,143.0 | 2.22× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,533.2 | 1,141.4 | 2.22× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 51,200.0 | 23,066.7 | 2.22× faster |
| stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 39,066.7 | 17,600.0 | 2.22× faster |
| Output reuse: equal | 99 × 331, float64, column-major input and output | 8,405.5 | 3,785.2 | 2.22× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,968.7 | 886.5 | 2.22× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 512 × 3 × 9 | 8,757.1 | 3,942.9 | 2.22× faster |
| shape | 3 elements | 173.2 | 78.0 | 2.22× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 371.5 | 167.2 | 2.22× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,537.5 | 1,141.8 | 2.22× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 753.9 | 339.1 | 2.22× faster |
| Arguments: interp period | 512 elements | 11,240.0 | 5,055.0 | 2.22× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,669.7 | 46,173.8 | 2.22× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 346.0 | 155.5 | 2.23× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 723.4 | 325.0 | 2.23× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 342.2 | 153.8 | 2.23× faster |
| shape | 1,024 elements | 174.7 | 78.5 | 2.23× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 553.1 | 248.4 | 2.23× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,545.3 | 1,143.0 | 2.23× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,702.3 | 46,108.2 | 2.23× faster |
| integer divmod | 3 elements, int64 | 596.5 | 267.5 | 2.23× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 28,400.0 | 12,737.5 | 2.23× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 28,262.5 | 12,675.0 | 2.23× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 555.1 | 248.8 | 2.23× faster |
| fromiter | 3 elements | 424.0 | 190.0 | 2.23× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 4,556.5 | 2,041.0 | 2.23× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 722.3 | 323.4 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,186.7 | 978.5 | 2.23× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 384,833.4 | 172,166.7 | 2.24× faster |
| invert | 3 elements | 247.5 | 110.7 | 2.24× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 788.3 | 352.3 | 2.24× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 512 × 3 × 9 | 8,828.6 | 3,942.9 | 2.24× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 191,640.0 | 85,560.0 | 2.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,250.0 | 2.24× faster |
| bitwise not | 3 elements | 247.9 | 110.6 | 2.24× faster |
| isfinite | 1,024 elements | 446.0 | 199.0 | 2.24× faster |
| Column-major output: logical xor | 15 × 9, float64, transposed | 414.7 | 185.0 | 2.24× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 790.2 | 352.3 | 2.24× faster |
| Output reuse: Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 13,604.0 | 6,063.0 | 2.24× faster |
| minimum | 3 elements | 271.4 | 121.0 | 2.24× faster |
| operator.right shift | 1,024 elements | 568.2 | 253.1 | 2.25× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 556.2 | 247.7 | 2.25× faster |
| trunc | 3 elements | 285.2 | 127.0 | 2.25× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,573.3 | 3,816.5 | 2.25× faster |
| bitwise invert | 3 elements | 248.8 | 110.7 | 2.25× faster |
| result type | 1,024 elements | 152.0 | 67.5 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 376.2 | 167.2 | 2.25× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 119,852,083.3 | 53,204,483.3 | 2.25× faster |
| Arguments: transpose axes | 8 × 3, float64 | 348.8 | 154.8 | 2.25× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 1,086.0 | 481.8 | 2.25× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,009.3 | 447.5 | 2.26× faster |
| result type | 3 elements | 152.0 | 67.4 | 2.26× faster |
| Output reuse: negative | 99 × 331, float64, column-major input and output | 5,649.3 | 2,504.2 | 2.26× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 512 × 3 × 3 | 3,181.0 | 1,409.5 | 2.26× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 192,340.0 | 85,180.0 | 2.26× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 559.8 | 247.7 | 2.26× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 22,607.5 | 10,002.0 | 2.26× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 706.6 | 312.5 | 2.26× faster |
| fmin.different | 1,024 elements | 538.0 | 237.7 | 2.26× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 797.7 | 352.3 | 2.26× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,238.7 | 988.3 | 2.27× faster |
| rint | 1,024 elements | 469.7 | 207.2 | 2.27× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,782.0 | 1,667.7 | 2.27× faster |
| maximum | 3 elements | 273.7 | 120.7 | 2.27× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 2,978.7 | 1,312.7 | 2.27× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,779,180.0 | 1,224,000.0 | 2.27× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 557.0 | 245.3 | 2.27× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,391.2 | 2,373.7 | 2.27× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,441,660.0 | 634,700.0 | 2.27× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,114.8 | 1,370.3 | 2.27× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 93,533.3 | 41,133.3 | 2.27× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 742.6 | 326.6 | 2.27× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 5,495.8 | 2,416.5 | 2.27× faster |
| integer minimum | 3 elements, int64 | 264.2 | 116.1 | 2.28× faster |
| integer negative | 1,024 elements, int64 | 436.2 | 191.6 | 2.28× faster |
| Arguments: array dtype | 8 × 3, int64 | 1,653.8 | 726.0 | 2.28× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 5,806.7 | 2,548.3 | 2.28× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 93,666.7 | 41,100.0 | 2.28× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 512 × 3 × 9 | 8,600.0 | 3,771.4 | 2.28× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 550.8 | 241.4 | 2.28× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 512 × 3 × 9 | 8,971.4 | 3,928.6 | 2.28× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 760.5 | 332.8 | 2.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 719.5 | 314.8 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 555.5 | 243.0 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 714.5 | 312.5 | 2.29× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 93,433.3 | 40,866.7 | 2.29× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 877.5 | 383.8 | 2.29× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 4,097 × 3 × 3 | 20,433.3 | 8,933.3 | 2.29× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 791.8 | 346.1 | 2.29× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,669.2 | 44,859.5 | 2.29× faster |
| integer subtract | 1,024 elements, int64 | 494.3 | 215.9 | 2.29× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 4,677.5 | 2,043.0 | 2.29× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,720.0 | 44,849.0 | 2.29× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 4,097 × 3 × 3 | 20,466.7 | 8,933.3 | 2.29× faster |
| Arguments: fromiter count | 8 Python integers | 505.7 | 220.8 | 2.29× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 93,566.7 | 40,833.3 | 2.29× faster |
| integer abs | 1,024 elements, int64 | 440.5 | 192.2 | 2.29× faster |
| integer absolute | 1,024 elements, int64 | 440.7 | 192.2 | 2.29× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 92,733.3 | 40,433.3 | 2.29× faster |
| Arguments: full like array fill | 8 × 3, float64 | 620.2 | 270.2 | 2.30× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,010.0 | 440.0 | 2.30× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 94,066.6 | 40,966.7 | 2.30× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,350.0 | 2.30× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 550.0 | 239.5 | 2.30× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,100.0 | 3,090.9 | 2.30× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 35,642.0 | 15,514.5 | 2.30× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 413.0 | 179.7 | 2.30× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 512 × 3 × 3 | 3,371.4 | 1,466.7 | 2.30× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,370.2 | 2,335.1 | 2.30× faster |
| stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 39,633.4 | 17,233.3 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 109,577.2 | 47,637.7 | 2.30× faster |
| signbit | 1,024 elements | 432.5 | 188.0 | 2.30× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 512 × 3 × 3 | 3,166.7 | 1,376.2 | 2.30× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 20,633.3 | 8,966.7 | 2.30× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 552.3 | 239.8 | 2.30× faster |
| round.decimals | 3 elements | 1,554.0 | 674.7 | 2.30× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,718.8 | 1,180.5 | 2.30× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 548.8 | 238.3 | 2.30× faster |
| integer maximum | 3 elements, int64 | 265.5 | 115.3 | 2.30× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,129.2 | 6,129.5 | 2.31× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 837.5 | 363.3 | 2.31× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,008.5 | 3,472.5 | 2.31× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 872,288.2 | 378,208.0 | 2.31× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 713.7 | 309.4 | 2.31× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 846.5 | 366.8 | 2.31× faster |
| trunc | 1,024 elements | 477.3 | 206.8 | 2.31× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,030.5 | 3,478.5 | 2.31× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,118.2 | 3,081.8 | 2.31× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,940.8 | 4,736.2 | 2.31× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,040.0 | 450.0 | 2.31× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 789.1 | 341.4 | 2.31× faster |
| Output reuse: sqrt | 8 × 3, float64 | 207.5 | 89.8 | 2.31× faster |
| bitwise and | 1,024 elements | 503.5 | 217.8 | 2.31× faster |
| integer abs | 3 elements, int64 | 244.4 | 105.7 | 2.31× faster |
| arange: float stop | 576 elements | 508.8 | 220.0 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,174.6 | 1,372.7 | 2.31× faster |
| integer absolute | 3 elements, int64 | 244.1 | 105.5 | 2.31× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 104,066.6 | 44,966.7 | 2.31× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 844.5 | 364.8 | 2.31× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,565.4 | 1,108.1 | 2.32× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 35,905.0 | 15,506.0 | 2.32× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 13,849.5 | 5,981.0 | 2.32× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 4,097 × 3 × 3 | 20,533.3 | 8,866.7 | 2.32× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 371,640.0 | 160,440.0 | 2.32× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,282.8 | 7,029.0 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,200.0 | 4,400.0 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,200.0 | 4,400.0 | 2.32× faster |
| around.decimals | 3 elements | 1,523.2 | 657.0 | 2.32× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,272.7 | 3,136.4 | 2.32× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 600.0 | 258.6 | 2.32× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 47,566.6 | 20,500.0 | 2.32× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 610.9 | 263.3 | 2.32× faster |
| Array method: min | 1,024 elements | 534.6 | 230.3 | 2.32× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,714.1 | 1,168.7 | 2.32× faster |
| Array protocol: unpickle | 3 int64 elements | 2,040.9 | 878.8 | 2.32× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 112,541.3 | 48,456.5 | 2.32× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 6,875.0 | 2,960.0 | 2.32× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,494.5 | 1,504.2 | 2.32× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 512 × 3 × 9 | 8,728.6 | 3,757.1 | 2.32× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 553.9 | 238.3 | 2.32× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,290.9 | 3,136.4 | 2.32× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 9,558.2 | 4,110.7 | 2.33× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 3,677.5 | 1,581.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,717.6 | 1,168.0 | 2.33× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 588.3 | 252.7 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 602.0 | 258.6 | 2.33× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 53,850.0 | 23,133.3 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,728.9 | 1,171.9 | 2.33× faster |
| Array method: max | 1,024 elements | 537.4 | 230.7 | 2.33× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 48,066.7 | 20,633.3 | 2.33× faster |
| Arguments: sort axis | 8 × 3, float64 | 779.8 | 334.5 | 2.33× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 3,673.0 | 1,575.5 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 839.8 | 360.2 | 2.33× faster |
| Output reuse: logical not | 8 × 3, float64 | 219.2 | 94.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,737.5 | 1,173.4 | 2.33× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 700.0 | 300.0 | 2.33× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 512 × 3 × 3 | 3,323.8 | 1,423.8 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 545.3 | 233.6 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 554.7 | 237.5 | 2.34× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 790.6 | 338.3 | 2.34× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 727.0 | 310.9 | 2.34× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 838.7 | 358.6 | 2.34× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 842.2 | 359.8 | 2.34× faster |
| logical xor | 3 elements | 268.4 | 114.6 | 2.34× faster |
| operator.left shift | 1,024 elements | 548.1 | 234.1 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 564.5 | 241.0 | 2.34× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 512 × 3 × 9 | 8,771.4 | 3,742.9 | 2.34× faster |
| Column-major output: invert | 99 × 331, int64, transposed | 5,846.2 | 2,494.5 | 2.34× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,466.7 | 1,904.2 | 2.35× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 582.0 | 248.0 | 2.35× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 535.3 | 228.0 | 2.35× faster |
| Arguments: astype dtype | 8 × 3, float64 | 246.5 | 105.0 | 2.35× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,333.3 | 1,845.8 | 2.35× faster |
| Arguments: bincount weights | 512 elements | 1,080.0 | 460.0 | 2.35× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,080.0 | 460.0 | 2.35× faster |
| bitwise xor | 1,024 elements | 503.6 | 214.3 | 2.35× faster |
| floor | 1,024 elements | 439.6 | 187.0 | 2.35× faster |
| reshape | 1,024 elements | 469.0 | 199.5 | 2.35× faster |
| integer positive | 1,024 elements, int64 | 438.4 | 186.2 | 2.35× faster |
| bincount | 3 elements | 283.8 | 120.5 | 2.35× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 113,109.0 | 48,026.0 | 2.36× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,357.0 | 1,000.8 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 517.0 | 219.5 | 2.36× faster |
| transpose | 1 × 3 | 291.5 | 123.8 | 2.36× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,600.1 | 2,800.0 | 2.36× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 879,816.7 | 372,884.0 | 2.36× faster |
| bitwise or | 1,024 elements | 506.2 | 214.5 | 2.36× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 547.7 | 232.0 | 2.36× faster |
| Arguments: bincount minlength | 8 elements | 340.0 | 144.0 | 2.36× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,370.3 | 1,003.1 | 2.36× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 112,645.2 | 47,654.0 | 2.36× faster |
| bitwise not | 1,024 elements | 444.2 | 187.9 | 2.36× faster |
| sqrt | 3 elements | 240.4 | 101.7 | 2.36× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,934.3 | 817.7 | 2.37× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 1,602.0 | 677.0 | 2.37× faster |
| invert | 1,024 elements | 445.4 | 188.0 | 2.37× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 512 × 3 × 9 | 8,871.4 | 3,742.9 | 2.37× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,990.6 | 839.8 | 2.37× faster |
| transpose | 16 × 64 | 292.7 | 123.5 | 2.37× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 609.4 | 257.0 | 2.37× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 552.3 | 232.8 | 2.37× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,820.8 | 2,453.1 | 2.37× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 551.6 | 232.4 | 2.37× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,362.5 | 1,837.5 | 2.37× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,412.5 | 1,436.7 | 2.38× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 310.0 | 130.5 | 2.38× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 371,476.0 | 156,373.8 | 2.38× faster |
| empty like | 1,024 elements | 254.2 | 107.0 | 2.38× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 512 × 3 × 3 | 3,452.4 | 1,452.4 | 2.38× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,351.0 | 1,409.0 | 2.38× faster |
| bitwise invert | 1,024 elements | 447.2 | 188.0 | 2.38× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 48,000.0 | 20,166.7 | 2.38× faster |
| stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 40,066.7 | 16,833.3 | 2.38× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 340.5 | 143.0 | 2.38× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 552.7 | 232.0 | 2.38× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,777.2 | 1,584.9 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 542.3 | 227.5 | 2.38× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 544.9 | 228.5 | 2.38× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,617.0 | 678.0 | 2.38× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 53,683.3 | 22,500.0 | 2.39× faster |
| fmax | 3 elements | 311.5 | 130.5 | 2.39× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 412,791.0 | 172,931.5 | 2.39× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,441.7 | 1,858.3 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 4,100.0 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.1 | 4,100.0 | 2.39× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 545.7 | 228.1 | 2.39× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 512 × 3 × 3 | 3,509.5 | 1,466.7 | 2.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,724.6 | 720.3 | 2.39× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 555.9 | 232.0 | 2.40× faster |
| ceil | 1,024 elements | 439.2 | 183.3 | 2.40× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 512 × 3 × 3 | 3,390.5 | 1,414.3 | 2.40× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,511.2 | 5,213.5 | 2.40× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,080.0 | 450.0 | 2.40× faster |
| integer multiply | 1,024 elements, int64 | 796.7 | 331.9 | 2.40× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 560.9 | 233.6 | 2.40× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 8,738.5 | 3,638.0 | 2.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 904.7 | 376.6 | 2.40× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 559.4 | 232.8 | 2.40× faster |
| Output reuse: vecdot | 8 × 3, float64 | 542.0 | 225.2 | 2.41× faster |
| argsort | 16 × 64, bool, strided axis 0 | 16,277.3 | 6,760.5 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 516.5 | 214.5 | 2.41× faster |
| sign | 3 elements | 249.3 | 103.5 | 2.41× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 18,910.5 | 7,842.0 | 2.41× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,443.5 | 1,427.5 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 517.5 | 214.5 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 527.5 | 218.5 | 2.41× faster |
| Column-major output: floor | 99 × 331, float64, transposed | 5,840.5 | 2,417.7 | 2.42× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 549.2 | 227.3 | 2.42× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 342.5 | 141.8 | 2.42× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,899.9 | 1,200.0 | 2.42× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 5,044.0 | 2,086.0 | 2.42× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 614.1 | 253.9 | 2.42× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 321.8 | 133.0 | 2.42× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,810.0 | 6,535.0 | 2.42× faster |
| Output reuse: add | 512 × 3, float64 | 607.3 | 251.0 | 2.42× faster |
| fabs | 3 elements | 279.5 | 115.5 | 2.42× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,790.0 | 6,525.0 | 2.42× faster |
| fmin | 3 elements | 312.3 | 129.0 | 2.42× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 5,040.0 | 2,082.0 | 2.42× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,044.1 | 4,556.6 | 2.42× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 16,010.0 | 6,605.0 | 2.42× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 970.0 | 400.0 | 2.42× faster |
| positive | 3 elements | 246.0 | 101.4 | 2.43× faster |
| negative | 3 elements | 248.1 | 102.2 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 715.2 | 294.5 | 2.43× faster |
| arange | 1,024 elements | 485.8 | 200.1 | 2.43× faster |
| Arguments: eye dtype | 512 × 3, int64 | 960.0 | 395.0 | 2.43× faster |
| true divide | 3 elements | 261.8 | 107.6 | 2.43× faster |
| Output reuse: floor | 8 × 3, float64 | 215.5 | 88.5 | 2.44× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 36,862.5 | 15,137.5 | 2.44× faster |
| round.decimals | 1,024 elements | 2,208.7 | 907.0 | 2.44× faster |
| prod | 1,024 elements | 2,196.5 | 900.3 | 2.44× faster |
| count nonzero | 3 elements | 229.5 | 94.0 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 553.2 | 226.5 | 2.44× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 19,162.5 | 7,843.0 | 2.44× faster |
| Output reuse: sign | 8 × 3, float64 | 224.2 | 91.8 | 2.44× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,563.3 | 1,867.0 | 2.44× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 31,518.2 | 12,890.9 | 2.44× faster |
| integer positive | 3 elements, int64 | 248.5 | 101.6 | 2.45× faster |
| Output reuse: sum | 512 × 3, float64 | 4,025.0 | 1,645.0 | 2.45× faster |
| divide | 3 elements | 263.8 | 107.8 | 2.45× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,898.8 | 2,410.5 | 2.45× faster |
| Column-major output: logical and | 99 × 331, float64, transposed | 16,668.3 | 6,808.2 | 2.45× faster |
| Output reuse: isnan | 8 × 3, float64 | 220.5 | 90.0 | 2.45× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 757.0 | 309.0 | 2.45× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 691.5 | 282.0 | 2.45× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,570.0 | 2,270.0 | 2.45× faster |
| logical or | 3 elements | 271.6 | 110.6 | 2.45× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 25,864.0 | 10,531.5 | 2.46× faster |
| arange | 3 elements | 287.5 | 117.0 | 2.46× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 750.8 | 305.5 | 2.46× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 6,803.5 | 2,768.0 | 2.46× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,656.1 | 673.7 | 2.46× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,609.8 | 1,874.0 | 2.46× faster |
| Array protocol: pickle | 3 int64 elements | 3,185.6 | 1,295.0 | 2.46× faster |
| concatenate | 1,024 elements | 928.0 | 377.0 | 2.46× faster |
| clip | 64 × 64, int64, broadcast array bounds | 8,091.7 | 3,287.0 | 2.46× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 36,700.0 | 14,900.0 | 2.46× faster |
| Output reuse: isfinite | 8 × 3, float64 | 219.2 | 89.0 | 2.46× faster |
| Output reuse: isinf | 8 × 3, float64 | 219.3 | 89.0 | 2.46× faster |
| integer less | 1,024 elements, int64 | 454.2 | 184.3 | 2.46× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 512 × 3 × 3 | 3,452.4 | 1,400.0 | 2.47× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,947.2 | 789.3 | 2.47× faster |
| absolute | 3 elements | 251.5 | 102.0 | 2.47× faster |
| 3D vector absolute value | pre-existing rows | 251.5 | 101.8 | 2.47× faster |
| floor divide | 3 elements | 288.9 | 116.9 | 2.47× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,978.9 | 1,205.3 | 2.47× faster |
| Output reuse: ceil | 8 × 3, float64 | 214.0 | 86.5 | 2.47× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,533.5 | 1,427.2 | 2.48× faster |
| Output reuse: rint | 8 × 3, float64 | 209.2 | 84.5 | 2.48× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 552.3 | 223.0 | 2.48× faster |
| Output reuse: signbit | 8 × 3, float64 | 213.0 | 86.0 | 2.48× faster |
| around.decimals | 1,024 elements | 2,200.2 | 888.0 | 2.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,450.0 | 2,600.0 | 2.48× faster |
| Output reuse: subtract | 512 × 3, float64 | 606.7 | 244.5 | 2.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,696.9 | 683.6 | 2.48× faster |
| integer greater | 1,024 elements, int64 | 459.2 | 185.0 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 992.5 | 399.8 | 2.48× faster |
| Output reuse: multiply | 512 × 3, float64 | 606.5 | 244.3 | 2.48× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 541.5 | 218.0 | 2.48× faster |
| 2D vector absolute value | pre-existing rows | 251.4 | 101.2 | 2.48× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 555.5 | 223.4 | 2.49× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 569.1 | 228.9 | 2.49× faster |
| Output reuse: concatenate | 8 × 3, float64 | 532.7 | 214.2 | 2.49× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,842.2 | 1,142.6 | 2.49× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 264,425.0 | 106,257.8 | 2.49× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 27,833.3 | 11,183.3 | 2.49× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,847.7 | 1,144.1 | 2.49× faster |
| integer operator.subtract | 1,024 elements, int64 | 507.6 | 203.8 | 2.49× faster |
| integer less equal | 1,024 elements, int64 | 456.6 | 183.4 | 2.49× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,636.5 | 1,459.3 | 2.49× faster |
| abs | 3 elements | 251.7 | 100.9 | 2.49× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 39,162.5 | 15,687.5 | 2.50× faster |
| integer operator.negative | 1,024 elements, int64 | 450.0 | 180.2 | 2.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 663.3 | 265.6 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,017.0 | 407.3 | 2.50× faster |
| frombuffer.offset | 1,024 elements | 346.0 | 138.5 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,855.5 | 1,143.0 | 2.50× faster |
| frombuffer.offset | 3 elements | 345.5 | 138.2 | 2.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,050.0 | 420.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,859.0 | 1,143.4 | 2.50× faster |
| integer equal | 1,024 elements, int64 | 459.8 | 183.8 | 2.50× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 31,318.2 | 12,518.2 | 2.50× faster |
| integer greater equal | 1,024 elements, int64 | 459.3 | 183.6 | 2.50× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 10,450.0 | 4,175.0 | 2.50× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 57,200.0 | 22,850.0 | 2.50× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 6,965.0 | 2,782.0 | 2.50× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 3,008.8 | 1,201.8 | 2.50× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 384.5 | 153.5 | 2.50× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 29,412.0 | 11,736.5 | 2.51× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 499,800.0 | 199,380.0 | 2.51× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 15,261.3 | 6,086.8 | 2.51× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,238.0 | 2,487.2 | 2.51× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,869.1 | 1,143.8 | 2.51× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 544.9 | 217.2 | 2.51× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 512.6 | 204.1 | 2.51× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,617.2 | 1,439.5 | 2.51× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 96,333.3 | 38,333.4 | 2.51× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 7,745.5 | 3,081.8 | 2.51× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,860.0 | 740.0 | 2.51× faster |
| Output reuse: negative | 8 × 3, float64 | 217.5 | 86.5 | 2.51× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 839.0 | 333.5 | 2.52× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 512 × 3 × 3 | 3,547.6 | 1,409.5 | 2.52× faster |
| logical not | 3 elements | 246.3 | 97.9 | 2.52× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 654.3 | 259.8 | 2.52× faster |
| Output reuse: bitwise or | 99 × 331, int64, column-major input and output | 8,302.6 | 3,294.8 | 2.52× faster |
| operator.divmod | 1,024 elements | 1,945.6 | 772.0 | 2.52× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 669.5 | 265.6 | 2.52× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 512 × 3 × 3 | 3,638.1 | 1,442.9 | 2.52× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 268,761.2 | 106,570.0 | 2.52× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 567.5 | 225.0 | 2.52× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 675.4 | 267.6 | 2.52× faster |
| remainder | 1,024 elements | 7,478.4 | 2,962.6 | 2.52× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 1,703.0 | 674.5 | 2.52× faster |
| where | 1,024 elements | 1,128.6 | 446.7 | 2.53× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 3,119.3 | 1,233.3 | 2.53× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 10,562.5 | 4,175.0 | 2.53× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 550.5 | 217.5 | 2.53× faster |
| Output reuse: positive | 8 × 3, float64 | 220.3 | 87.0 | 2.53× faster |
| integer divmod | 1,024 elements, int64 | 1,934.4 | 763.9 | 2.53× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,355.0 | 930.0 | 2.53× faster |
| integer operator.absolute | 1,024 elements, int64 | 458.5 | 181.0 | 2.53× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 29,756.5 | 11,730.0 | 2.54× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 7,818.2 | 3,081.8 | 2.54× faster |
| mod | 1,024 elements | 7,515.8 | 2,961.4 | 2.54× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 1,709.5 | 673.5 | 2.54× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 618.8 | 243.8 | 2.54× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 726.8 | 286.3 | 2.54× faster |
| operator.xor | 1,024 elements | 517.6 | 203.8 | 2.54× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 557.4 | 219.5 | 2.54× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 730.1 | 287.5 | 2.54× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 664.1 | 261.3 | 2.54× faster |
| floor | 3 elements | 246.8 | 97.1 | 2.54× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 550.0 | 216.4 | 2.54× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 619.5 | 243.8 | 2.54× faster |
| integer operator.positive | 1,024 elements, int64 | 454.7 | 178.7 | 2.54× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 664.1 | 260.9 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 227,511.2 | 89,363.3 | 2.55× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 17,029.9 | 6,685.8 | 2.55× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 661.7 | 259.8 | 2.55× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 520.3 | 204.2 | 2.55× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 3,129.8 | 1,228.1 | 2.55× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 7,763.6 | 3,045.5 | 2.55× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 39,737.5 | 15,587.5 | 2.55× faster |
| Arguments: tobytes order | 8 × 3, float64 | 251.2 | 98.5 | 2.55× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 8,331.7 | 3,264.6 | 2.55× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 532.2 | 208.5 | 2.55× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,018.8 | 1,182.0 | 2.55× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,532.0 | 990.6 | 2.56× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 621.1 | 243.0 | 2.56× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,923.0 | 752.2 | 2.56× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 661.3 | 258.6 | 2.56× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,007.0 | 1,175.4 | 2.56× faster |
| integer operator.multiply | 1,024 elements, int64 | 816.2 | 318.9 | 2.56× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,013.3 | 1,177.3 | 2.56× faster |
| ceil | 3 elements | 245.8 | 96.0 | 2.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 724.6 | 282.8 | 2.56× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 2,136.5 | 833.7 | 2.56× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 7,781.8 | 3,036.4 | 2.56× faster |
| Arguments: tile reps | 512 × 3, float64 | 8,560.0 | 3,340.0 | 2.56× faster |
| reshape | 3 elements | 468.0 | 182.5 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,800.0 | 4,600.0 | 2.57× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,516.0 | 39,953.3 | 2.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 535.0 | 208.5 | 2.57× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 10,525.0 | 4,100.0 | 2.57× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,012.5 | 1,173.4 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,300.0 | 4,399.9 | 2.57× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 306,600.0 | 119,340.0 | 2.57× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,881.2 | 40,028.0 | 2.57× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,672.7 | 1,428.5 | 2.57× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 625.0 | 243.0 | 2.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 621.1 | 241.4 | 2.57× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 8,351.0 | 3,245.6 | 2.57× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,016.4 | 1,172.3 | 2.57× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,898.2 | 1,126.3 | 2.57× faster |
| stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 2,412.5 | 937.5 | 2.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 625.4 | 243.0 | 2.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 624.2 | 242.2 | 2.58× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,304.7 | 893.7 | 2.58× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 626.6 | 243.0 | 2.58× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 622.7 | 241.4 | 2.58× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,014.2 | 1,168.0 | 2.58× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 10,587.5 | 4,100.0 | 2.58× faster |
| Output reuse: add | 99 × 331, int64, column-major input and output | 8,323.3 | 3,221.2 | 2.58× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 7,211.0 | 2,790.0 | 2.58× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 2,510.2 | 971.0 | 2.59× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 38,487.5 | 14,875.0 | 2.59× faster |
| integer operator.negative | 3 elements, int64 | 258.7 | 100.0 | 2.59× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 512 × 32 | 59,833.3 | 23,116.7 | 2.59× faster |
| unravel index | 1,024 elements | 1,911.8 | 738.3 | 2.59× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,912.3 | 1,124.6 | 2.59× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 99,133.4 | 38,266.7 | 2.59× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 650.8 | 251.2 | 2.59× faster |
| multiply | 3 elements | 266.2 | 102.7 | 2.59× faster |
| bool | scalar 1,024 | 199.0 | 76.8 | 2.59× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 759.8 | 293.0 | 2.59× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,800.0 | 4,550.0 | 2.59× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 551.2 | 212.5 | 2.59× faster |
| subtract | 3 elements | 267.6 | 103.2 | 2.59× faster |
| add | 3 elements | 266.7 | 102.8 | 2.59× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 237,072.5 | 91,350.5 | 2.60× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 13,549.6 | 5,219.5 | 2.60× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 49,633.3 | 19,116.7 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 625.0 | 240.6 | 2.60× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 5,425.0 | 2,088.5 | 2.60× faster |
| Output reuse: abs | 8 × 3, float64 | 226.0 | 87.0 | 2.60× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 560.2 | 215.6 | 2.60× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,763,740.0 | 1,063,820.0 | 2.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 553.1 | 212.9 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,739.8 | 669.5 | 2.60× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 27,508.3 | 10,583.3 | 2.60× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,786.8 | 1,456.2 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 625.8 | 240.6 | 2.60× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 5,425.0 | 2,084.0 | 2.60× faster |
| integer operator.power | 1,024 elements, int64 | 1,336.1 | 513.2 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 625.0 | 239.8 | 2.61× faster |
| bool | scalar 3 | 200.3 | 76.8 | 2.61× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 252.5 | 96.7 | 2.61× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 563.3 | 215.6 | 2.61× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.1 | 2,600.0 | 2.62× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 119,122.7 | 45,531.8 | 2.62× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,559.7 | 3,271.5 | 2.62× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,085.5 | 797.0 | 2.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 560.2 | 214.1 | 2.62× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 119,356.5 | 45,610.3 | 2.62× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,793.7 | 1,449.2 | 2.62× faster |
| integer not equal | 1,024 elements, int64 | 480.6 | 183.6 | 2.62× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 403.2 | 154.0 | 2.62× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 13,639.1 | 5,208.2 | 2.62× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 119,076.0 | 45,470.0 | 2.62× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 119,083.0 | 45,471.5 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 2,100.0 | 2.62× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 13,645.7 | 5,209.8 | 2.62× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,379.5 | 1,672.0 | 2.62× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 2,996.5 | 1,143.9 | 2.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 726.6 | 277.3 | 2.62× faster |
| integer operator.invert | 3 elements, int64 | 261.7 | 99.8 | 2.62× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 799.9 | 2.63× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 512 × 128 | 33,433.3 | 12,733.4 | 2.63× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 118,656.5 | 45,184.8 | 2.63× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 119,093.3 | 45,346.7 | 2.63× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 8,356.2 | 3,181.7 | 2.63× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,996.5 | 1,140.4 | 2.63× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 560.5 | 213.3 | 2.63× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,553.2 | 3,253.7 | 2.63× faster |
| Output reuse: invert | 8 × 3, int64 | 212.5 | 80.8 | 2.63× faster |
| normalize | 1,024 elements | 1,993.0 | 756.9 | 2.63× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 561.7 | 213.3 | 2.63× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 27,350.5 | 10,384.3 | 2.63× faster |
| integer operator.invert | 1,024 elements, int64 | 461.3 | 175.0 | 2.64× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 560.2 | 212.5 | 2.64× faster |
| where(condition): 1d | 512 elements | 1,160.0 | 440.0 | 2.64× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,011.7 | 1,141.8 | 2.64× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 663.7 | 251.6 | 2.64× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,020.7 | 1,144.1 | 2.64× faster |
| atleast 1d | 3 elements | 233.0 | 88.2 | 2.64× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 100,700.0 | 38,133.3 | 2.64× faster |
| integer floor divide | 1,024 elements, int64 | 1,429.7 | 540.8 | 2.64× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,034.3 | 769.2 | 2.64× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,022.7 | 1,142.6 | 2.65× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 728.1 | 275.0 | 2.65× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,028.5 | 1,143.0 | 2.65× faster |
| atleast 1d | 1,024 elements | 234.5 | 88.5 | 2.65× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,421.2 | 1,668.5 | 2.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,400.0 | 4,300.0 | 2.65× faster |
| equal | 3 elements | 274.8 | 103.6 | 2.65× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 2,309.0 | 870.5 | 2.65× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 556.6 | 209.8 | 2.65× faster |
| Arguments: array dtype | 512 × 3, int64 | 84,810.0 | 31,960.0 | 2.65× faster |
| Output reuse: bitwise xor | 99 × 331, int64, column-major input and output | 8,277.6 | 3,117.6 | 2.66× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 561.3 | 211.3 | 2.66× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 408.0 | 153.5 | 2.66× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 556.6 | 209.4 | 2.66× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,039.8 | 1,143.0 | 2.66× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 562.1 | 211.3 | 2.66× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 557.0 | 209.4 | 2.66× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,478.5 | 931.3 | 2.66× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 28,033.3 | 10,516.7 | 2.67× faster |
| integer less | 3 elements, int64 | 267.3 | 100.3 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 558.2 | 209.4 | 2.67× faster |
| variable-count repeat | 8 elements, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,640.0 | 990.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 749.9 | 2.67× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 6,992.0 | 2,621.5 | 2.67× faster |
| integer mod | 1,024 elements, int64 | 1,423.0 | 533.3 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 627.7 | 235.2 | 2.67× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,940.0 | 1,100.0 | 2.67× faster |
| diagonal | 1 × 3 | 477.3 | 178.5 | 2.67× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 50,816.7 | 19,000.0 | 2.67× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 8,355.5 | 3,122.8 | 2.68× faster |
| greater | 3 elements | 273.0 | 102.0 | 2.68× faster |
| Arguments: bincount weights | 8 elements | 363.0 | 135.5 | 2.68× faster |
| Arguments: tobytes order | 512 × 3, float64 | 965.0 | 360.0 | 2.68× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 512 × 128 | 33,433.3 | 12,466.7 | 2.68× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 512 × 64 | 17,166.7 | 6,400.0 | 2.68× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,630.5 | 1,725.7 | 2.68× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,657.9 | 617.5 | 2.68× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,322.5 | 1,982.0 | 2.69× faster |
| copy | 1,024 elements | 525.7 | 195.7 | 2.69× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 15,978.0 | 5,947.5 | 2.69× faster |
| not equal | 3 elements | 273.1 | 101.6 | 2.69× faster |
| integer less equal | 3 elements, int64 | 266.0 | 99.0 | 2.69× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,942.0 | 722.0 | 2.69× faster |
| integer operator.absolute | 3 elements, int64 | 258.5 | 96.1 | 2.69× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,940.0 | 721.0 | 2.69× faster |
| fliplr | 1,024 elements | 286.0 | 106.2 | 2.69× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 2,297.5 | 853.5 | 2.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 916.0 | 340.2 | 2.69× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 369,880.0 | 137,320.0 | 2.69× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,505.2 | 930.0 | 2.69× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 590.3 | 219.0 | 2.70× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 512 × 64 | 17,166.7 | 6,366.6 | 2.70× faster |
| fliplr | 3 elements | 286.5 | 106.3 | 2.70× faster |
| less | 3 elements | 274.7 | 101.8 | 2.70× faster |
| sign | 1,024 elements | 967.0 | 358.4 | 2.70× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,000.0 | 2.70× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 370,940.0 | 137,360.0 | 2.70× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 4,097 × 3 × 3 | 20,166.7 | 7,466.7 | 2.70× faster |
| diagonal | 32 × 32 | 485.0 | 179.5 | 2.70× faster |
| integer add | 3 elements, int64 | 264.8 | 98.0 | 2.70× faster |
| bitwise and | 3 elements | 271.3 | 100.4 | 2.70× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,000.0 | 370.0 | 2.70× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 20,100.0 | 7,433.4 | 2.70× faster |
| Output reuse: trunc | 8 × 3, float64 | 214.5 | 79.3 | 2.71× faster |
| flip | 1,024 elements | 348.0 | 128.5 | 2.71× faster |
| Array method: all | 1,024 elements | 1,177.6 | 434.7 | 2.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 670.2 | 247.3 | 2.71× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 16,104.5 | 5,940.0 | 2.71× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,141,480.0 | 421,020.0 | 2.71× faster |
| integer equal | 3 elements, int64 | 268.5 | 99.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,700.0 | 2,100.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,274.2 | 1,942.3 | 2.72× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 512 × 32 | 61,066.7 | 22,483.3 | 2.72× faster |
| integer remainder | 1,024 elements, int64 | 1,419.3 | 522.4 | 2.72× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,250.0 | 2,300.0 | 2.72× faster |
| greater equal | 3 elements | 274.8 | 101.1 | 2.72× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 9,124.5 | 3,356.5 | 2.72× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.1 | 2,500.0 | 2.72× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.1 | 2,500.0 | 2.72× faster |
| integer greater | 3 elements, int64 | 270.0 | 99.3 | 2.72× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,019.5 | 742.2 | 2.72× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 612.5 | 225.0 | 2.72× faster |
| Arguments: argsort axis | 8 × 3, float64 | 907.2 | 333.3 | 2.72× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,541.5 | 1,667.0 | 2.72× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 4,450.0 | 1,633.3 | 2.72× faster |
| Column-major output: add | 99 × 331, int64, transposed | 8,676.8 | 3,184.5 | 2.72× faster |
| integer subtract | 3 elements, int64 | 265.0 | 97.2 | 2.73× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,675.2 | 1,714.2 | 2.73× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 4,097 elements | 4,445.8 | 1,629.2 | 2.73× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 4,097 elements | 4,458.3 | 1,633.3 | 2.73× faster |
| less equal | 3 elements | 279.9 | 102.5 | 2.73× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 7,146.0 | 2,616.5 | 2.73× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 2,989.5 | 1,094.5 | 2.73× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,555.4 | 3,129.1 | 2.73× faster |
| integer greater equal | 3 elements, int64 | 267.9 | 97.9 | 2.74× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 236,499.0 | 86,433.3 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,600.0 | 5,700.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,600.0 | 5,700.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,600.0 | 5,700.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,600.0 | 5,700.0 | 2.74× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 611.7 | 223.4 | 2.74× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,082.2 | 1,854.3 | 2.74× faster |
| integer pow | 3 elements, int64 | 264.2 | 96.4 | 2.74× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 2,485.5 | 906.2 | 2.74× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 493.0 | 179.7 | 2.74× faster |
| Arguments: interp boundaries | 8 elements | 1,031.0 | 375.8 | 2.74× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 675.8 | 246.1 | 2.75× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,561.0 | 1,660.3 | 2.75× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,672.0 | 1,336.2 | 2.75× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 28,900.0 | 10,516.7 | 2.75× faster |
| integer not equal | 3 elements, int64 | 272.2 | 99.0 | 2.75× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,567.8 | 3,114.9 | 2.75× faster |
| integer operator.less equal | 1,024 elements, int64 | 473.4 | 172.1 | 2.75× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 13,890.9 | 5,045.5 | 2.75× faster |
| 2D vector unary plus | pre-existing rows | 258.4 | 93.8 | 2.76× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 677.7 | 245.7 | 2.76× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,500.0 | 2.76× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 119,148.0 | 43,160.0 | 2.76× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,368.2 | 1,582.0 | 2.76× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 13,881.8 | 5,027.3 | 2.76× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 15,159.8 | 5,486.5 | 2.76× faster |
| 3D vector unary plus | pre-existing rows | 259.2 | 93.8 | 2.76× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 4,479.2 | 1,620.8 | 2.76× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 667.2 | 241.4 | 2.76× faster |
| integer operator.greater equal | 1,024 elements, int64 | 475.8 | 172.2 | 2.76× faster |
| integer power | 3 elements, int64 | 266.4 | 96.4 | 2.77× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 512 × 32 | 9,033.3 | 3,266.7 | 2.77× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,980.0 | 716.0 | 2.77× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,647.0 | 1,318.5 | 2.77× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 2,752.6 | 994.7 | 2.77× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,099.0 | 1,842.5 | 2.77× faster |
| Arguments: diag offset | 512 × 3, float64 | 720.0 | 260.0 | 2.77× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 119,636.3 | 43,191.3 | 2.77× faster |
| integer operator.equal | 1,024 elements, int64 | 476.7 | 171.9 | 2.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,196.5 | 792.2 | 2.77× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 7,230.0 | 2,606.0 | 2.77× faster |
| atleast 2d | 1,024 elements | 412.0 | 148.5 | 2.77× faster |
| fmin.different | 3 elements | 292.7 | 105.5 | 2.77× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,731.0 | 623.5 | 2.78× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| Column-major output: bitwise or | 99 × 331, int64, transposed | 8,703.8 | 3,132.8 | 2.78× faster |
| integer operator.positive | 3 elements, int64 | 260.3 | 93.6 | 2.78× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 41,350.0 | 14,862.5 | 2.78× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,331.0 | 1,197.2 | 2.78× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 669.5 | 240.6 | 2.78× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,587.8 | 1,648.8 | 2.78× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,300.0 | 2.78× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 482.8 | 173.4 | 2.78× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 482.8 | 173.4 | 2.78× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 231,158.0 | 82,956.8 | 2.79× faster |
| left shift | 3 elements | 269.5 | 96.5 | 2.79× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 621.9 | 222.7 | 2.79× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,344.2 | 1,197.2 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,100.0 | 5,400.0 | 2.80× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 29,600.0 | 10,575.0 | 2.80× faster |
| atleast 2d | 3 elements | 413.8 | 147.7 | 2.80× faster |
| integer operator.greater | 1,024 elements, int64 | 481.5 | 171.9 | 2.80× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,010.0 | 360.0 | 2.81× faster |
| integer multiply | 3 elements, int64 | 273.3 | 97.4 | 2.81× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 671.1 | 239.1 | 2.81× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,511.3 | 893.7 | 2.81× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,613.2 | 1,641.8 | 2.81× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 636.0 | 226.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,200.0 | 5,400.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,200.0 | 5,400.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,200.0 | 5,399.9 | 2.81× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 673.4 | 239.1 | 2.82× faster |
| bitwise xor | 3 elements | 272.5 | 96.7 | 2.82× faster |
| 2D reflected true division | 48 × 64 int64, contiguous, scalar 17 | 3,100.0 | 1,100.0 | 2.82× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 512 × 3 × 9 | 8,300.0 | 2,942.9 | 2.82× faster |
| Arguments: diag offset | 8 × 3, float64 | 695.5 | 246.5 | 2.82× faster |
| right shift | 3 elements | 271.2 | 96.0 | 2.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,499.9 | 2,300.0 | 2.83× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 600.7 | 212.5 | 2.83× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 2,757.9 | 975.4 | 2.83× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 3,992.8 | 1,412.0 | 2.83× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 245,696.3 | 86,881.0 | 2.83× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,025.0 | 716.0 | 2.83× faster |
| Output reuse: fabs | 8 × 3, float64 | 239.0 | 84.5 | 2.83× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,182.8 | 1,831.5 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 678.9 | 239.8 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 673.4 | 237.9 | 2.83× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 7,360.0 | 2,598.5 | 2.83× faster |
| matmul | 1,024 elements | 931.1 | 328.6 | 2.83× faster |
| Column-major output: sqrt | 99 × 331, float64, transposed | 10,945.8 | 3,861.9 | 2.83× faster |
| flip | 3 elements | 360.0 | 127.0 | 2.83× faster |
| integer operator.less | 1,024 elements, int64 | 485.7 | 171.3 | 2.84× faster |
| diag | 32 elements | 1,008.0 | 355.3 | 2.84× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,321.0 | 1,874.3 | 2.84× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 672.3 | 236.7 | 2.84× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 670.3 | 235.9 | 2.84× faster |
| bitwise or | 3 elements | 275.3 | 96.9 | 2.84× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 225,751.0 | 79,391.0 | 2.84× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 613.3 | 215.6 | 2.84× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 7,885.5 | 2,769.5 | 2.85× faster |
| mod | 3 elements | 289.3 | 101.5 | 2.85× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,850.5 | 999.8 | 2.85× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 614.8 | 215.6 | 2.85× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 4,348.5 | 1,525.0 | 2.85× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,778.8 | 45,860.2 | 2.85× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 131,650.5 | 46,165.5 | 2.85× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 677.3 | 237.5 | 2.85× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 677.3 | 237.5 | 2.85× faster |
| operator.floordiv | 1,024 elements | 1,443.8 | 506.2 | 2.85× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 54,250.0 | 19,016.7 | 2.85× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,700.1 | 3,400.0 | 2.85× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,440.0 | 504.6 | 2.85× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 2,697.0 | 945.0 | 2.85× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 264,139.7 | 92,524.0 | 2.85× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 131,006.0 | 45,878.2 | 2.86× faster |
| Arguments: eye dtype | 8 × 3, int64 | 773.5 | 270.8 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,097.0 | 1,784.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 3,500.0 | 2.86× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 304,684.0 | 106,638.8 | 2.86× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 131,535.3 | 46,031.8 | 2.86× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,614.0 | 1,612.5 | 2.86× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 4,365.0 | 1,525.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 2,200.0 | 2.86× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,200.0 | 4,599.9 | 2.87× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 688.3 | 239.8 | 2.87× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,379.0 | 1,874.3 | 2.87× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,458.5 | 856.5 | 2.87× faster |
| integer pow | 1,024 elements, int64 | 1,324.0 | 461.2 | 2.87× faster |
| Output reuse: sqrt | 99 × 331, float64, column-major input and output | 10,629.0 | 3,699.3 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,760.3 | 35,734.0 | 2.88× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 557.6 | 193.9 | 2.88× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 512 × 3 × 9 | 8,300.0 | 2,885.7 | 2.88× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 306,841.2 | 106,638.8 | 2.88× faster |
| remainder | 3 elements | 291.4 | 101.3 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.1 | 2,500.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.1 | 2,500.0 | 2.88× faster |
| 3D vector negation | pre-existing rows | 264.2 | 91.7 | 2.88× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,968.0 | 683.0 | 2.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,090.6 | 725.0 | 2.88× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,958.0 | 679.0 | 2.88× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 261.8 | 90.8 | 2.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,988.7 | 689.5 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 2,600.0 | 2.88× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 266,701.0 | 92,426.8 | 2.89× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,106.7 | 1,769.5 | 2.89× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,350.0 | 2,200.0 | 2.89× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,532,260.0 | 530,520.0 | 2.89× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,400.0 | 3,600.0 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| where(condition): 2d | 512 × 2 | 4,335.0 | 1,500.0 | 2.89× faster |
| Array method: max | 3 elements | 419.2 | 145.0 | 2.89× faster |
| Array method: min | 3 elements | 420.7 | 145.5 | 2.89× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,109.2 | 1,766.5 | 2.89× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 512 × 32 | 9,016.7 | 3,116.7 | 2.89× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,467.2 | 851.5 | 2.90× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 2,010.8 | 693.5 | 2.90× faster |
| squeeze | 1 × 3 | 279.3 | 96.2 | 2.90× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,778,040.0 | 612,760.0 | 2.90× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,450.0 | 3,600.0 | 2.90× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 174,512.5 | 60,048.5 | 2.91× faster |
| nonzero | 3 elements | 413.5 | 142.2 | 2.91× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,699.0 | 1,614.5 | 2.91× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,032.8 | 698.4 | 2.91× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,595.0 | 1,235.0 | 2.91× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 32,683.3 | 11,225.0 | 2.91× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,464.7 | 3,936.5 | 2.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,165.6 | 743.4 | 2.91× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 55,550.0 | 19,066.7 | 2.91× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 274,995.0 | 94,381.8 | 2.91× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,702.5 | 1,613.5 | 2.91× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 694.5 | 238.3 | 2.91× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 661.7 | 227.0 | 2.92× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 184,920.0 | 63,420.0 | 2.92× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,620.5 | 1,584.3 | 2.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,311.8 | 1,135.5 | 2.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,213.7 | 758.6 | 2.92× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 794.5 | 272.2 | 2.92× faster |
| Output reuse: fmax | 8 × 3, float64 | 376.5 | 129.0 | 2.92× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 495,120.0 | 169,640.0 | 2.92× faster |
| integer power | 1,024 elements, int64 | 1,327.2 | 454.7 | 2.92× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 3,573.0 | 1,223.5 | 2.92× faster |
| sort | 3 elements, non-monotonic | 598.7 | 205.0 | 2.92× faster |
| integer operator.not equal | 1,024 elements, int64 | 501.8 | 171.7 | 2.92× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 215,174.5 | 73,621.3 | 2.92× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,049.6 | 700.8 | 2.92× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 4,464.0 | 1,525.5 | 2.93× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,050.0 | 2.93× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,050.8 | 1,383.7 | 2.93× faster |
| 2D vector negation | pre-existing rows | 266.0 | 90.8 | 2.93× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,162.9 | 4,139.2 | 2.94× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 1,962.9 | 667.2 | 2.94× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,089.5 | 1,729.8 | 2.94× faster |
| allclose | 1,024 elements | 12,411.8 | 4,218.0 | 2.94× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 10,885.3 | 3,698.0 | 2.94× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 4,490.5 | 1,525.5 | 2.94× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 174,982.3 | 59,442.0 | 2.94× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,983.0 | 673.0 | 2.95× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,187.2 | 7,530.0 | 2.95× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 236,786.8 | 80,258.8 | 2.95× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 7,220.0 | 2,447.0 | 2.95× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 565.8 | 191.6 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,200.0 | 2.95× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 4,515.5 | 1,526.5 | 2.96× faster |
| Output reuse: logical not | 99 × 331, float64, column-major input and output | 10,271.9 | 3,470.5 | 2.96× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,399.9 | 2,500.0 | 2.96× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 698.0 | 235.8 | 2.96× faster |
| 2D vector addition | indexed row, tuple as right operand | 564.5 | 190.5 | 2.96× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,203.8 | 1,754.7 | 2.97× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 273,142.5 | 92,095.0 | 2.97× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 551.6 | 185.9 | 2.97× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,085.3 | 1,712.5 | 2.97× faster |
| 3D vector addition | indexed row, tuple as right operand | 571.8 | 192.5 | 2.97× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 237,492.5 | 79,919.5 | 2.97× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,600.0 | 2.97× faster |
| Column-major output: logical not | 99 × 331, float64, transposed | 10,520.5 | 3,538.8 | 2.97× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 4,570.8 | 1,537.5 | 2.97× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,374.7 | 1,471.5 | 2.97× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,421,040.0 | 477,560.0 | 2.98× faster |
| Array method: sum | 1,024 elements | 626.2 | 210.2 | 2.98× faster |
| isclose | 128 × 128, strided int64, broadcast column | 50,692.5 | 17,016.8 | 2.98× faster |
| eye | 32 × 32 | 1,043.5 | 350.3 | 2.98× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 4,097 × 3 × 9 | 58,700.0 | 19,700.0 | 2.98× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 8,511.7 | 2,855.8 | 2.98× faster |
| Output reuse: right shift | 512 × 3, int64 | 661.8 | 222.0 | 2.98× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 663.3 | 222.5 | 2.98× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,580.0 | 530.0 | 2.98× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 275,177.0 | 92,272.5 | 2.98× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 330,564.5 | 110,791.2 | 2.98× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 10,358.8 | 3,469.7 | 2.99× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 32,140.0 | 10,760.0 | 2.99× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 268,318.8 | 89,827.2 | 2.99× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 667.0 | 223.2 | 2.99× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 32,160.0 | 10,760.0 | 2.99× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 512 × 17 | 5,136.4 | 1,718.2 | 2.99× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,397.0 | 1,469.2 | 2.99× faster |
| intp | scalar 3 | 224.5 | 75.0 | 2.99× faster |
| Output reuse: remainder | 8 × 3, float64 | 584.0 | 195.0 | 2.99× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 557.0 | 185.9 | 3.00× faster |
| Output reuse: left shift | 512 × 3, int64 | 663.0 | 221.3 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 406.2 | 135.5 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,275.0 | 1,092.6 | 3.00× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,200.0 | 4,400.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.1 | 2,300.0 | 3.00× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 900.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place multiply | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place true divide | 1,024 elements | 900.0 | 300.0 | 3.00× faster |
| in-place floor divide | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place mod | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| in-place bitwise and | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place bitwise or | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place bitwise xor | 3 elements | 600.0 | 200.0 | 3.00× faster |
| intp | scalar 1,024 | 225.0 | 75.0 | 3.00× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,340.0 | 780.0 | 3.00× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 331,721.5 | 110,448.7 | 3.00× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,083.2 | 1,692.1 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 720.7 | 239.8 | 3.00× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,005,020.0 | 1,000,040.0 | 3.00× faster |
| int64 | scalar 1,024 | 225.5 | 75.0 | 3.01× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,287.5 | 1,758.5 | 3.01× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 4,562.5 | 1,516.7 | 3.01× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,758.3 | 916.7 | 3.01× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 3,038.1 | 1,009.5 | 3.01× faster |
| int64 | scalar 3 | 225.7 | 75.0 | 3.01× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 13,272.3 | 4,408.7 | 3.01× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,400.0 | 4,450.0 | 3.01× faster |
| Output reuse: fmin | 8 × 3, float64 | 374.5 | 124.3 | 3.01× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 13,261.7 | 4,399.7 | 3.01× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,035.0 | 675.0 | 3.01× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 682.0 | 226.2 | 3.02× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 4,625.0 | 1,533.3 | 3.02× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,298.8 | 1,093.0 | 3.02× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 681.6 | 225.8 | 3.02× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 595.7 | 197.3 | 3.02× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,950.0 | 2,299.9 | 3.02× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,600.0 | 4,500.0 | 3.02× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 8,317.0 | 2,751.9 | 3.02× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 585.5 | 193.7 | 3.02× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 4,611.5 | 1,525.5 | 3.02× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,050.0 | 2,000.0 | 3.02× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 4,616.7 | 1,525.0 | 3.03× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 10,511.8 | 3,471.7 | 3.03× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 279,651.5 | 92,337.2 | 3.03× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,510.3 | 7,431.0 | 3.03× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 571.3 | 188.3 | 3.03× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 108,418.2 | 35,737.5 | 3.03× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,200.1 | 4,350.0 | 3.03× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 459.0 | 151.2 | 3.03× faster |
| linalg.norm | 1,024 elements | 1,251.3 | 412.2 | 3.04× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 28,350.7 | 9,330.3 | 3.04× faster |
| Output reuse: add | 8 × 3, float64 | 370.0 | 121.8 | 3.04× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,097.8 | 1,677.2 | 3.04× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 59,166.7 | 19,466.7 | 3.04× faster |
| Output reuse: divide | 8 × 3, float64 | 366.2 | 120.5 | 3.04× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,098.3 | 1,677.0 | 3.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,451.8 | 477.5 | 3.04× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 335,533.2 | 110,352.3 | 3.04× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 8,340.6 | 2,740.7 | 3.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,150.0 | 3.04× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,700.0 | 4,500.0 | 3.04× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 325,168.8 | 106,759.8 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| column stack | 3 elements | 1,339.0 | 439.0 | 3.05× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 324,790.0 | 106,449.8 | 3.05× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 281,590.0 | 92,276.8 | 3.05× faster |
| diag | 3 elements | 783.5 | 256.8 | 3.05× faster |
| eye | 2 × 2 | 753.2 | 246.8 | 3.05× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,415.0 | 790.0 | 3.06× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,300.0 | 4,349.9 | 3.06× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 16,810.0 | 5,497.7 | 3.06× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,505.0 | 819.2 | 3.06× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 559.4 | 182.8 | 3.06× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,165.0 | 2,340.0 | 3.06× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 7,441.5 | 2,430.0 | 3.06× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 2,240.3 | 731.6 | 3.06× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,105.5 | 687.5 | 3.06× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 807.0 | 263.5 | 3.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,159.4 | 704.7 | 3.06× faster |
| 2D vector addition | indexed row, tuple as left operand | 575.0 | 187.6 | 3.06× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 405.1 | 132.0 | 3.07× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,500.0 | 4,400.0 | 3.07× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,499.2 | 1,465.8 | 3.07× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,089.7 | 8,498.5 | 3.07× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 339,603.0 | 110,614.2 | 3.07× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,900.0 | 4,199.9 | 3.07× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 4,970.3 | 1,616.5 | 3.07× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,046,820.0 | 990,000.0 | 3.08× faster |
| count nonzero | 128 values, packed bool | 207.0 | 67.2 | 3.08× faster |
| arange: float dtype | 576 elements | 487.5 | 158.3 | 3.08× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 588.0 | 190.9 | 3.08× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 13,649.2 | 4,428.5 | 3.08× faster |
| Array method: astype | 1,024 elements | 656.4 | 213.0 | 3.08× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 562.9 | 182.6 | 3.08× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 3,600.0 | 3.08× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 3,600.0 | 3.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,118.0 | 686.7 | 3.08× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 13,921.5 | 4,512.5 | 3.09× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 272,000.0 | 88,100.0 | 3.09× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 13,682.0 | 4,428.9 | 3.09× faster |
| 3D vector subtraction | pre-existing rows | 284.2 | 92.0 | 3.09× faster |
| column stack | 1,024 elements | 2,290.2 | 741.2 | 3.09× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,600.0 | 4,400.0 | 3.09× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 4,031.0 | 1,303.8 | 3.09× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 110,083.5 | 35,580.7 | 3.09× faster |
| 3D vector addition | indexed row, tuple as left operand | 588.4 | 190.0 | 3.10× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,038.7 | 1,303.8 | 3.10× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,564.8 | 1,473.2 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,099.9 | 1,000.0 | 3.10× faster |
| Array method: any | 3 elements | 799.0 | 257.7 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 557.0 | 179.7 | 3.10× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 287,391.0 | 92,638.3 | 3.10× faster |
| Output reuse: logical xor | 99 × 331, float64, column-major input and output | 19,219.3 | 6,192.0 | 3.10× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 5,808.2 | 1,871.3 | 3.10× faster |
| Column-major output: logical xor | 99 × 331, float64, transposed | 19,432.1 | 6,260.1 | 3.10× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,767.2 | 569.0 | 3.11× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,447.0 | 1,753.0 | 3.11× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 2,441.5 | 785.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,799.9 | 900.0 | 3.11× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 1,995.7 | 641.0 | 3.11× faster |
| clip | 1,024 elements | 2,020.6 | 648.7 | 3.11× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 8,341.4 | 2,676.4 | 3.12× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 286,802.7 | 92,013.8 | 3.12× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 568.0 | 182.2 | 3.12× faster |
| copy | 3 elements | 338.5 | 108.5 | 3.12× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,113.8 | 677.2 | 3.12× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,245.0 | 1,360.0 | 3.12× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 412.5 | 132.0 | 3.12× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 355.0 | 3.13× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 512 × 17 | 5,145.5 | 1,645.4 | 3.13× faster |
| 2D vector subtraction | pre-existing rows | 284.2 | 90.9 | 3.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,525.5 | 487.5 | 3.13× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,150.0 | 3.13× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 9,533.5 | 3,045.0 | 3.13× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 19,271.9 | 6,155.4 | 3.13× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,754.2 | 879.2 | 3.13× faster |
| random.rand | 1,024 elements | 3,848.5 | 1,228.0 | 3.13× faster |
| 3D vector component-wise division | pre-existing rows | 278.9 | 89.0 | 3.13× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 288,378.2 | 92,014.5 | 3.13× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,766.5 | 563.3 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,899.9 | 2,200.0 | 3.14× faster |
| random.rand | 3 elements | 422.0 | 134.5 | 3.14× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 578.6 | 184.4 | 3.14× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,409.0 | 1,086.3 | 3.14× faster |
| Output reuse: greater | 99 × 331, float64, column-major input and output | 8,390.5 | 2,671.6 | 3.14× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 330,543.5 | 105,234.0 | 3.14× faster |
| floor divide | 1,024 elements | 7,526.3 | 2,392.2 | 3.15× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,900.0 | 4,100.0 | 3.15× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 331,189.2 | 105,244.3 | 3.15× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,400.0 | 3.15× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 596.4 | 189.5 | 3.15× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 590.2 | 187.4 | 3.15× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 19,444.2 | 6,174.6 | 3.15× faster |
| Output reuse: less equal | 99 × 331, float64, column-major input and output | 8,380.9 | 2,659.2 | 3.15× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 2,294.7 | 728.1 | 3.15× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 451.7 | 143.0 | 3.16× faster |
| Output reuse: greater equal | 99 × 331, float64, column-major input and output | 8,362.8 | 2,646.3 | 3.16× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,355.0 | 745.0 | 3.16× faster |
| Arguments: reshape copy | 8 × 3, float64 | 707.5 | 223.8 | 3.16× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 2,070.8 | 654.5 | 3.16× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,300.0 | 4,200.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| Arguments: index tuple | 512 × 3, float64 | 950.0 | 300.0 | 3.17× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 8,310.0 | 2,622.6 | 3.17× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 582.8 | 183.8 | 3.17× faster |
| 3D vector component-wise multiplication | pre-existing rows | 283.4 | 89.4 | 3.17× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,477.2 | 780.7 | 3.17× faster |
| Output reuse: subtract | 8 × 3, float64 | 368.2 | 116.0 | 3.17× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,350.0 | 2,000.0 | 3.17× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 2,456.5 | 773.3 | 3.18× faster |
| matmul | 3 elements | 502.4 | 158.1 | 3.18× faster |
| Array method: prod | 3 elements | 479.0 | 150.7 | 3.18× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 6,749.5 | 2,123.0 | 3.18× faster |
| squared distance | 1,024 elements | 1,415.9 | 445.3 | 3.18× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 464.3 | 146.0 | 3.18× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 462.8 | 145.5 | 3.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,012.5 | 632.0 | 3.18× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 14,919.0 | 4,682.0 | 3.19× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,983.6 | 935.2 | 3.19× faster |
| 3D vector addition | pre-existing rows | 285.5 | 89.5 | 3.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,068.8 | 647.7 | 3.19× faster |
| 2D vector addition | pre-existing rows | 282.0 | 88.2 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,399.9 | 2,000.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 742.6 | 232.0 | 3.20× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,532.2 | 1,415.5 | 3.20× faster |
| 2D vector subtraction | existing row, tuple as right operand | 466.4 | 145.6 | 3.20× faster |
| 2D vector component-wise multiplication | pre-existing rows | 282.8 | 88.3 | 3.20× faster |
| logical and | 1,024 elements | 1,042.2 | 325.0 | 3.21× faster |
| Output reuse: multiply | 8 × 3, float64 | 372.2 | 116.0 | 3.21× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 833.7 | 259.7 | 3.21× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 102,440.0 | 31,840.0 | 3.22× faster |
| Column-major output: not equal | 99 × 331, float64, transposed | 8,526.1 | 2,648.2 | 3.22× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 319,257.0 | 99,130.7 | 3.22× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 102,620.0 | 31,860.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,800.0 | 4,900.0 | 3.22× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,800.0 | 4,899.9 | 3.22× faster |
| Output reuse: less | 99 × 331, float64, column-major input and output | 8,348.2 | 2,588.9 | 3.22× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 8,325.1 | 2,581.6 | 3.22× faster |
| Column-major output: equal | 99 × 331, float64, transposed | 8,554.7 | 2,651.8 | 3.23× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,300.3 | 1,023.0 | 3.23× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,550.0 | 1,100.0 | 3.23× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 111,615.5 | 34,585.0 | 3.23× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 110,777.2 | 34,309.2 | 3.23× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 110,645.5 | 34,221.5 | 3.23× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 626.5 | 193.8 | 3.23× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 837.7 | 258.7 | 3.24× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 556.6 | 171.9 | 3.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 739.5 | 228.1 | 3.24× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,900.0 | 4,900.0 | 3.24× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,900.0 | 4,900.0 | 3.24× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 8,490.0 | 2,615.7 | 3.25× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 324,728.8 | 100,024.0 | 3.25× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 110,886.8 | 34,132.8 | 3.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,960.9 | 603.1 | 3.25× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 111,098.5 | 34,170.0 | 3.25× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 20,524.7 | 6,310.8 | 3.25× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,112,840.0 | 956,060.0 | 3.26× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 195,419.5 | 60,009.8 | 3.26× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,332.8 | 1,023.2 | 3.26× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 195,133.5 | 59,830.7 | 3.26× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 111,035.8 | 34,039.5 | 3.26× faster |
| Output reuse: copysign | 8 × 3, float64 | 367.0 | 112.5 | 3.26× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,096,880.0 | 948,840.0 | 3.26× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 196,056.5 | 60,042.0 | 3.27× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 329,502.2 | 100,880.5 | 3.27× faster |
| 2D vector addition | existing row, tuple as right operand | 467.4 | 143.1 | 3.27× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,289.5 | 700.0 | 3.27× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 103,423.5 | 31,592.5 | 3.27× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,420.0 | 1,350.0 | 3.27× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 331,557.5 | 101,225.0 | 3.28× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 2,281.5 | 696.5 | 3.28× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 950.0 | 290.0 | 3.28× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,950.0 | 899.9 | 3.28× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 467.7 | 142.7 | 3.28× faster |
| Arguments: index tuple | 8 × 3, float64 | 934.8 | 285.0 | 3.28× faster |
| Output reuse: not equal | 99 × 331, float64, column-major input and output | 8,403.2 | 2,561.0 | 3.28× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,273.8 | 693.0 | 3.28× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,211.3 | 369.1 | 3.28× faster |
| linalg.det | 32 × 32 | 6,401.6 | 1,948.3 | 3.29× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,450.0 | 4,700.0 | 3.29× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 35,400.0 | 10,760.0 | 3.29× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 197,458.0 | 60,015.3 | 3.29× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 8,523.2 | 2,590.3 | 3.29× faster |
| integer divide | 3 elements, int64 | 571.4 | 173.6 | 3.29× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 111,173.0 | 33,771.0 | 3.29× faster |
| determinant | 32 × 32 | 6,387.9 | 1,940.2 | 3.29× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,420.0 | 735.0 | 3.29× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 555.9 | 168.7 | 3.29× faster |
| repeat | 1,024 elements | 1,721.7 | 522.5 | 3.30× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,475.4 | 447.7 | 3.30× faster |
| 3D vector subtraction | existing row, tuple as right operand | 486.5 | 147.6 | 3.30× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 257,827.3 | 78,202.5 | 3.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,500.0 | 4,699.9 | 3.30× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 35,500.0 | 10,760.0 | 3.30× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,200.0 | 4,000.0 | 3.30× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 1,745.0 | 527.5 | 3.31× faster |
| equal | 1,024 elements | 616.0 | 186.1 | 3.31× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,231.7 | 674.3 | 3.31× faster |
| integer operator.less | 3 elements, int64 | 286.2 | 86.5 | 3.31× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,153.8 | 952.5 | 3.31× faster |
| not equal | 1,024 elements | 612.1 | 184.8 | 3.31× faster |
| integer operator.less equal | 3 elements, int64 | 284.9 | 85.9 | 3.32× faster |
| operator.matmul | 1,024 elements | 959.0 | 289.0 | 3.32× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,923.5 | 1,182.2 | 3.32× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,950.0 | 3,900.0 | 3.32× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 3,024.6 | 910.5 | 3.32× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,645.3 | 1,398.0 | 3.32× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 260,893.5 | 78,500.2 | 3.32× faster |
| greater | 1,024 elements | 618.4 | 186.0 | 3.32× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,030.0 | 610.0 | 3.33× faster |
| operator.right shift | 3 elements | 285.5 | 85.7 | 3.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,999.9 | 1,799.9 | 3.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,994.9 | 598.4 | 3.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,313.3 | 693.8 | 3.33× faster |
| less | 1,024 elements | 614.2 | 184.2 | 3.33× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 681.3 | 203.9 | 3.34× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 267,417.0 | 80,012.8 | 3.34× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 3,106.2 | 929.2 | 3.34× faster |
| 2D vector addition | existing row, tuple as left operand | 466.9 | 139.7 | 3.34× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,300.0 | 687.7 | 3.34× faster |
| integer operator.equal | 3 elements, int64 | 287.6 | 86.0 | 3.35× faster |
| greater equal | 1,024 elements | 615.6 | 184.0 | 3.35× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 271,066.7 | 81,000.0 | 3.35× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 335,118.5 | 100,116.3 | 3.35× faster |
| less equal | 1,024 elements | 621.0 | 185.4 | 3.35× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,231.2 | 964.7 | 3.35× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,997.0 | 596.0 | 3.35× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 3,050.9 | 910.5 | 3.35× faster |
| integer operator.greater equal | 3 elements, int64 | 288.2 | 86.0 | 3.35× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,000.4 | 596.9 | 3.35× faster |
| integer true divide | 3 elements, int64 | 581.2 | 173.4 | 3.35× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 137,000.0 | 40,866.7 | 3.35× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,337.5 | 697.0 | 3.35× faster |
| integer operator.subtract | 3 elements, int64 | 283.6 | 84.5 | 3.35× faster |
| operator.left shift | 3 elements | 290.1 | 86.3 | 3.36× faster |
| integer operator.bitwise and | 3 elements, int64 | 288.5 | 85.8 | 3.36× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 3,087.7 | 918.5 | 3.36× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,737.5 | 516.7 | 3.36× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 2,002.0 | 595.0 | 3.36× faster |
| integer operator.not equal | 3 elements, int64 | 289.4 | 86.0 | 3.37× faster |
| 2D vector subtraction | existing row, tuple as left operand | 470.8 | 139.8 | 3.37× faster |
| integer operator.add | 3 elements, int64 | 283.0 | 84.0 | 3.37× faster |
| operator.xor | 3 elements | 288.3 | 85.6 | 3.37× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 2,004.0 | 595.0 | 3.37× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 2,028.0 | 602.0 | 3.37× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 2,009.0 | 596.0 | 3.37× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 271,271.0 | 80,472.7 | 3.37× faster |
| Arguments: searchsorted right | 8 elements | 640.5 | 190.0 | 3.37× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 3,010.5 | 893.0 | 3.37× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,035.5 | 603.5 | 3.37× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 2,034.0 | 603.0 | 3.37× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,004,358.3 | 297,684.5 | 3.37× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,230.7 | 955.7 | 3.38× faster |
| diff | 3 elements | 1,334.7 | 394.5 | 3.38× faster |
| integer operator.greater | 3 elements, int64 | 287.9 | 85.1 | 3.38× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,149.1 | 635.1 | 3.38× faster |
| count nonzero | 1,024 elements | 592.7 | 175.0 | 3.39× faster |
| integer operator.bitwise or | 3 elements, int64 | 290.5 | 85.8 | 3.39× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,400.0 | 3,950.0 | 3.39× faster |
| cumprod | 1,024 elements | 4,331.0 | 1,276.0 | 3.39× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 5,444.5 | 1,603.5 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| count nonzero | 16,384 values, packed bool | 790.0 | 232.3 | 3.40× faster |
| logical or | 1,024 elements | 1,041.8 | 305.8 | 3.41× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 475.4 | 139.5 | 3.41× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 3,019.0 | 885.7 | 3.41× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 850.0 | 3.41× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,145.2 | 335.5 | 3.41× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 493.3 | 144.4 | 3.42× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,921.5 | 562.2 | 3.42× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 1,938.7 | 566.4 | 3.42× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 3,045.6 | 889.5 | 3.42× faster |
| Output reuse: logical not | 512 × 3, float64 | 797.8 | 232.8 | 3.43× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 458.2 | 133.6 | 3.43× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 680.0 | 198.3 | 3.43× faster |
| 3D vector addition | existing row, tuple as right operand | 495.4 | 144.3 | 3.43× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 67,825.5 | 19,754.5 | 3.43× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 5,008.3 | 1,458.3 | 3.43× faster |
| isclose | 1,024 elements | 11,097.8 | 3,229.7 | 3.44× faster |
| random.uniform | 1,024 elements | 4,744.0 | 1,380.0 | 3.44× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,098,220.0 | 609,720.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,962.5 | 1,149.0 | 3.45× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 714.1 | 207.0 | 3.45× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,173.7 | 629.8 | 3.45× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 276,578.8 | 80,123.5 | 3.45× faster |
| integer operator.multiply | 3 elements, int64 | 288.5 | 83.5 | 3.45× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 347,662.2 | 100,632.5 | 3.45× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,247,140.0 | 1,227,740.0 | 3.46× faster |
| diff | 1,024 elements | 1,626.8 | 469.8 | 3.46× faster |
| trace | 32 × 32 | 768.3 | 221.7 | 3.46× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,177.7 | 917.2 | 3.46× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,112.2 | 1,475.5 | 3.46× faster |
| rollaxis | 16 × 64 | 536.3 | 154.8 | 3.47× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,200.0 | 1,500.0 | 3.47× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,350.0 | 3,850.0 | 3.47× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 16,300.0 | 4,699.9 | 3.47× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 138,400.0 | 39,900.0 | 3.47× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,951.7 | 1,139.0 | 3.47× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 715.6 | 206.3 | 3.47× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,098.0 | 604.0 | 3.47× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 557.8 | 160.5 | 3.47× faster |
| 3D vector subtraction | existing row, tuple as left operand | 492.9 | 141.7 | 3.48× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 490.2 | 141.0 | 3.48× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 14,236.4 | 4,090.9 | 3.48× faster |
| array equiv | 3 elements | 1,151.3 | 330.7 | 3.48× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,155.0 | 619.0 | 3.48× faster |
| rollaxis | 1 × 3 | 534.7 | 153.5 | 3.48× faster |
| all | 1,024 elements | 1,594.2 | 457.6 | 3.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 3,960.0 | 1,136.5 | 3.48× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,099.9 | 1,750.0 | 3.49× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,478.5 | 424.0 | 3.49× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 14,236.4 | 4,081.8 | 3.49× faster |
| squared length | 16,384 values, packed bool | 788.5 | 226.0 | 3.49× faster |
| Output reuse: positive | 512 × 3, float64 | 760.8 | 218.0 | 3.49× faster |
| array equal | 3 elements | 969.0 | 277.5 | 3.49× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 7,209.1 | 2,063.6 | 3.49× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 2,028.5 | 580.5 | 3.49× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 470.8 | 134.7 | 3.49× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 348,512.3 | 99,714.5 | 3.50× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 373,612.7 | 106,768.3 | 3.50× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 1,049.9 | 300.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,150.0 | 900.0 | 3.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 700.0 | 200.0 | 3.50× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 17,733.4 | 5,066.7 | 3.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 672.7 | 192.2 | 3.50× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,450.0 | 4,699.9 | 3.50× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,668,420.0 | 476,620.0 | 3.50× faster |
| Arguments: unique equal nan | 512 elements | 7,920.0 | 2,260.0 | 3.50× faster |
| 3D vector addition | existing row, tuple as left operand | 494.5 | 141.1 | 3.50× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 23,718.4 | 6,767.7 | 3.50× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 2,041.4 | 582.0 | 3.51× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 185,640.0 | 52,920.0 | 3.51× faster |
| dot | 1,024 elements | 848.2 | 241.6 | 3.51× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,300.0 | 370.0 | 3.51× faster |
| logical xor | 1,024 elements | 944.3 | 268.4 | 3.52× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 35,248.0 | 10,015.0 | 3.52× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 24,600.0 | 6,987.5 | 3.52× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 19,833.3 | 5,633.3 | 3.52× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 14,860.0 | 4,220.0 | 3.52× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 24,625.0 | 6,987.5 | 3.52× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,096.7 | 1,446.1 | 3.52× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 68,066.7 | 19,300.0 | 3.53× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 2,021.1 | 572.3 | 3.53× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,299.9 | 1,500.0 | 3.53× faster |
| ravel multi index | 3 elements | 686.7 | 194.3 | 3.54× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 557.0 | 157.4 | 3.54× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,740.2 | 774.2 | 3.54× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 695,543.2 | 196,512.0 | 3.54× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 68,100.0 | 19,233.3 | 3.54× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,930.0 | 545.0 | 3.54× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 2,018.0 | 569.5 | 3.54× faster |
| vstack | 1,024 elements | 2,022.7 | 570.8 | 3.54× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 681.3 | 192.2 | 3.54× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,989.8 | 561.3 | 3.54× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,499.9 | 1,550.0 | 3.55× faster |
| coplanar: integer points | 10,000 elements | 66,404.8 | 18,712.5 | 3.55× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 1,996.2 | 562.5 | 3.55× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 554.7 | 156.2 | 3.55× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,352.5 | 1,225.0 | 3.55× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 7,463.6 | 2,100.0 | 3.55× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 284,141.0 | 79,944.0 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 450.0 | 3.56× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 471.5 | 132.6 | 3.56× faster |
| positive | 1,024 elements | 662.5 | 186.1 | 3.56× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,925.0 | 540.0 | 3.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,025.4 | 568.0 | 3.57× faster |
| broadcast arrays | 1,024 elements | 870.7 | 244.0 | 3.57× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,862.3 | 1,082.0 | 3.57× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,369.0 | 1,223.5 | 3.57× faster |
| Output reuse: maximum | 8 × 3, float64 | 377.7 | 105.7 | 3.57× faster |
| inner | 1,024 elements | 983.2 | 275.3 | 3.57× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,930.0 | 540.0 | 3.57× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,032.0 | 2,523.8 | 3.58× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 632.0 | 176.6 | 3.58× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 379,913.7 | 106,123.2 | 3.58× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 286,498.0 | 79,947.5 | 3.58× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 652.3 | 182.0 | 3.58× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 1,930.0 | 538.0 | 3.59× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,745.0 | 1,043.5 | 3.59× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,137.5 | 1,152.8 | 3.59× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 7,481.8 | 2,081.8 | 3.59× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 14,281.8 | 3,972.7 | 3.59× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 9,350.0 | 2,600.0 | 3.60× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 14,254.5 | 3,963.6 | 3.60× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,220.6 | 339.2 | 3.60× faster |
| identity | 32 × 32 | 1,369.5 | 380.5 | 3.60× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 25,375.0 | 7,050.0 | 3.60× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 900.0 | 250.0 | 3.60× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 749.9 | 3.60× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 190,800.0 | 52,980.0 | 3.60× faster |
| divmod | 3 elements | 602.0 | 167.1 | 3.60× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 190,900.0 | 52,980.0 | 3.60× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 36,633.3 | 10,166.7 | 3.60× faster |
| broadcast arrays | 3 elements | 872.0 | 242.0 | 3.60× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 625.0 | 173.4 | 3.60× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,098.0 | 2,523.4 | 3.61× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 653.5 | 181.2 | 3.61× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 664.8 | 184.4 | 3.61× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 185.9 | 51.6 | 3.61× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 25,425.0 | 7,050.0 | 3.61× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 19,866.7 | 5,500.0 | 3.61× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,928.1 | 810.5 | 3.61× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 643.7 | 178.1 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 652.3 | 180.5 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 652.7 | 180.5 | 3.62× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 14,281.8 | 3,945.5 | 3.62× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,924.6 | 807.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| ix | 1,024 elements | 1,501.7 | 414.1 | 3.63× faster |
| integer operator.matmul | 3 elements, int64 | 497.8 | 137.2 | 3.63× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 494.9 | 136.4 | 3.63× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 3,801.0 | 1,046.0 | 3.63× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,502.7 | 688.3 | 3.64× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 187.5 | 51.6 | 3.64× faster |
| logical not | 1,024 elements | 694.0 | 190.8 | 3.64× faster |
| Output reuse: mean | 512 × 3, float64 | 5,452.7 | 1,498.8 | 3.64× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 14,290.9 | 3,927.3 | 3.64× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 3,805.5 | 1,045.5 | 3.64× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 641.4 | 176.2 | 3.64× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,946.8 | 1,358.5 | 3.64× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 10,775.0 | 2,959.0 | 3.64× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,434.4 | 668.0 | 3.64× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 488.8 | 134.1 | 3.64× faster |
| Output reuse: minimum | 8 × 3, float64 | 377.2 | 103.5 | 3.64× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,200.0 | 1,700.0 | 3.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,060.5 | 564.8 | 3.65× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,307.4 | 906.6 | 3.65× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 17,766.7 | 4,866.7 | 3.65× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 3,822.0 | 1,046.0 | 3.65× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,831.6 | 1,046.5 | 3.66× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 24,732.8 | 6,751.7 | 3.66× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 3,852.5 | 1,051.5 | 3.66× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,530.1 | 690.2 | 3.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 1,500.0 | 3.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 189.1 | 51.6 | 3.67× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,848.4 | 1,048.8 | 3.67× faster |
| Output reuse: logical or | 99 × 331, float64, column-major input and output | 24,910.8 | 6,788.8 | 3.67× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,383.4 | 377.0 | 3.67× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 232,760.0 | 63,420.0 | 3.67× faster |
| Array protocol: iter | 3 int64 elements | 396.8 | 108.1 | 3.67× faster |
| Output reuse: prod | 512 × 3, float64 | 3,835.8 | 1,044.8 | 3.67× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,469.2 | 400.0 | 3.67× faster |
| flatnonzero | 3 elements | 781.5 | 212.8 | 3.67× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,843.4 | 1,046.1 | 3.67× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 9,316.7 | 2,533.3 | 3.68× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 669.5 | 182.0 | 3.68× faster |
| Arguments: astype dtype | 512 × 3, float64 | 920.0 | 250.0 | 3.68× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 12,304.7 | 3,342.3 | 3.68× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 624.2 | 169.5 | 3.68× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 205,113.0 | 55,686.0 | 3.68× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 184.4 | 50.0 | 3.69× faster |
| trace | 1 × 3 | 759.2 | 205.8 | 3.69× faster |
| Arguments: full array fill | 512 × 3, float64 | 1,920.0 | 520.0 | 3.69× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 12,292.5 | 3,328.7 | 3.69× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,094.5 | 567.2 | 3.69× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,010.3 | 1,355.8 | 3.70× faster |
| Arguments: take clip | 8 × 3, float64 | 706.0 | 191.0 | 3.70× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,894.7 | 780.7 | 3.71× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 9,806.0 | 2,644.0 | 3.71× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 12,927.3 | 3,485.3 | 3.71× faster |
| argsort | 64 × 64, bool, strided axis 0 | 30,320.5 | 8,164.5 | 3.71× faster |
| Column-major output: logical or | 99 × 331, float64, transposed | 25,494.7 | 6,861.3 | 3.72× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,084.4 | 560.9 | 3.72× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,052.7 | 552.3 | 3.72× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 372,140.2 | 100,092.7 | 3.72× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 241,160.0 | 64,780.0 | 3.72× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 3,248,260.0 | 872,440.0 | 3.72× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,714.6 | 460.4 | 3.72× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 561.7 | 150.8 | 3.73× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 1,998.8 | 536.3 | 3.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,322.7 | 891.0 | 3.73× faster |
| distance | 1,024 elements | 1,858.4 | 497.9 | 3.73× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 36,700.0 | 9,833.3 | 3.73× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,599.9 | 1,500.0 | 3.73× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,641.0 | 975.2 | 3.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 749.9 | 3.73× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 625.0 | 167.2 | 3.74× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,163.0 | 1,647.8 | 3.74× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,093.0 | 559.4 | 3.74× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 231,742.5 | 61,931.5 | 3.74× faster |
| Output reuse: round | 512 × 3, float64 | 816.8 | 218.2 | 3.74× faster |
| where | 3 elements | 523.1 | 139.8 | 3.74× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 655.1 | 175.0 | 3.74× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 24,437.5 | 6,525.0 | 3.75× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 369,060.7 | 98,508.7 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,628.9 | 701.6 | 3.75× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 24,312.5 | 6,487.5 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,241.0 | 330.7 | 3.75× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 374,107.5 | 99,636.2 | 3.75× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 666.0 | 177.3 | 3.76× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 206,222.0 | 54,905.0 | 3.76× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 193.7 | 51.6 | 3.76× faster |
| ix | 3 elements | 1,499.7 | 398.9 | 3.76× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 205,676.8 | 54,694.8 | 3.76× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 561.3 | 149.2 | 3.76× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,933.3 | 778.9 | 3.77× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 671.5 | 178.1 | 3.77× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,305.3 | 876.8 | 3.77× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 630.5 | 167.2 | 3.77× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 24,325.0 | 6,450.0 | 3.77× faster |
| interp.unordered | 3 elements | 671.5 | 178.0 | 3.77× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,371.5 | 893.0 | 3.78× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 233,744.0 | 61,887.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,399.9 | 900.0 | 3.78× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 241,680.0 | 63,960.0 | 3.78× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 560.2 | 148.0 | 3.78× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 242,940.0 | 64,180.0 | 3.79× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 195.3 | 51.6 | 3.79× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 24,350.0 | 6,425.0 | 3.79× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,262,660.0 | 596,960.0 | 3.79× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 910.0 | 240.0 | 3.79× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 3,342,060.0 | 881,160.0 | 3.79× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,002.0 | 527.7 | 3.79× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 746.5 | 196.8 | 3.79× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,444.3 | 907.5 | 3.80× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,483.8 | 917.8 | 3.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,248.4 | 855.1 | 3.80× faster |
| array equiv | 1,024 elements | 1,579.5 | 415.8 | 3.80× faster |
| Output reuse: equal | 8 × 3, float64 | 382.3 | 100.5 | 3.80× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,541,460.0 | 1,194,020.0 | 3.80× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,708.0 | 974.2 | 3.81× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 1,972.0 | 518.0 | 3.81× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,046.7 | 1,061.0 | 3.81× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 110,917.0 | 29,077.5 | 3.81× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 208,776.7 | 54,712.5 | 3.82× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,250.5 | 1,113.3 | 3.82× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 1,975.5 | 517.0 | 3.82× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,700.0 | 2,800.0 | 3.82× faster |
| Arguments: index range | 512 × 3, float64 | 17,170.0 | 4,490.0 | 3.82× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 7,225.0 | 1,887.5 | 3.83× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,418.4 | 892.2 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 632.4 | 164.8 | 3.84× faster |
| squared length | 128 values, stepped bool | 255.2 | 66.5 | 3.84× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 637.1 | 165.6 | 3.85× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 5,008.3 | 1,300.0 | 3.85× faster |
| squared length | 1,024 elements | 886.8 | 230.2 | 3.85× faster |
| Output reuse: greater equal | 8 × 3, float64 | 383.5 | 99.5 | 3.85× faster |
| array equal | 1,024 elements | 1,395.8 | 361.8 | 3.86× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 7,237.5 | 1,875.0 | 3.86× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 211,961.3 | 54,785.3 | 3.87× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,987.3 | 1,029.2 | 3.87× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.87× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.87× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,254.3 | 839.7 | 3.88× faster |
| Array protocol: iter | 1,024 int64 elements | 19,372.0 | 4,998.8 | 3.88× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 111,442.5 | 28,703.2 | 3.88× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,701.3 | 1,468.0 | 3.88× faster |
| Arguments: full dtype | 8 × 3, int64 | 677.2 | 174.2 | 3.89× faster |
| cross | 1,024 × 3 | 16,760.5 | 4,310.2 | 3.89× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,555.9 | 2,457.4 | 3.89× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,315.0 | 852.0 | 3.89× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 238,228.0 | 61,208.5 | 3.89× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 2,663.2 | 684.2 | 3.89× faster |
| identity | 2 × 2 | 1,061.5 | 272.5 | 3.90× faster |
| Output reuse: not equal | 8 × 3, float64 | 382.8 | 98.2 | 3.90× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,812.3 | 721.1 | 3.90× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,578.7 | 404.5 | 3.90× faster |
| Output reuse: less | 8 × 3, float64 | 384.8 | 98.5 | 3.91× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,314.5 | 336.5 | 3.91× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,833.3 | 724.6 | 3.91× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 687.5 | 175.8 | 3.91× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 874.8 | 223.5 | 3.91× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,220.3 | 822.8 | 3.91× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,301.5 | 843.3 | 3.92× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,350.0 | 600.0 | 3.92× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 2,940.5 | 750.7 | 3.92× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,855.7 | 984.2 | 3.92× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,250.0 | 3.92× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,899.0 | 5,074.7 | 3.92× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,357.5 | 855.8 | 3.92× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,152.0 | 293.5 | 3.93× faster |
| Output reuse: greater | 8 × 3, float64 | 382.8 | 97.5 | 3.93× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,600.1 | 2,700.0 | 3.93× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 251,420.0 | 64,020.0 | 3.93× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,275.8 | 578.9 | 3.93× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,711.5 | 943.7 | 3.93× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 33,433.3 | 8,500.0 | 3.93× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 691.8 | 175.8 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| Arguments: randint dtype | 512 Boolean elements | 3,190.0 | 810.0 | 3.94× faster |
| vecdot | 3 elements | 503.3 | 127.8 | 3.94× faster |
| full like | 3 elements | 691.8 | 175.5 | 3.94× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,152,500.0 | 799,440.0 | 3.94× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 76,398.0 | 19,370.0 | 3.94× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,357.5 | 851.3 | 3.94× faster |
| stack: rank 2, bool, column, axis=0 | 576 × 3 | 1,661.4 | 421.1 | 3.95× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 6,750.0 | 1,710.0 | 3.95× faster |
| Output reuse: less equal | 8 × 3, float64 | 385.0 | 97.5 | 3.95× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,205,500.0 | 811,340.0 | 3.95× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,767.0 | 447.0 | 3.95× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 1,949.0 | 493.0 | 3.95× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,957.0 | 495.0 | 3.95× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,812.0 | 963.5 | 3.96× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,955.0 | 494.0 | 3.96× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 696.1 | 175.8 | 3.96× faster |
| vstack | 3 elements | 1,469.0 | 370.5 | 3.96× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,199.2 | 806.3 | 3.97× faster |
| interp.unordered | 1,024 elements | 41,121.7 | 10,357.3 | 3.97× faster |
| Arguments: full like dtype | 8 × 3, int64 | 828.0 | 208.5 | 3.97× faster |
| Arguments: take wrap | 8 × 3, float64 | 715.2 | 180.0 | 3.97× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,784.5 | 950.0 | 3.98× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,949.5 | 990.0 | 3.99× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,728.5 | 2,438.3 | 3.99× faster |
| argmax | 1,024 elements | 1,217.5 | 305.0 | 3.99× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,733.0 | 434.0 | 3.99× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,808.6 | 703.1 | 3.99× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,399.9 | 600.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 600.0 | 4.00× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 600.0 | 4.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 800.0 | 200.0 | 4.00× faster |
| in-place add | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place subtract | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise and | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise or | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise xor | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place right shift | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 899.9 | 4.00× faster |
| interp | 3 elements | 669.8 | 167.3 | 4.00× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,956.0 | 488.0 | 4.01× faster |
| integer operator.true divide | 3 elements, int64 | 593.1 | 148.0 | 4.01× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,933.0 | 980.7 | 4.01× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,897.0 | 971.0 | 4.01× faster |
| Arguments: full like array fill | 512 × 3, float64 | 2,050.0 | 510.0 | 4.02× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 1,736.0 | 431.0 | 4.03× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,291.0 | 568.4 | 4.03× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,139.5 | 777.3 | 4.04× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 4,188.5 | 1,035.0 | 4.05× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,925.7 | 969.5 | 4.05× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 1,806.0 | 446.0 | 4.05× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,580.0 | 390.0 | 4.05× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,373.0 | 830.7 | 4.06× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 762.0 | 187.5 | 4.06× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,107,440.0 | 763,220.0 | 4.07× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 36,497.7 | 8,959.5 | 4.07× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,322.7 | 815.5 | 4.07× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,711.3 | 1,646.8 | 4.08× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 1,200.0 | 4.08× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 17,166.6 | 4,200.0 | 4.09× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 33,933.3 | 8,300.0 | 4.09× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 2,009.0 | 491.0 | 4.09× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 2,856.0 | 697.0 | 4.10× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,988.5 | 973.3 | 4.10× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,310.9 | 563.3 | 4.10× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,982.5 | 726.3 | 4.11× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 2,006.0 | 488.0 | 4.11× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 2,027.0 | 493.0 | 4.11× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,195,100.0 | 776,960.0 | 4.11× faster |
| Array protocol: repr | 1,024 int64 elements | 15,994.0 | 3,884.4 | 4.12× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 40,330.7 | 9,789.8 | 4.12× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 9,000.0 | 2,183.3 | 4.12× faster |
| Arguments: bincount minlength | 512 elements | 990.0 | 240.0 | 4.13× faster |
| full | 3 elements | 544.8 | 132.0 | 4.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,408.6 | 825.8 | 4.13× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 700.0 | 169.5 | 4.13× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,224.8 | 780.5 | 4.13× faster |
| searchsorted | 3 elements | 624.0 | 151.0 | 4.13× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 749.9 | 4.13× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 2,888.5 | 698.5 | 4.14× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,044.0 | 494.0 | 4.14× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 24,437.5 | 5,900.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,899.9 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,450.0 | 350.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,026.0 | 489.0 | 4.14× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 24,462.5 | 5,900.0 | 4.15× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 563.2 | 135.7 | 4.15× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 24,200.0 | 5,825.0 | 4.15× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 701.6 | 168.8 | 4.16× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 49,649.5 | 11,921.8 | 4.16× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 40,854.0 | 9,807.0 | 4.17× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 2,033.0 | 488.0 | 4.17× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 600.0 | 4.17× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,239.0 | 777.0 | 4.17× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,651.2 | 875.8 | 4.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,270.7 | 784.4 | 4.17× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 24,237.5 | 5,812.5 | 4.17× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 786.8 | 188.5 | 4.17× faster |
| stack | 1,024 elements | 1,944.0 | 465.7 | 4.17× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 7,938.1 | 1,900.0 | 4.18× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 2,060.0 | 493.0 | 4.18× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 3,028.1 | 724.6 | 4.18× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,984.2 | 950.7 | 4.19× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,667.6 | 875.0 | 4.19× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 9,016.7 | 2,150.0 | 4.19× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,462.8 | 825.5 | 4.19× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,267.2 | 778.1 | 4.20× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,235.5 | 294.0 | 4.20× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 2,022.0 | 481.0 | 4.20× faster |
| rad2deg | 1,024 elements | 1,229.2 | 292.4 | 4.20× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 29,319.8 | 6,970.3 | 4.21× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 845.5 | 201.0 | 4.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,326.6 | 790.6 | 4.21× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,063.0 | 490.0 | 4.21× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,461.0 | 822.0 | 4.21× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 17,133.3 | 4,066.7 | 4.21× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| degrees | 1,024 elements | 1,231.1 | 292.1 | 4.21× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 7,990.5 | 1,895.2 | 4.22× faster |
| around | 1,024 elements | 909.7 | 215.8 | 4.22× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 486.2 | 115.3 | 4.22× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,389.8 | 803.1 | 4.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,491.0 | 826.0 | 4.23× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,395.7 | 566.4 | 4.23× faster |
| repeat | 3 elements | 602.7 | 142.5 | 4.23× faster |
| cumsum | 1,024 elements | 4,292.3 | 1,014.7 | 4.23× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,275.8 | 301.2 | 4.24× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 2,093.0 | 494.0 | 4.24× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,230.5 | 289.8 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,568.7 | 369.0 | 4.25× faster |
| vecdot | 1,024 elements | 927.5 | 218.0 | 4.25× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 3,000.0 | 704.8 | 4.26× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 208,750.2 | 49,038.2 | 4.26× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,389.1 | 795.3 | 4.26× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 72,323.5 | 16,962.5 | 4.26× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,470.8 | 344.6 | 4.27× faster |
| hypot | 1,024 elements | 3,063.0 | 717.0 | 4.27× faster |
| logical and: int64 / int scalar first | 576 elements | 1,228.3 | 287.5 | 4.27× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 1,927.0 | 449.8 | 4.28× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,314.8 | 773.4 | 4.29× faster |
| Arguments: full like shape | 8 × 3, float64 | 866.3 | 202.0 | 4.29× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,424.2 | 797.0 | 4.30× faster |
| Output reuse: argmin | 8 × 3, float64 | 617.0 | 143.5 | 4.30× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,000.0 | 4.30× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,456.9 | 338.5 | 4.30× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,862.7 | 894.8 | 4.32× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,474.6 | 572.7 | 4.32× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 763.5 | 176.5 | 4.33× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,626.0 | 375.7 | 4.33× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 185,641.0 | 42,867.2 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 2,707.0 | 624.6 | 4.33× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,852.5 | 888.5 | 4.34× faster |
| meshgrid | two 32-element vectors | 7,263.3 | 1,674.2 | 4.34× faster |
| logical and: int64 / int scalar | 576 elements | 1,236.2 | 284.5 | 4.35× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 5,136.4 | 1,181.8 | 4.35× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 23,238.0 | 5,342.0 | 4.35× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 187,247.2 | 43,043.0 | 4.35× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,228.2 | 741.5 | 4.35× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 78,661.5 | 18,058.5 | 4.36× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 37,544.5 | 8,614.5 | 4.36× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,710.0 | 1,080.0 | 4.36× faster |
| Output reuse: argmax | 8 × 3, float64 | 622.8 | 142.7 | 4.36× faster |
| Arguments: index range | 8 × 3, float64 | 1,256.5 | 288.0 | 4.36× faster |
| Arguments: ones like shape | 8 × 3, float64 | 883.8 | 202.5 | 4.36× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,931.0 | 442.2 | 4.37× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 83,900.0 | 19,200.0 | 4.37× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 3,019.0 | 690.5 | 4.37× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,849.2 | 880.3 | 4.37× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,592.6 | 592.2 | 4.38× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,190.5 | 728.5 | 4.38× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 186,333.8 | 42,520.7 | 4.38× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 186,609.5 | 42,470.3 | 4.39× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,503.1 | 568.4 | 4.40× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,198.5 | 726.0 | 4.41× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,766.0 | 400.7 | 4.41× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,610.2 | 592.2 | 4.41× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,741.7 | 620.8 | 4.42× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,405.1 | 544.5 | 4.42× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 216,848.5 | 49,010.2 | 4.42× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,550.0 | 350.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,907.8 | 882.3 | 4.43× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 40,586.5 | 9,151.5 | 4.43× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,631.6 | 592.2 | 4.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,691.8 | 830.2 | 4.45× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 5,136.4 | 1,154.5 | 4.45× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,735.4 | 389.6 | 4.45× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,336.3 | 973.3 | 4.46× faster |
| integer true divide | 1,024 elements, int64 | 1,747.6 | 392.0 | 4.46× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,750.0 | 616.7 | 4.46× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,740.0 | 390.0 | 4.46× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,778.0 | 398.5 | 4.46× faster |
| operator.matmul | 3 elements | 534.5 | 119.7 | 4.46× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,349.3 | 974.2 | 4.46× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 103,089.0 | 23,076.7 | 4.47× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 102,645.2 | 22,976.2 | 4.47× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 102,554.0 | 22,939.8 | 4.47× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,271.0 | 731.5 | 4.47× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,255.0 | 727.5 | 4.47× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,776.0 | 396.8 | 4.48× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,782.8 | 398.2 | 4.48× faster |
| Array method: mean | 1,024 elements | 1,668.3 | 372.5 | 4.48× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 83,933.4 | 18,733.4 | 4.48× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 102,770.5 | 22,918.7 | 4.48× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 102,437.0 | 22,842.2 | 4.48× faster |
| integer divide | 1,024 elements, int64 | 1,756.8 | 391.7 | 4.48× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 44,318.8 | 9,880.5 | 4.49× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,727.0 | 385.0 | 4.49× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,523.8 | 562.5 | 4.49× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,622.0 | 1,029.2 | 4.49× faster |
| Output reuse: hypot | 8 × 3, float64 | 431.8 | 96.0 | 4.50× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,446,500.0 | 321,560.0 | 4.50× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,748,300.0 | 833,020.0 | 4.50× faster |
| variable-count repeat | 8 elements, int64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 83,900.0 | 18,633.3 | 4.50× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,670.0 | 370.0 | 4.51× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 43,370.2 | 9,595.3 | 4.52× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,725.0 | 381.3 | 4.52× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 715.6 | 157.8 | 4.53× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 102,291.5 | 22,556.8 | 4.53× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,286.7 | 723.7 | 4.54× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 2,030.0 | 447.0 | 4.54× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,405.0 | 1,190.0 | 4.54× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,573.4 | 565.6 | 4.55× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,689.0 | 1,030.5 | 4.55× faster |
| broadcast shapes | 3 elements | 868.0 | 190.7 | 4.55× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 695.8 | 152.7 | 4.55× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 210,459.8 | 46,194.5 | 4.56× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 18,227.0 | 4,000.0 | 4.56× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 1,759.0 | 386.0 | 4.56× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,718.7 | 376.5 | 4.57× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,767.0 | 387.0 | 4.57× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 269,367.7 | 58,969.2 | 4.57× faster |
| broadcast shapes | 1,024 elements | 868.5 | 190.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,599.9 | 350.0 | 4.57× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,380.2 | 957.5 | 4.57× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 483.3 | 105.5 | 4.58× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 1,797.0 | 392.0 | 4.58× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 19,500.0 | 4,250.0 | 4.59× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 484.2 | 105.5 | 4.59× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 271,400.0 | 59,100.0 | 4.59× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,590.0 | 780.0 | 4.60× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,274.2 | 711.3 | 4.60× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 449.0 | 97.3 | 4.62× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,403.2 | 953.3 | 4.62× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,214.4 | 262.9 | 4.62× faster |
| take | 3 elements | 645.0 | 139.5 | 4.62× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 19,650.0 | 4,237.5 | 4.64× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,717.5 | 801.5 | 4.64× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,500.0 | 1,185.0 | 4.64× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 13,012.5 | 2,801.5 | 4.64× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 151,435.0 | 32,592.2 | 4.65× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 209,386.3 | 45,046.2 | 4.65× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 2,033.0 | 436.0 | 4.66× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 209,559.7 | 44,940.7 | 4.66× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 269,900.0 | 57,866.7 | 4.66× faster |
| round | 1,024 elements | 877.5 | 188.1 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 299.9 | 4.67× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,286.7 | 703.5 | 4.67× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 215,432.0 | 46,084.0 | 4.67× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,524.0 | 326.0 | 4.67× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,707.0 | 792.5 | 4.68× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,018.8 | 858.0 | 4.68× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,736.7 | 797.5 | 4.69× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,712.0 | 791.5 | 4.69× faster |
| Arguments: ones dtype | 8 × 3, int64 | 662.3 | 141.0 | 4.70× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,008,480.0 | 640,280.0 | 4.70× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,357.0 | 288.5 | 4.70× faster |
| hstack | 1,024 elements | 1,506.4 | 319.5 | 4.72× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,265.0 | 691.3 | 4.72× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,619.1 | 553.1 | 4.74× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 296.1 | 62.5 | 4.74× faster |
| ravel multi index | 1,024 elements | 3,721.8 | 781.2 | 4.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,420.3 | 718.0 | 4.76× faster |
| moveaxis | 1 × 3 | 1,723.0 | 361.3 | 4.77× faster |
| moveaxis | 16 × 64 | 1,718.0 | 360.0 | 4.77× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,751.3 | 366.9 | 4.77× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,943.3 | 614.7 | 4.79× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 1,762.0 | 368.0 | 4.79× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,270.3 | 682.7 | 4.79× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 450.5 | 94.0 | 4.79× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,220.6 | 254.6 | 4.79× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 750.0 | 4.80× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,110.5 | 1,063.2 | 4.81× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 293.0 | 60.9 | 4.81× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 448.5 | 93.2 | 4.81× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,540.0 | 320.0 | 4.81× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 846,320.0 | 175,820.0 | 4.81× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 1,774.5 | 368.0 | 4.82× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,128.1 | 1,063.2 | 4.82× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 301.6 | 62.5 | 4.82× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,253.1 | 466.4 | 4.83× faster |
| Array protocol: contains | 1,024 int64 elements | 1,258.3 | 260.4 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,136.0 | 855.2 | 4.84× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,673.5 | 345.5 | 4.84× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,890.0 | 390.0 | 4.85× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 23,937.5 | 4,937.5 | 4.85× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 23,975.0 | 4,937.5 | 4.86× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,180.0 | 6,420.0 | 4.86× faster |
| Array method: sum | 3 elements | 411.0 | 84.6 | 4.86× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 350.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 349.9 | 4.86× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,955.0 | 5,750.0 | 4.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 973.0 | 200.0 | 4.87× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 102,758.8 | 21,092.8 | 4.87× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,219.8 | 660.5 | 4.87× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 23,712.5 | 4,862.5 | 4.88× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 391,036.8 | 80,184.7 | 4.88× faster |
| Array method: any | 1,024 elements | 1,269.5 | 260.2 | 4.88× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,257.8 | 257.8 | 4.88× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 972.7 | 199.2 | 4.88× faster |
| ptp | 1,024 elements | 1,780.5 | 364.5 | 4.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,343.7 | 684.4 | 4.89× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 999,180.0 | 203,540.0 | 4.91× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 10,437.5 | 2,124.0 | 4.91× faster |
| indices | 32 × 32 | 2,390.3 | 486.2 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,551.5 | 518.5 | 4.92× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,395.8 | 690.0 | 4.92× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 56,766.7 | 11,533.3 | 4.92× faster |
| argsort | 3 elements, non-monotonic | 798.5 | 162.0 | 4.93× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 102,531.0 | 20,800.0 | 4.93× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 56,733.3 | 11,500.0 | 4.93× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,492.2 | 302.3 | 4.94× faster |
| 2D vector cross product | pre-existing rows | 346.5 | 70.2 | 4.94× faster |
| stack | 3 elements | 1,373.5 | 278.2 | 4.94× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,425.2 | 693.0 | 4.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,450.0 | 900.0 | 4.94× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,277.0 | 257.8 | 4.95× faster |
| Output reuse: left shift | 8 × 3, int64 | 448.5 | 90.5 | 4.96× faster |
| Output reuse: right shift | 8 × 3, int64 | 448.5 | 90.5 | 4.96× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,690.0 | 6,385.0 | 4.96× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,628.0 | 729.5 | 4.97× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 24,187.5 | 4,862.5 | 4.97× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 579,300.0 | 116,440.0 | 4.98× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,340.0 | 470.0 | 4.98× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 316,420.0 | 63,540.0 | 4.98× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 83,800.0 | 16,800.0 | 4.99× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 466,680.0 | 93,360.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 136,566.7 | 27,266.7 | 5.01× faster |
| argmax | 3 elements | 690.0 | 137.8 | 5.01× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 4,986.0 | 993.0 | 5.02× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,209.7 | 638.5 | 5.03× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,200.0 | 5,010.0 | 5.03× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,528.9 | 701.6 | 5.03× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,700.0 | 5,690.0 | 5.04× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 920,000.0 | 182,240.0 | 5.05× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,235.0 | 4,990.0 | 5.06× faster |
| Arguments: fromiter count | 512 Python integers | 7,290.0 | 1,440.0 | 5.06× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 136,933.4 | 27,033.3 | 5.07× faster |
| argmin | 3 elements | 698.3 | 137.7 | 5.07× faster |
| around | 3 elements | 688.8 | 135.8 | 5.07× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 164,084.2 | 32,323.0 | 5.08× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 3,451,920.0 | 679,860.0 | 5.08× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 440,190.3 | 86,638.5 | 5.08× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 853.5 | 168.0 | 5.08× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 576 × 3 | 4,694.7 | 921.1 | 5.10× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.8 | 558.6 | 5.10× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 23,987.5 | 4,700.0 | 5.10× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,273.8 | 249.2 | 5.11× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 440,580.0 | 86,180.0 | 5.11× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,722.0 | 726.5 | 5.12× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,022.8 | 978.9 | 5.13× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 6,366.5 | 1,240.5 | 5.13× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,405.1 | 273.4 | 5.14× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 24,037.5 | 4,675.0 | 5.14× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 418.0 | 81.3 | 5.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,428.9 | 666.4 | 5.15× faster |
| take | 1,024 elements | 2,479.2 | 481.7 | 5.15× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 861.3 | 167.2 | 5.15× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 576 × 3 | 4,728.1 | 917.5 | 5.15× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 6,424.0 | 1,245.5 | 5.16× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,894,340.0 | 561,040.0 | 5.16× faster |
| broadcast to | 3 elements | 1,544.8 | 299.2 | 5.16× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 17,733.4 | 3,433.3 | 5.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,099.9 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 23,575.0 | 4,562.5 | 5.17× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 23,512.5 | 4,550.0 | 5.17× faster |
| sum | 1,024 elements | 1,140.9 | 220.6 | 5.17× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 15,714.5 | 3,036.3 | 5.18× faster |
| broadcast to | 1,024 elements | 1,547.3 | 298.7 | 5.18× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,283.6 | 247.7 | 5.18× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 1,185,720.0 | 228,000.0 | 5.20× faster |
| flatnonzero | 1,024 elements | 3,340.2 | 642.2 | 5.20× faster |
| inner | 3 elements | 554.0 | 106.5 | 5.20× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 1,989.0 | 382.0 | 5.21× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,880.0 | 4,970.0 | 5.21× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 211,433.5 | 40,600.8 | 5.21× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 19,800.0 | 3,800.0 | 5.21× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 197,429.5 | 37,810.0 | 5.22× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 239,404.2 | 45,834.3 | 5.22× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,030.0 | 580.0 | 5.22× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 17,766.6 | 3,400.0 | 5.23× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,430.5 | 273.4 | 5.23× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,358.6 | 1,024.2 | 5.23× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 3,746,100.0 | 715,940.0 | 5.23× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 9,333.3 | 1,783.3 | 5.23× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 209,993.0 | 40,112.0 | 5.24× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 4,963.2 | 947.4 | 5.24× faster |
| nonzero | 1,024 elements | 2,976.5 | 568.0 | 5.24× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,492.8 | 284.5 | 5.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 400.0 | 5.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 400.0 | 5.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,340.8 | 255.2 | 5.25× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 4,998.2 | 950.9 | 5.26× faster |
| array | 1,024 elements | 21,005.0 | 3,995.1 | 5.26× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,344.9 | 1,015.6 | 5.26× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,485.8 | 281.7 | 5.27× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,684.4 | 2,593.4 | 5.28× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 212,724.7 | 40,295.8 | 5.28× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,700.0 | 2,594.5 | 5.28× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 9,333.3 | 1,766.7 | 5.28× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 19,900.0 | 3,766.7 | 5.28× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,175.0 | 4,950.0 | 5.29× faster |
| fromiter | 1,024 elements | 13,930.5 | 2,632.7 | 5.29× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 241,175.5 | 45,541.5 | 5.30× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 6,962.5 | 1,314.0 | 5.30× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,000.0 | 5.30× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,660.0 | 5,030.0 | 5.30× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 6,599.5 | 1,244.0 | 5.31× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 199,127.5 | 37,526.5 | 5.31× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 36,633.3 | 6,900.0 | 5.31× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 896.9 | 168.7 | 5.31× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 526,560.0 | 99,040.0 | 5.32× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 2,027.0 | 381.0 | 5.32× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,640.0 | 1,060.0 | 5.32× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 243,682.7 | 45,740.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,599.9 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,599.9 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 150.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 68,100.0 | 12,766.6 | 5.33× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 36,633.3 | 6,866.7 | 5.33× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,830.1 | 2,591.0 | 5.34× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,832.4 | 2,590.2 | 5.34× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,660.0 | 684.7 | 5.35× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 68,066.7 | 12,733.3 | 5.35× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,840.0 | 5,020.0 | 5.35× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 1,055,820.0 | 197,320.0 | 5.35× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,040.0 | 381.0 | 5.35× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 214,768.5 | 40,108.2 | 5.35× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 1,000,420.0 | 186,660.0 | 5.36× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 6,657.0 | 1,240.5 | 5.37× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 245,595.5 | 45,738.2 | 5.37× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 906.2 | 168.8 | 5.37× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 992,720.0 | 184,680.0 | 5.38× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,750.8 | 2,553.5 | 5.39× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 2,107.0 | 391.0 | 5.39× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,000.0 | 5.40× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,000.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 18,288.2 | 3,380.8 | 5.41× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,865.5 | 344.8 | 5.41× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,015.0 | 4,980.0 | 5.42× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 208,123.2 | 38,344.5 | 5.43× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,027.7 | 557.8 | 5.43× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 209,526.3 | 38,600.5 | 5.43× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 209,274.3 | 38,533.7 | 5.43× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 197,386.3 | 36,290.5 | 5.44× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 207,948.3 | 38,209.0 | 5.44× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 4,943.9 | 907.0 | 5.45× faster |
| zeros like | 1,024 elements | 921.0 | 169.0 | 5.45× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 13,983.6 | 2,560.9 | 5.46× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 4,877.2 | 891.2 | 5.47× faster |
| argwhere | 1,024 elements | 4,029.7 | 736.1 | 5.47× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 198,998.7 | 36,315.5 | 5.48× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 211,915.3 | 38,642.7 | 5.48× faster |
| amin | 1,024 elements | 1,021.6 | 186.2 | 5.49× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,811.7 | 694.8 | 5.49× faster |
| Output reuse: stack | 8 × 3, float64 | 1,615.8 | 294.2 | 5.49× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,265.0 | 4,965.0 | 5.49× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 198,869.3 | 36,198.0 | 5.49× faster |
| amax | 1,024 elements | 1,026.6 | 186.9 | 5.49× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 4,984.2 | 907.0 | 5.50× faster |
| zeros like: dtype=int | 512 elements | 935.0 | 170.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 400.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 400.0 | 5.50× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,262,820.0 | 956,560.0 | 5.50× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 4,884.2 | 887.7 | 5.50× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,161.5 | 573.5 | 5.51× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 199,083.0 | 36,086.5 | 5.52× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 2,022.0 | 366.5 | 5.52× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 866.4 | 157.0 | 5.52× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 2,020.5 | 366.0 | 5.52× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,120.3 | 564.8 | 5.52× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,210.2 | 1,123.7 | 5.53× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,619.3 | 293.0 | 5.53× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 211,948.0 | 38,350.5 | 5.53× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 10,205.0 | 1,845.0 | 5.53× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,799.2 | 1,226.2 | 5.54× faster |
| interp | 1,024 elements | 4,827.0 | 869.2 | 5.55× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,881.7 | 518.7 | 5.56× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,944.5 | 1,789.0 | 5.56× faster |
| zeros like: dtype=float | 512 elements | 950.0 | 170.0 | 5.59× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 963,320.0 | 172,100.0 | 5.60× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,178.1 | 567.2 | 5.60× faster |
| expand dims | 3 elements | 1,058.5 | 188.2 | 5.62× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,335.2 | 2,548.4 | 5.63× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,340.6 | 2,549.2 | 5.63× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,328.9 | 2,546.5 | 5.63× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,332.8 | 2,546.1 | 5.63× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,690.0 | 300.0 | 5.63× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,409.0 | 1,137.5 | 5.63× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 2,923,700.0 | 518,680.0 | 5.64× faster |
| Arguments: split axis | 512 × 3, float64 | 3,890.0 | 690.0 | 5.64× faster |
| Output reuse: amax | 8 × 3, float64 | 1,252.0 | 222.0 | 5.64× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,159.4 | 2,510.2 | 5.64× faster |
| expand dims | 1,024 elements | 1,059.2 | 187.5 | 5.65× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,650.0 | 1,000.0 | 5.65× faster |
| Output reuse: var | 512 × 3, float64 | 13,595.5 | 2,403.7 | 5.66× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,359.4 | 593.7 | 5.66× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,396,960.0 | 953,860.0 | 5.66× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,221.8 | 569.2 | 5.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| fabs | 1,024 elements | 1,576.0 | 277.8 | 5.67× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 217,728.5 | 38,322.5 | 5.68× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,399.9 | 950.0 | 5.68× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 228,383.5 | 40,095.0 | 5.70× faster |
| unique: return index | 512 elements | 13,340.0 | 2,340.0 | 5.70× faster |
| Array method: mean | 3 elements | 1,427.3 | 250.2 | 5.70× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 219,918.2 | 38,516.2 | 5.71× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,481.0 | 783.7 | 5.72× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 903,600.0 | 157,960.0 | 5.72× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 4,833.3 | 843.9 | 5.73× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,230.7 | 563.8 | 5.73× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 4,861.4 | 847.4 | 5.74× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 499,520.0 | 87,040.0 | 5.74× faster |
| Arguments: split axis | 8 × 3, float64 | 3,890.8 | 677.2 | 5.74× faster |
| Output reuse: stack | 512 × 3, float64 | 4,460.8 | 776.0 | 5.75× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,300.0 | 400.0 | 5.75× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 799.9 | 5.75× faster |
| split | 1,024 elements | 4,394.7 | 763.7 | 5.75× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,277.5 | 568.5 | 5.77× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,218,720.0 | 731,660.0 | 5.77× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 7,212.5 | 1,250.0 | 5.77× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,905.0 | 330.0 | 5.77× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,434.8 | 1,114.5 | 5.77× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 230,585.3 | 39,898.0 | 5.78× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 231,143.0 | 39,992.3 | 5.78× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 2,995,820.0 | 518,260.0 | 5.78× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 194,338.0 | 33,599.0 | 5.78× faster |
| Output reuse: amin | 8 × 3, float64 | 1,259.7 | 217.8 | 5.79× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 904.3 | 156.3 | 5.79× faster |
| array split | 1,024 elements | 3,984.8 | 688.0 | 5.79× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 1,118,860.0 | 193,100.0 | 5.79× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 496,738.8 | 85,709.5 | 5.80× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 197,084.8 | 33,889.5 | 5.82× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,376.2 | 1,096.3 | 5.82× faster |
| Output reuse: std | 512 × 3, float64 | 14,300.3 | 2,456.3 | 5.82× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 4,875.4 | 836.8 | 5.83× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,621.9 | 2,509.8 | 5.83× faster |
| split | 3 elements | 3,825.0 | 656.5 | 5.83× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 7,212.5 | 1,237.5 | 5.83× faster |
| 3D vector dot product | pre-existing rows | 420.5 | 72.1 | 5.83× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 5,008.3 | 858.3 | 5.83× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,510.0 | 430.0 | 5.84× faster |
| dot | 3 elements | 423.2 | 72.5 | 5.84× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 31,023.0 | 5,311.0 | 5.84× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 4,901.8 | 838.6 | 5.85× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,935.5 | 1,014.8 | 5.85× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 232,895.2 | 39,772.0 | 5.86× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,515.0 | 600.0 | 5.86× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 31,072.0 | 5,300.5 | 5.86× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 450.0 | 76.6 | 5.88× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,476.5 | 421.0 | 5.88× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 900.0 | 5.89× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 98,911.0 | 16,789.5 | 5.89× faster |
| meshgrid | two 3-element vectors | 6,604.0 | 1,120.5 | 5.89× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 451.6 | 76.6 | 5.90× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 5,016.7 | 850.0 | 5.90× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 14,722.0 | 2,493.2 | 5.90× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,124,500.0 | 359,460.0 | 5.91× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,025.4 | 173.4 | 5.91× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 453.1 | 76.6 | 5.92× faster |
| 2D vector dot product | pre-existing rows | 421.2 | 71.2 | 5.92× faster |
| array split | 3 elements | 3,400.0 | 574.0 | 5.92× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,936.7 | 495.5 | 5.93× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 453.9 | 76.6 | 5.93× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 4,907.0 | 826.3 | 5.94× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 4,929.8 | 828.1 | 5.95× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,330.0 | 390.0 | 5.97× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,481.8 | 582.5 | 5.98× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 453.1 | 75.8 | 5.98× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,735.0 | 2,630.0 | 5.98× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 3,172,400.0 | 530,220.0 | 5.98× faster |
| stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 261,333.3 | 43,633.4 | 5.99× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,670.0 | 2,280.0 | 6.00× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 317,500.0 | 52,940.0 | 6.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 100.0 | 6.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 100.0 | 6.00× faster |
| in-place add | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place subtract | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place true divide | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place left shift | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place right shift | 3 elements | 600.0 | 100.0 | 6.00× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 255,400.0 | 42,566.6 | 6.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 249.9 | 6.00× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 16,451.5 | 2,740.0 | 6.00× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 10,210.0 | 1,700.0 | 6.01× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,189,740.0 | 364,500.0 | 6.01× faster |
| round | 3 elements | 651.2 | 108.3 | 6.01× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 16,458.5 | 2,737.0 | 6.01× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 452.3 | 75.0 | 6.03× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,575.0 | 2,250.0 | 6.03× faster |
| Arguments: var correction | 512 × 3, float64 | 13,700.0 | 2,270.0 | 6.04× faster |
| nansum | 1,024 elements, finite/NaN | 4,525.0 | 749.5 | 6.04× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 18,232.8 | 3,017.2 | 6.04× faster |
| searchsorted | 1,024 elements | 9,622.5 | 1,589.0 | 6.06× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,956.0 | 1,643.7 | 6.06× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,623,020.0 | 432,760.0 | 6.06× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 180,228.0 | 29,705.0 | 6.07× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 179,888.0 | 29,557.0 | 6.09× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,774.3 | 291.5 | 6.09× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,442.2 | 29,464.7 | 6.09× faster |
| deg2rad | 1,024 elements | 1,228.4 | 201.6 | 6.09× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,606,900.0 | 427,500.0 | 6.10× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,649,760.0 | 434,400.0 | 6.10× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,761.5 | 288.7 | 6.10× faster |
| radians | 1,024 elements | 1,231.2 | 201.8 | 6.10× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 179,967.8 | 29,479.7 | 6.10× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,100.0 | 180.0 | 6.11× faster |
| Arguments: flip axis | 512 × 3, float64 | 1,040.0 | 170.0 | 6.12× faster |
| argmin | 1,024 elements | 1,222.0 | 199.8 | 6.12× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 850,220.0 | 138,960.0 | 6.12× faster |
| mean: empty rows | 576 elements | 4,070.8 | 665.3 | 6.12× faster |
| Arguments: flip axis | 8 × 3, float64 | 996.3 | 162.5 | 6.13× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,840.0 | 300.0 | 6.13× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,180.0 | 2,310.0 | 6.14× faster |
| zeros like: dtype=bool | 512 elements | 860.0 | 140.0 | 6.14× faster |
| Arguments: std correction | 512 × 3, float64 | 14,195.0 | 2,310.0 | 6.15× faster |
| zeros like: dtype=int | 8 elements | 800.0 | 130.0 | 6.15× faster |
| zeros like: dtype=float | 8 elements | 800.0 | 130.0 | 6.15× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,280.0 | 2,320.0 | 6.16× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,220.0 | 360.0 | 6.17× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,345.0 | 380.0 | 6.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,273.4 | 206.3 | 6.17× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,370.0 | 545.0 | 6.18× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,860.0 | 300.0 | 6.20× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 43,991.5 | 7,076.8 | 6.22× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 834.2 | 134.0 | 6.23× faster |
| bincount | 1,024 elements | 1,561.5 | 250.5 | 6.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,632.5 | 581.8 | 6.24× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,750.0 | 600.0 | 6.25× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,104.0 | 176.5 | 6.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,200.8 | 511.7 | 6.25× faster |
| random.randint | 1,024 elements | 8,049.2 | 1,286.5 | 6.26× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 892,060.0 | 142,560.0 | 6.26× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 16,098.2 | 2,569.5 | 6.27× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,691,800.0 | 429,620.0 | 6.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,681.5 | 587.5 | 6.27× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,462.5 | 552.3 | 6.27× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 332,500.0 | 53,033.3 | 6.27× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 468.0 | 74.5 | 6.28× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 16,294.3 | 2,593.0 | 6.28× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 500.0 | 6.30× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 466.5 | 74.0 | 6.30× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 300.0 | 6.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 300.0 | 6.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,660.0 | 420.0 | 6.33× faster |
| Arguments: interp period | 8 elements | 6,049.5 | 954.0 | 6.34× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,244.7 | 983.5 | 6.35× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 6,982.0 | 1,098.5 | 6.36× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 10,656.7 | 1,675.0 | 6.36× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 359.4 | 56.3 | 6.39× faster |
| ones like | 3 elements | 829.2 | 129.7 | 6.39× faster |
| cumsum | 3 elements | 918.3 | 143.5 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| isneginf | 1,024 elements | 1,364.2 | 212.7 | 6.41× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 93,588.5 | 14,578.3 | 6.42× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,956.3 | 926.5 | 6.43× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,315.0 | 360.0 | 6.43× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 3,700.0 | 575.0 | 6.43× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 517,414.2 | 80,273.0 | 6.45× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,674,840.0 | 723,520.0 | 6.46× faster |
| diagflat | 32 elements | 2,707.0 | 418.7 | 6.46× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 3,750.0 | 580.0 | 6.47× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 13,336.4 | 2,054.6 | 6.49× faster |
| Arguments: take clip | 512 × 3, float64 | 3,720.0 | 570.0 | 6.53× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,190.0 | 335.0 | 6.54× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,300.0 | 350.0 | 6.57× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 700.0 | 6.57× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 195,839.5 | 29,790.2 | 6.57× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 6,894.5 | 1,046.5 | 6.59× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 13,300.0 | 2,018.2 | 6.59× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 36,087.5 | 5,467.0 | 6.60× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 4,955.0 | 750.0 | 6.61× faster |
| stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 274,100.0 | 41,466.7 | 6.61× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 197,419.0 | 29,839.3 | 6.62× faster |
| stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 273,166.7 | 41,266.6 | 6.62× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 6,981.8 | 1,054.5 | 6.62× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 13,254.6 | 2,000.0 | 6.63× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 373.4 | 56.3 | 6.64× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 13,227.3 | 1,990.9 | 6.64× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 197,776.7 | 29,730.5 | 6.65× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 279,533.3 | 41,966.7 | 6.66× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 36,415.5 | 5,465.0 | 6.66× faster |
| linspace: dtype=bool | 512 samples | 3,940.0 | 590.0 | 6.68× faster |
| ones | 3 elements | 594.1 | 89.0 | 6.68× faster |
| Output reuse: round | 8 × 3, float64 | 588.2 | 88.0 | 6.68× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 6,050.8 | 904.5 | 6.69× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 161,677.2 | 24,145.0 | 6.70× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 197,921.5 | 29,507.3 | 6.71× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 19,083.0 | 2,839.5 | 6.72× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 19,064.5 | 2,836.0 | 6.72× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 201,670.8 | 29,997.5 | 6.72× faster |
| Output reuse: radians | 512 × 3, float64 | 1,650.5 | 245.5 | 6.72× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 198,740.5 | 29,543.3 | 6.73× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,350.0 | 200.0 | 6.75× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,050.0 | 600.0 | 6.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,187.1 | 471.1 | 6.77× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 381.3 | 56.3 | 6.78× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 2,547.0 | 375.2 | 6.79× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 272,491.8 | 40,140.8 | 6.79× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,350.0 | 1,230.0 | 6.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,568.0 | 525.0 | 6.80× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 6,863.6 | 1,009.1 | 6.80× faster |
| stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 283,066.6 | 41,600.0 | 6.80× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 436,280.0 | 64,099.8 | 6.81× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 202,185.5 | 29,608.2 | 6.83× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,100.0 | 600.0 | 6.83× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 437,206.2 | 63,962.3 | 6.84× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 201,655.0 | 29,469.7 | 6.84× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,280.0 | 1,210.0 | 6.84× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 7,171,840.0 | 1,047,540.0 | 6.85× faster |
| linspace: dtype=int64 | 512 samples | 4,250.0 | 620.0 | 6.85× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,141.0 | 166.0 | 6.87× faster |
| random.uniform | 3 elements | 1,212.0 | 176.2 | 6.88× faster |
| tile | 1,024 elements | 2,153.0 | 313.0 | 6.88× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 450.0 | 6.89× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,513.8 | 800.0 | 6.89× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,275.0 | 330.0 | 6.89× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,542.3 | 223.5 | 6.90× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 277,866.6 | 40,266.7 | 6.90× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 907,140.0 | 131,380.0 | 6.90× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 7,702,220.0 | 1,110,840.0 | 6.93× faster |
| unique: return index | 8 elements | 2,915.0 | 420.0 | 6.94× faster |
| outer | 3 elements | 1,235.0 | 177.8 | 6.95× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 6,521.5 | 937.5 | 6.96× faster |
| isneginf | 3 elements | 934.0 | 134.2 | 6.96× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,837.5 | 1,983.7 | 6.98× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,538.5 | 793.5 | 6.98× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 562.0 | 80.5 | 6.98× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 898,940.0 | 127,600.0 | 7.04× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,342.5 | 190.0 | 7.07× faster |
| mean | 1,024 elements | 1,934.5 | 273.8 | 7.07× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 188,520.5 | 26,599.0 | 7.09× faster |
| Output reuse: sum | 8 × 3, float64 | 1,176.5 | 165.8 | 7.10× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 666,880.7 | 93,916.0 | 7.10× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,521.7 | 776.7 | 7.11× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 405,607.3 | 56,873.7 | 7.13× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,070.0 | 150.0 | 7.13× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 406,595.7 | 56,900.7 | 7.15× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 190,299.2 | 26,594.0 | 7.16× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 7,882.0 | 1,098.5 | 7.18× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,150.0 | 1,275.0 | 7.18× faster |
| Output reuse: prod | 8 × 3, float64 | 1,126.3 | 156.5 | 7.20× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 250.0 | 7.20× faster |
| hstack | 3 elements | 1,012.6 | 140.5 | 7.21× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 6,784.5 | 940.5 | 7.21× faster |
| Output reuse: any | 512 × 3, float64 | 4,300.5 | 593.2 | 7.25× faster |
| any | 3 elements | 1,218.0 | 168.0 | 7.25× faster |
| Arguments: index memoryview | 8 × 3, float64 | 928.2 | 128.0 | 7.25× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 4,856.1 | 666.7 | 7.28× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 4,863.2 | 666.7 | 7.29× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,658.5 | 775.3 | 7.30× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 210,234.8 | 28,749.8 | 7.31× faster |
| squared length | 3 elements | 454.8 | 62.2 | 7.32× faster |
| interp.periodic | 3 elements | 5,921.7 | 808.5 | 7.32× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 449.9 | 7.33× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.4 | 351.6 | 7.35× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,877.8 | 255.3 | 7.36× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 661,315.3 | 89,873.5 | 7.36× faster |
| 3D vector squared length | pre-existing rows | 456.2 | 62.0 | 7.36× faster |
| sort | 64 × 64, bool, strided axis 0 | 29,792.5 | 4,044.2 | 7.37× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,170,000.0 | 158,620.0 | 7.38× faster |
| prod | 3 elements | 950.0 | 128.8 | 7.38× faster |
| clip | 3 elements | 1,257.0 | 170.1 | 7.39× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,242.5 | 167.8 | 7.41× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 212,056.3 | 28,626.7 | 7.41× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,623.4 | 489.1 | 7.41× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,890.0 | 390.0 | 7.41× faster |
| Output reuse: logical and | 8 × 3, float64 | 923.3 | 124.0 | 7.45× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,062.5 | 1,212.5 | 7.47× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,471.3 | 1,799.1 | 7.49× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,750.0 | 500.0 | 7.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,750.0 | 500.0 | 7.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| cumprod | 3 elements | 841.1 | 112.1 | 7.50× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 467,300.0 | 62,160.0 | 7.52× faster |
| 2D vector squared length | pre-existing rows | 457.1 | 60.6 | 7.54× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 403,201.0 | 53,457.0 | 7.54× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,100.0 | 1,600.0 | 7.56× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,299.9 | 700.0 | 7.57× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 216,538.7 | 28,549.0 | 7.58× faster |
| zeros like | 3 elements | 740.8 | 97.4 | 7.61× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 928.3 | 122.0 | 7.61× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 648,812.8 | 84,827.0 | 7.65× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 454,340.0 | 59,400.0 | 7.65× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 6,640.5 | 867.0 | 7.66× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,337.5 | 173.7 | 7.70× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 700.0 | 7.71× faster |
| diagflat | 3 elements | 2,430.5 | 314.5 | 7.73× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 223,088.2 | 28,680.5 | 7.78× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 49,777.0 | 6,395.8 | 7.78× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 1,825.5 | 234.3 | 7.79× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 318,300.0 | 40,833.3 | 7.80× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 254,080.0 | 32,560.0 | 7.80× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 6,745.5 | 863.5 | 7.81× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,660.0 | 340.0 | 7.82× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,260.0 | 161.0 | 7.83× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 254,040.0 | 32,260.0 | 7.87× faster |
| var | 1,024 elements | 5,875.5 | 745.0 | 7.89× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,132.0 | 143.5 | 7.89× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,250.0 | 1,550.0 | 7.90× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 255,340.0 | 32,220.0 | 7.92× faster |
| ptp | 3 elements | 1,522.0 | 191.8 | 7.94× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,117.0 | 140.5 | 7.95× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,331.7 | 167.5 | 7.95× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 256,620.0 | 32,200.0 | 7.97× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,199.9 | 400.0 | 8.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,114.2 | 139.3 | 8.00× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,310.7 | 288.8 | 8.00× faster |
| linspace: subnormal scalar endpoints, retstep=True | 512 samples | 4,010.0 | 500.0 | 8.02× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,050.0 | 380.0 | 8.03× faster |
| indices | 2 × 2 | 1,643.3 | 203.0 | 8.09× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,680.0 | 330.0 | 8.12× faster |
| Output reuse: logical or | 8 × 3, float64 | 918.5 | 113.0 | 8.13× faster |
| std | 1,024 elements | 6,305.5 | 773.5 | 8.15× faster |
| Output reuse: any | 8 × 3, float64 | 1,179.0 | 144.5 | 8.16× faster |
| Arguments: unique options | 512 elements | 20,905.0 | 2,560.0 | 8.17× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 294,109.0 | 35,714.8 | 8.23× faster |
| Output reuse: logical xor | 8 × 3, float64 | 906.5 | 110.0 | 8.24× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 440,283.0 | 53,332.5 | 8.26× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 187,716.5 | 22,728.7 | 8.26× faster |
| isposinf | 1,024 elements | 1,748.7 | 211.5 | 8.27× faster |
| linspace: dtype=int64 | 8 samples | 3,395.0 | 410.0 | 8.28× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,545.0 | 2,590.0 | 8.32× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,291.5 | 274.8 | 8.34× faster |
| Output reuse: take | 8 × 3, float64 | 998.0 | 119.0 | 8.39× faster |
| Output reuse: all | 8 × 3, float64 | 1,183.8 | 140.5 | 8.43× faster |
| Array method: all | 3 elements | 682.7 | 80.6 | 8.47× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 273,600.0 | 32,233.3 | 8.49× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,280.0 | 150.0 | 8.53× faster |
| sum | 128 values, packed bool | 1,282.7 | 150.0 | 8.55× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 368,864.0 | 43,007.8 | 8.58× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 647,862.8 | 75,411.8 | 8.59× faster |
| linspace: endpoint=False | 512 samples | 3,010.0 | 350.0 | 8.60× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 38,096.0 | 4,425.0 | 8.61× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 74,002.0 | 8,582.0 | 8.62× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,380.0 | 160.0 | 8.62× faster |
| Arguments: randint dtype | 8 Boolean elements | 2,869.3 | 332.5 | 8.63× faster |
| isposinf | 3 elements | 1,152.5 | 133.5 | 8.63× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,760.0 | 550.0 | 8.65× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 79,196.0 | 9,111.0 | 8.69× faster |
| linspace: retstep=True | 512 samples | 3,220.0 | 370.0 | 8.70× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 38,333.3 | 4,400.0 | 8.71× faster |
| amax | 3 elements | 888.1 | 101.5 | 8.75× faster |
| amin | 3 elements | 888.8 | 101.1 | 8.79× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 40,973.0 | 4,659.5 | 8.79× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,077.5 | 121.8 | 8.85× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 485,720.0 | 54,700.0 | 8.88× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 51,366.5 | 5,773.0 | 8.90× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,677.3 | 187.5 | 8.95× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,482,940.0 | 165,480.0 | 8.96× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 38,900.0 | 4,333.3 | 8.98× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,683.2 | 187.5 | 8.98× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,505.0 | 1,500.0 | 9.00× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,607.3 | 178.2 | 9.02× faster |
| squared length | 16,384 values, stepped bool | 5,095.7 | 565.0 | 9.02× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,486,320.0 | 163,960.0 | 9.07× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 749.9 | 9.07× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 185,962.0 | 20,503.5 | 9.07× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 184,858.5 | 20,380.5 | 9.07× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,705.0 | 187.7 | 9.08× faster |
| linspace: dtype=bool | 8 samples | 3,180.0 | 350.0 | 9.09× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 187,755.8 | 20,515.5 | 9.15× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 10,726.3 | 1,171.2 | 9.16× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 189,747.5 | 20,494.5 | 9.26× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 189,032.5 | 20,413.8 | 9.26× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 190,160.5 | 20,523.5 | 9.27× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 189,875.5 | 20,489.3 | 9.27× faster |
| Output reuse: take | 512 × 3, float64 | 3,460.7 | 373.0 | 9.28× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 1,936.3 | 207.7 | 9.32× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 1,955.7 | 209.0 | 9.36× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 754,377.5 | 80,484.2 | 9.37× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 30,650.7 | 3,270.0 | 9.37× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 500.0 | 9.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 500.0 | 9.40× faster |
| sum | 3 elements | 904.5 | 95.7 | 9.45× faster |
| linspace: endpoint=False | 8 samples | 2,560.0 | 270.0 | 9.48× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,145.5 | 120.8 | 9.49× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 409,776.5 | 42,995.0 | 9.53× faster |
| linspace | 1,024 elements | 3,346.1 | 350.1 | 9.56× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,076.3 | 217.2 | 9.56× faster |
| roll | 1,024 elements | 4,032.5 | 421.5 | 9.57× faster |
| 3D vector squared distance | pre-existing rows | 723.1 | 75.4 | 9.60× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,341.5 | 139.3 | 9.63× faster |
| squared distance | 3 elements | 723.7 | 75.0 | 9.65× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,799.9 | 700.0 | 9.71× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,799.9 | 700.0 | 9.71× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.1 | 700.0 | 9.71× faster |
| Output reuse: clip | 8 × 3, float64 | 1,256.0 | 129.0 | 9.74× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,881,800.0 | 295,740.0 | 9.74× faster |
| any | 1,024 elements | 1,685.5 | 172.2 | 9.79× faster |
| linspace: dtype=float64 | 512 samples | 3,450.0 | 350.0 | 9.86× faster |
| linspace: retstep=True | 8 samples | 2,760.0 | 280.0 | 9.86× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,805.8 | 183.0 | 9.87× faster |
| linalg.norm | 3 elements | 818.0 | 81.8 | 9.99× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,400.0 | 240.0 | 10.00× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,805.0 | 1,280.0 | 10.00× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,405.0 | 340.0 | 10.01× faster |
| 3D vector length (norm) | pre-existing rows | 820.9 | 81.9 | 10.03× faster |
| linspace: subnormal scalar endpoints | 512 samples | 3,920.0 | 390.0 | 10.05× faster |
| 3D vector distance | pre-existing rows | 1,151.1 | 113.8 | 10.12× faster |
| 2D vector squared distance | pre-existing rows | 725.1 | 71.6 | 10.13× faster |
| distance | 3 elements | 1,154.6 | 113.9 | 10.14× faster |
| 2D vector distance | pre-existing rows | 1,145.0 | 112.7 | 10.16× faster |
| random.randint | 3 elements | 2,418.5 | 236.5 | 10.23× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 335,843.0 | 32,806.7 | 10.24× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,490.0 | 1,220.0 | 10.24× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,688.7 | 164.8 | 10.24× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,510.0 | 1,220.0 | 10.25× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,671,300.0 | 259,320.0 | 10.30× faster |
| Output reuse: isneginf | 8 × 3, float64 | 867.3 | 84.0 | 10.32× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 300.0 | 10.33× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,740.0 | 168.3 | 10.34× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,380.0 | 230.0 | 10.35× faster |
| 2D vector length (norm) | pre-existing rows | 828.9 | 80.1 | 10.35× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,250.0 | 700.0 | 10.36× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 339,297.0 | 32,715.5 | 10.37× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 15,404.0 | 1,484.2 | 10.38× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 339,009.7 | 32,541.7 | 10.42× faster |
| Output reuse: all | 512 × 3, float64 | 4,596.7 | 441.0 | 10.42× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,299.9 | 700.0 | 10.43× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 700.0 | 10.43× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.1 | 700.0 | 10.43× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 243,966.7 | 23,266.7 | 10.49× faster |
| all | 3 elements | 1,094.2 | 104.0 | 10.52× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,749.8 | 166.0 | 10.54× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,382,960.0 | 319,060.0 | 10.60× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,696,500.0 | 159,100.0 | 10.66× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 300.0 | 10.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 300.0 | 10.67× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 223,900.0 | 20,933.3 | 10.70× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,762.0 | 164.3 | 10.73× faster |
| determinant | 3 × 3 | 1,466.4 | 136.1 | 10.77× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,749.5 | 162.0 | 10.80× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 250.0 | 10.80× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,400.0 | 129.0 | 10.85× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 16,312.8 | 1,502.0 | 10.86× faster |
| linspace: dtype=float64 | 8 samples | 2,960.0 | 270.0 | 10.96× faster |
| linalg.det | 3 × 3 | 1,496.4 | 136.1 | 10.99× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 300.0 | 11.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 300.0 | 11.00× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 15,188.5 | 1,375.2 | 11.04× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 128,920.0 | 11,640.0 | 11.08× faster |
| Arguments: size axis | 512 × 3, float64 | 1,440.0 | 130.0 | 11.08× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 2,130.0 | 191.5 | 11.12× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 16,681.0 | 1,495.5 | 11.15× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 252,863.2 | 22,647.7 | 11.17× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,170.0 | 730.0 | 11.19× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,571.8 | 139.5 | 11.27× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 260,366.7 | 23,033.4 | 11.30× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,418.2 | 1,098.0 | 11.31× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 300.0 | 11.33× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,040.0 | 444.5 | 11.34× faster |
| mean | 3 elements | 1,687.0 | 148.7 | 11.34× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 13,500.0 | 1,170.0 | 11.54× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,298.8 | 199.2 | 11.54× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 631,940.0 | 54,720.0 | 11.55× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 4,975.8 | 429.0 | 11.60× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,315.6 | 199.2 | 11.62× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 549.9 | 11.64× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 16,156.2 | 1,387.5 | 11.64× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 300.0 | 11.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 300.0 | 11.67× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 383,695.3 | 32,549.8 | 11.79× faster |
| Arguments: tile reps | 8 × 3, float64 | 2,212.0 | 187.5 | 11.80× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,670.0 | 140.0 | 11.93× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,787,700.0 | 233,120.0 | 11.96× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 300.0 | 12.00× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 3,385.0 | 280.0 | 12.09× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,420.0 | 1,110.0 | 12.09× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,413.8 | 942.5 | 12.11× faster |
| tile | 3 elements | 1,735.0 | 142.0 | 12.22× faster |
| argwhere | 3 elements | 1,403.4 | 114.1 | 12.30× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 6,446,640.0 | 519,460.0 | 12.41× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,172.7 | 173.4 | 12.53× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,152,920.0 | 329,320.0 | 12.61× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,897.5 | 229.2 | 12.64× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 1,931.3 | 152.3 | 12.68× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,107.8 | 165.7 | 12.72× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,889.0 | 147.7 | 12.79× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,399.9 | 500.0 | 12.80× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,224,100.0 | 328,240.0 | 12.87× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,044,480.0 | 158,820.0 | 12.87× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 576 × 3 | 4,684.2 | 363.2 | 12.90× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,499.9 | 500.0 | 13.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 200.0 | 13.00× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,096.0 | 84.0 | 13.05× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 7,213,580.0 | 548,940.0 | 13.14× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 1,996.9 | 152.0 | 13.14× faster |
| Arguments: size axis | 8 × 3, float64 | 1,434.7 | 109.0 | 13.16× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,020.0 | 910.0 | 13.21× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 207,167.0 | 15,654.7 | 13.23× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,995.0 | 2,115.0 | 13.24× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,298.3 | 173.4 | 13.25× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,075.0 | 2,100.0 | 13.37× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 2,898.5 | 212.3 | 13.66× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,050.0 | 150.0 | 13.67× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 109,549.5 | 7,965.5 | 13.75× faster |
| Output reuse: mean | 8 × 3, float64 | 2,284.0 | 165.8 | 13.78× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,395.0 | 2,060.0 | 13.78× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,377,960.0 | 317,600.0 | 13.78× faster |
| normalize | 3 elements | 1,293.0 | 93.8 | 13.79× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,415.0 | 2,060.0 | 13.79× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,899.9 | 500.0 | 13.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 500.0 | 13.80× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,406,780.0 | 318,240.0 | 13.85× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,950.0 | 500.0 | 13.90× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,000.0 | 500.0 | 14.00× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,600.0 | 400.0 | 14.00× faster |
| unique: return counts | 8 elements | 5,055.0 | 360.0 | 14.04× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 290,459.8 | 20,635.3 | 14.08× faster |
| 3D vector normalization | pre-existing rows | 1,342.6 | 93.6 | 14.35× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,750.0 | 400.0 | 14.38× faster |
| nanmin | 3 elements, finite/NaN | 1,775.8 | 123.5 | 14.38× faster |
| nanmax | 3 elements, finite/NaN | 1,769.0 | 122.8 | 14.41× faster |
| roll | 3 elements | 3,740.8 | 259.0 | 14.44× faster |
| 2D vector normalization | pre-existing rows | 1,325.7 | 91.3 | 14.51× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 55,146.0 | 3,779.5 | 14.59× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 22,536.7 | 1,531.8 | 14.71× faster |
| Output reuse: var | 8 × 3, float64 | 5,488.0 | 370.2 | 14.82× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,060.0 | 610.0 | 14.85× faster |
| random.seed | seed value | 1,438.5 | 96.0 | 14.98× faster |
| linspace | 3 elements | 2,621.0 | 174.8 | 14.99× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 400.0 | 15.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 400.0 | 15.00× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 2,425.4 | 160.9 | 15.07× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,685.0 | 1,960.0 | 15.15× faster |
| outer | 1,024 elements | 35,365.2 | 2,287.0 | 15.46× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 31,008.0 | 1,986.0 | 15.61× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,250.0 | 400.0 | 15.62× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,359.7 | 469.3 | 15.68× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,299.9 | 400.0 | 15.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 400.0 | 15.75× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,420.0 | 1,930.0 | 15.76× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,705.0 | 167.8 | 16.13× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 27,583.5 | 1,688.2 | 16.34× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,530.0 | 460.0 | 16.37× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,215.0 | 1,600.0 | 16.38× faster |
| coplanar: integer points | 576 elements | 18,817.8 | 1,145.0 | 16.43× faster |
| Output reuse: std | 8 × 3, float64 | 5,873.2 | 357.3 | 16.44× faster |
| Array protocol: contains | 3 int64 elements | 1,002.9 | 60.6 | 16.56× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,435.0 | 1,590.0 | 16.63× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 27,279.0 | 1,638.0 | 16.65× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,559.8 | 152.3 | 16.80× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,295.0 | 1,970.0 | 16.90× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,799.9 | 400.0 | 17.00× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,770.0 | 1,550.0 | 17.27× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,720.0 | 1,920.0 | 17.56× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,020.0 | 1,530.0 | 17.66× faster |
| Arguments: unique equal nan | 8 elements | 4,884.7 | 268.0 | 18.23× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,876.5 | 210.3 | 18.44× faster |
| linspace: subnormal scalar endpoints | 8 samples | 3,330.0 | 180.0 | 18.50× faster |
| nansum | 3 elements, finite/NaN | 2,369.2 | 125.5 | 18.88× faster |
| Arguments: unique options | 8 elements | 8,582.5 | 451.7 | 19.00× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,569.5 | 286.0 | 19.47× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,846.5 | 197.0 | 19.53× faster |
| Arguments: var correction | 8 × 3, float64 | 5,544.0 | 276.2 | 20.07× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,502.8 | 121.8 | 20.56× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 40,759.5 | 1,973.3 | 20.66× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 764,440.0 | 36,560.0 | 20.91× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 40,791.5 | 1,939.2 | 21.03× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 41,045.5 | 1,948.7 | 21.06× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 18,495.0 | 860.0 | 21.51× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 41,079.0 | 1,908.7 | 21.52× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 41,147.7 | 1,897.7 | 21.68× faster |
| sum | 16,384 values, packed bool | 5,920.0 | 271.5 | 21.80× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 37,372.7 | 1,670.8 | 22.37× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,136.8 | 805.5 | 22.52× faster |
| Arguments: isclose atol | 8 × 3, float64 | 8,358.7 | 367.5 | 22.74× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,512.0 | 242.0 | 22.78× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 8,333.0 | 364.0 | 22.89× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,915.8 | 257.2 | 23.00× faster |
| unique | 3 elements | 3,999.9 | 172.9 | 23.13× faster |
| Arguments: std correction | 8 × 3, float64 | 5,891.8 | 254.5 | 23.15× faster |
| unique: return counts | 512 elements | 7,435.0 | 320.0 | 23.23× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,817.3 | 244.0 | 23.84× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,397.8 | 442.0 | 25.79× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 23,512.5 | 887.5 | 26.49× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 24,735.5 | 931.2 | 26.56× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 32,628.2 | 1,224.3 | 26.65× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 31,581.7 | 1,094.5 | 28.85× faster |
| unique | 1,024 elements | 12,500.5 | 413.3 | 30.24× faster |
| Arguments: allclose atol | 8 × 3, float64 | 9,553.0 | 305.5 | 31.27× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 9,482.5 | 299.5 | 31.66× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,592.3 | 528.7 | 33.27× faster |
| isclose | 3 elements | 8,401.7 | 248.8 | 33.78× faster |
| std | 3 elements | 5,357.0 | 157.5 | 34.01× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,270.0 | 5,390.0 | 34.74× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 9,334.0 | 265.5 | 35.16× faster |
| unique: axis=0, return counts | 512 × 2 | 136,530.0 | 3,715.0 | 36.75× faster |
| unique: axis=0, return index | 8 × 2 | 14,565.0 | 390.0 | 37.35× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,035.0 | 530.0 | 37.80× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 154,040.0 | 4,060.0 | 37.94× faster |
| var | 3 elements | 5,011.3 | 128.8 | 38.92× faster |
| unique: axis=0, return index | 512 × 2 | 146,100.0 | 3,690.0 | 39.59× faster |
| unique: axis=0, return counts | 8 × 2 | 16,420.0 | 400.0 | 41.05× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 68,990.5 | 1,499.0 | 46.02× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 10,520.7 | 226.2 | 46.50× faster |
| allclose | 3 elements | 9,521.5 | 180.7 | 52.68× faster |
| cross | 3 elements | 10,052.0 | 98.6 | 101.95× faster |
| 3D vector cross product | pre-existing rows | 10,054.0 | 97.6 | 103.05× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 22,527.5 | 193.3 | 116.57× faster |
| Array protocol: repr | 3 int64 elements | 11,299.5 | 86.3 | 130.96× faster |
| coplanar | 4 points | 12,687.0 | 67.2 | 188.65× faster |
| coplanar | 1,024 points | 805,589.7 | 993.0 | 811.27× faster |
| get vector math | Python setting | — | 54.6 | — |
| set vector math | Python setting | — | 52.9 | — |
| vector math | Python setting | — | 847.8 | — |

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

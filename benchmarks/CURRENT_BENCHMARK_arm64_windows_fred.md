# nvarray full benchmark (arm64, windows)

**Run started** 2026-12-22 12:50 Mountain Standard Time on **fred**

Transcendental math: **scalar default**

**9005 benchmark measurements** · **4501 NumPy comparisons**

nvarray faster than NumPy: **4136/4501**
Output reuse at or above 2.0× NumPy: **765/1118**
Median nvarray vs NumPy: **2.69× faster** · Average nvarray vs NumPy: **3.98× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| stack: rank 3, bool, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 4,900.0 | 62,866.6 | 12.83× slower |
| stack: rank 2, bool, column, axis=0 **NumPy wins** | 4,097 × 3 | 2,462.5 | 16,637.5 | 6.76× slower |
| argmin: axis=0, width 128, float64, packed, periodic **NumPy wins** | 4,097 × 128 | 749,766.6 | 4,115,266.6 | 5.49× slower |
| argmax: axis=0, width 128, float64, packed, irregular **NumPy wins** | 4,097 × 128 | 646,600.0 | 3,276,100.0 | 5.07× slower |
| 2D reflected true division **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 3,000.0 | 12,900.0 | 4.30× slower |
| stack: rank 3, bool, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 2,145.4 | 9,190.9 | 4.28× slower |
| Arguments: sort axis **NumPy wins** | 512 × 3, float64 | 16,450.0 | 51,275.0 | 3.12× slower |
| 2D reflected true division **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 2,999.9 | 8,300.1 | 2.77× slower |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,187.3 | 3,192.7 | 2.69× slower |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,190.5 | 3,183.0 | 2.67× slower |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,204.0 | 3,212.0 | 2.67× slower |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,207.5 | 3,211.3 | 2.66× slower |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,212.8 | 3,208.7 | 2.65× slower |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,223.5 | 3,204.5 | 2.62× slower |
| Arguments: argsort axis **NumPy wins** | 512 × 3, float64 | 19,610.0 | 51,260.0 | 2.61× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 20,166.7 | 51,000.0 | 2.53× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 20,400.0 | 51,066.7 | 2.50× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 20,500.0 | 51,133.3 | 2.49× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 20,500.0 | 51,100.0 | 2.49× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 20,566.7 | 51,066.7 | 2.48× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 20,700.0 | 51,066.7 | 2.47× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 20,733.3 | 51,100.0 | 2.46× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 20,700.0 | 50,933.3 | 2.46× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 20,800.0 | 51,100.0 | 2.46× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 21,066.7 | 51,166.7 | 2.43× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 3,180.9 | 6,814.3 | 2.14× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 3,200.0 | 6,833.3 | 2.14× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 3,357.1 | 6,823.8 | 2.03× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 3,423.8 | 6,814.3 | 1.99× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 58,700.0 | 115,766.7 | 1.97× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 58,733.3 | 115,800.0 | 1.97× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 58,900.0 | 115,833.3 | 1.97× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 3,481.0 | 6,804.8 | 1.95× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 59,300.0 | 115,833.4 | 1.95× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 3,509.5 | 6,847.6 | 1.95× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 59,466.7 | 115,833.3 | 1.95× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 13,015.5 | 25,250.2 | 1.94× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 59,966.7 | 116,166.7 | 1.94× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 59,866.7 | 115,966.7 | 1.94× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 59,900.0 | 115,933.4 | 1.94× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 59,966.7 | 115,933.3 | 1.93× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 60,033.4 | 116,033.3 | 1.93× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 3,590.5 | 6,838.1 | 1.90× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 3,600.0 | 6,790.5 | 1.89× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 3,638.1 | 6,847.6 | 1.88× slower |
| argmin: axis=0, width 128, float64, packed, irregular **NumPy wins** | 4,097 × 128 | 1,530,600.0 | 2,880,533.3 | 1.88× slower |
| Arguments: repeat counts **NumPy wins** | 512 × 3, float64 | 3,665.0 | 6,690.0 | 1.83× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 3,771.4 | 6,828.6 | 1.81× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 8,300.0 | 14,942.9 | 1.80× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 8,300.0 | 14,928.6 | 1.80× slower |
| stack: rank 1, bool, column, axis=0 **NumPy wins** | 4,097 elements | 1,745.8 | 3,100.0 | 1.78× slower |
| stack: rank 2, bool, column, axis=2 **NumPy wins** | 4,097 × 3 | 9,512.5 | 16,662.5 | 1.75× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 8,614.3 | 15,042.9 | 1.75× slower |
| stack: rank 1, bool, contiguous, axis=0 **NumPy wins** | 4,097 elements | 1,737.5 | 3,029.2 | 1.74× slower |
| stack: rank 2, bool, column, axis=1 **NumPy wins** | 4,097 × 3 | 9,550.0 | 16,637.5 | 1.74× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 306.5 | 533.0 | 1.74× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 24,000.0 | 41,700.0 | 1.74× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 8,685.7 | 15,071.4 | 1.74× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 8,700.0 | 15,057.1 | 1.73× slower |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 1,754.2 | 3,004.2 | 1.71× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 8,785.7 | 15,042.9 | 1.71× slower |
| stack: rank 3, bool, contiguous, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 24,433.3 | 41,766.6 | 1.71× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 8,857.1 | 15,042.9 | 1.70× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 8,871.4 | 15,057.2 | 1.70× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 8,871.4 | 15,014.3 | 1.69× slower |
| Output reuse: stack: rank 1, bool, column, axis=0 **Below 2.0×** | 4,097 elements | 1,779.2 | 2,987.5 | 1.68× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 9,014.3 | 15,028.6 | 1.67× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 330.0 | 550.0 | 1.67× slower |
| argmax: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 4,097 × 128 | 671,366.7 | 1,096,233.3 | 1.63× slower |
| stack: rank 2, bool, column, axis=0 **NumPy wins** | 576 × 3 | 1,673.7 | 2,686.0 | 1.60× slower |
| argmin: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 512 × 64 | 47,500.0 | 75,866.7 | 1.60× slower |
| argmin: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 4,097 × 128 | 639,266.6 | 1,013,266.7 | 1.59× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 53.2 | 81.1 | 1.52× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 53.1 | 80.9 | 1.52× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 41,666.7 | 63,033.3 | 1.51× slower |
| argmax: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 512 × 128 | 78,133.3 | 117,566.7 | 1.50× slower |
| argmax: axis=0, width 128, float64, reversed, periodic **NumPy wins** | 512 × 128 | 76,666.7 | 114,733.4 | 1.50× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 42,533.3 | 63,066.6 | 1.48× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 42,966.7 | 63,066.6 | 1.47× slower |
| argmin: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 8,845.5 | 12,845.4 | 1.45× slower |
| argmin: axis=0, width 17, float64, packed, irregular **NumPy wins** | 512 × 17 | 8,863.6 | 12,836.4 | 1.45× slower |
| argmin: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 512 × 64 | 39,600.0 | 57,166.7 | 1.44× slower |
| stack: rank 2, float64, column, axis=2 **NumPy wins** | 4,097 × 3 | 10,487.5 | 14,975.0 | 1.43× slower |
| argmin: axis=0, width 17, float64, packed, periodic **NumPy wins** | 512 × 17 | 8,918.2 | 12,645.5 | 1.42× slower |
| stack: rank 2, int64, column, axis=2 **NumPy wins** | 4,097 × 3 | 10,575.0 | 14,912.5 | 1.41× slower |
| argmin: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 9,154.5 | 12,890.9 | 1.41× slower |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 6,565.7 | 9,241.5 | 1.41× slower |
| argmin: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 512 × 17 | 8,945.4 | 12,545.5 | 1.40× slower |
| logical and: int64 / float scalar first **NumPy wins** | 10,000 elements | 6,596.2 | 9,240.7 | 1.40× slower |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 6,612.2 | 9,245.2 | 1.40× slower |
| logical and: int64 / float scalar **NumPy wins** | 10,000 elements | 6,632.0 | 9,241.0 | 1.39× slower |
| argmax: axis=0, width 17, float64, packed, irregular **NumPy wins** | 512 × 17 | 8,863.6 | 12,345.5 | 1.39× slower |
| argmin: axis=0, width 2, float64, reversed, irregular **NumPy wins** | 4,097 × 2 | 8,066.7 | 11,233.3 | 1.39× slower |
| argmax: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 512 × 64 | 39,400.0 | 54,833.3 | 1.39× slower |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro **NumPy wins** | 35,937 × 3 × 3 | 315,140.0 | 438,400.0 | 1.39× slower |
| argmax: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 8,827.3 | 12,254.5 | 1.39× slower |
| argmin: axis=0, width 2, float64, reversed, periodic **NumPy wins** | 4,097 × 2 | 8,141.7 | 11,258.3 | 1.38× slower |
| argmin: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 9,163.6 | 12,590.9 | 1.37× slower |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 26,686.0 | 36,300.5 | 1.36× slower |
| argmax: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 9,145.5 | 12,436.4 | 1.36× slower |
| argmax: axis=0, width 128, float64, stepped, irregular **NumPy wins** | 512 × 128 | 82,166.7 | 111,066.7 | 1.35× slower |
| argmin: axis=0, width 128, float64, packed, periodic **NumPy wins** | 512 × 128 | 102,700.0 | 138,666.7 | 1.35× slower |
| argmin: axis=0, width 32, float64, stepped, irregular **NumPy wins** | 4,097 × 32 | 185,066.7 | 249,633.4 | 1.35× slower |
| argmax: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 512 × 64 | 39,933.3 | 53,800.0 | 1.35× slower |
| argmax: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 512 × 17 | 8,909.1 | 11,945.5 | 1.34× slower |
| argmax: axis=0, width 17, float64, packed, periodic **NumPy wins** | 512 × 17 | 8,927.3 | 11,936.4 | 1.34× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 1,464.0 | 1,953.5 | 1.33× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 4,836.4 | 6,436.4 | 1.33× slower |
| argmax: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 9,154.5 | 12,036.4 | 1.31× slower |
| argmin: axis=0, width 64, float64, packed, irregular **NumPy wins** | 4,097 × 64 | 365,266.7 | 477,366.7 | 1.31× slower |
| stack: rank 3, bool, contiguous, axis=1 **NumPy wins** | 576 × 3 × 5 | 4,981.8 | 6,509.1 | 1.31× slower |
| argmin: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 11,975.0 | 15,600.0 | 1.30× slower |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 8,869.0 | 11,504.5 | 1.30× slower |
| argmax: axis=0, width 2, float64, packed, irregular **NumPy wins** | 4,097 × 2 | 8,000.0 | 10,350.0 | 1.29× slower |
| argmax: axis=0, width 2, float64, packed, periodic **NumPy wins** | 4,097 × 2 | 8,033.3 | 10,341.7 | 1.29× slower |
| argmax: axis=0, width 2, float64, reversed, irregular **NumPy wins** | 4,097 × 2 | 8,041.7 | 10,350.0 | 1.29× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 660.2 | 848.4 | 1.29× slower |
| argmin: axis=0, width 64, float64, packed, periodic **NumPy wins** | 4,097 × 64 | 364,733.3 | 468,233.3 | 1.28× slower |
| argmax: axis=0, width 64, float64, packed, periodic **NumPy wins** | 4,097 × 64 | 369,233.3 | 473,266.7 | 1.28× slower |
| argmax: axis=0, width 128, float64, packed, periodic **NumPy wins** | 512 × 128 | 95,366.7 | 122,166.7 | 1.28× slower |
| argmax: axis=0, width 32, float64, stepped, periodic **NumPy wins** | 4,097 × 32 | 190,366.7 | 243,100.0 | 1.28× slower |
| argmax: axis=0, width 2, float64, reversed, periodic **NumPy wins** | 4,097 × 2 | 8,125.0 | 10,341.7 | 1.27× slower |
| argmin: axis=0, width 128, float64, packed, irregular **NumPy wins** | 512 × 128 | 95,133.3 | 119,666.7 | 1.26× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 660.2 | 826.6 | 1.25× slower |
| argmin: axis=0, width 2, float64, stepped, periodic **NumPy wins** | 4,097 × 2 | 8,566.7 | 10,650.0 | 1.24× slower |
| argmin: axis=0, width 2, float64, stepped, irregular **NumPy wins** | 4,097 × 2 | 8,566.7 | 10,566.7 | 1.23× slower |
| argmax: axis=0, width 128, float64, packed, irregular **NumPy wins** | 512 × 128 | 95,733.3 | 117,566.7 | 1.23× slower |
| argmin: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 4,097 × 17 | 81,200.0 | 99,666.6 | 1.23× slower |
| argmax: axis=0, width 2, float64, stepped, irregular **NumPy wins** | 4,097 × 2 | 8,583.3 | 10,408.3 | 1.21× slower |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,329.5 | 8,872.0 | 1.21× slower |
| argmax: axis=0, width 2, float64, stepped, periodic **NumPy wins** | 4,097 × 2 | 8,600.0 | 10,400.0 | 1.21× slower |
| argmax: axis=0, width 128, float64, packed, periodic **NumPy wins** | 4,097 × 128 | 3,470,800.0 | 4,194,500.0 | 1.21× slower |
| argmin: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 4,097 × 64 | 442,500.0 | 534,300.0 | 1.21× slower |
| argmin: axis=0, width 64, float64, reversed, periodic **NumPy wins** | 4,097 × 64 | 321,066.7 | 387,533.3 | 1.21× slower |
| argmin: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 4,097 × 17 | 81,933.3 | 98,866.7 | 1.21× slower |
| argmax: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 4,097 × 17 | 82,266.7 | 98,666.7 | 1.20× slower |
| argmin: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 4,097 × 4 | 15,883.3 | 19,033.3 | 1.20× slower |
| argmin: axis=0, width 4, float64, packed, irregular **NumPy wins** | 4,097 × 4 | 15,883.3 | 18,983.3 | 1.20× slower |
| argmin: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 15,883.3 | 18,983.3 | 1.20× slower |
| argmin: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 15,883.3 | 18,950.0 | 1.19× slower |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro **NumPy wins** | 576 × 2 × 3 × 3 | 11,920.5 | 14,204.5 | 1.19× slower |
| argmax: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 12,000.0 | 14,262.5 | 1.19× slower |
| argmax: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 12,000.0 | 14,250.0 | 1.19× slower |
| argmin: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 512 × 32 | 19,466.7 | 23,050.0 | 1.18× slower |
| argmax: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 12,075.0 | 14,287.5 | 1.18× slower |
| argmin: axis=0, width 3, float64, stepped, periodic **NumPy wins** | 4,097 × 3 | 13,137.5 | 15,537.5 | 1.18× slower |
| argmax: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 12,112.5 | 14,325.0 | 1.18× slower |
| argmin: axis=0, width 32, float64, packed, irregular **NumPy wins** | 512 × 32 | 19,633.3 | 23,116.7 | 1.18× slower |
| argmax: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 4,097 × 17 | 80,566.7 | 94,133.3 | 1.17× slower |
| 2D reflected addition **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,400.0 | 1.17× slower |
| 2D reflected subtraction **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,400.0 | 1.17× slower |
| argmax: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 15,850.0 | 18,366.7 | 1.16× slower |
| argmax: axis=0, width 4, float64, packed, irregular **NumPy wins** | 4,097 × 4 | 15,866.7 | 18,350.0 | 1.16× slower |
| argmax: axis=0, width 32, float64, stepped, irregular **NumPy wins** | 4,097 × 32 | 189,833.3 | 219,333.3 | 1.16× slower |
| argmin: axis=0, width 32, float64, reversed, periodic **NumPy wins** | 512 × 32 | 19,450.0 | 22,450.0 | 1.15× slower |
| argmin: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 4,097 × 64 | 1,786,766.7 | 2,062,300.0 | 1.15× slower |
| argmax: axis=0, width 64, float64, packed, irregular **NumPy wins** | 4,097 × 64 | 379,233.3 | 437,233.3 | 1.15× slower |
| argmax: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 4,097 × 4 | 15,900.0 | 18,316.7 | 1.15× slower |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,637.5 | 3,036.0 | 1.15× slower |
| argmax: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 15,900.0 | 18,266.7 | 1.15× slower |
| argmin: axis=0, width 64, float64, reversed, irregular **NumPy wins** | 512 × 64 | 40,033.3 | 45,966.7 | 1.15× slower |
| argmin: axis=0, width 32, float64, packed, periodic **NumPy wins** | 512 × 32 | 19,583.3 | 22,483.3 | 1.15× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,850.4 | 10,103.9 | 1.14× slower |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 31,866.7 | 36,233.3 | 1.14× slower |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 46,366.6 | 52,466.7 | 1.13× slower |
| argmax: axis=0, width 32, float64, packed, irregular **NumPy wins** | 512 × 32 | 19,600.0 | 22,116.7 | 1.13× slower |
| argmin: axis=0, width 3, float64, stepped, irregular **NumPy wins** | 4,097 × 3 | 13,162.5 | 14,850.0 | 1.13× slower |
| argmax: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 512 × 32 | 19,500.0 | 21,983.3 | 1.13× slower |
| stack: rank 3, int64, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 48,233.4 | 54,300.0 | 1.13× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 92,700.0 | 103,666.7 | 1.12× slower |
| argmin: axis=0, width 64, float64, reversed, periodic **NumPy wins** | 512 × 64 | 40,066.7 | 44,766.7 | 1.12× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 91,166.7 | 101,633.3 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 91,133.3 | 101,433.3 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,166.7 | 101,433.3 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 91,266.7 | 101,400.0 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,333.3 | 101,466.7 | 1.11× slower |
| argmin: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 4,097 × 17 | 89,300.0 | 99,133.4 | 1.11× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 92,033.3 | 102,166.7 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,466.7 | 101,433.3 | 1.11× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 92,133.3 | 102,100.0 | 1.11× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,633.3 | 101,500.0 | 1.11× slower |
| stack: rank 2, int64, column, axis=0 **NumPy wins** | 4,097 × 3 | 6,412.5 | 7,100.0 | 1.11× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 92,300.0 | 102,133.3 | 1.11× slower |
| argmax: axis=0, width 32, float64, reversed, periodic **NumPy wins** | 512 × 32 | 19,400.0 | 21,466.7 | 1.11× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 92,900.0 | 102,766.7 | 1.11× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,733.3 | 101,466.7 | 1.11× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 92,866.6 | 102,700.0 | 1.11× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,766.7 | 101,466.7 | 1.11× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,766.7 | 101,466.7 | 1.11× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,966.7 | 101,633.3 | 1.11× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,833.3 | 101,466.7 | 1.10× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 92,600.0 | 102,300.0 | 1.10× slower |
| stack: rank 2, float64, column, axis=0 **NumPy wins** | 4,097 × 3 | 6,450.0 | 7,125.0 | 1.10× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,833.3 | 101,433.4 | 1.10× slower |
| stack: rank 3, bool, reversed, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 38,433.4 | 42,433.3 | 1.10× slower |
| argmax: axis=0, width 32, float64, packed, periodic **NumPy wins** | 512 × 32 | 19,583.3 | 21,616.7 | 1.10× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 92,866.6 | 102,500.0 | 1.10× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 92,833.3 | 102,400.0 | 1.10× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 92,366.7 | 101,866.7 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 4,097 × 9 | 31,133.3 | 34,333.3 | 1.10× slower |
| argmax: axis=0, width 64, float64, reversed, irregular **NumPy wins** | 512 × 64 | 40,100.0 | 44,166.7 | 1.10× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 92,200.0 | 101,466.7 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first **NumPy wins** | 4,097 × 9 | 31,100.0 | 34,200.0 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 31,166.7 | 34,266.7 | 1.10× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 92,600.0 | 101,666.7 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 31,266.7 | 34,300.0 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 31,233.3 | 34,200.0 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first **NumPy wins** | 4,097 × 9 | 31,333.3 | 34,300.0 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 31,433.3 | 34,400.0 | 1.09× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 12,014.3 | 13,142.9 | 1.09× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 12,028.6 | 13,157.1 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first **NumPy wins** | 4,097 × 9 | 31,400.0 | 34,333.4 | 1.09× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 92,800.0 | 101,466.7 | 1.09× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,014.3 | 13,128.6 | 1.09× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 93,266.7 | 101,866.7 | 1.09× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 12,028.6 | 13,128.6 | 1.09× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,028.6 | 13,128.6 | 1.09× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first **NumPy wins** | 4,097 × 9 | 31,400.0 | 34,266.7 | 1.09× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first **NumPy wins** | 4,097 × 9 | 31,433.3 | 34,300.0 | 1.09× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 31,433.3 | 34,300.0 | 1.09× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 31,466.7 | 34,333.3 | 1.09× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 93,600.0 | 102,100.0 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first **NumPy wins** | 4,097 × 9 | 31,500.0 | 34,333.3 | 1.09× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 31,466.7 | 34,266.7 | 1.09× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 12,057.1 | 13,128.6 | 1.09× slower |
| argmax: axis=0, width 3, float64, stepped, irregular **NumPy wins** | 4,097 × 3 | 13,137.5 | 14,300.0 | 1.09× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 35,937 × 17 by 17, float64/float64 | 436,129.8 | 474,594.7 | 1.09× slower |
| concatenate: rank 3, float64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 | 145,140.0 | 157,900.0 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 31,533.3 | 34,300.0 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 31,533.3 | 34,266.7 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first **NumPy wins** | 4,097 × 9 | 31,533.3 | 34,266.7 | 1.09× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 31,566.7 | 34,300.0 | 1.09× slower |
| argmax: axis=0, width 3, float64, stepped, periodic **NumPy wins** | 4,097 × 3 | 13,137.5 | 14,275.0 | 1.09× slower |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 39,066.7 | 42,433.3 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 31,600.0 | 34,300.0 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 31,600.0 | 34,300.0 | 1.09× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 93,866.7 | 101,866.7 | 1.09× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first **NumPy wins** | 4,097 × 9 | 31,633.3 | 34,266.7 | 1.08× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 32,633.3 | 35,333.3 | 1.08× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 31,666.7 | 34,266.7 | 1.08× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first **NumPy wins** | 4,097 × 9 | 31,700.0 | 34,300.0 | 1.08× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 31,766.6 | 34,333.3 | 1.08× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 31,733.3 | 34,266.7 | 1.08× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 31,733.3 | 34,266.7 | 1.08× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 94,466.6 | 101,900.0 | 1.08× slower |
| argmin: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 4,097 × 8 | 35,133.3 | 37,866.7 | 1.08× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 32,766.6 | 35,266.7 | 1.08× slower |
| argmin: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 4,097 × 8 | 35,066.7 | 37,733.3 | 1.08× slower |
| argmin: axis=0, width 8, float64, packed, periodic **NumPy wins** | 4,097 × 8 | 35,066.7 | 37,666.7 | 1.07× slower |
| 2D reflected power **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 5,399.9 | 5,800.0 | 1.07× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 32,900.0 | 35,233.4 | 1.07× slower |
| argmin: axis=0, width 8, float64, packed, irregular **NumPy wins** | 4,097 × 8 | 35,133.3 | 37,600.0 | 1.07× slower |
| argmin: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 512 × 9 | 5,161.9 | 5,519.1 | 1.07× slower |
| argmax: axis=0, width 64, float64, reversed, periodic **NumPy wins** | 512 × 64 | 40,233.4 | 42,866.7 | 1.07× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 32,866.7 | 35,000.0 | 1.06× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,742.9 | 3,985.6 | 1.06× slower |
| concatenate: rank 4, float64, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 9,571.0 | 10,183.5 | 1.06× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 12,471.4 | 13,257.1 | 1.06× slower |
| argmax: axis=0, width 32, float64, reversed, periodic **NumPy wins** | 4,097 × 32 | 166,733.3 | 177,200.0 | 1.06× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 512 × 9 | 4,433.3 | 4,709.5 | 1.06× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,500.0 | 13,271.4 | 1.06× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 512 × 9 | 4,428.6 | 4,700.0 | 1.06× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 512 × 9 | 4,433.3 | 4,704.8 | 1.06× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first **NumPy wins** | 512 × 9 | 4,433.3 | 4,704.8 | 1.06× slower |
| concatenate: rank 4, int64, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 9,594.5 | 10,177.5 | 1.06× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 12,514.3 | 13,271.4 | 1.06× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 512 × 9 | 4,438.1 | 4,704.8 | 1.06× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 512 × 9 | 4,442.9 | 4,709.5 | 1.06× slower |
| 2D reflected power **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 5,299.9 | 1.06× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 12,528.6 | 13,271.4 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 76.8 | 81.3 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 77.0 | 81.5 | 1.06× slower |
| Strided predicates: signbit **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,725.2 | 3,939.1 | 1.06× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 12,528.6 | 13,242.9 | 1.06× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,528.6 | 13,242.9 | 1.06× slower |
| argmin: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 4,097 × 9 | 40,433.3 | 42,733.3 | 1.06× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,542.9 | 13,242.9 | 1.06× slower |
| argmin: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 512 × 9 | 5,228.6 | 5,519.1 | 1.06× slower |
| norm: rank 2, int64, reversed, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 90,220.0 | 95,220.0 | 1.06× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 12,557.2 | 13,242.9 | 1.05× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 40,966.7 | 43,200.0 | 1.05× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 12,571.4 | 13,242.9 | 1.05× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,585.7 | 13,257.1 | 1.05× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,585.7 | 13,242.9 | 1.05× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 12,614.3 | 13,257.1 | 1.05× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 12,614.3 | 13,257.1 | 1.05× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 12,628.6 | 13,257.1 | 1.05× slower |
| argmin: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 512 × 8 | 4,679.2 | 4,904.2 | 1.05× slower |
| argmin: axis=0, width 9, float64, packed, periodic **NumPy wins** | 512 × 9 | 5,161.9 | 5,409.5 | 1.05× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,642.9 | 13,242.9 | 1.05× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 12,657.1 | 13,257.1 | 1.05× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 12,671.4 | 13,242.9 | 1.05× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 12,685.7 | 13,257.1 | 1.05× slower |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 62,333.3 | 65,133.3 | 1.04× slower |
| norm: rank 2, int64, contiguous, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 91,340.0 | 95,400.0 | 1.04× slower |
| argmin: axis=0, width 9, float64, packed, irregular **NumPy wins** | 512 × 9 | 5,185.7 | 5,409.5 | 1.04× slower |
| argmin: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 4,097 × 9 | 40,500.0 | 42,233.3 | 1.04× slower |
| norm: rank 1, int64, reversed, axis=None, ord=2 **NumPy wins** | 35,937 elements | 30,620.0 | 31,880.0 | 1.04× slower |
| argmin: axis=0, width 4, float64, stepped, periodic **NumPy wins** | 4,097 × 4 | 18,233.3 | 18,983.3 | 1.04× slower |
| argmin: axis=0, width 9, float64, packed, periodic **NumPy wins** | 4,097 × 9 | 40,366.7 | 41,966.7 | 1.04× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,714.3 | 13,214.3 | 1.04× slower |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 6,832.5 | 7,100.7 | 1.04× slower |
| argmax: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 4,097 × 17 | 90,933.3 | 94,433.3 | 1.04× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 12,742.9 | 13,228.6 | 1.04× slower |
| argmin: axis=0, width 9, float64, packed, irregular **NumPy wins** | 4,097 × 9 | 40,433.3 | 41,966.6 | 1.04× slower |
| argmin: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 512 × 8 | 4,725.0 | 4,904.2 | 1.04× slower |
| argmin: axis=0, width 4, float64, stepped, irregular **NumPy wins** | 4,097 × 4 | 18,283.3 | 18,966.7 | 1.04× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 12,742.9 | 13,214.3 | 1.04× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 9,045.3 | 9,367.2 | 1.04× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,771.4 | 13,214.3 | 1.03× slower |
| argmin: axis=0, width 32, float64, packed, irregular **NumPy wins** | 4,097 × 32 | 175,200.0 | 181,133.4 | 1.03× slower |
| stack: rank 3, float64, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 4,918.2 | 5,081.8 | 1.03× slower |
| stack: rank 3, bool, contiguous, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 41,100.0 | 42,466.6 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.8 | 79.3 | 1.03× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 12,828.6 | 13,242.9 | 1.03× slower |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 390.0 | 402.5 | 1.03× slower |
| argmax: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 4,097 × 8 | 35,166.7 | 36,266.7 | 1.03× slower |
| argmin: axis=0, width 8, float64, packed, irregular **NumPy wins** | 512 × 8 | 4,704.2 | 4,845.8 | 1.03× slower |
| argmax: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 4,097 × 8 | 35,166.7 | 36,200.0 | 1.03× slower |
| arccos **NumPy wins** | 1,024 elements | 4,225.8 | 4,349.8 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 77.0 | 79.3 | 1.03× slower |
| argmin: axis=0, width 8, float64, packed, periodic **NumPy wins** | 512 × 8 | 4,712.5 | 4,850.0 | 1.03× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 12,857.1 | 13,214.3 | 1.03× slower |
| norm: rank 1, int64, contiguous, axis=None, ord=2 **NumPy wins** | 35,937 elements | 31,000.0 | 31,860.0 | 1.03× slower |
| log10 **NumPy wins** | 1,024 elements | 4,722.2 | 4,851.2 | 1.03× slower |
| hstack: rank 4, bool, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 9,435.5 | 9,684.0 | 1.03× slower |
| stack: rank 3, int64, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 4,936.4 | 5,063.6 | 1.03× slower |
| stack: rank 3, bool, inner step, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 41,466.6 | 42,533.3 | 1.03× slower |
| stack: rank 3, int64, column, axis=2 **NumPy wins** | 576 × 3 × 5 | 7,790.9 | 7,990.9 | 1.03× slower |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 9,793.3 | 10,037.5 | 1.02× slower |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 398.8 | 408.5 | 1.02× slower |
| argmin: axis=0, width 64, float64, packed, irregular **NumPy wins** | 512 × 64 | 44,866.7 | 45,933.3 | 1.02× slower |
| argmin: axis=0, width 9, float64, stepped, irregular **NumPy wins** | 512 × 9 | 5,309.5 | 5,414.3 | 1.02× slower |
| argmin: axis=0, width 9, float64, stepped, periodic **NumPy wins** | 512 × 9 | 5,319.0 | 5,419.0 | 1.02× slower |
| arcsinh **NumPy wins** | 1,024 elements | 6,727.5 | 6,852.0 | 1.02× slower |
| argmin: axis=0, width 32, float64, packed, periodic **NumPy wins** | 4,097 × 32 | 175,133.3 | 178,100.0 | 1.02× slower |
| stack: rank 3, float64, column, axis=2 **NumPy wins** | 576 × 3 × 5 | 7,863.6 | 7,981.8 | 1.02× slower |
| concatenate: rank 3, int64, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 | 2,981.0 | 3,025.0 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 6,846.3 | 6,946.2 | 1.01× slower |
| stack: rank 3, float64, column, axis=3 **NumPy wins** | 576 × 3 × 5 | 7,827.3 | 7,936.4 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 6,858.2 | 6,950.7 | 1.01× slower |
| stack: rank 3, int64, column, axis=3 **NumPy wins** | 576 × 3 × 5 | 7,827.3 | 7,927.3 | 1.01× slower |
| stack: rank 3, int64, column, axis=1 **NumPy wins** | 576 × 3 × 5 | 7,881.8 | 7,963.6 | 1.01× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first **NumPy wins** | 512 × 9 | 4,766.7 | 4,814.3 | 1.01× slower |
| argmax: axis=0, width 4, float64, stepped, periodic **NumPy wins** | 4,097 × 4 | 18,283.3 | 18,450.0 | 1.01× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first **NumPy wins** | 512 × 9 | 4,785.7 | 4,828.6 | 1.01× slower |
| argmax: axis=0, width 4, float64, stepped, irregular **NumPy wins** | 4,097 × 4 | 18,266.7 | 18,400.0 | 1.01× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first **NumPy wins** | 512 × 9 | 4,690.5 | 4,723.8 | 1.01× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first **NumPy wins** | 512 × 9 | 4,700.0 | 4,733.3 | 1.01× slower |
| stack: rank 3, float64, column, axis=1 **NumPy wins** | 576 × 3 × 5 | 7,900.0 | 7,954.5 | 1.01× slower |
| argmax: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 512 × 9 | 5,181.0 | 5,209.5 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.1 | 51.4 | 1.01× slower |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro **NumPy wins** | 576 × 3 × 3 | 7,207.5 | 7,244.5 | 1.01× slower |
| argmax: axis=0, width 9, float64, packed, irregular **NumPy wins** | 512 × 9 | 5,185.7 | 5,209.5 | 1.00× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first **NumPy wins** | 512 × 9 | 4,700.0 | 4,719.1 | 1.00× slower |
| argmax: axis=0, width 8, float64, packed, periodic **NumPy wins** | 4,097 × 8 | 35,133.3 | 35,233.3 | 1.00× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first **NumPy wins** | 512 × 9 | 4,728.6 | 4,738.1 | 1.00× slower |
| Column-major output: multiply **NumPy wins** | 99 × 331, float64, transposed | 8,825.2 | 8,836.3 | 1.00× slower |
| concatenate: rank 4, float64, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 × 3 | 7,195.0 | 7,201.5 | 1.00× slower |
| argmin: axis=0, width 64, float64, packed, periodic **NumPy wins** | 512 × 64 | 44,700.0 | 44,733.4 | 1.00× slower |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 7,126.5 | 7,128.8 | 1.00× slower |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| argmax: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 40,400.0 | 40,400.0 | same speed |
| argmax: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 40,466.7 | 40,466.7 | same speed |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 504,793.0 | 504,609.0 | 1.00× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 40,466.7 | 40,433.3 | 1.00× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 40,466.7 | 40,433.3 | 1.00× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,223.8 | 5,214.3 | 1.00× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 3,035.0 | 3,023.0 | 1.00× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,098.3 | 10,045.2 | 1.01× faster |
| Arguments: rollaxis start | 8 × 1 × 3, float64 | 571.5 | 568.5 | 1.01× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,242.9 | 5,209.5 | 1.01× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,228.5 | 7,181.5 | 1.01× faster |
| sinh | 1,024 elements | 4,924.0 | 4,890.2 | 1.01× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 4,847.6 | 4,814.3 | 1.01× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 4,712.5 | 4,679.2 | 1.01× faster |
| Output reuse: sum Boolean rows **Below 2.0×** | 512 × 64, bool | 10,695.7 | 10,613.5 | 1.01× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,450.0 | 6,400.0 | 1.01× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 4,847.6 | 4,809.5 | 1.01× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 23,233.3 | 23,050.0 | 1.01× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 507,545.8 | 503,171.7 | 1.01× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 7,033.0 | 6,968.0 | 1.01× faster |
| Array method: transpose | 3 elements | 186.0 | 184.2 | 1.01× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 4,780.9 | 4,733.3 | 1.01× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 4,766.7 | 4,719.1 | 1.01× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 4,327.5 | 4,284.0 | 1.01× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 44,333.3 | 43,866.7 | 1.01× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,142.0 | 6,075.7 | 1.01× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,485.2 | 4,435.8 | 1.01× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,161.5 | 5,103.7 | 1.01× faster |
| minimum | 35,937 × 1, float64 | 9,321.7 | 9,216.5 | 1.01× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,457.0 | 4,405.0 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 51.8 | 51.2 | 1.01× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 47,773.5 | 47,165.5 | 1.01× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 35,166.7 | 34,700.0 | 1.01× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 4,814.3 | 4,747.6 | 1.01× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 4,780.9 | 4,714.3 | 1.01× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 4,895.2 | 4,823.8 | 1.01× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 2,766.7 | 2,724.6 | 1.02× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 3,190.3 | 3,136.5 | 1.02× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 4,795.2 | 4,714.3 | 1.02× faster |
| Arguments: rollaxis start | 512 × 1 × 3, float64 | 590.0 | 580.0 | 1.02× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 407.0 | 400.0 | 1.02× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 4,941.7 | 4,850.0 | 1.02× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 4,945.8 | 4,850.0 | 1.02× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,779.2 | 4,679.2 | 1.02× faster |
| arctan2 | 1,024 elements | 8,679.7 | 8,495.3 | 1.02× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 165,360.0 | 161,840.0 | 1.02× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 4,828.6 | 4,723.8 | 1.02× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 4,814.3 | 4,709.5 | 1.02× faster |
| log1p | 1,024 elements | 4,868.0 | 4,761.5 | 1.02× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 44,100.0 | 43,133.4 | 1.02× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 444,345.3 | 434,507.5 | 1.02× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 2,764.9 | 2,703.5 | 1.02× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,342.9 | 5,223.8 | 1.02× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 4,900.0 | 4,790.5 | 1.02× faster |
| arcsin | 1,024 elements | 4,254.5 | 4,150.7 | 1.02× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 7,436.3 | 7,244.7 | 1.03× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,361.9 | 5,223.8 | 1.03× faster |
| log | 1,024 elements | 3,158.8 | 3,077.0 | 1.03× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 7,457.5 | 7,258.2 | 1.03× faster |
| arctan | 1,024 elements | 3,614.8 | 3,517.0 | 1.03× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 4,852.4 | 4,719.0 | 1.03× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 4,687.5 | 4,558.3 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 199.2 | 193.7 | 1.03× faster |
| log2 | 1,024 elements | 3,147.2 | 3,058.3 | 1.03× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 23,133.3 | 22,466.7 | 1.03× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 440,820.5 | 427,964.3 | 1.03× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 11,326.2 | 10,995.3 | 1.03× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 9,262.5 | 8,975.0 | 1.03× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 22,866.7 | 22,150.0 | 1.03× faster |
| Output reuse: clip **Below 2.0×** | 512 × 3, float64 | 2,296.0 | 2,221.8 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 5,470.3 | 5,292.8 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 8,900.0 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 8,800.0 | 1.03× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 9,312.5 | 8,987.5 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 10,900.0 | 1.04× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 44,133.4 | 42,533.3 | 1.04× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 4,540.5 | 4,375.5 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,199.9 | 7,899.9 | 1.04× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 38,200.0 | 36,800.0 | 1.04× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 4,138.8 | 3,986.2 | 1.04× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 410.3 | 394.7 | 1.04× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 4,758.3 | 4,575.0 | 1.04× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 4,494.2 | 4,319.3 | 1.04× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,125.0 | 8,750.0 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,600.0 | 11,100.0 | 1.05× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 396.5 | 379.2 | 1.05× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 9,175.0 | 8,775.0 | 1.05× faster |
| exp | 1,024 elements | 2,322.0 | 2,220.2 | 1.05× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 4,966.7 | 4,733.3 | 1.05× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 4,150.0 | 3,955.0 | 1.05× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 5,042.9 | 4,800.0 | 1.05× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 4,097 × 9 | 20,566.7 | 19,566.7 | 1.05× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 513,165.0 | 487,967.5 | 1.05× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 5,038.1 | 4,790.5 | 1.05× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,622.0 | 10,093.8 | 1.05× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 4,097 × 9 | 20,600.0 | 19,566.7 | 1.05× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 180,133.3 | 171,000.0 | 1.05× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,899.9 | 6,550.0 | 1.05× faster |
| expm1 | 1,024 elements | 3,043.5 | 2,887.5 | 1.05× faster |
| 2D reflected remainder | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 3,700.0 | 1.05× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 4,971.4 | 4,714.3 | 1.05× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 4,966.7 | 4,704.8 | 1.06× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 14,494.5 | 13,728.1 | 1.06× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 515,165.5 | 487,468.0 | 1.06× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 4,981.0 | 4,709.5 | 1.06× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 4,097 × 9 | 20,666.7 | 19,533.3 | 1.06× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 457.0 | 431.7 | 1.06× faster |
| sin | 1,024 elements | 4,126.9 | 3,896.8 | 1.06× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 9,141.5 | 8,617.0 | 1.06× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 401.0 | 377.7 | 1.06× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 9,462.5 | 8,912.5 | 1.06× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 9,337.5 | 8,787.5 | 1.06× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 40,166.7 | 37,766.7 | 1.06× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,555.4 | 5,221.6 | 1.06× faster |
| tan | 1,024 elements | 3,726.1 | 3,500.9 | 1.06× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 7,449.5 | 6,990.7 | 1.07× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 4,097 × 9 | 20,833.3 | 19,533.3 | 1.07× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,600.0 | 9,000.1 | 1.07× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 7,446.0 | 6,980.2 | 1.07× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 4,097 × 9 | 20,466.7 | 19,166.7 | 1.07× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,400.0 | 8,800.1 | 1.07× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 7,605.0 | 7,119.5 | 1.07× faster |
| Output reuse: multiply **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,584.2 | 8,027.9 | 1.07× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 6,109.0 | 5,713.0 | 1.07× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 4,097 × 9 | 20,533.3 | 19,200.0 | 1.07× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 4,097 × 9 | 20,566.7 | 19,166.7 | 1.07× faster |
| sin out **Below 2.0×** | 512 elements | 2,750.0 | 2,560.0 | 1.07× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 23,283.3 | 21,650.0 | 1.08× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.1 | 7,900.1 | 1.08× faster |
| Array method: tolist | 3 elements | 104.9 | 97.5 | 1.08× faster |
| cos | 1,024 elements | 2,849.4 | 2,646.9 | 1.08× faster |
| 2D reflected remainder | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 3,900.0 | 1.08× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 4,097 × 9 | 20,700.0 | 19,166.7 | 1.08× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 227,693.8 | 210,318.3 | 1.08× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 3,914.5 | 3,615.0 | 1.08× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,256.5 | 3,000.0 | 1.09× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 711.0 | 654.3 | 1.09× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 4,966.7 | 4,566.7 | 1.09× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 4,958.3 | 4,558.3 | 1.09× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,918.2 | 6,354.6 | 1.09× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 5,846.3 | 5,369.3 | 1.09× faster |
| stack: rank 3, bool, inner step, axis=0 | 4,097 × 3 × 5 | 40,333.3 | 37,000.0 | 1.09× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 230,598.3 | 211,066.5 | 1.09× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,316.5 | 9,433.5 | 1.09× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 3,895.0 | 3,560.5 | 1.09× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,314.0 | 9,409.5 | 1.10× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 7,054.5 | 6,427.3 | 1.10× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 6,373.5 | 5,799.0 | 1.10× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 181,700.0 | 164,933.3 | 1.10× faster |
| Array method: tobytes | 3 elements | 84.6 | 76.6 | 1.10× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 1,007.2 | 912.2 | 1.10× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,321.5 | 2,096.9 | 1.11× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,350.8 | 2,118.5 | 1.11× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,023.5 | 92,783.8 | 1.11× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,586.3 | 3,228.5 | 1.11× faster |
| Arguments: ravel multi index modes | 512 elements | 2,300.0 | 2,070.0 | 1.11× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 450.0 | 1.11× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 184,200.0 | 165,366.7 | 1.11× faster |
| Column-major output: square | 128 × 256, float64, transposed | 5,885.2 | 5,274.4 | 1.12× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,109.1 | 6,363.6 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 49,517.3 | 44,304.5 | 1.12× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,972.7 | 6,227.3 | 1.12× faster |
| Arguments: asarray copy | 8 × 3, float64 | 93.5 | 83.5 | 1.12× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 45,366.7 | 40,433.3 | 1.12× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,378.5 | 2,118.5 | 1.12× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 45,400.0 | 40,433.3 | 1.12× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 2,325,500.0 | 2,070,666.7 | 1.12× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,137.5 | 8,112.5 | 1.13× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,830.0 | 92,086.8 | 1.13× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,852.1 | 2,529.2 | 1.13× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 250,564.5 | 222,053.0 | 1.13× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 7,245.5 | 6,418.2 | 1.13× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,850.0 | 2,522.9 | 1.13× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 104,104.3 | 92,131.5 | 1.13× faster |
| Arguments: array copy | 8 × 3, float64 | 94.5 | 83.5 | 1.13× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 40,333.3 | 35,633.3 | 1.13× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,864.6 | 2,522.9 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,082.5 | 48,506.8 | 1.14× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 40,333.4 | 35,500.0 | 1.14× faster |
| stack: rank 2, bool, inner step, axis=0 | 4,097 × 3 | 9,350.0 | 8,225.0 | 1.14× faster |
| Array method: reshape | 1,024 elements | 151.2 | 132.4 | 1.14× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 7,181.8 | 6,281.8 | 1.14× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,885.4 | 2,522.9 | 1.14× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,323.1 | 2,030.8 | 1.14× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,904.2 | 2,531.2 | 1.15× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,897.9 | 2,522.9 | 1.15× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,340.0 | 2,036.9 | 1.15× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,035.0 | 3,509.5 | 1.15× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,034.0 | 3,505.5 | 1.15× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,355.4 | 2,040.0 | 1.15× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,831.2 | 2,452.1 | 1.15× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,881.8 | 5,954.5 | 1.16× faster |
| Arguments: asarray copy | 512 × 3, float64 | 110.0 | 95.0 | 1.16× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,845.8 | 2,454.2 | 1.16× faster |
| stack: rank 3, bool, inner step, axis=0 | 576 × 3 × 5 | 7,063.6 | 6,072.7 | 1.16× faster |
| Output reuse: subtract **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,597.6 | 7,379.5 | 1.17× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 198,380.0 | 170,220.0 | 1.17× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 49,766.7 | 42,666.7 | 1.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| Arguments: array copy | 512 × 3, float64 | 105.0 | 90.0 | 1.17× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.1 | 7,199.9 | 1.17× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.1 | 7,099.9 | 1.17× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,847.9 | 2,433.3 | 1.17× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 192.0 | 164.0 | 1.17× faster |
| Array method: tolist | 1,024 elements | 11,515.0 | 9,832.0 | 1.17× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 244,123.8 | 207,892.0 | 1.17× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,846.4 | 1,572.2 | 1.17× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,929.5 | 2,488.0 | 1.18× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,850.5 | 1,571.1 | 1.18× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 2,690.0 | 2,280.0 | 1.18× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,875.0 | 2,435.4 | 1.18× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 284,272.7 | 240,779.5 | 1.18× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,893.7 | 2,450.0 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 161.5 | 136.5 | 1.18× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 355.0 | 300.0 | 1.18× faster |
| arange: integer step | 10,000 elements | 2,050.3 | 1,721.7 | 1.19× faster |
| Array protocol: reversed | 3 int64 elements | 214.1 | 179.5 | 1.19× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,871.8 | 3,245.8 | 1.19× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,552.6 | 4,654.4 | 1.19× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,950.3 | 1,632.8 | 1.19× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 9,550.0 | 7,987.5 | 1.20× faster |
| Array method: transpose | 1,024 elements | 180.0 | 150.5 | 1.20× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,336.9 | 1,949.2 | 1.20× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 9,575.0 | 7,975.0 | 1.20× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,946.8 | 1,617.5 | 1.20× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,338.5 | 1,938.5 | 1.21× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,336.9 | 1,936.9 | 1.21× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,349.2 | 1,944.6 | 1.21× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 119.8 | 99.0 | 1.21× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,353.0 | 2,771.5 | 1.21× faster |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,402.1 | 6,941.1 | 1.21× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 46,800.0 | 38,600.0 | 1.21× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,600.0 | 7,912.5 | 1.21× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,981.3 | 2,452.1 | 1.22× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,367.7 | 1,944.6 | 1.22× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 3,860.0 | 3,170.0 | 1.22× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 2,013.0 | 1,653.0 | 1.22× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 50,933.3 | 41,800.0 | 1.22× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 257,717.8 | 211,109.5 | 1.22× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,366.2 | 1,936.9 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 51,033.3 | 41,733.3 | 1.22× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 50,966.7 | 41,666.7 | 1.22× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 51,100.0 | 41,733.3 | 1.22× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,470.2 | 6,905.4 | 1.23× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 256,450.0 | 208,205.8 | 1.23× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,762.5 | 7,912.5 | 1.23× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,163.6 | 5,800.0 | 1.24× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,442.7 | 6,826.8 | 1.24× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 3,026.3 | 2,445.6 | 1.24× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,823.7 | 1,472.2 | 1.24× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 17,336.8 | 13,993.3 | 1.24× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 212,046.7 | 170,867.5 | 1.24× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,824.7 | 1,470.1 | 1.24× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,289.0 | 8,282.0 | 1.24× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 3,035.1 | 2,436.8 | 1.25× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 4,390.0 | 3,518.0 | 1.25× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 250,780.0 | 200,280.0 | 1.25× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,254.5 | 5,790.9 | 1.25× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,820.6 | 1,451.5 | 1.25× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,847.4 | 1,470.1 | 1.26× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 7,327.3 | 5,827.3 | 1.26× faster |
| Array method: ravel | 1,024 elements | 99.9 | 79.4 | 1.26× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 361.5 | 287.0 | 1.26× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,860.8 | 1,477.3 | 1.26× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 27,220.0 | 21,540.0 | 1.26× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 7,262.8 | 5,746.3 | 1.26× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 7,269.3 | 5,750.2 | 1.26× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 5,310.0 | 4,200.0 | 1.26× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 270,418.8 | 213,878.2 | 1.26× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 7,270.2 | 5,748.5 | 1.26× faster |
| Array method: ravel | 3 elements | 100.1 | 79.0 | 1.27× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,839.2 | 1,449.5 | 1.27× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,838.1 | 1,448.5 | 1.27× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 4,705.0 | 3,705.5 | 1.27× faster |
| isclose | 128 × 128, strided float64, broadcast column | 50,398.8 | 39,638.5 | 1.27× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,844.3 | 1,450.5 | 1.27× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 4,718.0 | 3,703.0 | 1.27× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 7,436.4 | 5,836.4 | 1.27× faster |
| minimum | 512 × 1, float64 | 451.7 | 354.5 | 1.27× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,853.6 | 1,450.5 | 1.28× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,855.7 | 1,449.5 | 1.28× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 30,233.3 | 23,566.7 | 1.28× faster |
| Output reuse: add **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,256.9 | 6,434.9 | 1.28× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,887.5 | 8,480.0 | 1.28× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,913.0 | 8,492.5 | 1.29× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 298,654.5 | 232,287.7 | 1.29× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 47,800.0 | 37,133.3 | 1.29× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 27,680.0 | 21,500.0 | 1.29× faster |
| allclose | 128 × 128, strided float64, broadcast column | 51,561.3 | 39,680.0 | 1.30× faster |
| Output reuse: minimum **Below 2.0×** | 512 × 3, float64 | 866.5 | 666.5 | 1.30× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 2,292.5 | 1,758.5 | 1.30× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 55,933.3 | 42,866.6 | 1.30× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 290,411.0 | 222,346.5 | 1.31× faster |
| Output reuse: maximum **Below 2.0×** | 512 × 3, float64 | 874.5 | 668.5 | 1.31× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,635.3 | 2,778.7 | 1.31× faster |
| Array method: reshape | 3 elements | 150.5 | 114.9 | 1.31× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 295,500.0 | 225,382.2 | 1.31× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 230,220.0 | 175,280.0 | 1.31× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,727.0 | 2,075.4 | 1.31× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 317.5 | 241.5 | 1.31× faster |
| Arguments: astype copy | 8 × 3, float64 | 104.0 | 79.0 | 1.32× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,300.0 | 19,203.7 | 1.32× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 131,666.7 | 99,900.0 | 1.32× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,739.8 | 35,453.0 | 1.32× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 6,900.1 | 1.32× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 316.0 | 239.5 | 1.32× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 50,765.3 | 38,460.8 | 1.32× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,159.3 | 19,775.2 | 1.32× faster |
| Output reuse: square **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,519.3 | 4,164.6 | 1.33× faster |
| Arguments: unravel index order | 512 coordinates, F order | 1,660.0 | 1,250.0 | 1.33× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 6,700.1 | 1.33× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 6,700.1 | 1.33× faster |
| Column-major output: bitwise and | 99 × 331, int64, transposed | 8,614.5 | 6,481.3 | 1.33× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 68,866.6 | 51,700.0 | 1.33× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 4,486.5 | 3,365.8 | 1.33× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 84,066.6 | 63,000.0 | 1.33× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 84,033.3 | 62,900.0 | 1.34× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,609.1 | 6,436.4 | 1.34× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 84,200.0 | 62,866.6 | 1.34× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 84,133.4 | 62,800.0 | 1.34× faster |
| Output reuse: add **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,600.0 | 6,410.8 | 1.34× faster |
| Arguments: ravel multi index modes | 8 elements | 661.0 | 491.5 | 1.34× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,296.1 | 6,167.0 | 1.35× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 4,548.5 | 3,377.8 | 1.35× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 4,536.2 | 3,366.8 | 1.35× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 129,266.7 | 95,866.7 | 1.35× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,672.7 | 6,427.3 | 1.35× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 732.8 | 542.5 | 1.35× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 320.0 | 236.7 | 1.35× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 8,763.6 | 6,481.8 | 1.35× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 440.5 | 325.7 | 1.35× faster |
| arange: integer step float dtype | 10,000 elements | 3,427.3 | 2,534.0 | 1.35× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 6,225.0 | 4,600.0 | 1.35× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 6,250.0 | 4,612.5 | 1.36× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 312.8 | 230.8 | 1.36× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 1,944.2 | 1,433.3 | 1.36× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 58,333.3 | 42,966.6 | 1.36× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 231,354.7 | 170,033.2 | 1.36× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,774.7 | 2,769.7 | 1.36× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,384.9 | 1,015.5 | 1.36× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 1,951.5 | 1,429.3 | 1.37× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,150.0 | 6,700.1 | 1.37× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 289.5 | 211.5 | 1.37× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 4,523.0 | 3,296.8 | 1.37× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 296.0 | 215.3 | 1.38× faster |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 295.5 | 214.7 | 1.38× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 449.7 | 326.8 | 1.38× faster |
| float64 | scalar 3 | 108.8 | 79.0 | 1.38× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 6,387.5 | 4,637.5 | 1.38× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,415.8 | 1,027.2 | 1.38× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 360.0 | 260.0 | 1.38× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 6,425.0 | 4,637.5 | 1.39× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 9,000.0 | 6,490.9 | 1.39× faster |
| float64 | scalar 1,024 | 109.2 | 78.8 | 1.39× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 204,903.5 | 147,658.5 | 1.39× faster |
| Arguments: identity dtype | 512 × 512, int64 | 22,665.0 | 16,305.0 | 1.39× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 4,617.3 | 3,303.5 | 1.40× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 4,800.0 | 3,433.4 | 1.40× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 4,601.0 | 3,290.0 | 1.40× faster |
| arange: fractional step | 10,000 elements | 3,504.0 | 2,500.5 | 1.40× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 239,573.0 | 170,823.0 | 1.40× faster |
| arange: descending float | 10,000 elements | 3,504.8 | 2,493.2 | 1.41× faster |
| negative | 1,024 elements | 431.0 | 306.6 | 1.41× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 269.3 | 191.5 | 1.41× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 98,966.7 | 70,300.0 | 1.41× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 **Below 2.0×** | 4,097 × 3 | 23,512.5 | 16,575.0 | 1.42× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 **Below 2.0×** | 4,097 × 3 | 23,562.5 | 16,600.0 | 1.42× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 285.7 | 201.3 | 1.42× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,962.5 | 4,193.0 | 1.42× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 4,050.0 | 2,841.7 | 1.43× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 392,860.0 | 275,320.0 | 1.43× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 758,340.0 | 531,020.0 | 1.43× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 5,000.0 | 3,500.0 | 1.43× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 10,525.0 | 7,362.5 | 1.43× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, float64, column-major input and output | 326.8 | 228.2 | 1.43× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,345.5 | 6,527.3 | 1.43× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 433.2 | 302.2 | 1.43× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,381.8 | 6,536.4 | 1.44× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 269.3 | 187.5 | 1.44× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 4,041.7 | 2,812.5 | 1.44× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 230.0 | 160.0 | 1.44× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 24,838.5 | 17,237.0 | 1.44× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.1 | 7,699.9 | 1.44× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 24,756.5 | 17,169.5 | 1.44× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 **Below 2.0×** | 576 × 3 × 5 | 13,209.1 | 9,145.5 | 1.44× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 13,236.4 | 9,163.6 | 1.44× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 46,166.7 | 31,900.0 | 1.45× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 9,554.6 | 6,590.9 | 1.45× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,272.7 | 9,154.5 | 1.45× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 136,900.0 | 94,366.6 | 1.45× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 74,400.0 | 51,266.7 | 1.45× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 74,466.7 | 51,300.0 | 1.45× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 74,333.3 | 51,200.0 | 1.45× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 9,581.8 | 6,590.9 | 1.45× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 550.0 | 1.45× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 10,637.5 | 7,312.5 | 1.45× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,062.5 | 2,791.7 | 1.46× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 13,309.1 | 9,145.5 | 1.46× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 2,131.0 | 1,464.2 | 1.46× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 74,766.7 | 51,333.3 | 1.46× faster |
| Arguments: ones dtype | 512 × 3, int64 | 925.0 | 635.0 | 1.46× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 74,733.3 | 51,300.0 | 1.46× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 805,480.0 | 552,380.0 | 1.46× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,609,440.0 | 1,103,160.0 | 1.46× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 326.8 | 223.7 | 1.46× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 21,415.0 | 14,660.0 | 1.46× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 950.0 | 650.0 | 1.46× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 75,000.0 | 51,300.0 | 1.46× faster |
| zeros | 1,024 elements | 244.6 | 167.1 | 1.46× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,083.3 | 2,775.0 | 1.47× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 252.8 | 171.3 | 1.48× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 233,580.0 | 158,260.0 | 1.48× faster |
| arange: integer step float dtype | 576 elements | 493.7 | 334.0 | 1.48× faster |
| Output reuse: assign int to bool **Below 2.0×** | 576 elements | 345.8 | 233.5 | 1.48× faster |
| Output reuse: multiply **Below 2.0×** | 15 × 9, float64, column-major input and output | 331.0 | 223.0 | 1.48× faster |
| iterable | 1,024 elements | 111.5 | 75.0 | 1.49× faster |
| iterable | 3 elements | 111.7 | 75.0 | 1.49× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 788,120.0 | 528,540.0 | 1.49× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 326.5 | 218.7 | 1.49× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.1 | 7,700.1 | 1.49× faster |
| Arguments: empty dtype | 8 × 3, int64 | 190.5 | 127.5 | 1.49× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 192.0 | 128.5 | 1.49× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 139,408.3 | 93,179.2 | 1.50× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 80,033.3 | 53,466.7 | 1.50× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 139,762.3 | 93,272.7 | 1.50× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,442.5 | 1,628.7 | 1.50× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 1,410.0 | 940.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| in-place power | 3 elements | 300.0 | 200.0 | 1.50× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 3,000.0 | 1,998.5 | 1.50× faster |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,507.8 | 3,668.3 | 1.50× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 2,987.7 | 1,989.2 | 1.50× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 2,990.8 | 1,990.8 | 1.50× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 2,987.7 | 1,987.7 | 1.50× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 48,300.0 | 32,133.3 | 1.50× faster |
| Arguments: allclose atol | 512 × 3, float64 | 13,135.0 | 8,730.0 | 1.50× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 349.3 | 232.0 | 1.51× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 3,003.1 | 1,993.8 | 1.51× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 3, float64/float64 | 104,060.3 | 69,066.2 | 1.51× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 3,013.8 | 2,000.0 | 1.51× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 104,004.8 | 68,999.7 | 1.51× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 2,996.9 | 1,987.7 | 1.51× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 2,995.4 | 1,986.2 | 1.51× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 4,214.5 | 2,793.0 | 1.51× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 3,003.1 | 1,989.2 | 1.51× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 2,998.5 | 1,986.2 | 1.51× faster |
| nvarray | 1,024 elements | 245.0 | 162.2 | 1.51× faster |
| Column-major output: negative | 99 × 331, float64, transposed | 5,974.2 | 3,952.7 | 1.51× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 7,609.5 | 5,023.8 | 1.51× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 7,609.5 | 5,023.8 | 1.51× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 7,609.5 | 5,023.8 | 1.51× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 7,614.3 | 5,023.8 | 1.52× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 7,614.3 | 5,023.8 | 1.52× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 2,700.0 | 1,778.9 | 1.52× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 7,619.0 | 5,019.0 | 1.52× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,972.7 | 6,563.6 | 1.52× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 97,000.0 | 63,733.4 | 1.52× faster |
| Output reuse: bitwise xor **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,302.4 | 5,453.8 | 1.52× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 3,021.5 | 1,983.1 | 1.52× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 4,727.3 | 3,100.0 | 1.52× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,981.8 | 6,545.5 | 1.52× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 66,266.7 | 43,400.0 | 1.53× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 57,933.3 | 37,933.4 | 1.53× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 81,000.0 | 52,966.7 | 1.53× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 4,736.4 | 3,090.9 | 1.53× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 11,954.6 | 7,800.0 | 1.53× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 219.2 | 143.0 | 1.53× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 2,300.0 | 1,500.0 | 1.53× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,725.0 | 6,987.5 | 1.53× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 11,963.6 | 7,790.9 | 1.54× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,300.0 | 36,633.3 | 1.54× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 12,100.0 | 7,872.7 | 1.54× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 56,400.0 | 36,666.7 | 1.54× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 56,400.0 | 36,666.7 | 1.54× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 56,366.7 | 36,633.3 | 1.54× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 56,333.3 | 36,600.0 | 1.54× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 9,812.5 | 6,375.0 | 1.54× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 19,300.0 | 12,537.5 | 1.54× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 97,200.0 | 63,133.3 | 1.54× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 4,927.3 | 3,200.0 | 1.54× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 19,287.5 | 12,525.0 | 1.54× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 19,287.5 | 12,525.0 | 1.54× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,596.1 | 1,036.4 | 1.54× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,762.5 | 6,987.5 | 1.54× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 56,633.3 | 36,766.7 | 1.54× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 3,995,066.7 | 2,592,566.7 | 1.54× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 56,400.0 | 36,600.0 | 1.54× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 13,386.5 | 8,686.5 | 1.54× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 10,172.7 | 6,600.0 | 1.54× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 19,287.5 | 12,512.5 | 1.54× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 12,136.4 | 7,872.7 | 1.54× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 4,331.0 | 2,809.0 | 1.54× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 19,312.5 | 12,525.0 | 1.54× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 10,190.9 | 6,609.1 | 1.54× faster |
| integer add | 1,024 elements, int64 | 490.1 | 317.7 | 1.54× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 56,666.7 | 36,733.3 | 1.54× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 10,900.0 | 7,062.5 | 1.54× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 19,350.0 | 12,537.5 | 1.54× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 7,938.1 | 5,142.9 | 1.54× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 56,666.7 | 36,700.0 | 1.54× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 12,018.2 | 7,781.8 | 1.54× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 4,900.0 | 3,172.7 | 1.54× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 56,700.0 | 36,700.0 | 1.54× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 56,700.0 | 36,700.0 | 1.54× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 56,766.7 | 36,733.3 | 1.55× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 3,063.1 | 1,981.5 | 1.55× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 19,575.0 | 12,662.5 | 1.55× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,800.0 | 36,733.3 | 1.55× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,766.7 | 36,700.0 | 1.55× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 10,925.0 | 7,062.5 | 1.55× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 19,587.5 | 12,650.0 | 1.55× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 302.7 | 195.5 | 1.55× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 12,172.7 | 7,854.5 | 1.55× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 3,069.2 | 1,980.0 | 1.55× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 19,575.0 | 12,625.0 | 1.55× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 56,866.7 | 36,666.7 | 1.55× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,866.7 | 36,666.7 | 1.55× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,866.7 | 36,666.7 | 1.55× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 7,933.3 | 5,114.3 | 1.55× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 7,800.1 | 1.55× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 19,662.5 | 12,675.0 | 1.55× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 56,933.3 | 36,700.0 | 1.55× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,675.4 | 1,724.6 | 1.55× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 3,076.9 | 1,983.1 | 1.55× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 3,078.5 | 1,981.5 | 1.55× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 57,133.3 | 36,766.7 | 1.55× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 3,095.4 | 1,990.8 | 1.55× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 19,650.0 | 12,637.5 | 1.55× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 19,650.0 | 12,637.5 | 1.55× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 57,066.6 | 36,700.0 | 1.55× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 19,712.5 | 12,675.0 | 1.56× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 19,662.5 | 12,637.5 | 1.56× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 58,866.7 | 37,833.3 | 1.56× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 19,650.0 | 12,625.0 | 1.56× faster |
| Output reuse: less **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,435.9 | 5,419.0 | 1.56× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 19,675.0 | 12,637.5 | 1.56× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 7,899.9 | 1.56× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,400.0 | 2,825.0 | 1.56× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,812.5 | 6,300.0 | 1.56× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 3,089.2 | 1,983.1 | 1.56× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 7,871.4 | 5,052.4 | 1.56× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 57,700.0 | 37,033.3 | 1.56× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 19,712.5 | 12,650.0 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 19,700.0 | 12,637.5 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 57,733.3 | 37,033.3 | 1.56× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 19,725.0 | 12,650.0 | 1.56× faster |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,307.0 | 5,327.3 | 1.56× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 7,842.9 | 5,028.6 | 1.56× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,108.0 | 1,350.8 | 1.56× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 4,500.0 | 2,883.3 | 1.56× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 2,039.8 | 1,306.8 | 1.56× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,099.5 | 1,345.0 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 19,787.5 | 12,675.0 | 1.56× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 62,100.0 | 39,766.7 | 1.56× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 693,200.0 | 443,866.7 | 1.56× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,800.0 | 6,275.0 | 1.56× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 13,524.5 | 8,657.0 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 19,712.5 | 12,612.5 | 1.56× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 **Below 2.0×** | 4,097 × 3 | 23,562.5 | 15,075.0 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 19,787.5 | 12,637.5 | 1.57× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 15,938.8 | 10,178.8 | 1.57× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 3,103.1 | 1,981.5 | 1.57× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,415.9 | 5,371.2 | 1.57× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 8,019.0 | 5,114.3 | 1.57× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 3,132.3 | 1,996.9 | 1.57× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 8,019.0 | 5,109.5 | 1.57× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 98,433.3 | 62,700.0 | 1.57× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 8,061.9 | 5,133.3 | 1.57× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 3,101.5 | 1,973.8 | 1.57× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 700.0 | 1.57× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 19,850.0 | 12,625.0 | 1.57× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 318,260.0 | 202,340.0 | 1.57× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 58,366.7 | 37,100.0 | 1.57× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 19,825.0 | 12,600.0 | 1.57× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 7,914.3 | 5,028.6 | 1.57× faster |
| nvarray | 3 elements | 134.7 | 85.5 | 1.57× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 19,862.5 | 12,612.5 | 1.57× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 19,862.5 | 12,612.5 | 1.57× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 7,938.1 | 5,038.1 | 1.58× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 84,100.0 | 53,366.7 | 1.58× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 4,537.5 | 2,879.2 | 1.58× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,746.1 | 2,375.9 | 1.58× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 7,933.3 | 5,028.6 | 1.58× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 58,166.6 | 36,866.7 | 1.58× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,299.5 | 823.5 | 1.58× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 3,107.7 | 1,969.2 | 1.58× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 7,928.6 | 5,023.8 | 1.58× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 19,925.0 | 12,625.0 | 1.58× faster |
| interp.periodic | 1,024 elements | 25,696.0 | 16,281.2 | 1.58× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 7,957.1 | 5,038.1 | 1.58× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 19,912.5 | 12,600.0 | 1.58× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 10,100.0 | 6,387.5 | 1.58× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 8,066.7 | 5,100.0 | 1.58× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 8,000.0 | 5,057.1 | 1.58× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 28,331.0 | 17,903.0 | 1.58× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 727,900.0 | 459,866.7 | 1.58× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 2,663.5 | 1,682.5 | 1.58× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 1,900.0 | 1,200.0 | 1.58× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,945.2 | 6,907.0 | 1.58× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 13,130.0 | 8,280.0 | 1.59× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 268,860.0 | 169,220.0 | 1.59× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 3,135.4 | 1,972.3 | 1.59× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 60,200.0 | 37,866.7 | 1.59× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 1,516.9 | 953.8 | 1.59× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 8,800.0 | 1.59× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 7,985.7 | 5,019.0 | 1.59× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 7,995.2 | 5,019.1 | 1.59× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 12,572.7 | 7,890.9 | 1.59× faster |
| Column-major output: add | 99 × 331, int64, transposed | 8,527.5 | 5,346.5 | 1.59× faster |
| Column-major output: square | 99 × 331, float64, transposed | 5,912.1 | 3,705.0 | 1.60× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 39,966.7 | 25,033.3 | 1.60× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 12,772.7 | 8,000.0 | 1.60× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 12,572.7 | 7,872.7 | 1.60× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,437.0 | 5,281.5 | 1.60× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 12,754.5 | 7,972.7 | 1.60× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 59,733.3 | 37,333.3 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 8,200.0 | 5,119.0 | 1.60× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 41,666.6 | 25,966.7 | 1.60× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 8,363.6 | 5,209.1 | 1.61× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 8,181.0 | 5,095.2 | 1.61× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 4,552.0 | 2,833.5 | 1.61× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 2,698.5 | 1,677.5 | 1.61× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,493.0 | 5,279.5 | 1.61× faster |
| Output reuse: subtract **Below 2.0×** | 15 × 9, float64, column-major input and output | 326.8 | 203.0 | 1.61× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 2,231.5 | 1,386.0 | 1.61× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,537.5 | 2,816.7 | 1.61× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 8,114.3 | 5,033.3 | 1.61× faster |
| zeros | 3 elements | 134.7 | 83.4 | 1.62× faster |
| Column-major output: sqrt | 99 × 331, float64, transposed | 10,942.2 | 6,772.4 | 1.62× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 6,717.0 | 4,157.0 | 1.62× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 16,852.5 | 10,419.5 | 1.62× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 8,133.3 | 5,028.6 | 1.62× faster |
| sqrt | 1,024 elements | 630.6 | 389.7 | 1.62× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 8,123.8 | 5,019.0 | 1.62× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,327.3 | 4,518.2 | 1.62× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 8,133.3 | 5,014.3 | 1.62× faster |
| abs | 1,024 elements | 431.8 | 266.0 | 1.62× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,943.7 | 1,196.5 | 1.62× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 3,209.2 | 1,975.4 | 1.62× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,957.0 | 1,203.1 | 1.63× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 310.7 | 191.0 | 1.63× faster |
| absolute | 1,024 elements | 433.2 | 266.0 | 1.63× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 3,215.4 | 1,973.8 | 1.63× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,145.5 | 5,000.0 | 1.63× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 7,081.0 | 4,341.0 | 1.63× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,960.5 | 1,201.6 | 1.63× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,595.5 | 1,590.2 | 1.63× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 7,065.5 | 4,324.5 | 1.63× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,950.8 | 1,193.0 | 1.64× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 3,215.4 | 1,966.2 | 1.64× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,828.3 | 2,952.3 | 1.64× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 3,218.5 | 1,967.7 | 1.64× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 286.3 | 175.0 | 1.64× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 14,593.7 | 8,915.0 | 1.64× faster |
| frombuffer.writable | 1,024 elements | 170.3 | 104.0 | 1.64× faster |
| empty | 3 elements | 135.0 | 82.5 | 1.64× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,172.7 | 4,990.9 | 1.64× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 280.5 | 171.3 | 1.64× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 2,503.5 | 1,528.2 | 1.64× faster |
| arange: bool | 1 elements | 215.5 | 131.5 | 1.64× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,960.9 | 1,196.1 | 1.64× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 328.8 | 200.5 | 1.64× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 24,312.5 | 14,825.0 | 1.64× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 3,241.5 | 1,975.4 | 1.64× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 2,260.0 | 1,376.0 | 1.64× faster |
| Arguments: empty dtype | 512 × 3, int64 | 230.0 | 140.0 | 1.64× faster |
| integer operator.add | 1,024 elements, int64 | 499.0 | 303.3 | 1.64× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 3,240.0 | 1,967.7 | 1.65× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 8,381.8 | 5,081.8 | 1.65× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 976,040.0 | 591,280.0 | 1.65× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 2,111.2 | 1,277.0 | 1.65× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 198,260.0 | 119,900.0 | 1.65× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 24,575.0 | 14,850.0 | 1.65× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,045.4 | 7,881.8 | 1.66× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,063.6 | 7,890.9 | 1.66× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,355.1 | 1,421.5 | 1.66× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 7,518.2 | 4,536.4 | 1.66× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,985.2 | 1,196.5 | 1.66× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 402.0 | 242.3 | 1.66× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 310.5 | 187.0 | 1.66× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 13,263.6 | 7,972.7 | 1.66× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 13,254.5 | 7,963.6 | 1.66× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,500.0 | 4,500.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 449.9 | 1.67× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 265,780.0 | 159,420.0 | 1.67× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 8,698.0 | 5,203.3 | 1.67× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 576 elements | 343.7 | 205.5 | 1.67× faster |
| Arguments: full dtype | 512 × 3, int64 | 920.0 | 550.0 | 1.67× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 1,523.1 | 909.2 | 1.68× faster |
| frombuffer.writable | 3 elements | 172.0 | 102.5 | 1.68× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 286,938.5 | 170,965.0 | 1.68× faster |
| Column-major output: multiply | 15 × 9, float64, transposed | 373.0 | 221.5 | 1.68× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 403,366.7 | 239,466.7 | 1.68× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 4,734.0 | 2,809.0 | 1.69× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 1,600.0 | 949.2 | 1.69× faster |
| Arguments: isclose atol | 512 × 3, float64 | 11,850.0 | 7,030.0 | 1.69× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 2,013.5 | 1,194.3 | 1.69× faster |
| arange: bool | 2 elements | 223.2 | 132.0 | 1.69× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 96,700.0 | 57,066.7 | 1.69× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,361.3 | 1,391.4 | 1.70× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 22,855.5 | 13,465.5 | 1.70× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,370.3 | 1,395.3 | 1.70× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,360.2 | 1,389.1 | 1.70× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 723,000.0 | 425,333.4 | 1.70× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,362.1 | 1,389.1 | 1.70× faster |
| Column-major output: add | 15 × 9, float64, transposed | 373.7 | 219.7 | 1.70× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 322.5 | 189.5 | 1.70× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, int64, column-major input and output | 327.3 | 192.0 | 1.70× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,371.9 | 1,391.4 | 1.70× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 117,963.8 | 69,164.8 | 1.71× faster |
| sin out **Below 2.0×** | 8 elements | 290.0 | 170.0 | 1.71× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 7,600.0 | 4,450.0 | 1.71× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,811,780.0 | 1,058,340.0 | 1.71× faster |
| Output reuse: floor **Below 2.0×** | 15 × 9, float64, column-major input and output | 294.5 | 172.0 | 1.71× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 2,594.5 | 1,515.2 | 1.71× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 5,002.5 | 2,919.5 | 1.71× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D reflected subtraction | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,400.0 | 1.71× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,729.8 | 1,591.2 | 1.72× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 8,599.9 | 1.72× faster |
| Output reuse: negative **Below 2.0×** | 15 × 9, float64, column-major input and output | 294.7 | 171.2 | 1.72× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 721,871.8 | 418,965.5 | 1.72× faster |
| frombuffer | 1,024 elements | 171.5 | 99.5 | 1.72× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 257.3 | 149.2 | 1.72× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 5,944,600.0 | 3,443,000.0 | 1.73× faster |
| frombuffer | 3 elements | 172.7 | 100.0 | 1.73× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 576 elements | 1,134.7 | 656.7 | 1.73× faster |
| logical and: int64 / float scalar first | 576 elements | 1,124.7 | 650.5 | 1.73× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 93,566.6 | 54,100.0 | 1.73× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,313.5 | 4,228.5 | 1.73× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 8,199.9 | 1.73× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,738.6 | 1,580.7 | 1.73× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,876.0 | 2,236.0 | 1.73× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,306.0 | 4,213.5 | 1.73× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,700.1 | 7,900.0 | 1.73× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 275,420.0 | 158,800.0 | 1.73× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,572.7 | 1,482.0 | 1.74× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 296.0 | 170.2 | 1.74× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 692.2 | 398.0 | 1.74× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 2,286.0 | 1,314.0 | 1.74× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 376.7 | 216.5 | 1.74× faster |
| sqrt out **Below 2.0×** | 512 elements | 470.0 | 270.0 | 1.74× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 19,096.0 | 10,968.0 | 1.74× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 292.5 | 168.0 | 1.74× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 2,293.0 | 1,315.8 | 1.74× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 15,825.5 | 9,058.5 | 1.75× faster |
| arcsinh | 3 elements | 294.7 | 168.5 | 1.75× faster |
| Arguments: interp boundaries | 512 elements | 1,960.0 | 1,120.0 | 1.75× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 700.0 | 400.0 | 1.75× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 1,518.5 | 866.2 | 1.75× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 297.5 | 169.5 | 1.76× faster |
| Arguments: full array fill | 8 × 3, float64 | 506.0 | 288.3 | 1.76× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,100.0 | 8,600.1 | 1.76× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 261,620.0 | 148,900.0 | 1.76× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 7,775.0 | 4,425.0 | 1.76× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 2,747.4 | 1,563.2 | 1.76× faster |
| integer minimum | 1,024 elements, int64 | 526.0 | 299.0 | 1.76× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 3,176.2 | 1,804.8 | 1.76× faster |
| logical and: int64 / float scalar | 576 elements | 1,136.5 | 645.5 | 1.76× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 576 elements | 1,148.0 | 652.0 | 1.76× faster |
| integer floor divide | 3 elements, int64 | 272.7 | 154.7 | 1.76× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 497.5 | 282.0 | 1.76× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,022.5 | 1,713.2 | 1.76× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 339,451.3 | 192,323.0 | 1.77× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 95,933.3 | 54,333.4 | 1.77× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,406.7 | 4,758.5 | 1.77× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 8,054.6 | 4,554.5 | 1.77× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 19,764.0 | 11,170.5 | 1.77× faster |
| Output reuse: amax **Below 2.0×** | 512 × 3, float64 | 9,270.5 | 5,238.3 | 1.77× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 **Below 2.0×** | 576 × 3 | 4,703.5 | 2,654.4 | 1.77× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 **Below 2.0×** | 576 × 3 | 4,671.9 | 2,635.1 | 1.77× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,100.0 | 620.0 | 1.77× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 866.5 | 488.3 | 1.77× faster |
| empty | 1,024 elements | 157.9 | 88.9 | 1.78× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 8,762.5 | 4,934.5 | 1.78× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 19,828.5 | 11,163.0 | 1.78× faster |
| integer maximum | 1,024 elements, int64 | 530.8 | 298.8 | 1.78× faster |
| Column-major output: add | 16 × 8, float64, transposed | 385.8 | 217.0 | 1.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 975.0 | 548.4 | 1.78× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 449.9 | 1.78× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,243.2 | 4,635.0 | 1.78× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 41,866.7 | 23,533.4 | 1.78× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 7,450.0 | 4,187.5 | 1.78× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 3, float64/float64 | 2,070.0 | 1,163.0 | 1.78× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 92,933.3 | 52,200.0 | 1.78× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 719.5 | 403.9 | 1.78× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 4,097 × 3 | 7,437.5 | 4,175.0 | 1.78× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 2,066.5 | 1,158.5 | 1.78× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,412.5 | 2,470.8 | 1.79× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 402.0 | 225.0 | 1.79× faster |
| Output reuse: absolute **Below 2.0×** | 15 × 9, float64, column-major input and output | 304.7 | 170.5 | 1.79× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 91,366.7 | 51,100.0 | 1.79× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 **Below 2.0×** | 576 × 3 | 4,736.8 | 2,647.4 | 1.79× faster |
| Arguments: searchsorted right | 512 elements | 680.0 | 380.0 | 1.79× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 532.7 | 297.5 | 1.79× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 1,948.0 | 1,087.0 | 1.79× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,095.8 | 2,283.3 | 1.79× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 16,609.1 | 9,254.6 | 1.79× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,200.0 | 7,909.1 | 1.80× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,200.0 | 7,909.1 | 1.80× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 285,620.0 | 158,920.0 | 1.80× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 206,233.4 | 114,733.3 | 1.80× faster |
| arctan | 3 elements | 288.5 | 160.5 | 1.80× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 5,143.0 | 2,859.7 | 1.80× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 7,500.1 | 1.80× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| in-place multiply | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| add | 1,024 elements | 500.9 | 278.1 | 1.80× faster |
| sinh | 3 elements | 292.7 | 162.5 | 1.80× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 14,254.5 | 7,909.1 | 1.80× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 11,860.0 | 6,580.0 | 1.80× faster |
| Output reuse: divide **Below 2.0×** | 15 × 9, float64, column-major input and output | 324.5 | 180.0 | 1.80× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,125.0 | 2,287.5 | 1.80× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 14,272.7 | 7,909.1 | 1.80× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 14,290.9 | 7,918.2 | 1.80× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 1,580.0 | 875.0 | 1.81× faster |
| ones | 1,024 elements | 774.4 | 428.9 | 1.81× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 323.0 | 178.7 | 1.81× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 14,281.8 | 7,900.0 | 1.81× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,908.8 | 1,608.8 | 1.81× faster |
| Arguments: repeat counts | 8 × 3, float64 | 580.5 | 321.0 | 1.81× faster |
| arcsin | 3 elements | 288.5 | 159.5 | 1.81× faster |
| expm1 | 3 elements | 284.0 | 157.0 | 1.81× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 1,627.7 | 898.5 | 1.81× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 402.3 | 222.0 | 1.81× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 719.5 | 396.9 | 1.81× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,635.0 | 2,004.2 | 1.81× faster |
| Output reuse: divide **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,556.8 | 4,717.4 | 1.81× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 **Below 2.0×** | 4,097 elements | 4,120.8 | 2,270.8 | 1.81× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,697.0 | 6,995.5 | 1.82× faster |
| Column-major output: square | 15 × 9, float64, transposed | 342.2 | 188.5 | 1.82× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 4,145.8 | 2,283.3 | 1.82× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 6,187.0 | 3,405.5 | 1.82× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,914.0 | 1,603.5 | 1.82× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,066.7 | 2,237.5 | 1.82× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,075.0 | 2,241.7 | 1.82× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 79,700.0 | 43,800.0 | 1.82× faster |
| log1p | 3 elements | 292.2 | 160.5 | 1.82× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,153,220.0 | 633,140.0 | 1.82× faster |
| Output reuse: invert **Below 2.0×** | 15 × 9, int64, column-major input and output | 302.0 | 165.5 | 1.82× faster |
| size | 3 elements | 185.3 | 101.5 | 1.83× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 102,100.0 | 55,866.7 | 1.83× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 530.0 | 290.0 | 1.83× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 7,587.5 | 4,150.0 | 1.83× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 76,566.7 | 41,833.3 | 1.83× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 3,017.5 | 1,647.4 | 1.83× faster |
| Column-major output: absolute | 99 × 331, float64, transposed | 5,912.3 | 3,227.5 | 1.83× faster |
| arctan2 | 3 elements | 286.3 | 156.3 | 1.83× faster |
| size | 1,024 elements | 186.5 | 101.7 | 1.83× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 3,026.3 | 1,650.9 | 1.83× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 9,763.5 | 5,323.5 | 1.83× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,586.2 | 4,679.5 | 1.83× faster |
| exp | 3 elements | 279.7 | 152.2 | 1.84× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 3,176.2 | 1,728.6 | 1.84× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,347.0 | 733.0 | 1.84× faster |
| multiply | 1,024 elements | 509.8 | 277.4 | 1.84× faster |
| copysign | 1,024 elements | 724.5 | 393.8 | 1.84× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,104.2 | 2,229.2 | 1.84× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,112.5 | 2,233.3 | 1.84× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 5,453.0 | 2,960.5 | 1.84× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 5,530.5 | 3,002.5 | 1.84× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 709.8 | 385.2 | 1.84× faster |
| Column-major output: subtract | 15 × 9, float64, transposed | 372.3 | 202.0 | 1.84× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 293.3 | 159.0 | 1.84× faster |
| isnan | 1,024 elements | 441.5 | 239.3 | 1.85× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 272,560.0 | 147,700.0 | 1.85× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 272,340.0 | 147,560.0 | 1.85× faster |
| arange: fractional step | 576 elements | 550.0 | 298.0 | 1.85× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 373.8 | 202.5 | 1.85× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 1,735.4 | 940.0 | 1.85× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 399.2 | 216.3 | 1.85× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 77,800.0 | 42,133.3 | 1.85× faster |
| subtract | 1,024 elements | 513.7 | 277.6 | 1.85× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 302,610.3 | 163,443.8 | 1.85× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,816.7 | 2,600.0 | 1.85× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 1,596.9 | 861.5 | 1.85× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 | 23,500.0 | 12,675.0 | 1.85× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 273,780.0 | 147,640.0 | 1.85× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,829.2 | 2,604.2 | 1.85× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 576 × 3 | 2,756.1 | 1,486.0 | 1.85× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 576 × 3 | 2,759.6 | 1,487.7 | 1.85× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 654.0 | 352.5 | 1.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 685.9 | 369.5 | 1.86× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 576 × 3 | 2,759.6 | 1,486.0 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 **Below 2.0×** | 4,097 elements | 3,312.5 | 1,783.3 | 1.86× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,992.5 | 2,685.5 | 1.86× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 28,131,266.7 | 15,128,333.3 | 1.86× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 23,662.5 | 12,725.0 | 1.86× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 23,712.5 | 12,750.0 | 1.86× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,998.0 | 2,687.0 | 1.86× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 | 23,600.0 | 12,687.5 | 1.86× faster |
| arange: integer step | 576 elements | 477.7 | 256.7 | 1.86× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 404.8 | 217.5 | 1.86× faster |
| arange: descending float | 576 elements | 554.0 | 297.5 | 1.86× faster |
| log10 | 3 elements | 287.3 | 154.3 | 1.86× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 5,505.5 | 2,956.0 | 1.86× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 1,524.6 | 818.5 | 1.86× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,579.6 | 4,598.4 | 1.87× faster |
| Array method: prod | 1,024 elements | 1,721.7 | 922.0 | 1.87× faster |
| Output reuse: square **Below 2.0×** | 8 × 3, float64 | 215.2 | 115.3 | 1.87× faster |
| Column-major output: square | 16 × 8, float64, transposed | 346.2 | 185.2 | 1.87× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 750.0 | 400.0 | 1.88× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,411.2 | 752.2 | 1.88× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 852.0 | 454.0 | 1.88× faster |
| log2 | 3 elements | 281.5 | 150.0 | 1.88× faster |
| 2D vector component-wise division | pre-existing rows | 278.4 | 148.3 | 1.88× faster |
| integer mod | 3 elements, int64 | 275.9 | 146.9 | 1.88× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 4,097 × 9 | 20,233.3 | 10,766.7 | 1.88× faster |
| isinf | 1,024 elements | 443.7 | 235.7 | 1.88× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,425.0 | 2,350.0 | 1.88× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,176.6 | 1,155.9 | 1.88× faster |
| integer remainder | 3 elements, int64 | 276.1 | 146.6 | 1.88× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 3,508.3 | 1,862.5 | 1.88× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,193.0 | 1,163.3 | 1.89× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,237.5 | 4,900.0 | 1.89× faster |
| square | 3 elements | 279.5 | 148.2 | 1.89× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 764.8 | 405.5 | 1.89× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 739.8 | 392.2 | 1.89× faster |
| Column-major output: not equal | 99 × 331, float64, transposed | 8,596.3 | 4,556.5 | 1.89× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 2,428.5 | 1,286.7 | 1.89× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,275.0 | 4,912.5 | 1.89× faster |
| Output reuse: bitwise or **Below 2.0×** | 15 × 9, int64, column-major input and output | 324.7 | 172.0 | 1.89× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 900.0 | 1.89× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,179.3 | 1,153.1 | 1.89× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,301.8 | 7,566.0 | 1.89× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,251.4 | 1,190.9 | 1.89× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 3,320.8 | 1,754.2 | 1.89× faster |
| log | 3 elements | 282.2 | 149.0 | 1.89× faster |
| Output reuse: amin **Below 2.0×** | 512 × 3, float64 | 9,394.5 | 4,958.7 | 1.89× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 410.7 | 216.7 | 1.90× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 322.3 | 170.0 | 1.90× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 3,408.3 | 1,795.8 | 1.90× faster |
| Output reuse: bitwise and **Below 2.0×** | 15 × 9, int64, column-major input and output | 326.2 | 171.8 | 1.90× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 682.8 | 359.4 | 1.90× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,177.0 | 1,143.0 | 1.90× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,947.9 | 2,072.3 | 1.91× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 9,462.5 | 4,962.5 | 1.91× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 17,609.1 | 9,227.3 | 1.91× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 3,412.5 | 1,787.5 | 1.91× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 2,032.5 | 1,063.0 | 1.91× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,090.0 | 570.0 | 1.91× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 17,618.2 | 9,209.1 | 1.91× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,185.9 | 1,141.4 | 1.92× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 369,669.2 | 193,010.5 | 1.92× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 3,312.5 | 1,729.2 | 1.92× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 2,158.8 | 1,126.5 | 1.92× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,643.5 | 4,507.9 | 1.92× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 882.0 | 459.8 | 1.92× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 325.7 | 169.8 | 1.92× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 9,525.0 | 4,962.5 | 1.92× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 763.3 | 397.7 | 1.92× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 **Below 2.0×** | 4,097 elements | 3,295.8 | 1,716.7 | 1.92× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 402.3 | 209.5 | 1.92× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 2,425.0 | 1,262.5 | 1.92× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 543.8 | 283.0 | 1.92× faster |
| Output reuse: bitwise xor **Below 2.0×** | 15 × 9, int64, column-major input and output | 330.0 | 171.8 | 1.92× faster |
| integer operator.power | 3 elements, int64 | 288.4 | 150.1 | 1.92× faster |
| Column-major output: divide | 99 × 331, float64, transposed | 8,790.0 | 4,572.2 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 376.2 | 195.5 | 1.92× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,183.6 | 1,134.4 | 1.92× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 122,598.7 | 63,687.5 | 1.93× faster |
| divmod | 1,024 elements | 7,885.0 | 4,095.4 | 1.93× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 2,287.5 | 1,187.5 | 1.93× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 7,537.5 | 3,912.5 | 1.93× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 1,442.5 | 748.2 | 1.93× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 327.3 | 169.7 | 1.93× faster |
| Array method: flatten | 3 elements | 174.3 | 90.2 | 1.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 982.8 | 508.6 | 1.93× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 122,367.3 | 63,252.0 | 1.93× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,538.7 | 794.5 | 1.94× faster |
| isscalar | 1,024 elements | 444.5 | 228.5 | 1.95× faster |
| Output reuse: equal **Below 2.0×** | 512 × 3, float64 | 743.3 | 381.7 | 1.95× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 12,200.0 | 6,263.6 | 1.95× faster |
| Array method: astype | 3 elements | 214.7 | 110.2 | 1.95× faster |
| Output reuse: greater equal **Below 2.0×** | 512 × 3, float64 | 738.5 | 379.0 | 1.95× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 3,475.0 | 1,783.3 | 1.95× faster |
| Output reuse: less equal **Below 2.0×** | 512 × 3, float64 | 739.8 | 379.5 | 1.95× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 55,979.0 | 28,662.0 | 1.95× faster |
| Output reuse: less **Below 2.0×** | 512 × 3, float64 | 739.3 | 378.5 | 1.95× faster |
| Output reuse: greater **Below 2.0×** | 512 × 3, float64 | 740.8 | 379.0 | 1.95× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 12,409.1 | 6,345.4 | 1.96× faster |
| isscalar | 3 elements | 445.5 | 227.7 | 1.96× faster |
| Output reuse: logical not **Below 2.0×** | 15 × 9, float64, column-major input and output | 341.0 | 174.2 | 1.96× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 12,318.2 | 6,290.9 | 1.96× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 19,999.9 | 10,200.0 | 1.96× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 3,576.2 | 1,823.8 | 1.96× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,243.0 | 1,143.8 | 1.96× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 715.6 | 364.8 | 1.96× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 334,020.0 | 170,280.0 | 1.96× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 729.7 | 371.9 | 1.96× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,665.0 | 2,377.0 | 1.96× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,669.5 | 2,377.0 | 1.96× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,016.3 | 1,026.2 | 1.96× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,249.2 | 1,143.8 | 1.97× faster |
| Output reuse: isnan **Below 2.0×** | 512 × 3, float64 | 384.8 | 195.5 | 1.97× faster |
| Arguments: divmod partial out **Below 2.0×** | 8 × 3, float64 | 956.5 | 486.0 | 1.97× faster |
| Output reuse: logical and **Below 2.0×** | 15 × 9, float64, column-major input and output | 376.2 | 191.0 | 1.97× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 732.8 | 371.9 | 1.97× faster |
| squared length | 128 values, packed bool | 206.5 | 104.8 | 1.97× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,254.7 | 1,143.0 | 1.97× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 12,500.0 | 6,336.4 | 1.97× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 3,519.0 | 1,783.7 | 1.97× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 743.8 | 377.0 | 1.97× faster |
| Output reuse: not equal **Below 2.0×** | 512 × 3, float64 | 750.5 | 380.2 | 1.97× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 4,707.0 | 2,384.2 | 1.97× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,257.4 | 1,143.4 | 1.97× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 4,708.8 | 2,384.2 | 1.97× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,971.5 | 997.8 | 1.98× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,257.0 | 1,142.2 | 1.98× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 90,933.3 | 45,966.7 | 1.98× faster |
| full | 1,024 elements | 719.5 | 363.5 | 1.98× faster |
| Array method: copy | 3 elements | 172.2 | 86.9 | 1.98× faster |
| Output reuse: logical and **Below 2.0×** | 16 × 8, float64, column-major input and output | 373.5 | 188.5 | 1.98× faster |
| Arguments: empty like shape | 8 × 3, float64 | 278.5 | 140.5 | 1.98× faster |
| Array method: copy | 1,024 elements | 352.9 | 177.8 | 1.98× faster |
| Column-major output: add | 15 × 9, int64, transposed | 368.2 | 185.5 | 1.99× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 272,060.0 | 137,040.0 | 1.99× faster |
| Array method: flatten | 1,024 elements | 356.4 | 179.5 | 1.99× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 386.3 | 194.5 | 1.99× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 272,520.0 | 137,140.0 | 1.99× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 3,447.6 | 1,733.3 | 1.99× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,409.0 | 1,210.9 | 1.99× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,217,240.0 | 611,740.0 | 1.99× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,409.8 | 1,210.9 | 1.99× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,299.9 | 10,200.0 | 1.99× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,220,520.0 | 612,760.0 | 1.99× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 341.3 | 171.3 | 1.99× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 7,455,766.7 | 3,737,000.0 | 2.00× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 732.0 | 366.8 | 2.00× faster |
| arccos | 3 elements | 249.7 | 124.8 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 799.9 | 400.0 | 2.00× faster |
| square | 1,024 elements | 464.0 | 232.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 734.4 | 367.2 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 550.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.0 | 160.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,250.0 | 2.00× faster |
| sqrt out | 8 elements | 250.0 | 125.0 | 2.00× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 599.9 | 2.00× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 599.9 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,426.6 | 1,210.9 | 2.00× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 5,885.2 | 2,935.2 | 2.01× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 4,682.5 | 2,335.1 | 2.01× faster |
| divide | 1,024 elements | 509.9 | 254.0 | 2.01× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 737.5 | 367.2 | 2.01× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,411.3 | 1,200.0 | 2.01× faster |
| sin | 3 elements | 250.8 | 124.7 | 2.01× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,028.9 | 1,008.6 | 2.01× faster |
| minimum | 1,024 elements | 505.2 | 251.1 | 2.01× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,410.9 | 1,197.7 | 2.01× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 820.2 | 407.3 | 2.01× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,016.4 | 1,000.8 | 2.01× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 4,929.2 | 2,445.8 | 2.02× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,409.8 | 1,195.7 | 2.02× faster |
| tan | 3 elements | 249.3 | 123.7 | 2.02× faster |
| true divide | 1,024 elements | 512.2 | 254.1 | 2.02× faster |
| arange: float stop | 10,000 elements | 3,454.2 | 1,713.3 | 2.02× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 7,737.5 | 3,837.5 | 2.02× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 7,437.5 | 3,687.5 | 2.02× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 4,979.2 | 2,466.7 | 2.02× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 4,097 × 9 | 20,200.0 | 10,000.0 | 2.02× faster |
| maximum | 1,024 elements | 502.3 | 248.6 | 2.02× faster |
| Column-major output: negative | 15 × 9, float64, transposed | 341.5 | 168.8 | 2.02× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,765.2 | 1,366.4 | 2.02× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 7,341,666.7 | 3,624,400.0 | 2.03× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 4,708.8 | 2,324.6 | 2.03× faster |
| Column-major output: add | 16 × 8, int64, transposed | 373.2 | 184.2 | 2.03× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 4,550.0 | 2,245.8 | 2.03× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 710.9 | 350.8 | 2.03× faster |
| right shift | 1,024 elements | 538.7 | 265.8 | 2.03× faster |
| isnan | 3 elements | 283.2 | 139.7 | 2.03× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,771.1 | 1,365.6 | 2.03× faster |
| Column-major output: sqrt | 15 × 9, float64, transposed | 352.7 | 173.7 | 2.03× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 377.7 | 186.0 | 2.03× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 1,627.7 | 800.0 | 2.03× faster |
| empty like | 3 elements | 230.5 | 113.2 | 2.04× faster |
| logical and | 3 elements | 269.9 | 132.4 | 2.04× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 1,730.8 | 847.7 | 2.04× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 5,485.0 | 2,685.0 | 2.04× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 705.5 | 345.3 | 2.04× faster |
| isfinite | 3 elements | 283.7 | 138.7 | 2.05× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 715.6 | 349.2 | 2.05× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 40,659.0 | 19,826.5 | 2.05× faster |
| Column-major output: less | 15 × 9, float64, transposed | 366.2 | 178.5 | 2.05× faster |
| isinf | 3 elements | 284.3 | 138.5 | 2.05× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,249.0 | 4,504.0 | 2.05× faster |
| signbit | 3 elements | 278.3 | 135.5 | 2.05× faster |
| Column-major output: bitwise xor | 15 × 9, int64, transposed | 372.8 | 181.5 | 2.05× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 731.6 | 356.2 | 2.05× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,319.5 | 1,129.3 | 2.05× faster |
| Output reuse: logical or | 15 × 9, float64, column-major input and output | 376.2 | 183.0 | 2.06× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,900.0 | 5,299.9 | 2.06× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,900.0 | 5,299.9 | 2.06× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 7,587.5 | 3,687.5 | 2.06× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,268.0 | 4,494.0 | 2.06× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 709.0 | 343.8 | 2.06× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 544.9 | 264.1 | 2.06× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 1,990.9 | 963.6 | 2.07× faster |
| Arguments: empty like shape | 512 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| cos | 3 elements | 245.5 | 118.8 | 2.07× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 41,026.5 | 19,838.5 | 2.07× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 727.3 | 351.6 | 2.07× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 343.0 | 165.7 | 2.07× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,350.0 | 4,999.9 | 2.07× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 553.1 | 267.2 | 2.07× faster |
| where(condition): 1d | 8 elements | 290.0 | 140.0 | 2.07× faster |
| Column-major output: divide | 15 × 9, float64, transposed | 370.0 | 178.5 | 2.07× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 3,495.2 | 1,685.7 | 2.07× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 1,362.7 | 657.0 | 2.07× faster |
| Output reuse: signbit | 512 × 3, float64 | 351.8 | 169.5 | 2.08× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 353.0 | 170.0 | 2.08× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 561.3 | 270.3 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,300.0 | 2.08× faster |
| Column-major output: less | 16 × 8, float64, transposed | 363.5 | 175.0 | 2.08× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 2,675.0 | 1,286.7 | 2.08× faster |
| Arguments: unravel index order | 8 coordinates, F order | 685.2 | 329.5 | 2.08× faster |
| ndim | 3 elements | 162.3 | 78.0 | 2.08× faster |
| ndim | 1,024 elements | 162.3 | 78.0 | 2.08× faster |
| Column-major output: bitwise or | 15 × 9, int64, transposed | 375.5 | 180.5 | 2.08× faster |
| Output reuse: invert | 512 × 3, int64 | 414.7 | 199.3 | 2.08× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 3,766.7 | 1,809.5 | 2.08× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 565.3 | 271.5 | 2.08× faster |
| Output reuse: less | 15 × 9, float64, column-major input and output | 349.3 | 167.8 | 2.08× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 373.2 | 179.2 | 2.08× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 556.6 | 267.2 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,944.5 | 933.3 | 2.08× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 364,282.0 | 174,646.2 | 2.09× faster |
| Output reuse: copysign | 512 × 3, float64 | 937.0 | 449.0 | 2.09× faster |
| Column-major output: bitwise and | 15 × 9, int64, transposed | 376.2 | 180.2 | 2.09× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 370.0 | 177.3 | 2.09× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 4,935.1 | 2,361.4 | 2.09× faster |
| nanmax | 1,024 elements, finite/NaN | 1,893.5 | 906.0 | 2.09× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 412,220.0 | 197,160.0 | 2.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 3,595.2 | 1,719.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,934.0 | 924.2 | 2.09× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 986,820.0 | 470,980.0 | 2.10× faster |
| Column-major output: absolute | 15 × 9, float64, transposed | 352.8 | 168.2 | 2.10× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 4,943.9 | 2,357.9 | 2.10× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 742.2 | 353.9 | 2.10× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 4,999.9 | 2.10× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 347.3 | 165.3 | 2.10× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 727.3 | 346.1 | 2.10× faster |
| Column-major output: logical and | 15 × 9, float64, transposed | 392.5 | 186.7 | 2.10× faster |
| nanmin | 1,024 elements, finite/NaN | 1,929.5 | 917.8 | 2.10× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 200,945.5 | 95,422.7 | 2.11× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 362.8 | 172.3 | 2.11× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 210,149.5 | 99,737.5 | 2.11× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 343.0 | 162.8 | 2.11× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 15,658.3 | 7,429.0 | 2.11× faster |
| squeeze | 1 × 16 × 64 | 259.0 | 122.8 | 2.11× faster |
| concatenate | 3 elements | 431.5 | 204.5 | 2.11× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 15,659.5 | 7,418.5 | 2.11× faster |
| Column-major output: greater equal | 15 × 9, float64, transposed | 364.8 | 172.7 | 2.11× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 | 7,312.5 | 3,462.5 | 2.11× faster |
| fmax | 1,024 elements | 551.7 | 261.2 | 2.11× faster |
| Column-major output: less equal | 15 × 9, float64, transposed | 365.5 | 172.7 | 2.12× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 348.8 | 164.7 | 2.12× faster |
| operator.divmod | 3 elements | 594.4 | 280.8 | 2.12× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 15,692.0 | 7,411.0 | 2.12× faster |
| degrees | 3 elements | 241.0 | 113.8 | 2.12× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 350.0 | 165.3 | 2.12× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 4,766.7 | 2,250.0 | 2.12× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 362.5 | 171.1 | 2.12× faster |
| Column-major output: equal | 15 × 9, float64, transposed | 364.5 | 172.0 | 2.12× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 3,371.4 | 1,590.5 | 2.12× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 378.5 | 178.5 | 2.12× faster |
| fmin | 1,024 elements | 554.0 | 261.3 | 2.12× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 6,278.0 | 2,960.2 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 747.3 | 352.3 | 2.12× faster |
| rad2deg | 3 elements | 241.2 | 113.7 | 2.12× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 15,728.0 | 7,412.7 | 2.12× faster |
| Output reuse: greater | 15 × 9, float64, column-major input and output | 355.5 | 167.5 | 2.12× faster |
| Output reuse: degrees | 8 × 3, float64 | 227.2 | 107.0 | 2.12× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,574.0 | 741.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 699.2 | 328.9 | 2.13× faster |
| Output reuse: less equal | 15 × 9, float64, column-major input and output | 350.3 | 164.8 | 2.13× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 7,618.2 | 3,581.8 | 2.13× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 362.8 | 170.5 | 2.13× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 352.2 | 165.5 | 2.13× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,766.0 | 5,994.7 | 2.13× faster |
| array | 3 elements | 233.8 | 109.8 | 2.13× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 1,117,100.0 | 523,666.7 | 2.13× faster |
| Output reuse: greater equal | 15 × 9, float64, column-major input and output | 349.5 | 163.7 | 2.13× faster |
| deg2rad | 3 elements | 241.4 | 113.0 | 2.14× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 940.0 | 440.0 | 2.14× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 2,100.0 | 981.8 | 2.14× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 57,121.3 | 26,684.5 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 700.8 | 327.3 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 552.0 | 257.8 | 2.14× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 382.8 | 178.8 | 2.14× faster |
| Output reuse: logical and | 99 × 331, float64, column-major input and output | 16,749.9 | 7,822.3 | 2.14× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 345,220.0 | 161,220.0 | 2.14× faster |
| hypot | 3 elements | 270.0 | 126.0 | 2.14× faster |
| where(condition): 2d | 8 × 2 | 450.0 | 210.0 | 2.14× faster |
| left shift | 1,024 elements | 521.7 | 243.4 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 705.1 | 328.9 | 2.14× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,651.0 | 770.0 | 2.14× faster |
| arange: float dtype | 10,000 elements | 3,443.8 | 1,606.0 | 2.14× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 7,800.0 | 3,636.4 | 2.14× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 1,573.0 | 733.0 | 2.15× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,497.2 | 5,823.3 | 2.15× faster |
| full like | 1,024 elements | 873.0 | 406.8 | 2.15× faster |
| Output reuse: equal | 15 × 9, float64, column-major input and output | 352.0 | 164.0 | 2.15× faster |
| radians | 3 elements | 241.9 | 112.7 | 2.15× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 189,180.0 | 88,080.0 | 2.15× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 277.3 | 129.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,032.0 | 945.3 | 2.15× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 6,624.5 | 3,081.0 | 2.15× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,948.2 | 905.7 | 2.15× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 352.3 | 163.8 | 2.15× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 7,745.5 | 3,600.0 | 2.15× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 340,500.0 | 158,260.0 | 2.15× faster |
| mean: empty rows | 10,000 elements | 7,123.7 | 3,310.0 | 2.15× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 391.3 | 181.7 | 2.15× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 366.5 | 170.2 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 840.0 | 390.0 | 2.15× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 840.0 | 390.0 | 2.15× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 280.0 | 130.0 | 2.15× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 612.3 | 284.2 | 2.15× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 748.8 | 347.7 | 2.15× faster |
| Column-major output: greater | 15 × 9, float64, transposed | 369.5 | 171.5 | 2.15× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 366,260.0 | 169,980.0 | 2.15× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 6,648.5 | 3,085.5 | 2.15× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,910.5 | 885.9 | 2.16× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 367.2 | 170.3 | 2.16× faster |
| Output reuse: not equal | 15 × 9, float64, column-major input and output | 353.2 | 163.8 | 2.16× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 366.2 | 169.8 | 2.16× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 17,048.8 | 7,900.5 | 2.16× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 391.3 | 181.2 | 2.16× faster |
| Column-major output: not equal | 15 × 9, float64, transposed | 370.7 | 171.7 | 2.16× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 3,609.5 | 1,671.4 | 2.16× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 766.0 | 354.7 | 2.16× faster |
| rint | 3 elements | 276.0 | 127.8 | 2.16× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 743.8 | 344.1 | 2.16× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,359.8 | 1,091.4 | 2.16× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 372.2 | 172.0 | 2.16× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 274.5 | 126.8 | 2.17× faster |
| logical and: int64 / int scalar first | 10,000 elements | 6,667.0 | 3,077.5 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 1,200.0 | 2.17× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 8,000.0 | 3,690.9 | 2.17× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 8,245,733.3 | 3,803,933.3 | 2.17× faster |
| operator.right shift | 1,024 elements | 548.6 | 252.7 | 2.17× faster |
| Output reuse: floor divide | 8 × 3, float64 | 585.8 | 269.7 | 2.17× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 363.3 | 167.2 | 2.17× faster |
| operator.floordiv | 3 elements | 287.6 | 132.3 | 2.17× faster |
| logical and: int64 / int scalar | 10,000 elements | 6,682.7 | 3,073.5 | 2.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 710.2 | 326.6 | 2.17× faster |
| Output reuse: sign | 512 × 3, float64 | 951.0 | 437.3 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,471.5 | 1,136.3 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 702.3 | 322.7 | 2.18× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,395.7 | 1,099.6 | 2.18× faster |
| unravel index | 3 elements | 532.7 | 244.5 | 2.18× faster |
| sort | 16 × 64, bool, strided axis 0 | 15,075.5 | 6,917.2 | 2.18× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 309.8 | 142.0 | 2.18× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,400.0 | 1,100.0 | 2.18× faster |
| Output reuse: fmax | 512 × 3, float64 | 779.0 | 357.0 | 2.18× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,931.2 | 883.5 | 2.19× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 21,819.5 | 9,979.5 | 2.19× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 719.1 | 328.9 | 2.19× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 91,333.3 | 41,766.7 | 2.19× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 364.1 | 166.4 | 2.19× faster |
| copysign | 3 elements | 299.2 | 136.7 | 2.19× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 362.2 | 165.5 | 2.19× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,280.0 | 1,040.0 | 2.19× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 276.3 | 126.0 | 2.19× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 5,535.4 | 2,524.5 | 2.19× faster |
| Output reuse: fmin | 512 × 3, float64 | 779.8 | 355.3 | 2.19× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 189,100.0 | 86,120.0 | 2.20× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 341.5 | 155.5 | 2.20× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 192,360.0 | 87,500.0 | 2.20× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 591.8 | 269.0 | 2.20× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 186,960.0 | 84,980.0 | 2.20× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 342.7 | 155.8 | 2.20× faster |
| Column-major output: invert | 15 × 9, int64, transposed | 342.3 | 155.5 | 2.20× faster |
| Column-major output: floor | 15 × 9, float64, transposed | 342.3 | 155.5 | 2.20× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 49,833.3 | 22,633.4 | 2.20× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 120,635,166.7 | 54,781,516.7 | 2.20× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 219,833.3 | 99,800.0 | 2.20× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,952,380.0 | 886,280.0 | 2.20× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 2,270.0 | 1,030.0 | 2.20× faster |
| integer divmod | 3 elements, int64 | 592.2 | 268.6 | 2.20× faster |
| fromiter | 3 elements | 414.7 | 188.0 | 2.21× faster |
| Output reuse: add | 32,768 elements, packed float64 | 8,351.1 | 3,779.0 | 2.21× faster |
| bitwise invert | 3 elements | 243.6 | 110.2 | 2.21× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 714.8 | 323.4 | 2.21× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 721.9 | 326.6 | 2.21× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 269.8 | 122.0 | 2.21× faster |
| rint | 1,024 elements | 459.0 | 207.5 | 2.21× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 3,476.2 | 1,571.4 | 2.21× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 708.6 | 320.3 | 2.21× faster |
| integer negative | 3 elements, int64 | 241.5 | 109.1 | 2.21× faster |
| invert | 3 elements | 244.0 | 110.2 | 2.21× faster |
| Column-major output: logical not | 15 × 9, float64, transposed | 370.2 | 167.3 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 750.8 | 339.1 | 2.21× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,534.8 | 1,144.5 | 2.21× faster |
| power | 3 elements | 286.3 | 129.3 | 2.21× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,285.0 | 580.0 | 2.22× faster |
| Output reuse: logical xor | 15 × 9, float64, column-major input and output | 405.5 | 183.0 | 2.22× faster |
| bitwise not | 3 elements | 243.8 | 109.9 | 2.22× faster |
| Arguments: interp period | 512 elements | 11,190.0 | 5,045.0 | 2.22× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 22,167.0 | 9,984.5 | 2.22× faster |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 8,330.7 | 3,751.8 | 2.22× faster |
| Output reuse: radians | 8 × 3, float64 | 226.0 | 101.7 | 2.22× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,541.8 | 1,142.2 | 2.23× faster |
| trunc | 3 elements | 282.7 | 127.0 | 2.23× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 395.8 | 177.7 | 2.23× faster |
| shape | 1,024 elements | 173.8 | 78.0 | 2.23× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 28,237.5 | 12,675.0 | 2.23× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 564.2 | 253.3 | 2.23× faster |
| ones like | 1,024 elements | 1,021.0 | 458.2 | 2.23× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 724.2 | 325.0 | 2.23× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,545.7 | 1,142.2 | 2.23× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,042.0 | 3,605.5 | 2.23× faster |
| fmin.different | 1,024 elements | 532.0 | 238.5 | 2.23× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,546.1 | 1,141.4 | 2.23× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,489.0 | 46,387.0 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,184.0 | 978.1 | 2.23× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 256.2 | 114.8 | 2.23× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 98,266.7 | 44,000.0 | 2.23× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 555.1 | 248.4 | 2.23× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 28,412.5 | 12,712.5 | 2.24× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 557.0 | 249.2 | 2.24× faster |
| Output reuse: bitwise and | 99 × 331, int64, column-major input and output | 8,289.3 | 3,705.8 | 2.24× faster |
| shape | 3 elements | 174.5 | 78.0 | 2.24× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 4,602.0 | 2,056.5 | 2.24× faster |
| Output reuse: invert | 99 × 331, int64, column-major input and output | 5,637.8 | 2,518.6 | 2.24× faster |
| pow | 3 elements | 286.9 | 128.1 | 2.24× faster |
| Arguments: fromiter count | 8 Python integers | 496.2 | 221.5 | 2.24× faster |
| integer negative | 1,024 elements, int64 | 428.9 | 191.4 | 2.24× faster |
| Output reuse: Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 13,611.5 | 6,073.0 | 2.24× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 555.5 | 247.7 | 2.24× faster |
| trunc | 1,024 elements | 474.0 | 211.3 | 2.24× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,565.2 | 1,143.0 | 2.24× faster |
| integer subtract | 1,024 elements, int64 | 484.7 | 215.9 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 537.0 | 239.0 | 2.25× faster |
| Column-major output: logical or | 15 × 9, float64, transposed | 413.5 | 184.0 | 2.25× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,384.0 | 6,844.0 | 2.25× faster |
| isfinite | 1,024 elements | 432.7 | 192.5 | 2.25× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 192,660.0 | 85,660.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 789.8 | 351.2 | 2.25× faster |
| bitwise xor | 1,024 elements | 481.2 | 213.9 | 2.25× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 1,200.0 | 2.25× faster |
| minimum | 3 elements | 270.8 | 120.3 | 2.25× faster |
| maximum | 3 elements | 269.8 | 119.8 | 2.25× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,955.3 | 867.7 | 2.25× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,393.0 | 2,393.0 | 2.25× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,571.0 | 3,802.9 | 2.25× faster |
| Output reuse: absolute | 99 × 331, float64, column-major input and output | 5,519.5 | 2,447.4 | 2.26× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 558.6 | 247.7 | 2.26× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,023.0 | 3,551.5 | 2.26× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 753.9 | 333.6 | 2.26× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 1,589.0 | 703.0 | 2.26× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 718.8 | 318.0 | 2.26× faster |
| Array method: max | 1,024 elements | 525.8 | 232.4 | 2.26× faster |
| result type | 1,024 elements | 151.5 | 67.0 | 2.26× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 108,179.5 | 47,728.7 | 2.27× faster |
| result type | 3 elements | 152.2 | 67.1 | 2.27× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 108,311.5 | 47,773.7 | 2.27× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 104,610.8 | 46,137.3 | 2.27× faster |
| round.decimals | 3 elements | 1,587.8 | 699.8 | 2.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,995.3 | 879.3 | 2.27× faster |
| Arguments: full like array fill | 8 × 3, float64 | 616.5 | 271.5 | 2.27× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 670.0 | 295.0 | 2.27× faster |
| Arguments: array dtype | 8 × 3, int64 | 1,653.7 | 727.5 | 2.27× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 557.8 | 245.3 | 2.27× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 544.8 | 239.5 | 2.27× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 721.5 | 317.2 | 2.27× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 798.8 | 351.2 | 2.27× faster |
| bitwise and | 1,024 elements | 488.5 | 214.7 | 2.28× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 1,100.5 | 483.5 | 2.28× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 551.6 | 242.2 | 2.28× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,011.5 | 444.0 | 2.28× faster |
| integer maximum | 3 elements, int64 | 263.8 | 115.7 | 2.28× faster |
| Arguments: astype dtype | 8 × 3, float64 | 239.5 | 105.0 | 2.28× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 158,727.7 | 69,576.5 | 2.28× faster |
| reshape | 1,024 elements | 466.8 | 204.5 | 2.28× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 749.2 | 328.1 | 2.28× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,610.0 | 705.0 | 2.28× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 35,441.0 | 15,511.0 | 2.28× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 389,360.0 | 170,320.0 | 2.29× faster |
| Column-major output: logical xor | 15 × 9, float64, transposed | 416.8 | 182.2 | 2.29× faster |
| bitwise invert | 1,024 elements | 427.5 | 186.9 | 2.29× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,548.1 | 1,113.8 | 2.29× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,261.3 | 988.3 | 2.29× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 806.3 | 352.3 | 2.29× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 273,480.0 | 119,400.0 | 2.29× faster |
| bitwise or | 1,024 elements | 491.5 | 214.6 | 2.29× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 4,667.0 | 2,037.0 | 2.29× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 35,564.0 | 15,520.5 | 2.29× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,345.8 | 1,895.8 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 559.0 | 243.8 | 2.29× faster |
| signbit | 1,024 elements | 417.5 | 182.0 | 2.29× faster |
| Arguments: transpose axes | 8 × 3, float64 | 351.0 | 153.0 | 2.29× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 845.3 | 368.4 | 2.29× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,010.0 | 440.0 | 2.30× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,142.2 | 1,368.0 | 2.30× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 549.2 | 239.1 | 2.30× faster |
| Arguments: bincount weights | 512 elements | 1,080.0 | 470.0 | 2.30× faster |
| Output reuse: floor | 99 × 331, float64, column-major input and output | 5,513.4 | 2,398.6 | 2.30× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 9,485.3 | 4,125.5 | 2.30× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,373.7 | 2,336.8 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,817,200.0 | 1,224,740.0 | 2.30× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,144.9 | 1,367.2 | 2.30× faster |
| integer absolute | 1,024 elements, int64 | 440.9 | 191.6 | 2.30× faster |
| argsort | 16 × 64, bool, strided axis 0 | 16,175.3 | 7,026.5 | 2.30× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 712.5 | 309.4 | 2.30× faster |
| Array method: min | 1,024 elements | 528.7 | 229.5 | 2.30× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 844.9 | 366.4 | 2.31× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 553.1 | 239.8 | 2.31× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 553.1 | 239.8 | 2.31× faster |
| integer abs | 1,024 elements, int64 | 442.0 | 191.6 | 2.31× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 837.9 | 362.9 | 2.31× faster |
| around.decimals | 3 elements | 1,559.2 | 675.2 | 2.31× faster |
| Output reuse: negative | 99 × 331, float64, column-major input and output | 5,564.9 | 2,409.3 | 2.31× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 13,819.5 | 5,982.5 | 2.31× faster |
| operator.left shift | 1,024 elements | 540.4 | 233.9 | 2.31× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,037.3 | 1,313.8 | 2.31× faster |
| Arguments: transpose axes | 512 × 3, float64 | 370.0 | 160.0 | 2.31× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,127.3 | 3,081.8 | 2.31× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 218,246.0 | 94,308.2 | 2.31× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,154.5 | 3,090.9 | 2.31× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 841.8 | 363.3 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,200.0 | 4,400.0 | 2.32× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 301.5 | 130.0 | 2.32× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 555.5 | 239.5 | 2.32× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,725.4 | 1,174.2 | 2.32× faster |
| integer operator.remainder | 3 elements, int64 | 289.4 | 124.7 | 2.32× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 838.3 | 360.9 | 2.32× faster |
| Output reuse: sqrt | 99 × 331, float64, column-major input and output | 10,637.1 | 4,579.3 | 2.32× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 842.2 | 362.5 | 2.32× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 6,855.0 | 2,950.0 | 2.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 724.6 | 311.7 | 2.32× faster |
| floor | 1,024 elements | 435.8 | 187.3 | 2.33× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,348.0 | 1,437.8 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 553.1 | 237.5 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,731.3 | 1,172.7 | 2.33× faster |
| Column-major output: floor | 99 × 331, float64, transposed | 5,939.9 | 2,547.8 | 2.33× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,290.9 | 3,127.3 | 2.33× faster |
| integer positive | 1,024 elements, int64 | 433.3 | 185.8 | 2.33× faster |
| Column-major output: subtract | 99 × 331, float64, transposed | 8,834.7 | 3,787.9 | 2.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 734.4 | 314.8 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 700.0 | 300.0 | 2.33× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| integer minimum | 3 elements, int64 | 265.0 | 113.5 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 794.1 | 340.2 | 2.33× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 10,587.2 | 4,534.0 | 2.34× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,707.0 | 3,727.6 | 2.34× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,736.7 | 1,171.1 | 2.34× faster |
| ceil | 1,024 elements | 426.9 | 182.6 | 2.34× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,731.6 | 1,168.4 | 2.34× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 613.3 | 262.1 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,300.0 | 4,400.0 | 2.34× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,737.1 | 1,168.7 | 2.34× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 794.5 | 339.1 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 535.8 | 228.5 | 2.34× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 412.7 | 176.0 | 2.35× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 3,682.0 | 1,570.0 | 2.35× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,050.0 | 1,300.0 | 2.35× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 3,686.0 | 1,571.0 | 2.35× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 101,133.3 | 43,100.0 | 2.35× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 553.9 | 235.9 | 2.35× faster |
| invert | 1,024 elements | 439.0 | 187.0 | 2.35× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,150.0 | 2.35× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 533.7 | 227.2 | 2.35× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,948.0 | 829.2 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 500.0 | 212.8 | 2.35× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 597.7 | 254.3 | 2.35× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 720.3 | 306.3 | 2.35× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 549.6 | 233.6 | 2.35× faster |
| bitwise not | 1,024 elements | 440.4 | 187.2 | 2.35× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 965.0 | 410.0 | 2.35× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 797.7 | 338.7 | 2.36× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,060.0 | 450.0 | 2.36× faster |
| transpose | 1 × 3 | 291.5 | 123.8 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.1 | 4,200.0 | 2.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,699.2 | 720.3 | 2.36× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 105,738.5 | 44,821.2 | 2.36× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 112,834.8 | 47,812.2 | 2.36× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 553.1 | 234.4 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 539.5 | 228.5 | 2.36× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,614.0 | 1,528.2 | 2.36× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 372,065.0 | 157,302.5 | 2.37× faster |
| transpose | 16 × 64 | 292.7 | 123.8 | 2.37× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,944.0 | 2,512.3 | 2.37× faster |
| Output reuse: sqrt | 8 × 3, float64 | 209.5 | 88.5 | 2.37× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 543.0 | 229.3 | 2.37× faster |
| integer absolute | 3 elements, int64 | 246.3 | 103.9 | 2.37× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,350.0 | 2.37× faster |
| integer abs | 3 elements, int64 | 246.7 | 104.1 | 2.37× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 112,549.5 | 47,475.0 | 2.37× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 559.4 | 235.9 | 2.37× faster |
| Column-major output: invert | 99 × 331, int64, transposed | 5,889.1 | 2,483.3 | 2.37× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 613.7 | 258.6 | 2.37× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 106,462.3 | 44,859.5 | 2.37× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,470.8 | 1,883.3 | 2.37× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 614.1 | 258.6 | 2.37× faster |
| Column-major output: add | 99 × 331, float64, transposed | 8,817.3 | 3,712.7 | 2.37× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,070.0 | 450.0 | 2.38× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 339.5 | 142.8 | 2.38× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 6,598.0 | 2,771.0 | 2.38× faster |
| count nonzero | 3 elements | 231.5 | 97.0 | 2.39× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 613.7 | 257.0 | 2.39× faster |
| sqrt | 3 elements | 239.0 | 100.1 | 2.39× faster |
| arange: float stop | 576 elements | 518.3 | 217.0 | 2.39× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,348.3 | 1,401.0 | 2.39× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,012.9 | 842.2 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 4,100.0 | 2.39× faster |
| Array protocol: unpickle | 3 int64 elements | 1,981.1 | 828.6 | 2.39× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,662.5 | 6,969.0 | 2.39× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 558.6 | 233.6 | 2.39× faster |
| sign | 3 elements | 248.1 | 103.8 | 2.39× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,477.0 | 5,215.8 | 2.39× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,700.1 | 2,800.0 | 2.39× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 411,101.5 | 171,799.7 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 507.5 | 212.0 | 2.39× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 8,873,600.0 | 3,706,100.0 | 2.39× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 4,985.0 | 2,081.0 | 2.40× faster |
| logical xor | 3 elements | 270.5 | 112.9 | 2.40× faster |
| Arguments: bincount minlength | 8 elements | 341.5 | 142.5 | 2.40× faster |
| integer multiply | 1,024 elements, int64 | 794.6 | 331.4 | 2.40× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,931.8 | 805.3 | 2.40× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 234,234.5 | 97,637.7 | 2.40× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,627.8 | 6,095.2 | 2.40× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,080.0 | 450.0 | 2.40× faster |
| fmin | 3 elements | 313.0 | 130.3 | 2.40× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 610.2 | 253.9 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 518.0 | 215.5 | 2.40× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 560.2 | 232.8 | 2.41× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 593.2 | 246.5 | 2.41× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 545.3 | 226.6 | 2.41× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 560.5 | 232.8 | 2.41× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 560.5 | 232.8 | 2.41× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,503.3 | 1,870.2 | 2.41× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,595.8 | 1,908.3 | 2.41× faster |
| Output reuse: logical not | 8 × 3, float64 | 218.0 | 90.5 | 2.41× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 547.7 | 227.3 | 2.41× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,403.1 | 997.3 | 2.41× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 18,901.0 | 7,842.5 | 2.41× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 102,133.3 | 42,366.7 | 2.41× faster |
| Arguments: sort axis | 8 × 3, float64 | 811.3 | 336.5 | 2.41× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,410.9 | 1,000.0 | 2.41× faster |
| Arguments: eye dtype | 512 × 3, int64 | 965.0 | 400.0 | 2.41× faster |
| Output reuse: add | 512 × 3, float64 | 599.7 | 248.3 | 2.42× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,969.3 | 2,469.0 | 2.42× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 5,030.0 | 2,079.5 | 2.42× faster |
| Output reuse: vecdot | 8 × 3, float64 | 536.5 | 221.7 | 2.42× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 567.6 | 234.4 | 2.42× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 688.0 | 284.0 | 2.42× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,544.2 | 1,875.5 | 2.42× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 19,012.5 | 7,844.5 | 2.42× faster |
| bincount | 3 elements | 290.5 | 119.8 | 2.43× faster |
| fmax | 3 elements | 315.5 | 130.0 | 2.43× faster |
| Column-major output: logical and | 99 × 331, float64, transposed | 16,751.0 | 6,896.4 | 2.43× faster |
| integer less | 1,024 elements, int64 | 450.4 | 185.2 | 2.43× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,944.5 | 799.0 | 2.43× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 323.8 | 133.0 | 2.43× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 411,660.0 | 169,100.0 | 2.43× faster |
| Output reuse: sum | 512 × 3, float64 | 4,004.3 | 1,644.8 | 2.43× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,910.0 | 6,535.0 | 2.43× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,150.0 | 2.43× faster |
| integer operator.subtract | 1,024 elements, int64 | 494.3 | 202.9 | 2.44× faster |
| prod | 1,024 elements | 2,177.2 | 893.5 | 2.44× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 220,253.0 | 90,375.3 | 2.44× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 340.0 | 139.5 | 2.44× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 548.4 | 225.0 | 2.44× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 16,070.0 | 6,590.0 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 524.7 | 215.0 | 2.44× faster |
| Output reuse: subtract | 512 × 3, float64 | 590.7 | 242.0 | 2.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 918.0 | 375.8 | 2.44× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 744.5 | 304.7 | 2.44× faster |
| empty like | 1,024 elements | 260.2 | 106.5 | 2.44× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 3,005.3 | 1,229.8 | 2.44× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 758.2 | 310.2 | 2.44× faster |
| Output reuse: multiply | 512 × 3, float64 | 592.2 | 242.3 | 2.44× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 3,007.0 | 1,229.8 | 2.45× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 499.9 | 204.4 | 2.45× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,654.4 | 675.4 | 2.45× faster |
| round.decimals | 1,024 elements | 2,219.8 | 905.0 | 2.45× faster |
| Output reuse: floor | 8 × 3, float64 | 215.2 | 87.8 | 2.45× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 16,025.0 | 6,530.0 | 2.45× faster |
| arange | 1,024 elements | 489.7 | 199.5 | 2.46× faster |
| integer positive | 3 elements, int64 | 242.4 | 98.7 | 2.46× faster |
| negative | 3 elements | 247.6 | 100.8 | 2.46× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 25,867.0 | 10,526.7 | 2.46× faster |
| fabs | 3 elements | 280.2 | 114.0 | 2.46× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,798.3 | 1,545.0 | 2.46× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 716.4 | 291.4 | 2.46× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 6,836.5 | 2,779.5 | 2.46× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 538.8 | 219.0 | 2.46× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 14,979.7 | 6,085.0 | 2.46× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,883.7 | 2,389.9 | 2.46× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,700.0 | 3,127.3 | 2.46× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,350.0 | 1,766.7 | 2.46× faster |
| around.decimals | 1,024 elements | 2,173.7 | 882.8 | 2.46× faster |
| Output reuse: isfinite | 8 × 3, float64 | 218.7 | 88.8 | 2.46× faster |
| integer equal | 1,024 elements, int64 | 456.0 | 184.9 | 2.47× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 558.7 | 226.5 | 2.47× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 222,214.3 | 89,972.5 | 2.47× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 503.7 | 203.9 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,015.0 | 410.7 | 2.47× faster |
| Output reuse: rint | 8 × 3, float64 | 209.0 | 84.5 | 2.47× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 540.5 | 218.5 | 2.47× faster |
| 3D vector absolute value | pre-existing rows | 247.6 | 100.1 | 2.47× faster |
| absolute | 3 elements | 248.1 | 100.2 | 2.48× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 250,207.0 | 100,999.2 | 2.48× faster |
| logical or | 3 elements | 270.1 | 109.0 | 2.48× faster |
| positive | 3 elements | 244.6 | 98.7 | 2.48× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,910.3 | 2,383.8 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 996.8 | 402.0 | 2.48× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,857.4 | 1,152.3 | 2.48× faster |
| Output reuse: sign | 8 × 3, float64 | 224.5 | 90.5 | 2.48× faster |
| abs | 3 elements | 247.2 | 99.6 | 2.48× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 655.5 | 264.1 | 2.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,700.0 | 684.4 | 2.48× faster |
| integer less equal | 1,024 elements, int64 | 457.2 | 184.0 | 2.49× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,840.0 | 740.0 | 2.49× faster |
| integer operator.negative | 1,024 elements, int64 | 448.3 | 180.3 | 2.49× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 1,676.5 | 673.5 | 2.49× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 659.4 | 264.8 | 2.49× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 568.0 | 228.1 | 2.49× faster |
| operator.xor | 1,024 elements | 505.6 | 203.0 | 2.49× faster |
| integer greater | 1,024 elements, int64 | 458.3 | 184.0 | 2.49× faster |
| clip | 64 × 64, int64, broadcast array bounds | 8,108.3 | 3,254.5 | 2.49× faster |
| Output reuse: ceil | 8 × 3, float64 | 213.8 | 85.7 | 2.49× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,959.7 | 785.5 | 2.49× faster |
| 2D vector absolute value | pre-existing rows | 247.7 | 99.2 | 2.50× faster |
| Array protocol: pickle | 3 int64 elements | 3,184.8 | 1,276.1 | 2.50× faster |
| Output reuse: concatenate | 8 × 3, float64 | 531.0 | 212.7 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,853.9 | 1,143.0 | 2.50× faster |
| concatenate | 1,024 elements | 958.8 | 383.8 | 2.50× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 10,400.0 | 4,162.5 | 2.50× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,335.5 | 1,334.8 | 2.50× faster |
| integer operator.absolute | 1,024 elements, int64 | 451.8 | 180.8 | 2.50× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 199.9 | 2.50× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,878.9 | 1,150.9 | 2.50× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 1,684.0 | 673.0 | 2.50× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 248,889.8 | 99,352.0 | 2.51× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,864.5 | 1,143.4 | 2.51× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 548.0 | 218.7 | 2.51× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 836.7 | 333.7 | 2.51× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 644.5 | 257.0 | 2.51× faster |
| integer operator.multiply | 1,024 elements, int64 | 799.8 | 318.9 | 2.51× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 668.7 | 266.4 | 2.51× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,863.3 | 1,140.6 | 2.51× faster |
| Output reuse: signbit | 8 × 3, float64 | 212.2 | 84.5 | 2.51× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,212.2 | 2,471.8 | 2.51× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 7,700.0 | 3,063.6 | 2.51× faster |
| Output reuse: bitwise or | 99 × 331, int64, column-major input and output | 8,260.2 | 3,286.2 | 2.51× faster |
| floor divide | 3 elements | 290.6 | 115.6 | 2.51× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,110.2 | 2,030.8 | 2.52× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 29,556.5 | 11,745.0 | 2.52× faster |
| where | 1,024 elements | 1,143.6 | 454.4 | 2.52× faster |
| Arguments: tobytes order | 8 × 3, float64 | 249.2 | 99.0 | 2.52× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,875.8 | 1,142.2 | 2.52× faster |
| Output reuse: isinf | 8 × 3, float64 | 219.7 | 87.3 | 2.52× faster |
| reshape | 3 elements | 464.3 | 184.2 | 2.52× faster |
| true divide | 3 elements | 263.5 | 104.5 | 2.52× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 551.6 | 218.7 | 2.52× faster |
| logical not | 3 elements | 246.2 | 97.6 | 2.52× faster |
| divide | 3 elements | 263.9 | 104.6 | 2.52× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 3,112.3 | 1,233.3 | 2.52× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 29,633.5 | 11,742.5 | 2.52× faster |
| operator.divmod | 1,024 elements | 1,950.4 | 772.1 | 2.53× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 7,047.0 | 2,789.5 | 2.53× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,350.0 | 930.0 | 2.53× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,558.0 | 1,408.0 | 2.53× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 3,114.0 | 1,231.6 | 2.53× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 7,709.1 | 3,045.5 | 2.53× faster |
| Output reuse: negative | 8 × 3, float64 | 219.0 | 86.5 | 2.53× faster |
| Output reuse: isnan | 8 × 3, float64 | 217.8 | 86.0 | 2.53× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,910.5 | 1,149.1 | 2.53× faster |
| mod | 1,024 elements | 7,511.2 | 2,965.1 | 2.53× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 617.6 | 243.8 | 2.53× faster |
| remainder | 1,024 elements | 7,513.1 | 2,965.1 | 2.53× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 552.3 | 218.0 | 2.53× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 623.8 | 246.1 | 2.53× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,550.0 | 1,400.0 | 2.54× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,040.0 | 410.0 | 2.54× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 666.4 | 262.5 | 2.54× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 3,107,560.0 | 1,223,960.0 | 2.54× faster |
| integer operator.positive | 1,024 elements, int64 | 453.4 | 178.5 | 2.54× faster |
| integer greater equal | 1,024 elements, int64 | 467.0 | 183.9 | 2.54× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,241.5 | 1,668.7 | 2.54× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 10,462.5 | 4,112.5 | 2.54× faster |
| frombuffer.offset | 3 elements | 349.2 | 137.2 | 2.54× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,982.4 | 1,171.9 | 2.54× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,984.0 | 1,172.3 | 2.55× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 618.0 | 242.6 | 2.55× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 10,612.5 | 4,162.5 | 2.55× faster |
| Arguments: bincount weights | 8 elements | 373.0 | 146.2 | 2.55× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 218,727.8 | 85,739.5 | 2.55× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 621.9 | 243.8 | 2.55× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 556.6 | 218.0 | 2.55× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 525.0 | 205.5 | 2.55× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 120,620.0 | 47,211.5 | 2.55× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 5,326.0 | 2,084.5 | 2.56× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 273,971.5 | 107,198.8 | 2.56× faster |
| floor | 3 elements | 245.4 | 96.0 | 2.56× faster |
| integer operator.invert | 1,024 elements, int64 | 446.8 | 174.8 | 2.56× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 390.0 | 152.5 | 2.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 735.5 | 287.5 | 2.56× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 659.8 | 257.8 | 2.56× faster |
| arange | 3 elements | 296.8 | 116.0 | 2.56× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 666.0 | 260.2 | 2.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 726.2 | 283.6 | 2.56× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 2,486.0 | 970.8 | 2.56× faster |
| integer not equal | 1,024 elements, int64 | 474.8 | 185.4 | 2.56× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,725,740.0 | 1,064,100.0 | 2.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,050.0 | 800.0 | 2.56× faster |
| frombuffer.offset | 1,024 elements | 353.0 | 137.8 | 2.56× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 17,262.1 | 6,734.9 | 2.56× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,994.5 | 1,168.0 | 2.56× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 621.1 | 242.2 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,800.0 | 4,600.0 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,800.0 | 4,600.0 | 2.57× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,541.4 | 990.6 | 2.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 624.6 | 243.0 | 2.57× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,301.7 | 1,671.8 | 2.57× faster |
| Column-major output: less | 99 × 331, float64, transposed | 8,754.1 | 3,401.4 | 2.57× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,700.1 | 2,600.0 | 2.58× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 8,401.7 | 3,259.7 | 2.58× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 662.5 | 257.0 | 2.58× faster |
| bool | scalar 1,024 | 198.5 | 77.0 | 2.58× faster |
| bool | scalar 3 | 199.3 | 77.3 | 2.58× faster |
| integer divmod | 1,024 elements, int64 | 1,936.5 | 750.4 | 2.58× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,026,200.0 | 1,172,300.0 | 2.58× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,938.0 | 750.3 | 2.58× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 623.8 | 241.4 | 2.58× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,038.3 | 1,175.0 | 2.59× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,023.4 | 1,169.1 | 2.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,850.0 | 1,100.0 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,400.0 | 4,400.0 | 2.59× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 8,272.7 | 3,190.9 | 2.59× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 626.2 | 241.4 | 2.59× faster |
| Column-major output: bitwise xor | 99 × 331, int64, transposed | 8,525.9 | 3,286.6 | 2.59× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 654.7 | 252.3 | 2.59× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 10,637.5 | 4,100.0 | 2.59× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,358.3 | 1,679.0 | 2.60× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 13,582.8 | 5,230.9 | 2.60× faster |
| normalize | 1,024 elements | 1,969.6 | 758.4 | 2.60× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 2,138.2 | 823.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 535.3 | 206.0 | 2.60× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,986.0 | 1,149.1 | 2.60× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,327.0 | 895.3 | 2.60× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 397.8 | 153.0 | 2.60× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 622.7 | 239.5 | 2.60× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 512 × 128 | 33,433.4 | 12,833.4 | 2.61× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,737.0 | 1,434.0 | 2.61× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 623.4 | 239.1 | 2.61× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 656.2 | 251.6 | 2.61× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 2,984.2 | 1,143.9 | 2.61× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 8,763.5 | 3,359.0 | 2.61× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 106,453.5 | 40,792.0 | 2.61× faster |
| diagonal | 1 × 3 | 470.8 | 180.2 | 2.61× faster |
| atleast 1d | 3 elements | 232.5 | 89.0 | 2.61× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 13,659.4 | 5,225.8 | 2.61× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.1 | 2,600.0 | 2.62× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 557.8 | 213.3 | 2.62× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 358,960.0 | 137,240.0 | 2.62× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 629.7 | 240.6 | 2.62× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 554.3 | 211.7 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 2,100.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,100.0 | 2.62× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 13,652.3 | 5,209.4 | 2.62× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 6,856.5 | 2,615.0 | 2.62× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 39,175.0 | 14,937.5 | 2.62× faster |
| Output reuse: positive | 8 × 3, float64 | 219.0 | 83.5 | 2.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 770.7 | 293.8 | 2.62× faster |
| integer operator.invert | 3 elements, int64 | 259.0 | 98.7 | 2.62× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 751.7 | 286.3 | 2.63× faster |
| ceil | 3 elements | 245.0 | 93.3 | 2.63× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,890.0 | 1,100.0 | 2.63× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,755.5 | 668.0 | 2.63× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,630.0 | 1,000.0 | 2.63× faster |
| Output reuse: abs | 8 × 3, float64 | 222.3 | 84.5 | 2.63× faster |
| integer operator.negative | 3 elements, int64 | 259.2 | 98.5 | 2.63× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 631.3 | 239.8 | 2.63× faster |
| add | 3 elements | 266.8 | 101.3 | 2.63× faster |
| subtract | 3 elements | 270.2 | 102.6 | 2.63× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,850.0 | 2,600.0 | 2.63× faster |
| Column-major output: bitwise or | 99 × 331, int64, transposed | 8,518.1 | 3,231.5 | 2.64× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 255,121.0 | 96,771.5 | 2.64× faster |
| where(condition): 1d | 512 elements | 1,160.0 | 440.0 | 2.64× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 27,423.0 | 10,401.5 | 2.64× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 8,127.3 | 3,081.8 | 2.64× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 562.5 | 213.3 | 2.64× faster |
| atleast 1d | 1,024 elements | 233.8 | 88.5 | 2.64× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 254.7 | 96.4 | 2.64× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,528.0 | 1,713.7 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,550.0 | 2,100.0 | 2.64× faster |
| fliplr | 3 elements | 283.5 | 107.2 | 2.64× faster |
| unravel index | 1,024 elements | 1,919.0 | 725.5 | 2.65× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,032.4 | 1,146.1 | 2.65× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,028.5 | 1,143.7 | 2.65× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 556.6 | 210.2 | 2.65× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,749.0 | 1,414.5 | 2.65× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 735.2 | 277.3 | 2.65× faster |
| right shift | 3 elements | 264.4 | 99.7 | 2.65× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,899.9 | 2,600.0 | 2.65× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 4,097 elements | 4,445.8 | 1,675.0 | 2.65× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 902.7 | 339.8 | 2.66× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,667.5 | 1,756.5 | 2.66× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 558.6 | 210.2 | 2.66× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 2,265.3 | 852.0 | 2.66× faster |
| fliplr | 1,024 elements | 285.3 | 107.3 | 2.66× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,044.5 | 1,143.8 | 2.66× faster |
| Output reuse: not equal | 99 × 331, float64, column-major input and output | 8,442.8 | 3,171.1 | 2.66× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 366,140.0 | 137,520.0 | 2.66× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,043.4 | 1,143.0 | 2.66× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,201.5 | 1,202.3 | 2.66× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 561.7 | 210.9 | 2.66× faster |
| Output reuse: invert | 8 × 3, int64 | 211.8 | 79.5 | 2.66× faster |
| Arguments: array dtype | 512 × 3, int64 | 84,835.0 | 31,850.0 | 2.66× faster |
| sign | 1,024 elements | 957.5 | 359.3 | 2.66× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,599.9 | 2,100.0 | 2.67× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,670.2 | 626.3 | 2.67× faster |
| variable-count repeat | 8 elements, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 5,576.0 | 2,090.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 559.8 | 209.8 | 2.67× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 2,330.7 | 873.2 | 2.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,048.4 | 1,141.4 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 568.0 | 212.5 | 2.67× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 4,466.7 | 1,670.8 | 2.67× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 107,063.0 | 40,038.5 | 2.67× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,500.0 | 4,300.0 | 2.67× faster |
| multiply | 3 elements | 270.6 | 101.1 | 2.68× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,214.3 | 1,201.3 | 2.68× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,417.2 | 1,275.4 | 2.68× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,700.1 | 2,500.0 | 2.68× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 7,005.0 | 2,613.5 | 2.68× faster |
| Arguments: tile reps | 512 × 3, float64 | 8,900.0 | 3,320.0 | 2.68× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,327.0 | 1,986.5 | 2.68× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 28,191.7 | 10,508.3 | 2.68× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 570,380.0 | 212,580.0 | 2.68× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,938.0 | 722.0 | 2.68× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,459.5 | 1,661.0 | 2.68× faster |
| Array method: all | 1,024 elements | 1,167.8 | 434.9 | 2.68× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 28,216.7 | 10,508.3 | 2.69× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,413.7 | 1,643.5 | 2.69× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 571.1 | 212.5 | 2.69× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 40,787.5 | 15,162.5 | 2.69× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 410.2 | 152.5 | 2.69× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 486.7 | 180.9 | 2.69× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,935.0 | 719.0 | 2.69× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,498.0 | 928.0 | 2.69× faster |
| integer floor divide | 1,024 elements, int64 | 1,422.0 | 528.2 | 2.69× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 16,007.0 | 5,945.5 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| Arguments: tobytes order | 512 × 3, float64 | 970.0 | 360.0 | 2.69× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 263,198.2 | 97,673.0 | 2.69× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 572.7 | 212.5 | 2.69× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 288,379.5 | 106,976.0 | 2.70× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 290,792.8 | 107,842.5 | 2.70× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,575.9 | 3,178.3 | 2.70× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,588.7 | 3,182.6 | 2.70× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,000.0 | 2.70× faster |
| integer operator.power | 1,024 elements, int64 | 1,339.9 | 496.1 | 2.70× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,509.5 | 1,669.2 | 2.70× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 512 × 64 | 17,200.0 | 6,366.7 | 2.70× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 512 × 128 | 33,433.4 | 12,366.6 | 2.70× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,499.5 | 924.5 | 2.70× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 569.9 | 210.5 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 569.1 | 210.2 | 2.71× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,399.9 | 2.71× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,084.0 | 1,877.0 | 2.71× faster |
| left shift | 3 elements | 264.8 | 97.7 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 743.8 | 274.2 | 2.71× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 16,117.5 | 5,940.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| fmin.different | 3 elements | 291.5 | 107.3 | 2.72× faster |
| integer operator.greater equal | 1,024 elements, int64 | 468.3 | 172.1 | 2.72× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 7,077.5 | 2,599.5 | 2.72× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 605.9 | 222.3 | 2.73× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 577.3 | 211.7 | 2.73× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 632.8 | 232.0 | 2.73× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 14,986.8 | 5,486.5 | 2.73× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 608.2 | 222.7 | 2.73× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,913.3 | 699.8 | 2.73× faster |
| Output reuse: trunc | 8 × 3, float64 | 214.0 | 78.3 | 2.73× faster |
| integer operator.less equal | 1,024 elements, int64 | 471.4 | 172.3 | 2.74× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 600.5 | 219.5 | 2.74× faster |
| sum method: out | 8 × 4 × 3, float64 | 985.0 | 360.0 | 2.74× faster |
| integer add | 3 elements, int64 | 264.9 | 96.8 | 2.74× faster |
| integer operator.greater | 1,024 elements, int64 | 472.1 | 172.4 | 2.74× faster |
| integer not equal | 3 elements, int64 | 267.3 | 97.6 | 2.74× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 139,066.7 | 50,766.7 | 2.74× faster |
| integer equal | 3 elements, int64 | 269.9 | 98.5 | 2.74× faster |
| integer operator.equal | 1,024 elements, int64 | 474.0 | 172.5 | 2.75× faster |
| integer subtract | 3 elements, int64 | 263.7 | 95.9 | 2.75× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,097.5 | 1,854.2 | 2.75× faster |
| integer less equal | 3 elements, int64 | 267.7 | 97.3 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 550.0 | 200.0 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,000.0 | 5,450.0 | 2.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,019.1 | 733.6 | 2.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 683.7 | 248.3 | 2.75× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,975.0 | 717.0 | 2.75× faster |
| Column-major output: less | 128 × 256, float64, transposed | 8,652.1 | 3,139.6 | 2.76× faster |
| diagonal | 32 × 32 | 500.3 | 181.5 | 2.76× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,100.0 | 4,750.0 | 2.76× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 13,872.7 | 5,027.3 | 2.76× faster |
| Arguments: argsort axis | 8 × 3, float64 | 924.5 | 335.0 | 2.76× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 126,055.5 | 45,675.3 | 2.76× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 476.6 | 172.7 | 2.76× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 4,097 elements | 4,508.3 | 1,633.3 | 2.76× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,350.0 | 2,300.0 | 2.76× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,350.0 | 2,300.0 | 2.76× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 7,656.5 | 2,773.0 | 2.76× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,569.0 | 1,654.2 | 2.76× faster |
| integer less | 3 elements, int64 | 272.1 | 98.5 | 2.76× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,228,220.0 | 1,168,020.0 | 2.76× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 665.6 | 240.6 | 2.77× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,049.6 | 740.6 | 2.77× faster |
| not equal | 3 elements | 274.1 | 99.0 | 2.77× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 512 × 64 | 17,533.3 | 6,333.3 | 2.77× faster |
| integer operator.absolute | 3 elements, int64 | 261.9 | 94.6 | 2.77× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 2,511.7 | 907.0 | 2.77× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 478.1 | 172.7 | 2.77× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 13,881.8 | 5,009.1 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,800.0 | 5,700.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,800.0 | 5,699.9 | 2.77× faster |
| less | 3 elements | 276.9 | 99.9 | 2.77× faster |
| equal | 3 elements | 277.1 | 99.9 | 2.77× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 126,572.0 | 45,626.5 | 2.77× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 4,508.3 | 1,625.0 | 2.77× faster |
| integer greater | 3 elements, int64 | 271.1 | 97.7 | 2.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,205.5 | 794.5 | 2.78× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 664.8 | 239.5 | 2.78× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 512 × 32 | 9,083.3 | 3,266.7 | 2.78× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,991.0 | 716.0 | 2.78× faster |
| integer remainder | 1,024 elements, int64 | 1,420.1 | 510.6 | 2.78× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,399.9 | 2,300.0 | 2.78× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,300.0 | 2.78× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,523.5 | 1,624.3 | 2.78× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 618.0 | 221.9 | 2.79× faster |
| bitwise and | 3 elements | 266.3 | 95.6 | 2.79× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| atleast 2d | 1,024 elements | 414.0 | 148.5 | 2.79× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 7,250.0 | 2,597.5 | 2.79× faster |
| integer mod | 1,024 elements, int64 | 1,431.3 | 512.6 | 2.79× faster |
| atleast 2d | 3 elements | 415.0 | 148.5 | 2.79× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 661.7 | 236.7 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 661.7 | 236.7 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,100.0 | 5,400.0 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,100.0 | 5,400.0 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,100.0 | 5,400.0 | 2.80× faster |
| integer greater equal | 3 elements, int64 | 272.9 | 97.5 | 2.80× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,932.0 | 1,761.5 | 2.80× faster |
| integer power | 3 elements, int64 | 269.3 | 96.2 | 2.80× faster |
| integer operator.less | 1,024 elements, int64 | 482.6 | 172.3 | 2.80× faster |
| squeeze | 1 × 3 | 269.0 | 96.0 | 2.80× faster |
| bitwise or | 3 elements | 267.5 | 95.4 | 2.80× faster |
| Arguments: diag offset | 512 × 3, float64 | 715.0 | 255.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 666.0 | 237.5 | 2.80× faster |
| bitwise xor | 3 elements | 264.5 | 94.3 | 2.80× faster |
| integer operator.positive | 3 elements, int64 | 259.0 | 92.3 | 2.81× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 128,550.0 | 45,796.8 | 2.81× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 665.2 | 236.7 | 2.81× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 127,932.8 | 45,520.7 | 2.81× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,040.0 | 370.0 | 2.81× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 668.0 | 237.5 | 2.81× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,900.0 | 5,650.0 | 2.81× faster |
| integer pow | 3 elements, int64 | 270.9 | 96.2 | 2.82× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 673.4 | 239.1 | 2.82× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,522.3 | 894.9 | 2.82× faster |
| 3D vector unary plus | pre-existing rows | 260.1 | 92.3 | 2.82× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,929.8 | 684.2 | 2.82× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 5,297.2 | 1,877.0 | 2.82× faster |
| matmul | 1,024 elements | 925.2 | 327.8 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 850.0 | 2.82× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 670.7 | 237.5 | 2.82× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,053.3 | 1,789.2 | 2.82× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,450.0 | 3,699.9 | 2.82× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 2,689.5 | 952.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 677.7 | 239.8 | 2.83× faster |
| 2D vector unary plus | pre-existing rows | 260.7 | 92.3 | 2.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,300.0 | 2.83× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,300.0 | 2.83× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 601.0 | 212.5 | 2.83× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 130,365.0 | 46,083.7 | 2.83× faster |
| less equal | 3 elements | 279.8 | 98.9 | 2.83× faster |
| greater | 3 elements | 279.7 | 98.9 | 2.83× faster |
| integer multiply | 3 elements, int64 | 271.8 | 96.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 668.0 | 235.9 | 2.83× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 849.9 | 300.0 | 2.83× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 112,839.5 | 39,819.8 | 2.83× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,034.8 | 1,423.5 | 2.83× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 261,527.5 | 92,236.5 | 2.84× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,499.5 | 1,586.0 | 2.84× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 614.1 | 216.4 | 2.84× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,500.0 | 3,700.0 | 2.84× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 668.8 | 235.5 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,900.0 | 5,600.0 | 2.84× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,003.8 | 1,057.7 | 2.84× faster |
| Arguments: eye dtype | 8 × 3, int64 | 777.0 | 273.5 | 2.84× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 614.8 | 216.4 | 2.84× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,985.3 | 1,754.2 | 2.84× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,850.2 | 46,004.5 | 2.84× faster |
| operator.floordiv | 1,024 elements | 1,443.2 | 507.3 | 2.84× faster |
| copy | 1,024 elements | 553.7 | 194.5 | 2.85× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 131,125.8 | 46,050.0 | 2.85× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 42,412.5 | 14,875.0 | 2.85× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,256.3 | 3,946.5 | 2.85× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 131,755.5 | 46,157.8 | 2.85× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 131,403.2 | 46,018.0 | 2.86× faster |
| Arguments: interp boundaries | 8 elements | 1,048.0 | 367.0 | 2.86× faster |
| diag | 32 elements | 1,024.7 | 358.8 | 2.86× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| nonzero | 3 elements | 410.3 | 143.5 | 2.86× faster |
| greater equal | 3 elements | 279.0 | 97.6 | 2.86× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 786.3 | 275.0 | 2.86× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 4,342.5 | 1,518.5 | 2.86× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 643.0 | 224.7 | 2.86× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,586.0 | 1,602.2 | 2.86× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,953.0 | 682.0 | 2.86× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,110.3 | 1,082.3 | 2.87× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 4,375.0 | 1,521.5 | 2.88× faster |
| Array method: min | 3 elements | 416.1 | 144.7 | 2.88× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 264,881.2 | 92,084.5 | 2.88× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 7,033.5 | 2,444.5 | 2.88× faster |
| Array method: max | 3 elements | 418.6 | 145.4 | 2.88× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,969.0 | 684.0 | 2.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,009.8 | 698.0 | 2.88× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,329.8 | 1,847.3 | 2.89× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,100.0 | 3,500.0 | 2.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,141.8 | 742.2 | 2.89× faster |
| Arguments: diag offset | 8 × 3, float64 | 700.0 | 242.5 | 2.89× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 271,933.3 | 94,166.7 | 2.89× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 512 × 32 | 9,050.0 | 3,133.3 | 2.89× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,000.0 | 4,500.0 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 266,958.5 | 92,335.5 | 2.89× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,092.2 | 1,760.5 | 2.89× faster |
| flip | 1,024 elements | 361.7 | 125.0 | 2.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,193.4 | 757.0 | 2.90× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 10,212.8 | 3,524.0 | 2.90× faster |
| integer operator.not equal | 1,024 elements, int64 | 503.4 | 173.6 | 2.90× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,250.0 | 2,500.0 | 2.90× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,250.0 | 2,500.0 | 2.90× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,471.7 | 852.3 | 2.90× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 103,211.8 | 35,586.8 | 2.90× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 3,571.5 | 1,231.0 | 2.90× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,473.2 | 851.8 | 2.90× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 2,100.0 | 2.90× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 103,364.0 | 35,563.5 | 2.91× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 184,940.0 | 63,620.0 | 2.91× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,104.5 | 1,755.7 | 2.91× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 10,773.5 | 3,705.0 | 2.91× faster |
| Output reuse: fmax | 8 × 3, float64 | 373.7 | 128.5 | 2.91× faster |
| allclose | 1,024 elements | 12,280.7 | 4,219.3 | 2.91× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 2,022.7 | 694.5 | 2.91× faster |
| Output reuse: fabs | 8 × 3, float64 | 244.0 | 83.8 | 2.91× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 269,200.5 | 92,326.3 | 2.92× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,026.1 | 1,380.6 | 2.92× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,790.0 | 93,189.0 | 2.92× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,999.9 | 2,399.9 | 2.92× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,028.0 | 1,722.8 | 2.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,308.3 | 1,133.5 | 2.92× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 562.3 | 192.6 | 2.92× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 265.0 | 90.7 | 2.92× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,108.0 | 1,748.2 | 2.92× faster |
| column stack | 3 elements | 1,291.7 | 442.0 | 2.92× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 272,600.0 | 93,266.6 | 2.92× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 131,672.0 | 45,031.5 | 2.92× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,305.0 | 1,130.0 | 2.92× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 174,879.2 | 59,777.8 | 2.93× faster |
| 3D vector negation | pre-existing rows | 263.7 | 90.1 | 2.93× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 400.0 | 136.7 | 2.93× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,434.4 | 490.3 | 2.93× faster |
| flip | 3 elements | 366.5 | 125.2 | 2.93× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 561.6 | 191.8 | 2.93× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 654.7 | 223.5 | 2.93× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 4,460.5 | 1,522.0 | 2.93× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 548.5 | 187.1 | 2.93× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,338.5 | 1,138.2 | 2.93× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 324,137.3 | 110,505.0 | 2.93× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,051.6 | 699.2 | 2.93× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,110.3 | 1,741.6 | 2.93× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,276,580.0 | 1,116,320.0 | 2.94× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,928.0 | 35,400.8 | 2.94× faster |
| where(condition): 2d | 512 × 2 | 4,435.0 | 1,510.0 | 2.94× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 174,954.5 | 59,528.3 | 2.94× faster |
| 2D vector addition | indexed row, tuple as right operand | 556.6 | 189.4 | 2.94× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 574.1 | 195.2 | 2.94× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 1,960.5 | 666.4 | 2.94× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,332.0 | 1,472.3 | 2.94× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,189.5 | 7,540.5 | 2.94× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 139,633.3 | 47,433.3 | 2.94× faster |
| integer power | 1,024 elements, int64 | 1,316.5 | 447.2 | 2.94× faster |
| mod | 3 elements | 286.6 | 97.3 | 2.95× faster |
| 2D vector negation | pre-existing rows | 263.6 | 89.5 | 2.95× faster |
| isclose | 128 × 128, strided int64, broadcast column | 50,768.0 | 17,208.0 | 2.95× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 19,277.8 | 6,527.7 | 2.95× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,300.0 | 4,499.9 | 2.96× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 4,498.5 | 1,522.0 | 2.96× faster |
| remainder | 3 elements | 288.2 | 97.5 | 2.96× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,200.0 | 3,450.0 | 2.96× faster |
| Output reuse: logical not | 99 × 331, float64, column-major input and output | 10,253.7 | 3,464.9 | 2.96× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,399.9 | 2,500.0 | 2.96× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,400.1 | 2,500.0 | 2.96× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,069.1 | 698.4 | 2.96× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,236,160.0 | 417,100.0 | 2.96× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,361.5 | 1,471.5 | 2.96× faster |
| sort | 3 elements, non-monotonic | 617.3 | 208.2 | 2.96× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,291,960.0 | 1,110,240.0 | 2.97× faster |
| Output reuse: left shift | 512 × 3, int64 | 655.5 | 221.0 | 2.97× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,998.0 | 673.0 | 2.97× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 506,500.0 | 170,600.0 | 2.97× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 575.2 | 193.7 | 2.97× faster |
| Output reuse: right shift | 512 × 3, int64 | 657.2 | 221.2 | 2.97× faster |
| 2D vector addition | indexed row, tuple as left operand | 558.7 | 187.9 | 2.97× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 702.0 | 235.9 | 2.98× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 2,050.0 | 2.98× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 275,847.5 | 92,579.0 | 2.98× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 4,526.5 | 1,519.0 | 2.98× faster |
| integer pow | 1,024 elements, int64 | 1,323.3 | 444.0 | 2.98× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 3,038.1 | 1,019.0 | 2.98× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 7,246.5 | 2,428.0 | 2.98× faster |
| 3D vector addition | indexed row, tuple as right operand | 574.1 | 192.2 | 2.99× faster |
| int64 | scalar 1,024 | 223.5 | 74.8 | 2.99× faster |
| Array method: any | 3 elements | 794.7 | 265.7 | 2.99× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 664.8 | 222.2 | 2.99× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,013.0 | 673.0 | 2.99× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 4,556.0 | 1,521.5 | 2.99× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 32,220.0 | 10,760.0 | 2.99× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 130,197.0 | 43,468.5 | 3.00× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,770.8 | 925.0 | 3.00× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 664.3 | 221.7 | 3.00× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 32,180.0 | 10,740.0 | 3.00× faster |
| int64 | scalar 3 | 223.3 | 74.5 | 3.00× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,415.8 | 1,472.5 | 3.00× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,346.7 | 7,451.2 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,099.9 | 700.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,399.9 | 800.0 | 3.00× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,600.0 | 4,200.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.1 | 2,300.0 | 3.00× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place true divide | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place true divide | 1,024 elements | 900.0 | 300.0 | 3.00× faster |
| in-place floor divide | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place bitwise or | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place bitwise xor | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place left shift | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place right shift | 3 elements | 600.0 | 200.0 | 3.00× faster |
| intp | scalar 1,024 | 225.0 | 75.0 | 3.00× faster |
| diag | 3 elements | 776.5 | 258.2 | 3.01× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,461.3 | 818.0 | 3.01× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 717.2 | 238.3 | 3.01× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 512 × 17 | 5,172.7 | 1,718.2 | 3.01× faster |
| Column-major output: logical not | 99 × 331, float64, transposed | 10,483.7 | 3,481.8 | 3.01× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 13,263.3 | 4,404.7 | 3.01× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 13,259.0 | 4,402.7 | 3.01× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,998.5 | 995.5 | 3.01× faster |
| Array method: astype | 1,024 elements | 642.9 | 213.2 | 3.02× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 4,612.5 | 1,529.2 | 3.02× faster |
| Output reuse: fmin | 8 × 3, float64 | 375.7 | 124.5 | 3.02× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 568.2 | 188.2 | 3.02× faster |
| intp | scalar 3 | 225.7 | 74.7 | 3.02× faster |
| eye | 32 × 32 | 1,062.5 | 351.8 | 3.02× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,900.0 | 4,600.0 | 3.02× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 720.3 | 238.3 | 3.02× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,000.0 | 4,300.0 | 3.02× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 709.8 | 234.7 | 3.02× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,700.0 | 4,200.0 | 3.02× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,135.9 | 706.2 | 3.02× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,305.5 | 1,091.8 | 3.03× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 556.6 | 183.6 | 3.03× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,050.0 | 4,300.0 | 3.03× faster |
| Output reuse: remainder | 8 × 3, float64 | 585.0 | 192.7 | 3.04× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 583.0 | 192.0 | 3.04× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,650.0 | 1,200.0 | 3.04× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,327.3 | 1,093.7 | 3.04× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 293,045.3 | 96,301.5 | 3.04× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 577.6 | 189.8 | 3.04× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 3,401,520.0 | 1,117,520.0 | 3.04× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 28,403.5 | 9,320.5 | 3.05× faster |
| outer | 1,024 elements | 6,930.5 | 2,273.7 | 3.05× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 552.8 | 181.3 | 3.05× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 4,675.0 | 1,533.3 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 25,978.3 | 8,515.0 | 3.05× faster |
| Output reuse: logical xor | 99 × 331, float64, column-major input and output | 19,248.6 | 6,308.3 | 3.05× faster |
| linalg.norm | 1,024 elements | 1,251.6 | 409.9 | 3.05× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 280,340.0 | 91,798.2 | 3.05× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 452.7 | 148.2 | 3.05× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,620.0 | 530.0 | 3.06× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 3,019.3 | 987.7 | 3.06× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 4,650.0 | 1,520.8 | 3.06× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 326,075.7 | 106,584.0 | 3.06× faster |
| clip | 1,024 elements | 1,981.7 | 647.6 | 3.06× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,148.7 | 1,680.5 | 3.06× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,800.0 | 4,500.0 | 3.07× faster |
| Output reuse: divide | 8 × 3, float64 | 363.5 | 118.5 | 3.07× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,500.0 | 4,399.9 | 3.07× faster |
| Array method: sum | 1,024 elements | 613.9 | 200.0 | 3.07× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,004.0 | 1,303.0 | 3.07× faster |
| Output reuse: add | 8 × 3, float64 | 372.2 | 121.0 | 3.08× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,400.0 | 780.0 | 3.08× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 10,690.7 | 3,472.2 | 3.08× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 13,636.3 | 4,428.9 | 3.08× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 13,652.7 | 4,430.1 | 3.08× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 556.3 | 180.5 | 3.08× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 404.7 | 131.3 | 3.08× faster |
| Array method: prod | 3 elements | 483.5 | 156.8 | 3.08× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 560.4 | 181.7 | 3.08× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 406.3 | 131.6 | 3.09× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 696.9 | 225.8 | 3.09× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,121.1 | 687.1 | 3.09× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,738.3 | 563.0 | 3.09× faster |
| arange: float dtype | 576 elements | 502.5 | 162.8 | 3.09× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 8,408.7 | 2,722.3 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,468.3 | 475.2 | 3.09× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,193.0 | 1,680.0 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,470.0 | 475.5 | 3.09× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 454.5 | 147.0 | 3.09× faster |
| 3D vector addition | indexed row, tuple as left operand | 585.6 | 189.4 | 3.09× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,300.0 | 4,300.0 | 3.09× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 19,459.0 | 6,290.9 | 3.09× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,751.5 | 565.2 | 3.10× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 2,434.5 | 785.5 | 3.10× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 816.7 | 263.5 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,099.9 | 1,000.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,131.6 | 687.5 | 3.10× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 8,395.2 | 2,705.6 | 3.10× faster |
| Output reuse: less equal | 99 × 331, float64, column-major input and output | 8,449.3 | 2,722.8 | 3.10× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 6,584.0 | 2,121.5 | 3.10× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,174.8 | 1,022.7 | 3.10× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 4,038.5 | 1,301.0 | 3.10× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,330.0 | 750.0 | 3.11× faster |
| Column-major output: logical xor | 99 × 331, float64, transposed | 19,528.7 | 6,282.0 | 3.11× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 512 × 17 | 5,172.7 | 1,663.6 | 3.11× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 299,848.0 | 96,396.3 | 3.11× faster |
| random.rand | 1,024 elements | 3,865.0 | 1,242.2 | 3.11× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 8,409.2 | 2,702.6 | 3.11× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,420.2 | 1,420.2 | 3.11× faster |
| eye | 2 × 2 | 768.0 | 246.8 | 3.11× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,119.0 | 680.3 | 3.12× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,747.0 | 560.7 | 3.12× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,400.0 | 4,300.0 | 3.12× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 706.2 | 226.6 | 3.12× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,182.8 | 1,021.0 | 3.12× faster |
| Output reuse: equal | 99 × 331, float64, column-major input and output | 8,431.3 | 2,703.2 | 3.12× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 3,050.9 | 977.2 | 3.12× faster |
| Output reuse: greater | 99 × 331, float64, column-major input and output | 8,438.2 | 2,702.5 | 3.12× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,912.7 | 60,170.3 | 3.12× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 469.0 | 150.0 | 3.13× faster |
| count nonzero | 128 values, packed bool | 209.5 | 67.0 | 3.13× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,307.7 | 1,057.7 | 3.13× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,460.7 | 59,880.7 | 3.13× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 9,663.7 | 3,084.2 | 3.13× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 268,508.0 | 85,671.0 | 3.13× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,444.0 | 779.5 | 3.14× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 576.0 | 183.7 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,697.0 | 59,815.5 | 3.14× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 188,273.0 | 59,996.0 | 3.14× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 13,934.8 | 4,436.3 | 3.14× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 5,057.0 | 1,608.8 | 3.14× faster |
| Output reuse: greater equal | 99 × 331, float64, column-major input and output | 8,429.6 | 2,681.1 | 3.14× faster |
| squared distance | 1,024 elements | 1,407.3 | 447.6 | 3.14× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,350.0 | 1,700.0 | 3.15× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 577.5 | 183.5 | 3.15× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 334,565.0 | 106,264.5 | 3.15× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 271,610.0 | 86,240.5 | 3.15× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 2,010.7 | 638.2 | 3.15× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,290.0 | 1,360.0 | 3.15× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 342,733.3 | 108,633.3 | 3.15× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,431.3 | 1,087.5 | 3.16× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,003.9 | 634.4 | 3.16× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 453.7 | 143.5 | 3.16× faster |
| column stack | 1,024 elements | 2,338.7 | 739.3 | 3.16× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,770.8 | 875.0 | 3.17× faster |
| matmul | 3 elements | 494.6 | 156.0 | 3.17× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 269,834.0 | 85,028.0 | 3.17× faster |
| floor divide | 1,024 elements | 7,533.1 | 2,372.5 | 3.18× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,350.0 | 740.0 | 3.18× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,399.9 | 1,700.0 | 3.18× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 850.0 | 3.18× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 2,092.7 | 658.5 | 3.18× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 17,147.5 | 5,394.3 | 3.18× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 566.4 | 178.1 | 3.18× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 249,554.0 | 78,474.2 | 3.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 3D vector subtraction | pre-existing rows | 281.9 | 88.6 | 3.18× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 270,527.2 | 85,012.8 | 3.18× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 672.7 | 211.3 | 3.18× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 2,475.0 | 777.0 | 3.19× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 14,902.7 | 4,677.8 | 3.19× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,980.5 | 934.4 | 3.19× faster |
| logical and | 1,024 elements | 1,038.6 | 325.6 | 3.19× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,800.0 | 4,950.0 | 3.19× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,450.0 | 1,392.5 | 3.20× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 321,042.5 | 100,366.0 | 3.20× faster |
| 3D vector component-wise multiplication | pre-existing rows | 284.9 | 89.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,399.9 | 2,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,399.9 | 2,000.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 800.0 | 250.0 | 3.20× faster |
| in-place left shift | 1,024 elements | 800.0 | 250.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 800.0 | 250.0 | 3.20× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 960.0 | 300.0 | 3.20× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 8,701.5 | 2,717.1 | 3.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,032.4 | 634.4 | 3.20× faster |
| 3D vector component-wise division | pre-existing rows | 279.0 | 87.1 | 3.21× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 250,281.3 | 78,073.8 | 3.21× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,450.0 | 1,700.0 | 3.21× faster |
| Column-major output: less equal | 99 × 331, float64, transposed | 8,557.3 | 2,669.3 | 3.21× faster |
| 2D vector component-wise multiplication | pre-existing rows | 281.6 | 87.8 | 3.21× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 8,641.4 | 2,694.8 | 3.21× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 102,320.0 | 31,840.0 | 3.21× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 4,933.3 | 1,533.3 | 3.22× faster |
| Column-major output: equal | 99 × 331, float64, transposed | 8,576.3 | 2,665.6 | 3.22× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,100.0 | 5,000.0 | 3.22× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 835.0 | 259.2 | 3.22× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 8,400.3 | 2,607.8 | 3.22× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 111,535.2 | 34,612.2 | 3.22× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 103,429.2 | 32,094.2 | 3.22× faster |
| copy | 3 elements | 346.5 | 107.5 | 3.22× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 102,640.0 | 31,840.0 | 3.22× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 12,185.3 | 3,779.8 | 3.22× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,800.0 | 4,900.0 | 3.22× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 20,306.5 | 6,294.8 | 3.23× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 8,415.7 | 2,608.3 | 3.23× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 266,836.8 | 82,655.8 | 3.23× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 104,050.5 | 32,201.2 | 3.23× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 555.5 | 171.9 | 3.23× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,837.0 | 1,187.3 | 3.23× faster |
| Arguments: index tuple | 512 × 3, float64 | 970.0 | 300.0 | 3.23× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| Output reuse: multiply | 8 × 3, float64 | 372.3 | 115.0 | 3.24× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,117.3 | 963.0 | 3.24× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,722.0 | 1,148.5 | 3.24× faster |
| 2D vector subtraction | pre-existing rows | 283.2 | 87.3 | 3.24× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 326,011.2 | 100,314.0 | 3.25× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 111,027.2 | 34,160.3 | 3.25× faster |
| Column-major output: greater | 99 × 331, float64, transposed | 8,540.8 | 2,627.4 | 3.25× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 111,341.5 | 34,251.7 | 3.25× faster |
| determinant | 32 × 32 | 6,380.1 | 1,961.5 | 3.25× faster |
| 3D vector addition | pre-existing rows | 285.4 | 87.7 | 3.25× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,300.0 | 4,700.0 | 3.26× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,300.0 | 4,700.0 | 3.26× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,700.0 | 3,900.0 | 3.26× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 328,642.5 | 100,866.2 | 3.26× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,113.3 | 955.5 | 3.26× faster |
| linalg.det | 32 × 32 | 6,335.1 | 1,943.4 | 3.26× faster |
| Output reuse: subtract | 8 × 3, float64 | 374.2 | 114.8 | 3.26× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 111,163.0 | 34,073.2 | 3.26× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 111,129.0 | 34,049.8 | 3.26× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 461.5 | 141.4 | 3.26× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 340.0 | 3.26× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 845.8 | 259.0 | 3.27× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 360,823.3 | 110,424.3 | 3.27× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,478.5 | 452.3 | 3.27× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 73,500.0 | 22,466.7 | 3.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.1 | 3,300.0 | 3.27× faster |
| Output reuse: copysign | 8 × 3, float64 | 368.2 | 112.5 | 3.27× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 739.1 | 225.8 | 3.27× faster |
| Column-major output: greater equal | 99 × 331, float64, transposed | 8,558.9 | 2,614.4 | 3.27× faster |
| 2D vector addition | existing row, tuple as right operand | 465.0 | 142.0 | 3.28× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 555.5 | 169.5 | 3.28× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,400.0 | 4,700.0 | 3.28× faster |
| 2D vector addition | pre-existing rows | 283.9 | 86.6 | 3.28× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,739.0 | 1,139.5 | 3.28× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 111,186.0 | 33,883.5 | 3.28× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,800.0 | 3,900.0 | 3.28× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 2,233.5 | 680.2 | 3.28× faster |
| 2D vector subtraction | existing row, tuple as right operand | 469.9 | 143.1 | 3.28× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,295.0 | 2,220.0 | 3.29× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 588,833.3 | 179,000.0 | 3.29× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 35,420.0 | 10,760.0 | 3.29× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,500.1 | 4,100.0 | 3.29× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,799.9 | 850.0 | 3.29× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,500.0 | 1,365.0 | 3.30× faster |
| not equal | 1,024 elements | 608.0 | 184.2 | 3.30× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,228.9 | 372.2 | 3.30× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 331,080.2 | 100,184.5 | 3.30× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,292.2 | 693.5 | 3.31× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 35,580.0 | 10,760.0 | 3.31× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 1,981.0 | 599.0 | 3.31× faster |
| operator.left shift | 3 elements | 280.6 | 84.8 | 3.31× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 2,009.0 | 607.0 | 3.31× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,983.0 | 599.0 | 3.31× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,731.2 | 522.9 | 3.31× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,984.0 | 599.0 | 3.31× faster |
| Arguments: index tuple | 8 × 3, float64 | 949.0 | 286.5 | 3.31× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 1,732.5 | 523.0 | 3.31× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,435.0 | 735.0 | 3.31× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,229.0 | 672.7 | 3.31× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 748.4 | 225.8 | 3.31× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 648.8 | 195.7 | 3.32× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 333,755.0 | 100,626.7 | 3.32× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 554.7 | 167.2 | 3.32× faster |
| integer true divide | 3 elements, int64 | 569.5 | 171.6 | 3.32× faster |
| less equal | 1,024 elements | 611.9 | 184.4 | 3.32× faster |
| greater equal | 1,024 elements | 611.1 | 184.1 | 3.32× faster |
| equal | 1,024 elements | 612.6 | 184.5 | 3.32× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 643.0 | 193.5 | 3.32× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 2,015.0 | 605.0 | 3.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 644.5 | 193.4 | 3.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 330,520.8 | 99,111.5 | 3.33× faster |
| less | 1,024 elements | 613.1 | 183.7 | 3.34× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,996.0 | 598.0 | 3.34× faster |
| greater | 1,024 elements | 615.2 | 184.3 | 3.34× faster |
| array equiv | 3 elements | 1,105.7 | 330.7 | 3.34× faster |
| random.rand | 3 elements | 448.0 | 134.0 | 3.34× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,305.3 | 689.5 | 3.34× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,200.0 | 3.34× faster |
| count nonzero | 1,024 elements | 593.0 | 177.2 | 3.35× faster |
| logical or | 1,024 elements | 1,030.5 | 308.0 | 3.35× faster |
| operator.matmul | 1,024 elements | 967.0 | 288.7 | 3.35× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 335,345.0 | 100,120.8 | 3.35× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 465.1 | 138.8 | 3.35× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 24,375.0 | 7,275.0 | 3.35× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 3,098.5 | 924.6 | 3.35× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,011.7 | 600.0 | 3.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,999.2 | 596.1 | 3.35× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 16,100.0 | 4,800.0 | 3.35× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,170.2 | 945.0 | 3.35× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 8,620.4 | 2,567.8 | 3.36× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 8,688.0 | 2,587.0 | 3.36× faster |
| Arguments: reshape copy | 8 × 3, float64 | 739.8 | 220.2 | 3.36× faster |
| 2D vector addition | existing row, tuple as left operand | 465.5 | 138.5 | 3.36× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 3,359,060.0 | 999,440.0 | 3.36× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,034.0 | 605.0 | 3.36× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 3,300.0 | 3.36× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,042.0 | 607.0 | 3.36× faster |
| operator.xor | 3 elements | 282.5 | 84.0 | 3.36× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,001,293.3 | 297,631.2 | 3.36× faster |
| operator.right shift | 3 elements | 283.9 | 84.4 | 3.36× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 3,116.9 | 926.2 | 3.37× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 370,713.3 | 110,142.2 | 3.37× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,050.0 | 1,500.0 | 3.37× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,058,780.0 | 611,460.0 | 3.37× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 115,360.8 | 34,259.8 | 3.37× faster |
| 2D vector subtraction | existing row, tuple as left operand | 467.5 | 138.8 | 3.37× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,499.9 | 4,600.0 | 3.37× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 5,450.7 | 1,616.7 | 3.37× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 24,325.0 | 7,212.5 | 3.37× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,334.8 | 692.2 | 3.37× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 312,584.3 | 92,658.2 | 3.37× faster |
| integer divide | 3 elements, int64 | 579.1 | 171.6 | 3.37× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,620.0 | 1,665.0 | 3.38× faster |
| integer operator.bitwise and | 3 elements, int64 | 284.8 | 84.3 | 3.38× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,150.0 | 3,300.0 | 3.38× faster |
| 3D vector subtraction | existing row, tuple as right operand | 489.0 | 144.7 | 3.38× faster |
| integer operator.bitwise or | 3 elements, int64 | 281.4 | 83.2 | 3.38× faster |
| count nonzero | 16,384 values, packed bool | 788.0 | 233.0 | 3.38× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,030.0 | 600.0 | 3.38× faster |
| cumprod | 1,024 elements | 4,316.2 | 1,275.7 | 3.38× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,889.7 | 1,149.5 | 3.38× faster |
| isclose | 1,024 elements | 10,948.0 | 3,233.5 | 3.39× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,345.7 | 692.2 | 3.39× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 66,998.5 | 19,749.0 | 3.39× faster |
| integer operator.equal | 3 elements, int64 | 286.5 | 84.4 | 3.39× faster |
| trace | 32 × 32 | 758.5 | 223.5 | 3.39× faster |
| diff | 3 elements | 1,348.5 | 397.3 | 3.39× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,322.8 | 684.2 | 3.39× faster |
| repeat | 1,024 elements | 1,775.8 | 522.7 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 687.9 | 202.3 | 3.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,026.6 | 596.1 | 3.40× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,600.0 | 4,000.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 24,012.5 | 7,062.5 | 3.40× faster |
| integer operator.subtract | 3 elements, int64 | 281.6 | 82.8 | 3.40× faster |
| integer operator.not equal | 3 elements, int64 | 287.3 | 84.5 | 3.40× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 24,075.0 | 7,062.5 | 3.41× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 3,038.1 | 890.5 | 3.41× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 487.6 | 142.8 | 3.41× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 675.5 | 197.8 | 3.42× faster |
| random.uniform | 1,024 elements | 4,757.7 | 1,392.7 | 3.42× faster |
| 3D vector addition | existing row, tuple as right operand | 490.4 | 143.5 | 3.42× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 455.3 | 133.1 | 3.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,069.9 | 604.7 | 3.42× faster |
| Output reuse: logical not | 512 × 3, float64 | 789.5 | 230.5 | 3.43× faster |
| vstack | 1,024 elements | 1,976.5 | 577.0 | 3.43× faster |
| integer operator.greater | 3 elements, int64 | 289.5 | 84.4 | 3.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 1,945.7 | 566.4 | 3.44× faster |
| integer operator.greater equal | 3 elements, int64 | 290.0 | 84.4 | 3.44× faster |
| integer operator.multiply | 3 elements, int64 | 287.3 | 83.5 | 3.44× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,150.9 | 624.6 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,200.0 | 1,799.9 | 3.44× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 460.4 | 133.6 | 3.45× faster |
| 3D vector addition | existing row, tuple as left operand | 482.7 | 140.1 | 3.45× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 681.3 | 197.7 | 3.45× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,582.0 | 1,039.3 | 3.45× faster |
| Arguments: searchsorted right | 8 elements | 645.0 | 187.0 | 3.45× faster |
| inner | 1,024 elements | 988.2 | 286.3 | 3.45× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 24,518.9 | 7,098.4 | 3.45× faster |
| integer operator.less | 3 elements, int64 | 288.1 | 83.4 | 3.46× faster |
| diff | 1,024 elements | 1,655.3 | 478.7 | 3.46× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 34,580.5 | 10,000.5 | 3.46× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 369,858.2 | 106,928.2 | 3.46× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,218,780.0 | 1,218,820.0 | 3.46× faster |
| integer operator.add | 3 elements, int64 | 282.4 | 81.5 | 3.46× faster |
| 3D vector subtraction | existing row, tuple as left operand | 487.0 | 140.6 | 3.46× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 710.9 | 205.1 | 3.47× faster |
| Arguments: unique equal nan | 512 elements | 7,890.0 | 2,275.0 | 3.47× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 5,008.3 | 1,441.7 | 3.47× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 185,560.0 | 53,380.0 | 3.48× faster |
| Output reuse: positive | 512 × 3, float64 | 748.8 | 215.2 | 3.48× faster |
| array equal | 3 elements | 964.8 | 277.3 | 3.48× faster |
| squared length | 16,384 values, packed bool | 787.5 | 226.2 | 3.48× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,963.3 | 564.0 | 3.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 3,951.5 | 1,135.0 | 3.48× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,138.3 | 1,475.6 | 3.48× faster |
| integer operator.less equal | 3 elements, int64 | 290.9 | 83.5 | 3.48× faster |
| broadcast arrays | 3 elements | 859.5 | 246.3 | 3.49× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 14,730.0 | 4,220.0 | 3.49× faster |
| logical xor | 1,024 elements | 941.0 | 269.0 | 3.50× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 492.5 | 140.8 | 3.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,890.0 | 540.0 | 3.50× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,123.2 | 1,463.2 | 3.50× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 19,866.7 | 5,666.7 | 3.51× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 370,479.5 | 105,597.5 | 3.51× faster |
| all | 1,024 elements | 1,609.6 | 458.7 | 3.51× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 374,596.0 | 106,645.0 | 3.51× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,490.2 | 424.3 | 3.51× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 68,100.0 | 19,366.7 | 3.52× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 24,800.0 | 7,050.0 | 3.52× faster |
| broadcast arrays | 1,024 elements | 858.0 | 243.7 | 3.52× faster |
| dot | 1,024 elements | 844.4 | 239.8 | 3.52× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 244,920.0 | 69,520.0 | 3.52× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 461.1 | 130.9 | 3.52× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 24,637.5 | 6,987.5 | 3.53× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,823.8 | 1,084.3 | 3.53× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 68,066.7 | 19,300.0 | 3.53× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,162.3 | 329.5 | 3.53× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 2,006.0 | 568.0 | 3.53× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 24,725.0 | 7,000.0 | 3.53× faster |
| coplanar: integer points | 10,000 elements | 66,671.8 | 18,871.0 | 3.53× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,600.1 | 3,000.0 | 3.53× faster |
| rollaxis | 16 × 64 | 538.0 | 152.2 | 3.53× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 478.0 | 135.2 | 3.53× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 24,850.0 | 7,025.0 | 3.54× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 191,100.0 | 54,020.0 | 3.54× faster |
| positive | 1,024 elements | 657.9 | 185.9 | 3.54× faster |
| rollaxis | 1 × 3 | 538.8 | 152.2 | 3.54× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,310.0 | 370.0 | 3.54× faster |
| Output reuse: mean | 512 × 3, float64 | 5,304.8 | 1,497.8 | 3.54× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,215.2 | 907.4 | 3.54× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 189,205.2 | 53,397.2 | 3.54× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,184.2 | 615.8 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 24,219.6 | 6,807.8 | 3.56× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 2,032.0 | 571.1 | 3.56× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 189,847.8 | 53,333.2 | 3.56× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,222.7 | 342.3 | 3.57× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 2,046.5 | 572.7 | 3.57× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 734.4 | 205.5 | 3.57× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,370.0 | 1,222.5 | 3.57× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 631.2 | 176.6 | 3.58× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,374.5 | 1,223.5 | 3.58× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,895.0 | 530.0 | 3.58× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 17,766.7 | 4,966.7 | 3.58× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,010.5 | 560.0 | 3.59× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 36,766.7 | 10,233.3 | 3.59× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 9,350.0 | 2,600.0 | 3.60× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,029.7 | 2,509.8 | 3.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,020.3 | 560.9 | 3.60× faster |
| ravel multi index | 3 elements | 679.5 | 188.5 | 3.60× faster |
| integer operator.matmul | 3 elements, int64 | 494.6 | 137.2 | 3.61× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 3,794.0 | 1,051.0 | 3.61× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 900.0 | 3.61× faster |
| trace | 1 × 3 | 747.5 | 207.0 | 3.61× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 721.5 | 199.7 | 3.61× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 19,866.7 | 5,500.0 | 3.61× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 669.1 | 185.2 | 3.61× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 1,938.5 | 536.3 | 3.61× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,116.4 | 2,521.1 | 3.62× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,179.7 | 879.2 | 3.62× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,933.3 | 810.5 | 3.62× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 3,808.0 | 1,051.5 | 3.62× faster |
| vstack | 3 elements | 1,370.0 | 378.2 | 3.62× faster |
| logical not | 1,024 elements | 693.8 | 191.4 | 3.63× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 224,205.0 | 61,843.3 | 3.63× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,750.5 | 1,034.0 | 3.63× faster |
| Output reuse: minimum | 8 × 3, float64 | 377.2 | 104.0 | 3.63× faster |
| divmod | 3 elements | 602.7 | 166.2 | 3.63× faster |
| Output reuse: maximum | 8 × 3, float64 | 375.5 | 103.5 | 3.63× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,551.0 | 978.5 | 3.63× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,960.0 | 540.0 | 3.63× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 635.5 | 175.0 | 3.63× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,943.9 | 810.5 | 3.63× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 244,760.0 | 67,340.0 | 3.63× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 224,929.0 | 61,879.7 | 3.63× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 659.4 | 181.2 | 3.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,058.2 | 565.6 | 3.64× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 194,560.0 | 53,440.0 | 3.64× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 3,812.0 | 1,047.0 | 3.64× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,374.3 | 377.3 | 3.64× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 369,556.5 | 101,465.5 | 3.64× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 671.9 | 184.4 | 3.64× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,836.3 | 1,052.3 | 3.65× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,188,140.0 | 874,200.0 | 3.65× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 849.9 | 3.65× faster |
| Output reuse: prod | 512 × 3, float64 | 3,810.2 | 1,044.2 | 3.65× faster |
| identity | 32 × 32 | 1,397.5 | 383.0 | 3.65× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,529.7 | 692.2 | 3.65× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,919.0 | 1,072.3 | 3.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,067.6 | 565.6 | 3.66× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 12,268.7 | 3,356.2 | 3.66× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 486.3 | 132.9 | 3.66× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,852.7 | 1,052.3 | 3.66× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,856.6 | 1,053.1 | 3.66× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,827.3 | 54,826.8 | 3.66× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,748,440.0 | 477,060.0 | 3.67× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,396.8 | 926.8 | 3.67× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,483.1 | 404.6 | 3.67× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 3,842.0 | 1,048.0 | 3.67× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,298.7 | 54,631.0 | 3.67× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,448.4 | 667.6 | 3.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 642.2 | 175.0 | 3.67× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 232,740.0 | 63,400.0 | 3.67× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 368,057.0 | 100,250.5 | 3.67× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 201,322.3 | 54,809.2 | 3.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 660.2 | 179.7 | 3.67× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,592.7 | 977.5 | 3.68× faster |
| Array protocol: iter | 3 int64 elements | 397.3 | 108.1 | 3.68× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 17,766.7 | 4,833.3 | 3.68× faster |
| Column-major output: logical or | 99 × 331, float64, transposed | 25,488.2 | 6,933.4 | 3.68× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 201,118.7 | 54,688.7 | 3.68× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 630.9 | 171.5 | 3.68× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 555.1 | 150.8 | 3.68× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 12,254.5 | 3,327.7 | 3.68× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,529.7 | 686.7 | 3.68× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,327.0 | 902.3 | 3.69× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,700.1 | 2,900.0 | 3.69× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,554.3 | 963.2 | 3.69× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 9,350.0 | 2,533.3 | 3.69× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 2,000.5 | 541.5 | 3.69× faster |
| ix | 1,024 elements | 1,551.2 | 419.7 | 3.70× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 204,959.0 | 55,446.5 | 3.70× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 370,807.3 | 100,290.5 | 3.70× faster |
| Arguments: astype dtype | 512 × 3, float64 | 925.0 | 250.0 | 3.70× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 651.2 | 175.8 | 3.70× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,731.3 | 466.7 | 3.71× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,239.3 | 334.0 | 3.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,314.5 | 892.6 | 3.71× faster |
| array equiv | 1,024 elements | 1,546.0 | 415.8 | 3.72× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,146,220.0 | 845,620.0 | 3.72× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,041.0 | 1,354.8 | 3.72× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,197.5 | 859.0 | 3.72× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 551.2 | 148.0 | 3.72× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 625.4 | 168.0 | 3.72× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,107.4 | 565.6 | 3.73× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 669.5 | 179.7 | 3.73× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,487,020.0 | 1,202,360.0 | 3.73× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 9,845.0 | 2,637.8 | 3.73× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,201.0 | 857.2 | 3.73× faster |
| Arguments: take clip | 8 × 3, float64 | 715.5 | 191.5 | 3.74× faster |
| Output reuse: logical or | 99 × 331, float64, column-major input and output | 25,494.3 | 6,820.3 | 3.74× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 13,079.8 | 3,497.3 | 3.74× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,200.0 | 854.8 | 3.74× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 555.9 | 148.4 | 3.74× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,900.0 | 773.7 | 3.75× faster |
| Arguments: full array fill | 512 × 3, float64 | 1,950.0 | 520.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 36,633.3 | 9,766.7 | 3.75× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,183.5 | 1,648.5 | 3.75× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,109,080.0 | 828,840.0 | 3.75× faster |
| array equal | 1,024 elements | 1,365.5 | 363.7 | 3.75× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,211.0 | 855.0 | 3.76× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 553.9 | 147.3 | 3.76× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,107.4 | 560.2 | 3.76× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,622.3 | 696.5 | 3.77× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 559.4 | 148.4 | 3.77× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,082.8 | 552.3 | 3.77× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 625.4 | 165.6 | 3.78× faster |
| argsort | 64 × 64, bool, strided axis 0 | 30,182.2 | 7,992.5 | 3.78× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,004.8 | 530.2 | 3.78× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,382.0 | 894.5 | 3.78× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,115.6 | 559.4 | 3.78× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 1,942.5 | 513.5 | 3.78× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,763.5 | 994.0 | 3.79× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,559.0 | 939.5 | 3.79× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,268,380.0 | 598,680.0 | 3.79× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,742.7 | 987.8 | 3.79× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,580.2 | 944.0 | 3.79× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,712.7 | 978.7 | 3.79× faster |
| Output reuse: round | 512 × 3, float64 | 826.5 | 217.5 | 3.80× faster |
| flatnonzero | 3 elements | 767.8 | 201.7 | 3.81× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 998,340.0 | 262,340.0 | 3.81× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 559.4 | 146.9 | 3.81× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,302.8 | 342.0 | 3.81× faster |
| Arguments: index range | 512 × 3, float64 | 17,145.0 | 4,500.0 | 3.81× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 5,016.7 | 1,316.7 | 3.81× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,730.5 | 978.3 | 3.81× faster |
| cross | 1,024 × 3 | 16,825.5 | 4,410.5 | 3.81× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 2,212.1 | 579.7 | 3.82× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,191.5 | 836.2 | 3.82× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 633.6 | 166.0 | 3.82× faster |
| squared length | 1,024 elements | 878.1 | 230.0 | 3.82× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 1,959.0 | 513.0 | 3.82× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 4,847.4 | 1,268.4 | 3.82× faster |
| distance | 1,024 elements | 1,870.6 | 488.9 | 3.83× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 423,292.5 | 110,520.5 | 3.83× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 111,705.0 | 29,151.0 | 3.83× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,938.6 | 766.7 | 3.83× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 4,843.9 | 1,263.2 | 3.83× faster |
| Arguments: full dtype | 8 × 3, int64 | 663.5 | 173.0 | 3.84× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,756.8 | 979.2 | 3.84× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 111,451.0 | 29,046.5 | 3.84× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 680.5 | 177.3 | 3.84× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,432.8 | 893.7 | 3.84× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 198.4 | 51.6 | 3.85× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 204.7 | 53.1 | 3.85× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,742.5 | 971.3 | 3.85× faster |
| squared length | 128 values, stepped bool | 254.5 | 66.0 | 3.86× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 382,160.5 | 99,056.5 | 3.86× faster |
| ix | 3 elements | 1,549.2 | 401.2 | 3.86× faster |
| Output reuse: equal | 8 × 3, float64 | 383.5 | 99.2 | 3.86× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,548.0 | 2,470.7 | 3.86× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 7,250.0 | 1,875.0 | 3.87× faster |
| interp.unordered | 3 elements | 686.7 | 177.5 | 3.87× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,565.7 | 404.0 | 3.88× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,278.8 | 1,362.0 | 3.88× faster |
| argmax | 1,024 elements | 1,212.2 | 312.5 | 3.88× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,807.0 | 722.8 | 3.88× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,248.5 | 836.0 | 3.89× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,220.5 | 828.7 | 3.89× faster |
| Array protocol: iter | 1,024 int64 elements | 19,366.0 | 4,976.8 | 3.89× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 23,143.0 | 5,944.5 | 3.89× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,752.3 | 963.8 | 3.89× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,392.5 | 1,128.0 | 3.89× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,192.2 | 819.5 | 3.90× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 1,715.0 | 440.0 | 3.90× faster |
| identity | 2 × 2 | 1,079.8 | 277.0 | 3.90× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,812.3 | 721.1 | 3.90× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 238,453.7 | 61,090.3 | 3.90× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 637.5 | 163.3 | 3.90× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 75,716.5 | 19,379.5 | 3.91× faster |
| Output reuse: not equal | 8 × 3, float64 | 383.0 | 98.0 | 3.91× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,733.8 | 1,467.0 | 3.91× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 201.6 | 51.6 | 3.91× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 201.6 | 51.6 | 3.91× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 638.3 | 163.3 | 3.91× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,189.8 | 304.2 | 3.91× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 2,940.2 | 751.8 | 3.91× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 2,666.7 | 680.7 | 3.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,356.3 | 856.2 | 3.92× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,880.0 | 5,070.2 | 3.92× faster |
| vecdot | 3 elements | 497.5 | 126.8 | 3.93× faster |
| Output reuse: greater equal | 8 × 3, float64 | 381.7 | 97.0 | 3.94× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 7,237.5 | 1,837.5 | 3.94× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 203.1 | 51.6 | 3.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,278.5 | 830.5 | 3.95× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,093.0 | 783.2 | 3.95× faster |
| Output reuse: less equal | 8 × 3, float64 | 383.3 | 97.0 | 3.95× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,727.0 | 437.0 | 3.95× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,213.8 | 812.5 | 3.96× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 910.0 | 230.0 | 3.96× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 92,666.7 | 23,400.0 | 3.96× faster |
| Arguments: randint dtype | 512 Boolean elements | 3,170.0 | 800.0 | 3.96× faster |
| integer operator.true divide | 3 elements, int64 | 582.4 | 147.0 | 3.96× faster |
| Output reuse: less | 8 × 3, float64 | 384.5 | 97.0 | 3.96× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,719.1 | 2,451.6 | 3.96× faster |
| where | 3 elements | 525.7 | 132.5 | 3.97× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,101.5 | 781.5 | 3.97× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 933,940.0 | 235,220.0 | 3.97× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 1,736.0 | 437.0 | 3.97× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 6,775.0 | 1,705.0 | 3.97× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 884.0 | 222.0 | 3.98× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 703.9 | 176.6 | 3.99× faster |
| Output reuse: greater | 8 × 3, float64 | 387.0 | 97.0 | 3.99× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,787.5 | 698.4 | 3.99× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 255,100.0 | 63,820.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,199.9 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 200.0 | 50.0 | 4.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,146.9 | 786.7 | 4.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 600.0 | 4.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 200.0 | 4.00× faster |
| in-place add | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place subtract | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise and | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise xor | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 399.9 | 4.00× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,749.0 | 437.0 | 4.00× faster |
| interp | 3 elements | 672.5 | 168.0 | 4.00× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,201.7 | 798.5 | 4.01× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,805.5 | 699.2 | 4.01× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 33,433.3 | 8,300.0 | 4.03× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 258,480.0 | 64,160.0 | 4.03× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 493,040.0 | 122,320.0 | 4.03× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,651.5 | 1,647.7 | 4.04× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,975.0 | 489.0 | 4.04× faster |
| interp.unordered | 1,024 elements | 41,616.0 | 10,290.5 | 4.04× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 4,194.5 | 1,036.5 | 4.05× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,324.8 | 821.3 | 4.05× faster |
| Arguments: full like array fill | 512 × 3, float64 | 2,065.0 | 510.0 | 4.05× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,976.0 | 488.0 | 4.05× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 705.5 | 174.2 | 4.05× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,969.0 | 486.0 | 4.05× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 200,601.5 | 49,502.3 | 4.05× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 774.3 | 191.0 | 4.05× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 777.0 | 191.3 | 4.06× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 1,975.0 | 486.0 | 4.06× faster |
| searchsorted | 3 elements | 616.7 | 151.7 | 4.06× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 39,964.0 | 9,808.5 | 4.07× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 2,026.0 | 497.0 | 4.08× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,200.0 | 4.08× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 36,674.7 | 8,973.8 | 4.09× faster |
| Arguments: full like dtype | 8 × 3, int64 | 838.0 | 205.0 | 4.09× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 2,026.0 | 495.0 | 4.09× faster |
| Array protocol: repr | 1,024 int64 elements | 15,981.0 | 3,903.1 | 4.09× faster |
| full like | 3 elements | 696.5 | 170.0 | 4.10× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 2,029.0 | 495.0 | 4.10× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,600.0 | 390.0 | 4.10× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 2,845.5 | 693.5 | 4.10× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 201,316.8 | 49,060.2 | 4.10× faster |
| Arguments: take wrap | 8 × 3, float64 | 742.3 | 180.7 | 4.11× faster |
| full | 3 elements | 541.8 | 131.7 | 4.11× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,267,460.0 | 794,040.0 | 4.11× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 715.6 | 173.8 | 4.12× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 17,166.7 | 4,166.7 | 4.12× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,221.0 | 296.2 | 4.12× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,331.3 | 565.6 | 4.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,268.7 | 793.0 | 4.12× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 2,014.0 | 488.0 | 4.13× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 24,462.5 | 5,925.0 | 4.13× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,255.1 | 788.3 | 4.13× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 937,960.0 | 226,760.0 | 4.14× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 24,462.5 | 5,912.5 | 4.14× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 24,212.5 | 5,850.0 | 4.14× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 2,033.0 | 491.0 | 4.14× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,050.0 | 495.0 | 4.14× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 2,874.5 | 693.0 | 4.15× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 96,100.0 | 23,166.6 | 4.15× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 24,275.0 | 5,850.0 | 4.15× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 60,350.5 | 14,538.3 | 4.15× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 485,900.0 | 117,040.0 | 4.15× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 3,015.8 | 726.3 | 4.15× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 2,026.0 | 487.0 | 4.16× faster |
| around | 1,024 elements | 892.5 | 214.5 | 4.16× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 2,499.9 | 600.0 | 4.17× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 600.0 | 4.17× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,535.8 | 368.5 | 4.17× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,342.6 | 561.7 | 4.17× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 40,823.0 | 9,776.7 | 4.18× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,034.0 | 487.0 | 4.18× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 3,035.1 | 726.3 | 4.18× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 33,466.6 | 8,000.0 | 4.18× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 9,066.7 | 2,166.7 | 4.18× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 823,735.0 | 196,732.5 | 4.19× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 570.5 | 136.3 | 4.19× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,797.3 | 42,687.5 | 4.19× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,340.2 | 558.6 | 4.19× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 50,030.7 | 11,939.5 | 4.19× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 469,233.3 | 111,966.7 | 4.19× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 2,670.2 | 636.8 | 4.19× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,619.0 | 42,585.3 | 4.19× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 17,200.0 | 4,100.0 | 4.20× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,729.5 | 888.8 | 4.20× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 7,923.8 | 1,885.7 | 4.20× faster |
| rad2deg | 1,024 elements | 1,215.6 | 289.2 | 4.20× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,486.0 | 42,437.3 | 4.21× faster |
| logical and: int64 / int scalar first | 576 elements | 1,214.0 | 288.5 | 4.21× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.2 | 782.0 | 4.21× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,112.5 | 739.3 | 4.21× faster |
| stack | 1,024 elements | 1,963.2 | 466.2 | 4.21× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,108.7 | 735.7 | 4.23× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 845.3 | 200.0 | 4.23× faster |
| repeat | 3 elements | 604.5 | 143.0 | 4.23× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,304.3 | 781.3 | 4.23× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,060.0 | 487.0 | 4.23× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,400.4 | 566.8 | 4.24× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 456,236.0 | 107,704.8 | 4.24× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,747.5 | 884.0 | 4.24× faster |
| cumsum | 1,024 elements | 4,314.0 | 1,017.5 | 4.24× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 9,050.0 | 2,133.3 | 4.24× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 2,003.0 | 472.0 | 4.24× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,769.5 | 888.3 | 4.24× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,707.4 | 873.4 | 4.24× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,120.0 | 735.0 | 4.24× faster |
| Output reuse: argmin | 8 × 3, float64 | 620.0 | 146.0 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,289.1 | 303.1 | 4.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,398.4 | 798.4 | 4.26× faster |
| degrees | 1,024 elements | 1,230.9 | 289.1 | 4.26× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 37,800.0 | 8,866.7 | 4.26× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,753.0 | 880.3 | 4.26× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 714.1 | 167.2 | 4.27× faster |
| hypot | 1,024 elements | 3,055.8 | 715.4 | 4.27× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 714.8 | 167.2 | 4.28× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 8,004.8 | 1,871.4 | 4.28× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,740.6 | 874.2 | 4.28× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,100.2 | 724.5 | 4.28× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 349.9 | 4.29× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,403.5 | 793.0 | 4.29× faster |
| Arguments: ones like shape | 8 × 3, float64 | 865.3 | 201.5 | 4.29× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,718.8 | 400.0 | 4.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,558.8 | 828.0 | 4.30× faster |
| Arguments: full like shape | 8 × 3, float64 | 867.7 | 201.8 | 4.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,562.2 | 827.5 | 4.30× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 485.5 | 112.7 | 4.31× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 749.2 | 173.5 | 4.32× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 1,938.0 | 448.0 | 4.33× faster |
| meshgrid | two 32-element vectors | 7,223.7 | 1,669.5 | 4.33× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,221.0 | 975.3 | 4.33× faster |
| stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 266,733.3 | 61,500.0 | 4.34× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,223.0 | 972.5 | 4.34× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 1,716.0 | 395.0 | 4.34× faster |
| Arguments: bincount minlength | 512 elements | 1,000.0 | 230.0 | 4.35× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,270.0 | 291.2 | 4.36× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,710.0 | 1,080.0 | 4.36× faster |
| logical and: int64 / int scalar | 576 elements | 1,253.3 | 287.2 | 4.36× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,124.2 | 715.8 | 4.37× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,198.0 | 732.3 | 4.37× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,610.5 | 368.7 | 4.37× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,472.3 | 336.9 | 4.37× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,198.5 | 731.0 | 4.38× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,932.8 | 440.8 | 4.39× faster |
| vecdot | 1,024 elements | 935.0 | 213.0 | 4.39× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 199,918.7 | 45,525.0 | 4.39× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 71,712.0 | 16,316.5 | 4.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 672.7 | 152.7 | 4.40× faster |
| integer true divide | 1,024 elements, int64 | 1,725.7 | 391.7 | 4.41× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 202,978.8 | 46,061.7 | 4.41× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 203,447.2 | 46,143.3 | 4.41× faster |
| Arguments: index range | 8 × 3, float64 | 1,269.3 | 287.5 | 4.41× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| Output reuse: argmax | 8 × 3, float64 | 627.3 | 142.0 | 4.42× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 5,145.5 | 1,163.6 | 4.42× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,766.0 | 399.0 | 4.43× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,628.1 | 593.7 | 4.43× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,114.2 | 703.3 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| integer divide | 1,024 elements, int64 | 1,736.8 | 392.1 | 4.43× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,562.8 | 804.0 | 4.43× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,222.3 | 952.5 | 4.43× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,768.0 | 849.5 | 4.44× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 201,093.5 | 45,287.2 | 4.44× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,243.3 | 954.7 | 4.44× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 1,099,320.0 | 247,160.0 | 4.45× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 1,755.0 | 394.0 | 4.45× faster |
| operator.matmul | 3 elements | 526.7 | 118.3 | 4.45× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,809.0 | 855.0 | 4.45× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,499.2 | 560.9 | 4.46× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 5,145.5 | 1,154.5 | 4.46× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,653.1 | 594.1 | 4.47× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,765.5 | 395.3 | 4.47× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,744.0 | 390.0 | 4.47× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,751.0 | 391.0 | 4.48× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 3,028.6 | 676.2 | 4.48× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 3,028.6 | 676.2 | 4.48× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,425.0 | 541.4 | 4.48× faster |
| stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 249,800.0 | 55,766.7 | 4.48× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,619.7 | 1,031.0 | 4.48× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,659.4 | 593.4 | 4.48× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 103,073.8 | 22,974.0 | 4.49× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 103,139.5 | 22,986.0 | 4.49× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,750.0 | 390.0 | 4.49× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,769.3 | 394.2 | 4.49× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 102,580.2 | 22,841.5 | 4.49× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 102,532.7 | 22,823.5 | 4.49× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,581.2 | 796.2 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,699.9 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,510.0 | 780.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 599.9 | 4.50× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,785.0 | 396.5 | 4.50× faster |
| broadcast shapes | 3 elements | 855.5 | 190.0 | 4.50× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,578.7 | 794.5 | 4.50× faster |
| Arguments: ones dtype | 8 × 3, int64 | 660.3 | 146.5 | 4.51× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 77,854.0 | 17,270.5 | 4.51× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 37,269.0 | 8,264.5 | 4.51× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 44,316.0 | 9,826.0 | 4.51× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,762.5 | 612.5 | 4.51× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,573.8 | 792.0 | 4.51× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,670.0 | 370.0 | 4.51× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,783.3 | 616.7 | 4.51× faster |
| round | 1,024 elements | 840.4 | 185.9 | 4.52× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 102,974.5 | 22,758.3 | 4.52× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,722.5 | 380.2 | 4.53× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 476.0 | 105.0 | 4.53× faster |
| broadcast shapes | 1,024 elements | 858.8 | 189.3 | 4.54× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,676.0 | 1,030.0 | 4.54× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 102,391.3 | 22,553.5 | 4.54× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 268,697.0 | 59,149.7 | 4.54× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,415.0 | 1,190.0 | 4.55× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 479.0 | 105.3 | 4.55× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,544.1 | 557.8 | 4.56× faster |
| Array method: mean | 1,024 elements | 1,635.5 | 358.2 | 4.57× faster |
| Output reuse: hypot | 8 × 3, float64 | 436.0 | 95.5 | 4.57× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,741.7 | 381.3 | 4.57× faster |
| stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 256,466.7 | 56,133.3 | 4.57× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.6 | 565.2 | 4.57× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,199.9 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| take | 3 elements | 653.8 | 143.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 349.9 | 4.57× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,544.1 | 556.3 | 4.57× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 783,466.7 | 171,033.4 | 4.58× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,848.0 | 2,800.5 | 4.59× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 44,016.2 | 9,593.8 | 4.59× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 40,240.0 | 8,768.5 | 4.59× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 1,227,700.0 | 267,020.0 | 4.60× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 2,003.0 | 435.0 | 4.60× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,176.5 | 689.8 | 4.61× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,523.0 | 330.5 | 4.61× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 18,412.5 | 3,994.0 | 4.61× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,218.6 | 263.9 | 4.62× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,173.3 | 687.0 | 4.62× faster |
| stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 258,733.3 | 56,000.0 | 4.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 19,562.5 | 4,225.0 | 4.63× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,510.0 | 1,190.0 | 4.63× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,186.5 | 688.0 | 4.63× faster |
| inner | 3 elements | 541.5 | 116.5 | 4.65× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,414.5 | 303.9 | 4.65× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,232.0 | 263.9 | 4.67× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 19,737.5 | 4,225.0 | 4.67× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 2,005.0 | 429.0 | 4.67× faster |
| stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 240,433.3 | 51,400.0 | 4.68× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,093.2 | 661.2 | 4.68× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,184.7 | 679.5 | 4.69× faster |
| moveaxis | 16 × 64 | 1,731.7 | 365.8 | 4.73× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 446.5 | 94.3 | 4.74× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 296.1 | 62.5 | 4.74× faster |
| Array method: any | 1,024 elements | 1,268.0 | 267.5 | 4.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,418.4 | 720.7 | 4.74× faster |
| Array protocol: contains | 1,024 int64 elements | 1,230.7 | 259.3 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 400.0 | 4.75× faster |
| moveaxis | 1 × 3 | 1,717.5 | 361.3 | 4.75× faster |
| argmin | 3 elements | 693.3 | 145.7 | 4.76× faster |
| hstack | 1,024 elements | 1,546.3 | 324.9 | 4.76× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,529,820.0 | 321,360.0 | 4.76× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,893.2 | 606.5 | 4.77× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 298.4 | 62.5 | 4.77× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 398,350.3 | 83,406.8 | 4.78× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 900.0 | 4.78× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,300.0 | 899.9 | 4.78× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,288,140.0 | 478,740.0 | 4.78× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,638.3 | 551.6 | 4.78× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,234.8 | 466.8 | 4.79× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,756.5 | 366.8 | 4.79× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 1,747.0 | 364.5 | 4.79× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,870.0 | 390.0 | 4.79× faster |
| stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 242,233.3 | 50,466.7 | 4.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 1,748.5 | 364.0 | 4.80× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 271,266.7 | 56,466.7 | 4.80× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 306,100.0 | 63,680.0 | 4.81× faster |
| ravel multi index | 1,024 elements | 3,721.5 | 773.3 | 4.81× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 448.0 | 93.0 | 4.82× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 754.7 | 156.6 | 4.82× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 293.7 | 60.9 | 4.82× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 102,679.7 | 21,292.0 | 4.82× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,507.0 | 727.0 | 4.82× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,501.0 | 725.7 | 4.82× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,663.2 | 344.8 | 4.82× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 23,887.5 | 4,950.0 | 4.83× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 438,940.0 | 90,880.0 | 4.83× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,406.8 | 291.3 | 4.83× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,122.8 | 1,059.6 | 4.83× faster |
| argmax | 3 elements | 691.5 | 143.0 | 4.84× faster |
| ptp | 1,024 elements | 1,766.5 | 364.8 | 4.84× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 450.5 | 92.8 | 4.86× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 349.9 | 4.86× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,880.0 | 5,735.0 | 4.86× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 24,250.0 | 4,987.5 | 4.86× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 10,339.5 | 2,126.5 | 4.86× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,136.8 | 1,056.1 | 4.86× faster |
| Array method: sum | 3 elements | 406.5 | 83.5 | 4.87× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 16,454.8 | 3,378.8 | 4.87× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 23,687.5 | 4,862.5 | 4.87× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 23,687.5 | 4,862.5 | 4.87× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,117.8 | 640.0 | 4.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,400.0 | 900.0 | 4.89× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 56,633.3 | 11,566.7 | 4.90× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 3,834,560.0 | 782,860.0 | 4.90× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,300.0 | 6,390.0 | 4.90× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 460,880.0 | 94,080.0 | 4.90× faster |
| Output reuse: right shift | 8 × 3, int64 | 446.2 | 91.0 | 4.90× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 271,100.0 | 55,266.7 | 4.91× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,487.7 | 303.1 | 4.91× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,269.9 | 258.6 | 4.91× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,551.2 | 518.7 | 4.92× faster |
| stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 271,833.3 | 55,166.7 | 4.93× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 56,766.7 | 11,500.0 | 4.94× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 984.4 | 199.2 | 4.94× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,571.5 | 520.0 | 4.95× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 102,633.3 | 20,736.2 | 4.95× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 1,031,560.0 | 208,120.0 | 4.96× faster |
| argsort | 3 elements, non-monotonic | 814.8 | 164.0 | 4.97× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,590.0 | 320.0 | 4.97× faster |
| stack | 3 elements | 1,385.1 | 278.7 | 4.97× faster |
| 2D vector cross product | pre-existing rows | 349.9 | 70.3 | 4.98× faster |
| Output reuse: left shift | 8 × 3, int64 | 449.5 | 90.3 | 4.98× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,510.0 | 6,320.0 | 4.99× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 187,789.8 | 37,618.3 | 4.99× faster |
| broadcast to | 3 elements | 1,532.8 | 307.0 | 4.99× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 188,058.3 | 37,645.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| indices | 32 × 32 | 2,412.0 | 482.3 | 5.00× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 202,498.0 | 40,279.5 | 5.03× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 201,815.8 | 40,140.3 | 5.03× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,225.0 | 5,010.0 | 5.03× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 4,218,720.0 | 836,480.0 | 5.04× faster |
| Arguments: fromiter count | 512 Python integers | 7,320.0 | 1,450.0 | 5.05× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 203,283.3 | 40,217.7 | 5.05× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,007.0 | 199.2 | 5.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,562.5 | 704.7 | 5.06× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 164,226.5 | 32,479.5 | 5.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,445.7 | 681.3 | 5.06× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 203,167.7 | 40,159.5 | 5.06× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,265.0 | 4,990.0 | 5.06× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 4,994.7 | 986.0 | 5.07× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,625.0 | 5,650.0 | 5.07× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 406.7 | 80.3 | 5.07× faster |
| broadcast to | 1,024 elements | 1,541.5 | 304.0 | 5.07× faster |
| around | 3 elements | 698.8 | 137.5 | 5.08× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,308.2 | 257.4 | 5.08× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 201,041.7 | 39,510.3 | 5.09× faster |
| take | 1,024 elements | 2,457.0 | 482.5 | 5.09× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 136,600.0 | 26,766.7 | 5.10× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 233,659.8 | 45,756.0 | 5.11× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 201,404.5 | 39,405.5 | 5.11× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,551.3 | 693.3 | 5.12× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 233,781.5 | 45,496.0 | 5.14× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 234,841.0 | 45,698.5 | 5.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,405.5 | 273.4 | 5.14× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,124.6 | 996.5 | 5.14× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,532.5 | 686.0 | 5.15× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 234,726.3 | 45,581.0 | 5.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,868.8 | 557.0 | 5.15× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,283.6 | 249.2 | 5.15× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 6,395.0 | 1,241.5 | 5.15× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 6,390.0 | 1,238.5 | 5.16× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,278.9 | 247.7 | 5.16× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,099.9 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,330.0 | 450.0 | 5.18× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 5,007.0 | 966.7 | 5.18× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,421.9 | 274.2 | 5.19× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 4,991.2 | 961.4 | 5.19× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 135,666.7 | 26,100.0 | 5.20× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,199.9 | 1,000.0 | 5.20× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 3,793,080.0 | 729,320.0 | 5.20× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 188,997.0 | 36,308.7 | 5.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,459.4 | 664.5 | 5.21× faster |
| sum | 1,024 elements | 1,117.9 | 214.6 | 5.21× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 1,988.0 | 381.0 | 5.22× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,890.0 | 4,960.0 | 5.22× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 1,028,620.0 | 196,860.0 | 5.23× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 17,766.7 | 3,400.0 | 5.23× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 201,776.0 | 38,609.8 | 5.23× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 189,438.0 | 36,245.3 | 5.23× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 19,866.7 | 3,800.0 | 5.23× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 206,174.0 | 39,372.5 | 5.24× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 202,093.5 | 38,592.0 | 5.24× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,357.8 | 1,021.9 | 5.24× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,362.9 | 1,022.7 | 5.24× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,489.5 | 284.0 | 5.24× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,970.0 | 4,950.0 | 5.25× faster |
| amax | 1,024 elements | 995.0 | 189.6 | 5.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 400.0 | 5.25× faster |
| array | 1,024 elements | 20,988.0 | 3,997.4 | 5.25× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,495.3 | 284.5 | 5.26× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 15,934.7 | 3,030.7 | 5.26× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 6,933.0 | 1,318.5 | 5.26× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,025.0 | 575.0 | 5.26× faster |
| zeros like: dtype=bool | 8 elements | 790.0 | 150.0 | 5.27× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 17,733.4 | 3,366.7 | 5.27× faster |
| nonzero | 1,024 elements | 2,993.5 | 568.2 | 5.27× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 19,866.7 | 3,766.7 | 5.27× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 481,400.0 | 91,260.0 | 5.28× faster |
| zeros like: dtype=float | 512 elements | 950.0 | 180.0 | 5.28× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,600.0 | 1,060.0 | 5.28× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,698.4 | 2,592.2 | 5.28× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,698.4 | 2,591.8 | 5.29× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 879.7 | 166.4 | 5.29× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 208,155.3 | 39,351.0 | 5.29× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,016.0 | 381.0 | 5.29× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 9,350.0 | 1,766.7 | 5.29× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,635.0 | 5,030.0 | 5.30× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 6,559.5 | 1,238.0 | 5.30× faster |
| fromiter | 1,024 elements | 14,016.0 | 2,643.5 | 5.30× faster |
| amin | 1,024 elements | 998.2 | 188.3 | 5.30× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,184.5 | 1,159.5 | 5.33× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 68,100.0 | 12,766.6 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.33× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,840.2 | 2,593.7 | 5.34× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 2,029.0 | 380.0 | 5.34× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 36,666.7 | 6,866.6 | 5.34× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,836.3 | 2,589.1 | 5.34× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,840.0 | 5,020.0 | 5.35× faster |
| zeros like | 1,024 elements | 904.1 | 169.0 | 5.35× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 6,604.0 | 1,234.5 | 5.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,352.0 | 252.5 | 5.35× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 4,898.2 | 914.0 | 5.36× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 68,066.6 | 12,700.0 | 5.36× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,128,500.0 | 956,440.0 | 5.36× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 2,042.0 | 380.0 | 5.37× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 4,903.5 | 912.3 | 5.37× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,747.3 | 2,556.3 | 5.38× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 207,953.3 | 38,667.7 | 5.38× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 284,820.0 | 52,960.0 | 5.38× faster |
| flatnonzero | 1,024 elements | 3,367.5 | 625.5 | 5.38× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 9,333.3 | 1,733.3 | 5.38× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 892.2 | 165.6 | 5.39× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,133.5 | 1,137.2 | 5.39× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 971,680.0 | 179,960.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,863.5 | 344.3 | 5.41× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 207,639.0 | 38,355.7 | 5.41× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,082.8 | 568.0 | 5.43× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,094.3 | 569.7 | 5.43× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 4,993.0 | 919.3 | 5.43× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,105.0 | 4,980.0 | 5.44× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,042.2 | 557.8 | 5.45× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,098.0 | 568.0 | 5.45× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 525,605.3 | 96,346.0 | 5.46× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,098.0 | 567.5 | 5.46× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,008.2 | 2,560.5 | 5.47× faster |
| argwhere | 1,024 elements | 4,036.6 | 737.6 | 5.47× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,240.0 | 4,970.0 | 5.48× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 4,975.4 | 907.0 | 5.49× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 4,880.7 | 889.5 | 5.49× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 922.3 | 168.0 | 5.49× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 10,966.3 | 1,994.8 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 400.0 | 5.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 400.0 | 5.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 550.0 | 100.0 | 5.50× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 220,477.8 | 40,080.2 | 5.50× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 4,893.0 | 889.5 | 5.50× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,511,220.0 | 637,920.0 | 5.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 920.7 | 167.2 | 5.51× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,771.8 | 1,229.3 | 5.51× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 10,205.0 | 1,850.0 | 5.52× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 2,004.0 | 363.0 | 5.52× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,627.2 | 294.5 | 5.53× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 2,006.0 | 363.0 | 5.53× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 220,688.7 | 39,918.0 | 5.53× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,140.2 | 1,110.5 | 5.53× faster |
| interp | 1,024 elements | 4,831.8 | 872.3 | 5.54× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,931.7 | 1,789.2 | 5.55× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,135.5 | 564.1 | 5.56× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,725.0 | 310.0 | 5.56× faster |
| Output reuse: stack | 8 × 3, float64 | 1,601.7 | 287.8 | 5.57× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 221,826.5 | 39,808.0 | 5.57× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 221,595.2 | 39,683.0 | 5.58× faster |
| zeros like: dtype=int | 512 elements | 950.0 | 170.0 | 5.59× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,930.5 | 33,602.7 | 5.59× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 888,020.0 | 158,740.0 | 5.59× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,559.0 | 33,521.8 | 5.60× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 250.0 | 5.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 250.0 | 5.60× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,385.2 | 2,562.9 | 5.61× faster |
| Output reuse: amax | 8 × 3, float64 | 1,243.8 | 221.5 | 5.62× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,338.7 | 2,551.2 | 5.62× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,355.5 | 2,553.1 | 5.62× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,350.8 | 2,552.0 | 5.62× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,250.0 | 400.0 | 5.62× faster |
| expand dims | 3 elements | 1,059.5 | 188.2 | 5.63× faster |
| fabs | 1,024 elements | 1,569.5 | 278.0 | 5.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,195.3 | 565.6 | 5.65× faster |
| Arguments: split axis | 8 × 3, float64 | 3,816.5 | 675.5 | 5.65× faster |
| expand dims | 1,024 elements | 1,062.5 | 188.0 | 5.65× faster |
| Arguments: split axis | 512 × 3, float64 | 3,900.0 | 690.0 | 5.65× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 966,933.3 | 171,033.4 | 5.65× faster |
| Output reuse: var | 512 × 3, float64 | 13,415.7 | 2,371.5 | 5.66× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 301,633.3 | 53,233.4 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,699.9 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 900.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 900.0 | 5.67× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 3,060,420.0 | 539,940.0 | 5.67× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,838.7 | 1,204.5 | 5.68× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,356.6 | 589.8 | 5.69× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,281.3 | 2,507.0 | 5.70× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,502,960.0 | 962,400.0 | 5.72× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,485.3 | 783.7 | 5.72× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,155.5 | 1,073.0 | 5.74× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 4,842.1 | 843.9 | 5.74× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 297,133.3 | 51,766.7 | 5.74× faster |
| Output reuse: amin | 8 × 3, float64 | 1,257.8 | 219.0 | 5.74× faster |
| split | 1,024 elements | 4,395.5 | 764.8 | 5.75× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 7,262.5 | 1,262.5 | 5.75× faster |
| dot | 3 elements | 410.3 | 71.3 | 5.76× faster |
| unique: return index | 512 elements | 13,365.0 | 2,320.0 | 5.76× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 997,040.0 | 172,820.0 | 5.77× faster |
| Arguments: flip axis | 512 × 3, float64 | 1,040.0 | 180.0 | 5.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 495,860.3 | 85,761.8 | 5.78× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,470.0 | 600.0 | 5.78× faster |
| array split | 1,024 elements | 3,985.5 | 688.5 | 5.79× faster |
| Output reuse: std | 512 × 3, float64 | 14,095.0 | 2,434.0 | 5.79× faster |
| Output reuse: stack | 512 × 3, float64 | 4,456.2 | 767.5 | 5.81× faster |
| argmin | 1,024 elements | 1,216.5 | 209.0 | 5.82× faster |
| array split | 3 elements | 3,361.2 | 577.3 | 5.82× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,605.1 | 2,507.8 | 5.82× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 924.6 | 158.6 | 5.83× faster |
| round | 3 elements | 624.4 | 107.1 | 5.83× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,951.6 | 1,020.3 | 5.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 300.0 | 5.83× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 306,466.7 | 52,533.3 | 5.83× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 30,959.5 | 5,305.0 | 5.84× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 907.4 | 155.5 | 5.84× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 7,225.0 | 1,237.5 | 5.84× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 4,866.7 | 831.6 | 5.85× faster |
| split | 3 elements | 3,825.3 | 653.3 | 5.86× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 5,033.3 | 858.3 | 5.86× faster |
| 2D vector dot product | pre-existing rows | 411.9 | 70.2 | 5.87× faster |
| meshgrid | two 3-element vectors | 6,605.5 | 1,125.5 | 5.87× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 31,159.0 | 5,305.5 | 5.87× faster |
| 3D vector dot product | pre-existing rows | 420.1 | 71.5 | 5.87× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 799.9 | 5.88× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,940.0 | 330.0 | 5.88× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,530.0 | 430.0 | 5.88× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,299.9 | 900.0 | 5.89× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 451.6 | 76.6 | 5.90× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 451.6 | 76.6 | 5.90× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 98,666.2 | 16,711.2 | 5.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,541.5 | 599.7 | 5.90× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,929.8 | 495.8 | 5.91× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 453.1 | 76.6 | 5.92× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 453.1 | 76.6 | 5.92× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 453.1 | 76.6 | 5.92× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 5,033.3 | 850.0 | 5.92× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 15,229.3 | 2,571.5 | 5.92× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,050.0 | 850.0 | 5.94× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,819,800.0 | 474,180.0 | 5.95× faster |
| Array method: mean | 3 elements | 1,427.5 | 240.0 | 5.95× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,489.0 | 417.7 | 5.96× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,754.0 | 294.0 | 5.97× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,785,920.0 | 464,840.0 | 5.99× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 16,469.5 | 2,746.0 | 6.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 100.0 | 6.00× faster |
| in-place add | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place subtract | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place multiply | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place mod | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place bitwise and | 3 elements | 600.0 | 100.0 | 6.00× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 10,220.0 | 1,700.0 | 6.01× faster |
| nansum | 1,024 elements, finite/NaN | 4,553.8 | 754.5 | 6.04× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,913.0 | 1,641.5 | 6.04× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,480.5 | 574.8 | 6.06× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 16,578.0 | 2,735.5 | 6.06× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 14,621.8 | 2,412.5 | 6.06× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,183,180.0 | 360,140.0 | 6.06× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 454.7 | 75.0 | 6.06× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,466.3 | 29,596.5 | 6.06× faster |
| Arguments: var correction | 512 × 3, float64 | 13,650.0 | 2,250.0 | 6.07× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,385.0 | 29,520.2 | 6.08× faster |
| zeros like: dtype=float | 8 elements | 790.0 | 130.0 | 6.08× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,095.0 | 180.0 | 6.08× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 179,748.2 | 29,530.8 | 6.09× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 179,535.8 | 29,491.2 | 6.09× faster |
| searchsorted | 1,024 elements | 9,702.7 | 1,592.5 | 6.09× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 18,408.7 | 3,016.5 | 6.10× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,774.5 | 290.7 | 6.10× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,050.4 | 171.9 | 6.11× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,630.0 | 2,230.0 | 6.11× faster |
| Arguments: flip axis | 8 × 3, float64 | 993.2 | 162.0 | 6.13× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,870.0 | 2,260.0 | 6.14× faster |
| zeros like: dtype=bool | 512 elements | 860.0 | 140.0 | 6.14× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 3,212,360.0 | 522,440.0 | 6.15× faster |
| zeros like: dtype=int | 8 elements | 800.0 | 130.0 | 6.15× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,805.0 | 2,560.0 | 6.17× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 6,764.0 | 1,095.0 | 6.18× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,220.0 | 2,300.0 | 6.18× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 44,225.3 | 7,145.7 | 6.19× faster |
| Arguments: std correction | 512 × 3, float64 | 14,240.0 | 2,300.0 | 6.19× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,087.0 | 175.5 | 6.19× faster |
| mean: empty rows | 576 elements | 4,147.7 | 668.2 | 6.21× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,385.0 | 2,310.0 | 6.23× faster |
| radians | 1,024 elements | 1,225.9 | 196.7 | 6.23× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 829.2 | 133.0 | 6.23× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,370.0 | 380.0 | 6.24× faster |
| deg2rad | 1,024 elements | 1,227.2 | 196.7 | 6.24× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,810.0 | 290.0 | 6.24× faster |
| random.randint | 1,024 elements | 8,051.5 | 1,288.7 | 6.25× faster |
| isneginf | 1,024 elements | 1,337.5 | 213.7 | 6.26× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,208.2 | 512.5 | 6.26× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 978,380.0 | 156,240.0 | 6.26× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,278.1 | 203.9 | 6.27× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,312.3 | 209.3 | 6.27× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,390.0 | 540.0 | 6.28× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 350.0 | 6.29× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 3,169,720.0 | 504,060.0 | 6.29× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,265.0 | 360.0 | 6.29× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,470.3 | 551.6 | 6.29× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,833.2 | 926.3 | 6.30× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 16,412.7 | 2,605.5 | 6.30× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,995.8 | 29,808.0 | 6.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,524.0 | 558.5 | 6.31× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,830.0 | 290.0 | 6.31× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 305,666.7 | 48,400.0 | 6.32× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,274.2 | 29,640.8 | 6.32× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 187,928.0 | 29,724.0 | 6.32× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,800.0 | 600.0 | 6.33× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,750.0 | 750.0 | 6.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| bincount | 1,024 elements | 1,570.0 | 247.8 | 6.34× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,809.8 | 29,629.5 | 6.34× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,295,840.0 | 362,000.0 | 6.34× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,220.0 | 350.0 | 6.34× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 605,418.7 | 95,373.3 | 6.35× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,350.0 | 370.0 | 6.35× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,262.3 | 29,470.0 | 6.35× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 188,135.7 | 29,578.8 | 6.36× faster |
| Arguments: interp period | 8 elements | 6,059.7 | 952.5 | 6.36× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 3,690.0 | 580.0 | 6.36× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,828.5 | 29,511.8 | 6.36× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 1,168,133.3 | 183,300.0 | 6.37× faster |
| ones like | 3 elements | 823.8 | 129.2 | 6.37× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 469.0 | 73.5 | 6.38× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 188,073.3 | 29,419.3 | 6.39× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 468.5 | 73.2 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 351,040.0 | 54,800.0 | 6.41× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,285.0 | 980.0 | 6.41× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 6,732.0 | 1,044.0 | 6.45× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 3,740.0 | 580.0 | 6.45× faster |
| cumsum | 3 elements | 935.2 | 145.0 | 6.45× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,874.5 | 904.5 | 6.49× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,670.0 | 410.0 | 6.51× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 540,659.0 | 82,780.8 | 6.53× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 373.4 | 57.0 | 6.55× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 3,222,340.0 | 492,040.0 | 6.55× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,762,180.0 | 725,480.0 | 6.56× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 35,858.0 | 5,461.5 | 6.57× faster |
| diagflat | 32 elements | 2,735.2 | 416.5 | 6.57× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 369.5 | 56.3 | 6.57× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 36,123.0 | 5,466.5 | 6.61× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,790,220.0 | 723,660.0 | 6.62× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,185.0 | 330.0 | 6.62× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 179,143.7 | 26,921.5 | 6.65× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 6,963.6 | 1,045.5 | 6.66× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 375.0 | 56.3 | 6.67× faster |
| Arguments: take clip | 512 × 3, float64 | 3,750.0 | 560.0 | 6.70× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 162,229.2 | 24,190.5 | 6.71× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,981,660.0 | 444,380.0 | 6.71× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,384.8 | 1,843.8 | 6.72× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 178,865.3 | 26,580.7 | 6.73× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 19,044.5 | 2,830.0 | 6.73× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 2,577.7 | 383.0 | 6.73× faster |
| Output reuse: round | 8 × 3, float64 | 591.3 | 87.7 | 6.74× faster |
| ones | 3 elements | 588.7 | 87.4 | 6.74× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 19,073.0 | 2,829.0 | 6.74× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,240.0 | 1,220.0 | 6.75× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,421.0 | 801.5 | 6.76× faster |
| Output reuse: radians | 512 × 3, float64 | 1,610.0 | 237.5 | 6.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,212.1 | 473.8 | 6.78× faster |
| unique: return index | 8 elements | 2,915.0 | 430.0 | 6.78× faster |
| linspace: dtype=bool | 512 samples | 3,945.0 | 580.0 | 6.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,582.0 | 526.6 | 6.80× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 6,818.2 | 1,000.0 | 6.82× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,100.0 | 600.0 | 6.83× faster |
| linspace: dtype=int64 | 512 samples | 4,315.0 | 630.0 | 6.85× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,155.8 | 168.5 | 6.86× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 3,026,880.0 | 441,160.0 | 6.86× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,390.0 | 1,220.0 | 6.88× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 450.0 | 6.89× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 450.0 | 6.89× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 5,030.0 | 730.0 | 6.89× faster |
| isneginf | 3 elements | 934.0 | 135.5 | 6.89× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 441,817.5 | 64,067.5 | 6.90× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,515.0 | 219.5 | 6.90× faster |
| outer | 3 elements | 1,234.8 | 178.8 | 6.91× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 6,556.0 | 940.0 | 6.97× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 283,766.7 | 40,633.3 | 6.98× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 7,653.0 | 1,094.5 | 6.99× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 7,041,120.0 | 1,006,940.0 | 6.99× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 600.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,443.0 | 774.8 | 7.03× faster |
| random.uniform | 3 elements | 1,237.7 | 175.7 | 7.04× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,462.0 | 775.5 | 7.04× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,948.0 | 1,978.2 | 7.05× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 295,400.0 | 41,833.3 | 7.06× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,260.0 | 320.0 | 7.06× faster |
| any | 3 elements | 1,202.7 | 170.3 | 7.06× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 201,502.0 | 28,501.7 | 7.07× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 201,400.8 | 28,472.3 | 7.07× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 7,632,040.0 | 1,076,840.0 | 7.09× faster |
| hstack | 3 elements | 994.7 | 140.2 | 7.10× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 201,520.8 | 28,378.3 | 7.10× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 254,466.7 | 35,833.3 | 7.10× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,493.2 | 1,896.7 | 7.11× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 565.5 | 79.3 | 7.14× faster |
| Output reuse: sum | 8 × 3, float64 | 1,174.8 | 164.3 | 7.15× faster |
| mean | 1,024 elements | 1,919.0 | 268.3 | 7.15× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,242.7 | 173.0 | 7.18× faster |
| tile | 1,024 elements | 2,253.0 | 313.3 | 7.19× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 758,026.8 | 105,350.8 | 7.20× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 248,000.0 | 34,400.0 | 7.21× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 987,160.0 | 136,540.0 | 7.23× faster |
| Output reuse: prod | 8 × 3, float64 | 1,125.2 | 155.5 | 7.24× faster |
| Arguments: index memoryview | 8 × 3, float64 | 931.0 | 128.5 | 7.25× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 6,780.0 | 935.5 | 7.25× faster |
| squared length | 3 elements | 449.2 | 62.0 | 7.25× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 311,700.0 | 42,933.3 | 7.26× faster |
| clip | 3 elements | 1,229.6 | 168.8 | 7.29× faster |
| 3D vector squared length | pre-existing rows | 450.6 | 61.8 | 7.29× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,850.0 | 390.0 | 7.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,580.5 | 489.8 | 7.31× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 300.0 | 7.33× faster |
| interp.periodic | 3 elements | 5,948.0 | 810.3 | 7.34× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,212.5 | 1,250.0 | 7.37× faster |
| cumprod | 3 elements | 820.6 | 111.3 | 7.37× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,875.3 | 254.0 | 7.38× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 295,948.2 | 40,026.5 | 7.39× faster |
| prod | 3 elements | 932.0 | 126.0 | 7.40× faster |
| Output reuse: logical and | 8 × 3, float64 | 924.8 | 125.0 | 7.40× faster |
| sort | 64 × 64, bool, strided axis 0 | 29,962.2 | 4,044.2 | 7.41× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,199.9 | 700.0 | 7.43× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 700.0 | 7.43× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 475,796.7 | 63,995.5 | 7.43× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 317,319.3 | 42,677.3 | 7.44× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 48,953.7 | 6,579.5 | 7.44× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,607.0 | 349.2 | 7.47× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,100.0 | 1,600.0 | 7.56× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,322.5 | 174.8 | 7.57× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 443,240.0 | 58,440.0 | 7.58× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 500.0 | 7.60× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 249.9 | 7.60× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,065.0 | 140.0 | 7.61× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 409,057.8 | 53,476.0 | 7.65× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,120.8 | 146.0 | 7.68× faster |
| zeros like | 3 elements | 724.5 | 94.1 | 7.70× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,050.0 | 1,175.0 | 7.70× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 932.0 | 121.0 | 7.70× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 704,218.0 | 91,327.0 | 7.71× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 441,614.3 | 57,052.0 | 7.74× faster |
| diagflat | 3 elements | 2,450.3 | 316.0 | 7.75× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 254,860.0 | 32,740.0 | 7.78× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 6,570.5 | 841.5 | 7.81× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,234.3 | 158.0 | 7.81× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,327.0 | 169.7 | 7.82× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 6,730.5 | 860.5 | 7.82× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,580.0 | 2,755.0 | 7.83× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 223,097.0 | 28,459.0 | 7.84× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 253,760.0 | 32,360.0 | 7.84× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 254,320.0 | 32,420.0 | 7.84× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,099.0 | 140.0 | 7.85× faster |
| ptp | 3 elements | 1,526.7 | 194.2 | 7.86× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 1,844.8 | 234.5 | 7.87× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,397.3 | 22,676.5 | 7.87× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,150.0 | 400.0 | 7.88× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,612.5 | 22,666.7 | 7.88× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 458,780.0 | 58,120.0 | 7.89× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,690.0 | 340.0 | 7.91× faster |
| var | 1,024 elements | 5,841.5 | 737.5 | 7.92× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,700.0 | 340.0 | 7.94× faster |
| isposinf | 1,024 elements | 1,700.0 | 214.0 | 7.94× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 284,053.2 | 35,728.7 | 7.95× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 255,560.0 | 32,140.0 | 7.95× faster |
| 2D vector squared length | pre-existing rows | 482.1 | 60.5 | 7.96× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,125,380.0 | 140,880.0 | 7.99× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,117.0 | 139.7 | 7.99× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,199.9 | 400.0 | 8.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| indices | 2 × 2 | 1,637.5 | 203.0 | 8.07× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 460,531.5 | 56,896.5 | 8.09× faster |
| std | 1,024 elements | 6,239.2 | 768.5 | 8.12× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,250.0 | 400.0 | 8.12× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,355.7 | 288.3 | 8.17× faster |
| linspace: subnormal scalar endpoints, retstep=True | 512 samples | 4,005.0 | 490.0 | 8.17× faster |
| linspace: dtype=int64 | 8 samples | 3,440.0 | 420.0 | 8.19× faster |
| Arguments: unique options | 512 elements | 20,935.0 | 2,555.0 | 8.19× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,050.0 | 370.0 | 8.24× faster |
| Output reuse: logical xor | 8 × 3, float64 | 907.3 | 110.0 | 8.25× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,299.9 | 400.0 | 8.25× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,250.0 | 150.0 | 8.33× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 715,066.8 | 85,783.2 | 8.34× faster |
| Array method: all | 3 elements | 673.5 | 80.6 | 8.36× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 356,866.7 | 42,633.3 | 8.37× faster |
| Output reuse: logical or | 8 × 3, float64 | 925.0 | 110.5 | 8.37× faster |
| Output reuse: any | 8 × 3, float64 | 1,183.5 | 141.2 | 8.38× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,600.0 | 1,500.0 | 8.40× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 361,071.2 | 42,982.0 | 8.40× faster |
| Output reuse: take | 8 × 3, float64 | 998.2 | 118.3 | 8.44× faster |
| sum | 128 values, packed bool | 1,297.0 | 153.3 | 8.46× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,289.5 | 270.5 | 8.46× faster |
| linspace: endpoint=False | 512 samples | 3,020.0 | 355.0 | 8.51× faster |
| Output reuse: all | 8 × 3, float64 | 1,189.3 | 139.3 | 8.54× faster |
| amin | 3 elements | 876.1 | 102.5 | 8.55× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 37,926.5 | 4,428.5 | 8.56× faster |
| amax | 3 elements | 876.2 | 102.3 | 8.57× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 709,855.8 | 82,869.0 | 8.57× faster |
| isposinf | 3 elements | 1,158.0 | 135.0 | 8.58× faster |
| linspace: retstep=True | 512 samples | 3,260.0 | 380.0 | 8.58× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 73,744.0 | 8,590.5 | 8.58× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 78,158.0 | 9,065.5 | 8.62× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,380.0 | 160.0 | 8.62× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.1 | 800.0 | 8.62× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 38,266.6 | 4,433.3 | 8.63× faster |
| Arguments: randint dtype | 8 Boolean elements | 2,850.5 | 329.8 | 8.64× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 177,992.2 | 20,553.3 | 8.66× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 40,493.0 | 4,674.0 | 8.66× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,348.8 | 20,577.0 | 8.67× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,770.0 | 550.0 | 8.67× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 179,025.2 | 20,536.5 | 8.72× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,747.0 | 20,500.2 | 8.72× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,573.5 | 20,477.0 | 8.72× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,386.0 | 20,446.7 | 8.72× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,360.0 | 270.0 | 8.74× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 179,361.5 | 20,463.2 | 8.77× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,660.5 | 189.0 | 8.79× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 38,133.4 | 4,333.3 | 8.80× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 906,933.3 | 103,000.0 | 8.81× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 378,166.0 | 42,867.5 | 8.82× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,288,000.0 | 259,180.0 | 8.83× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,407,280.0 | 158,460.0 | 8.88× faster |
| linspace: dtype=bool | 8 samples | 3,200.0 | 360.0 | 8.89× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,630.0 | 1,530.0 | 8.91× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 51,659.0 | 5,771.2 | 8.95× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| squared length | 16,384 values, stepped bool | 5,088.7 | 563.3 | 9.03× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,609.0 | 178.0 | 9.04× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 10,721.0 | 1,175.8 | 9.12× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 30,149.0 | 3,292.8 | 9.16× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,088.0 | 118.3 | 9.20× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 1,959.3 | 212.5 | 9.22× faster |
| sum | 3 elements | 899.6 | 97.1 | 9.26× faster |
| Output reuse: take | 512 × 3, float64 | 3,474.5 | 374.2 | 9.28× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 256,333.3 | 27,500.0 | 9.32× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 1,958.8 | 209.5 | 9.35× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 500.0 | 9.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 500.0 | 9.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,751.2 | 185.9 | 9.42× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,350.8 | 142.7 | 9.46× faster |
| any | 1,024 elements | 1,658.7 | 175.0 | 9.48× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,769.5 | 185.9 | 9.52× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 252,800.0 | 26,533.3 | 9.53× faster |
| 3D vector squared distance | pre-existing rows | 717.5 | 75.0 | 9.57× faster |
| roll | 1,024 elements | 4,052.5 | 423.0 | 9.58× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,066.0 | 215.5 | 9.59× faster |
| linspace | 1,024 elements | 3,379.9 | 351.6 | 9.61× faster |
| squared distance | 3 elements | 725.4 | 74.9 | 9.69× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 700.0 | 9.71× faster |
| Output reuse: any | 512 × 3, float64 | 4,297.2 | 442.0 | 9.72× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,165.0 | 119.7 | 9.73× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,340.0 | 240.0 | 9.75× faster |
| 3D vector distance | pre-existing rows | 1,131.0 | 115.2 | 9.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.1 | 700.0 | 9.86× faster |
| Output reuse: clip | 8 × 3, float64 | 1,262.0 | 128.0 | 9.86× faster |
| distance | 3 elements | 1,139.5 | 115.3 | 9.88× faster |
| linspace: endpoint=False | 8 samples | 2,570.0 | 260.0 | 9.88× faster |
| linspace: dtype=float64 | 512 samples | 3,470.0 | 350.0 | 9.91× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 529,486.5 | 53,341.0 | 9.93× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 297,666.7 | 29,933.3 | 9.94× faster |
| linspace: retstep=True | 8 samples | 2,800.0 | 280.0 | 10.00× faster |
| 2D vector distance | pre-existing rows | 1,141.9 | 113.8 | 10.03× faster |
| 2D vector squared distance | pre-existing rows | 726.9 | 72.1 | 10.08× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,784.5 | 177.0 | 10.08× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,830.0 | 1,270.0 | 10.10× faster |
| linspace: subnormal scalar endpoints | 512 samples | 3,940.0 | 390.0 | 10.10× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 967,066.7 | 95,600.0 | 10.12× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,390.0 | 335.0 | 10.12× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 329,829.3 | 32,384.5 | 10.18× faster |
| random.randint | 3 elements | 2,431.8 | 237.5 | 10.24× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,560.0 | 1,220.0 | 10.30× faster |
| all | 3 elements | 1,093.6 | 105.7 | 10.35× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,250.0 | 700.0 | 10.36× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 334,443.2 | 32,182.8 | 10.39× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,299.9 | 700.0 | 10.43× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 274,700.0 | 26,333.3 | 10.43× faster |
| linalg.norm | 3 elements | 815.1 | 77.9 | 10.46× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,744.0 | 166.2 | 10.49× faster |
| Output reuse: all | 512 × 3, float64 | 4,632.7 | 441.3 | 10.50× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,630.0 | 1,200.0 | 10.53× faster |
| 3D vector length (norm) | pre-existing rows | 821.9 | 77.8 | 10.56× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,399.9 | 700.0 | 10.57× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,399.9 | 700.0 | 10.57× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 132,140.0 | 12,480.0 | 10.59× faster |
| Output reuse: isneginf | 8 × 3, float64 | 874.8 | 82.5 | 10.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,732.4 | 163.3 | 10.61× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 16,718.0 | 1,566.0 | 10.68× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,762.3 | 165.0 | 10.68× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,799.8 | 168.0 | 10.71× faster |
| determinant | 3 × 3 | 1,467.4 | 136.0 | 10.79× faster |
| 2D vector length (norm) | pre-existing rows | 823.0 | 76.1 | 10.81× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 247,966.7 | 22,833.3 | 10.86× faster |
| linalg.det | 3 × 3 | 1,474.1 | 135.7 | 10.86× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,737.2 | 159.5 | 10.89× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 299,000.0 | 27,333.3 | 10.94× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,810,080.0 | 163,360.0 | 11.08× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,358.3 | 1,111.5 | 11.12× faster |
| mean | 3 elements | 1,706.5 | 153.3 | 11.14× faster |
| linspace: dtype=float64 | 8 samples | 3,010.0 | 270.0 | 11.15× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 15,478.5 | 1,388.3 | 11.15× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 16,801.3 | 1,506.7 | 11.15× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,581.5 | 141.3 | 11.20× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,385.0 | 123.5 | 11.21× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 300.0 | 11.33× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,603,900.0 | 317,900.0 | 11.34× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,798,720.0 | 158,520.0 | 11.35× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 2,193.3 | 193.0 | 11.36× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,861,180.0 | 163,620.0 | 11.38× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,066.5 | 444.3 | 11.40× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 13,430.0 | 1,170.0 | 11.48× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,210.0 | 710.0 | 11.56× faster |
| Arguments: tile reps | 8 × 3, float64 | 2,232.2 | 191.5 | 11.66× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 300.0 | 11.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 300.0 | 11.67× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 3,210,400.0 | 274,380.0 | 11.70× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,331.6 | 199.2 | 11.70× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,332.8 | 199.2 | 11.71× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 4,967.2 | 423.5 | 11.73× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,645.0 | 140.0 | 11.75× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 378,946.0 | 32,199.5 | 11.77× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,232.2 | 943.8 | 11.90× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 300.0 | 12.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 300.0 | 12.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 300.0 | 12.00× faster |
| tile | 3 elements | 1,728.5 | 143.2 | 12.07× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,430.0 | 1,110.0 | 12.10× faster |
| Arguments: size axis | 512 × 3, float64 | 1,455.0 | 120.0 | 12.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,650.0 | 300.0 | 12.17× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 3,430.0 | 280.0 | 12.25× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 15,949.0 | 1,291.7 | 12.35× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 15,633.5 | 1,264.0 | 12.37× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,873.8 | 231.8 | 12.40× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 324,000.0 | 25,866.7 | 12.53× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,300.0 | 500.0 | 12.60× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 6,569,300.0 | 520,640.0 | 12.62× faster |
| argwhere | 3 elements | 1,409.2 | 111.7 | 12.62× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 300.0 | 12.67× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,108.2 | 166.0 | 12.70× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,830.0 | 2,110.0 | 12.72× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,815.0 | 2,090.0 | 12.83× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 1,939.1 | 150.8 | 12.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,450.0 | 500.0 | 12.90× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,219.5 | 171.9 | 12.91× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,011,740.0 | 232,940.0 | 12.93× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,880.2 | 145.0 | 12.97× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,499.9 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 200.0 | 13.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,065.0 | 2,070.0 | 13.07× faster |
| Arguments: size axis | 8 × 3, float64 | 1,435.0 | 109.5 | 13.11× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,060.0 | 920.0 | 13.11× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,285.9 | 173.8 | 13.16× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,175.0 | 2,060.0 | 13.19× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 206,696.5 | 15,650.0 | 13.21× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,003.9 | 150.8 | 13.29× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,222,660.0 | 317,360.0 | 13.31× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 106,265.3 | 7,981.2 | 13.31× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 7,297,540.0 | 547,760.0 | 13.32× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,092.5 | 82.0 | 13.32× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 430,901.0 | 32,271.3 | 13.35× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,476,640.0 | 334,340.0 | 13.39× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,030.0 | 150.0 | 13.53× faster |
| Output reuse: mean | 8 × 3, float64 | 2,284.8 | 168.3 | 13.58× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,496,840.0 | 330,660.0 | 13.60× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 2,901.5 | 213.2 | 13.61× faster |
| unique: return counts | 8 elements | 5,040.0 | 370.0 | 13.62× faster |
| normalize | 3 elements | 1,274.0 | 93.1 | 13.68× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 500.0 | 13.80× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 500.0 | 13.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.1 | 500.0 | 13.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.1 | 500.0 | 13.80× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 285,464.7 | 20,572.8 | 13.88× faster |
| nanmin | 3 elements, finite/NaN | 1,760.8 | 126.0 | 13.97× faster |
| roll | 3 elements | 3,638.5 | 258.5 | 14.08× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 21,890.0 | 1,551.5 | 14.11× faster |
| nanmax | 3 elements, finite/NaN | 1,727.0 | 121.5 | 14.21× faster |
| 3D vector normalization | pre-existing rows | 1,319.8 | 92.3 | 14.30× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,750.0 | 400.0 | 14.38× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,602,120.0 | 318,180.0 | 14.46× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,780.0 | 600.0 | 14.63× faster |
| 2D vector normalization | pre-existing rows | 1,331.4 | 90.3 | 14.75× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,900.0 | 400.0 | 14.75× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 55,010.7 | 3,728.0 | 14.76× faster |
| random.seed | seed value | 1,438.5 | 96.5 | 14.91× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,999.9 | 400.0 | 15.00× faster |
| Output reuse: var | 8 × 3, float64 | 5,517.0 | 367.7 | 15.00× faster |
| linspace | 3 elements | 2,621.9 | 173.6 | 15.10× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,640.0 | 1,950.0 | 15.20× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 2,455.9 | 160.2 | 15.33× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 30,511.2 | 1,985.8 | 15.37× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,387.2 | 473.5 | 15.60× faster |
| Output reuse: std | 8 × 3, float64 | 5,744.5 | 366.5 | 15.67× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,945.0 | 1,580.0 | 15.79× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,395.0 | 1,920.0 | 15.83× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,120.0 | 1,580.0 | 15.90× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,399.9 | 400.0 | 16.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 400.0 | 16.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 400.0 | 16.00× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 30,546.0 | 1,904.2 | 16.04× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,714.7 | 168.0 | 16.16× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,545.0 | 460.0 | 16.40× faster |
| Array protocol: contains | 3 int64 elements | 981.3 | 59.6 | 16.46× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,550.0 | 1,550.0 | 16.48× faster |
| coplanar: integer points | 576 elements | 18,935.8 | 1,143.5 | 16.56× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,650.0 | 400.0 | 16.62× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,775.0 | 1,550.0 | 16.63× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 914,760.0 | 54,780.0 | 16.70× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 27,352.7 | 1,630.8 | 16.77× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 27,647.3 | 1,625.3 | 17.01× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,345.0 | 1,960.0 | 17.01× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 27,087.5 | 1,586.3 | 17.08× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,577.3 | 150.8 | 17.09× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 33,855.7 | 1,937.2 | 17.48× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,680.0 | 1,920.0 | 17.54× faster |
| Arguments: unique equal nan | 8 elements | 4,845.7 | 269.0 | 18.01× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 26,752.0 | 1,482.5 | 18.05× faster |
| nansum | 3 elements, finite/NaN | 2,343.0 | 128.8 | 18.20× faster |
| Arguments: unique options | 8 elements | 8,458.3 | 450.8 | 18.76× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,932.2 | 206.0 | 19.09× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,680.5 | 293.5 | 19.35× faster |
| linspace: subnormal scalar endpoints | 8 samples | 3,340.0 | 170.0 | 19.65× faster |
| Arguments: var correction | 8 × 3, float64 | 5,638.0 | 284.0 | 19.85× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,902.3 | 196.0 | 19.91× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 35,782.0 | 1,731.2 | 20.67× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 41,780.7 | 2,005.5 | 20.83× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,515.3 | 119.5 | 21.05× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 41,115.0 | 1,950.3 | 21.08× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 41,593.8 | 1,944.0 | 21.40× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 18,500.0 | 860.0 | 21.51× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 41,064.3 | 1,896.7 | 21.65× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 35,928.0 | 1,659.5 | 21.65× faster |
| sum | 16,384 values, packed bool | 5,987.5 | 275.7 | 21.71× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 41,650.0 | 1,898.7 | 21.94× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 41,076.3 | 1,856.0 | 22.13× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 1,031,540.0 | 46,600.0 | 22.14× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 40,417.0 | 1,810.3 | 22.33× faster |
| unique: return counts | 512 elements | 7,430.0 | 330.0 | 22.52× faster |
| Arguments: isclose atol | 8 × 3, float64 | 8,387.8 | 372.5 | 22.52× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,603.3 | 247.8 | 22.62× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,142.0 | 801.5 | 22.64× faster |
| Arguments: std correction | 8 × 3, float64 | 5,964.3 | 261.0 | 22.85× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,034.0 | 263.7 | 22.88× faster |
| unique | 3 elements | 3,799.9 | 166.0 | 22.89× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 8,419.8 | 366.5 | 22.97× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,961.0 | 258.7 | 23.04× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,334.5 | 442.2 | 25.63× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 24,781.8 | 936.2 | 26.47× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 31,837.2 | 1,098.2 | 28.99× faster |
| unique | 1,024 elements | 12,493.0 | 413.3 | 30.23× faster |
| Arguments: allclose atol | 8 × 3, float64 | 9,530.0 | 306.5 | 31.09× faster |
| unique: axis=0, return index | 8 × 2 | 14,495.0 | 460.0 | 31.51× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 9,521.0 | 299.3 | 31.82× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,581.7 | 535.8 | 32.82× faster |
| std | 3 elements | 5,343.2 | 161.3 | 33.14× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 9,341.2 | 281.5 | 33.18× faster |
| isclose | 3 elements | 8,382.0 | 251.5 | 33.33× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 27,669.0 | 803.2 | 34.45× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,025.0 | 5,370.0 | 34.83× faster |
| unique: axis=0, return counts | 512 × 2 | 136,815.0 | 3,650.0 | 37.48× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,105.0 | 530.0 | 37.93× faster |
| var | 3 elements | 4,975.8 | 131.0 | 37.98× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 153,510.0 | 3,960.0 | 38.77× faster |
| unique: axis=0, return index | 512 × 2 | 145,320.0 | 3,610.0 | 40.25× faster |
| unique: axis=0, return counts | 8 × 2 | 16,410.0 | 400.0 | 41.03× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 66,830.2 | 1,494.3 | 44.72× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 10,528.2 | 218.5 | 48.18× faster |
| allclose | 3 elements | 9,543.7 | 179.8 | 53.09× faster |
| 3D vector cross product | pre-existing rows | 10,003.0 | 97.2 | 102.90× faster |
| cross | 3 elements | 10,135.0 | 97.2 | 104.32× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 22,284.0 | 192.3 | 115.91× faster |
| Array protocol: repr | 3 int64 elements | 11,368.5 | 86.2 | 131.81× faster |
| coplanar | 4 points | 12,700.8 | 66.2 | 191.71× faster |
| coplanar | 1,024 points | 800,072.2 | 996.3 | 803.08× faster |
| get vector math | Python setting | — | 54.5 | — |
| set vector math | Python setting | — | 52.8 | — |
| vector math | Python setting | — | 858.7 | — |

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

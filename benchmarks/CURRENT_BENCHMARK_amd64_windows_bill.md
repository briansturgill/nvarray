# nvarray full benchmark (amd64, windows)

**Run started** 2026-12-22 07:44 Mountain Standard Time on **bill**

Transcendental math: **scalar default**

**8813 benchmark measurements** · **4405 NumPy comparisons**

nvarray faster than NumPy: **4059/4405**
Output reuse at or above 2.0× NumPy: **833/1070**
Median nvarray vs NumPy: **3.02× faster** · Average nvarray vs NumPy: **4.59× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| stack: rank 3, bool, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 7,566.7 | 127,133.3 | 16.80× slower |
| stack: rank 2, bool, column, axis=0 **NumPy wins** | 4,097 × 3 | 4,012.5 | 32,212.5 | 8.03× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 6,766.7 | 53,833.3 | 7.96× slower |
| stack: rank 3, bool, contiguous, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 7,566.7 | 54,033.3 | 7.14× slower |
| stack: rank 3, bool, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 3,790.9 | 18,390.9 | 4.85× slower |
| 2D reflected true division **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 17,600.0 | 3.20× slower |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 3,612.5 | 11,337.5 | 3.14× slower |
| argmin: axis=0, width 4, float64, packed, irregular **NumPy wins** | 4,097 × 4 | 13,466.7 | 39,533.3 | 2.94× slower |
| argmin: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 13,566.7 | 39,133.3 | 2.88× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 45,033.4 | 128,566.7 | 2.85× slower |
| stack: rank 2, bool, contiguous, axis=0 **NumPy wins** | 4,097 × 3 | 4,012.5 | 11,425.0 | 2.85× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 45,633.3 | 129,933.3 | 2.85× slower |
| argmin: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 4,097 × 4 | 13,383.3 | 38,066.7 | 2.84× slower |
| argmin: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 13,500.0 | 38,216.7 | 2.83× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 47,033.3 | 132,566.7 | 2.82× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 3,736.4 | 10,263.6 | 2.75× slower |
| stack: rank 2, bool, column, axis=1 **NumPy wins** | 4,097 × 3 | 12,087.5 | 32,950.0 | 2.73× slower |
| stack: rank 2, bool, column, axis=2 **NumPy wins** | 4,097 × 3 | 12,125.0 | 33,050.0 | 2.73× slower |
| argmin: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 10,125.0 | 26,500.0 | 2.62× slower |
| argmin: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 10,087.5 | 26,387.5 | 2.62× slower |
| argmin: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 10,112.5 | 26,437.5 | 2.61× slower |
| argmin: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 10,162.5 | 26,487.5 | 2.61× slower |
| argmax: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 10,012.5 | 24,737.5 | 2.47× slower |
| argmin: axis=0, width 17, float64, packed, irregular **NumPy wins** | 512 × 17 | 8,981.8 | 22,036.4 | 2.45× slower |
| argmax: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 8,981.8 | 21,972.7 | 2.45× slower |
| argmax: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 10,137.5 | 24,775.0 | 2.44× slower |
| argmax: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 10,100.0 | 24,662.5 | 2.44× slower |
| stack: rank 3, float64, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 32,166.6 | 78,333.3 | 2.44× slower |
| stack: rank 3, int64, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 32,700.0 | 79,200.0 | 2.42× slower |
| argmin: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 9,345.5 | 22,390.9 | 2.40× slower |
| argmax: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 10,512.5 | 25,150.0 | 2.39× slower |
| argmin: axis=0, width 2, float64, packed, periodic **NumPy wins** | 4,097 × 2 | 6,858.3 | 16,400.0 | 2.39× slower |
| argmax: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 4,097 × 4 | 13,500.0 | 32,000.0 | 2.37× slower |
| argmax: axis=0, width 4, float64, packed, irregular **NumPy wins** | 4,097 × 4 | 13,483.3 | 31,866.7 | 2.36× slower |
| argmin: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 9,018.2 | 21,263.6 | 2.36× slower |
| argmin: axis=0, width 2, float64, reversed, periodic **NumPy wins** | 4,097 × 2 | 7,033.3 | 16,550.0 | 2.35× slower |
| argmax: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 13,616.7 | 32,033.3 | 2.35× slower |
| argmin: axis=0, width 2, float64, packed, irregular **NumPy wins** | 4,097 × 2 | 7,225.0 | 16,741.7 | 2.32× slower |
| argmax: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 13,883.3 | 32,166.7 | 2.32× slower |
| argmin: axis=0, width 2, float64, reversed, irregular **NumPy wins** | 4,097 × 2 | 7,266.7 | 16,750.0 | 2.31× slower |
| argmax: axis=0, width 2, float64, reversed, periodic **NumPy wins** | 4,097 × 2 | 7,166.7 | 16,475.0 | 2.30× slower |
| argmax: axis=0, width 2, float64, packed, periodic **NumPy wins** | 4,097 × 2 | 6,908.3 | 15,758.3 | 2.28× slower |
| argmax: axis=0, width 17, float64, packed, irregular **NumPy wins** | 512 × 17 | 9,463.6 | 21,518.2 | 2.27× slower |
| argmax: axis=0, width 2, float64, packed, irregular **NumPy wins** | 4,097 × 2 | 7,150.0 | 16,150.0 | 2.26× slower |
| argmin: axis=0, width 32, float64, packed, irregular **NumPy wins** | 512 × 32 | 18,183.3 | 40,966.7 | 2.25× slower |
| argmax: axis=0, width 2, float64, reversed, irregular **NumPy wins** | 4,097 × 2 | 7,266.7 | 16,341.7 | 2.25× slower |
| argmax: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 9,490.9 | 21,290.9 | 2.24× slower |
| argmin: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 8,800.0 | 19,318.2 | 2.20× slower |
| argmin: axis=0, width 2, float64, stepped, irregular **NumPy wins** | 4,097 × 2 | 7,858.3 | 17,191.7 | 2.19× slower |
| argmax: axis=0, width 32, float64, packed, irregular **NumPy wins** | 512 × 32 | 18,416.7 | 40,100.0 | 2.18× slower |
| argmax: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 8,763.6 | 19,072.7 | 2.18× slower |
| argmin: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 512 × 17 | 8,945.4 | 19,390.9 | 2.17× slower |
| argmin: axis=0, width 64, float64, packed, irregular **NumPy wins** | 512 × 64 | 38,200.0 | 82,666.7 | 2.16× slower |
| argmin: axis=0, width 64, float64, reversed, irregular **NumPy wins** | 512 × 64 | 38,566.7 | 82,766.6 | 2.15× slower |
| argmax: axis=0, width 64, float64, reversed, periodic **NumPy wins** | 512 × 64 | 35,833.3 | 76,833.3 | 2.14× slower |
| argmin: axis=0, width 3, float64, stepped, periodic **NumPy wins** | 4,097 × 3 | 12,462.5 | 26,550.0 | 2.13× slower |
| argmin: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 512 × 32 | 18,850.0 | 40,100.0 | 2.13× slower |
| argmin: axis=0, width 2, float64, stepped, periodic **NumPy wins** | 4,097 × 2 | 7,816.7 | 16,625.0 | 2.13× slower |
| argmax: axis=0, width 2, float64, stepped, irregular **NumPy wins** | 4,097 × 2 | 7,741.7 | 16,441.7 | 2.12× slower |
| argmin: axis=0, width 3, float64, stepped, irregular **NumPy wins** | 4,097 × 3 | 12,525.0 | 26,587.5 | 2.12× slower |
| argmax: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 512 × 17 | 8,900.0 | 18,772.7 | 2.11× slower |
| concatenate: rank 4, bool, stepped, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 6,608.0 | 13,917.5 | 2.11× slower |
| argmin: axis=0, width 17, float64, packed, periodic **NumPy wins** | 512 × 17 | 9,172.7 | 19,290.9 | 2.10× slower |
| concatenate: rank 4, bool, contiguous, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 6,595.5 | 13,776.0 | 2.09× slower |
| argmax: axis=0, width 17, float64, packed, periodic **NumPy wins** | 512 × 17 | 9,272.7 | 19,327.3 | 2.08× slower |
| argmax: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 512 × 32 | 18,900.0 | 39,266.7 | 2.08× slower |
| argmax: axis=0, width 2, float64, stepped, periodic **NumPy wins** | 4,097 × 2 | 7,650.0 | 15,866.7 | 2.07× slower |
| argmax: axis=0, width 64, float64, packed, irregular **NumPy wins** | 512 × 64 | 40,200.0 | 82,900.0 | 2.06× slower |
| argmax: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 4,097 × 8 | 34,700.0 | 71,400.0 | 2.06× slower |
| argmin: axis=0, width 4, float64, stepped, irregular **NumPy wins** | 4,097 × 4 | 19,166.7 | 39,433.3 | 2.06× slower |
| argmax: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 4,097 × 8 | 34,033.3 | 69,933.3 | 2.05× slower |
| argmax: axis=0, width 64, float64, reversed, irregular **NumPy wins** | 512 × 64 | 40,833.3 | 83,500.0 | 2.04× slower |
| argmax: axis=0, width 8, float64, packed, irregular **NumPy wins** | 4,097 × 8 | 34,966.7 | 71,100.0 | 2.03× slower |
| argmin: axis=0, width 32, float64, packed, periodic **NumPy wins** | 512 × 32 | 18,216.7 | 36,866.7 | 2.02× slower |
| argmin: axis=0, width 32, float64, stepped, irregular **NumPy wins** | 512 × 32 | 21,083.3 | 42,516.7 | 2.02× slower |
| argmax: axis=0, width 8, float64, packed, periodic **NumPy wins** | 4,097 × 8 | 34,766.7 | 70,033.3 | 2.01× slower |
| argmax: axis=0, width 3, float64, stepped, periodic **NumPy wins** | 4,097 × 3 | 12,375.0 | 24,912.5 | 2.01× slower |
| argmin: axis=0, width 64, float64, packed, periodic **NumPy wins** | 512 × 64 | 36,433.3 | 73,066.7 | 2.01× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 576 × 3 × 5 | 9,218.2 | 18,481.8 | 2.00× slower |
| argmin: axis=0, width 4, float64, stepped, periodic **NumPy wins** | 4,097 × 4 | 19,016.7 | 38,116.7 | 2.00× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 576 × 3 × 5 | 9,400.0 | 18,827.3 | 2.00× slower |
| argmax: axis=0, width 3, float64, stepped, irregular **NumPy wins** | 4,097 × 3 | 12,475.0 | 24,787.5 | 1.99× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 576 × 3 × 5 | 9,454.5 | 18,763.6 | 1.98× slower |
| argmin: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 4,097 × 8 | 35,200.0 | 69,100.0 | 1.96× slower |
| argmax: axis=0, width 64, float64, packed, periodic **NumPy wins** | 512 × 64 | 40,233.3 | 78,433.3 | 1.95× slower |
| argmin: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 4,097 × 8 | 33,900.0 | 65,966.7 | 1.95× slower |
| argmax: axis=0, width 128, float64, stepped, irregular **NumPy wins** | 512 × 128 | 110,133.3 | 213,533.3 | 1.94× slower |
| argmin: axis=0, width 8, float64, packed, irregular **NumPy wins** | 4,097 × 8 | 34,933.3 | 67,700.0 | 1.94× slower |
| argmin: axis=0, width 8, float64, packed, periodic **NumPy wins** | 4,097 × 8 | 34,933.3 | 67,433.3 | 1.93× slower |
| argmax: axis=0, width 32, float64, reversed, periodic **NumPy wins** | 512 × 32 | 18,083.3 | 34,833.3 | 1.93× slower |
| argmax: axis=0, width 9, float64, packed, irregular **NumPy wins** | 4,097 × 9 | 40,600.0 | 77,933.3 | 1.92× slower |
| argmin: axis=0, width 32, float64, stepped, periodic **NumPy wins** | 512 × 32 | 20,450.0 | 39,250.0 | 1.92× slower |
| argmax: axis=0, width 32, float64, packed, periodic **NumPy wins** | 512 × 32 | 18,683.3 | 35,800.0 | 1.92× slower |
| argmin: axis=0, width 17, float64, packed, irregular **NumPy wins** | 4,097 × 17 | 94,266.7 | 180,200.0 | 1.91× slower |
| argmin: axis=0, width 64, float64, reversed, periodic **NumPy wins** | 512 × 64 | 35,833.3 | 68,366.6 | 1.91× slower |
| argmax: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 4,097 × 9 | 41,700.0 | 79,433.4 | 1.90× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 35,333.3 | 67,233.3 | 1.90× slower |
| argmax: axis=0, width 32, float64, stepped, irregular **NumPy wins** | 512 × 32 | 22,133.3 | 41,916.7 | 1.89× slower |
| stack: rank 3, bool, contiguous, axis=0 **NumPy wins** | 576 × 3 × 5 | 6,872.7 | 12,963.6 | 1.89× slower |
| argmax: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 4,097 × 9 | 42,600.0 | 80,233.4 | 1.88× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 35,633.3 | 66,933.3 | 1.88× slower |
| argmax: axis=0, width 9, float64, packed, periodic **NumPy wins** | 4,097 × 9 | 42,266.7 | 79,300.0 | 1.88× slower |
| argmin: axis=0, width 32, float64, reversed, periodic **NumPy wins** | 512 × 32 | 18,033.3 | 33,350.0 | 1.85× slower |
| argmin: axis=0, width 9, float64, packed, irregular **NumPy wins** | 4,097 × 9 | 41,500.0 | 76,466.7 | 1.84× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 35,833.3 | 65,733.3 | 1.83× slower |
| argmin: axis=0, width 9, float64, packed, periodic **NumPy wins** | 4,097 × 9 | 40,966.7 | 75,133.3 | 1.83× slower |
| argmin: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 512 × 128 | 102,166.7 | 186,933.4 | 1.83× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 35,500.0 | 64,833.4 | 1.83× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 34,033.3 | 61,833.3 | 1.82× slower |
| argmin: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 4,097 × 17 | 95,666.7 | 173,500.0 | 1.81× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 35,866.7 | 64,966.7 | 1.81× slower |
| argmin: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 4,097 × 9 | 42,300.0 | 76,566.7 | 1.81× slower |
| argmin: axis=0, width 128, float64, packed, irregular **NumPy wins** | 512 × 128 | 103,400.0 | 187,000.0 | 1.81× slower |
| argmax: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 512 × 128 | 102,600.0 | 185,033.3 | 1.80× slower |
| argmax: axis=0, width 128, float64, stepped, periodic **NumPy wins** | 512 × 128 | 110,366.7 | 197,700.0 | 1.79× slower |
| argmin: axis=0, width 128, float64, stepped, irregular **NumPy wins** | 512 × 128 | 108,266.7 | 193,933.3 | 1.79× slower |
| argmin: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 4,097 × 9 | 41,466.6 | 73,633.3 | 1.78× slower |
| stack: rank 3, int64, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 61,700.0 | 109,400.0 | 1.77× slower |
| stack: rank 3, float64, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 64,766.7 | 114,466.7 | 1.77× slower |
| stack: rank 2, bool, column, axis=0 **NumPy wins** | 576 × 3 | 2,836.8 | 4,975.4 | 1.75× slower |
| argmax: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 512 × 64 | 52,466.6 | 91,633.3 | 1.75× slower |
| stack: rank 3, float64, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 62,700.0 | 109,300.0 | 1.74× slower |
| stack: rank 3, int64, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 61,733.3 | 107,166.7 | 1.74× slower |
| stack: rank 3, float64, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 62,800.0 | 108,900.0 | 1.73× slower |
| argmax: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 4,097 × 17 | 96,133.3 | 166,500.0 | 1.73× slower |
| stack: rank 3, int64, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 62,366.6 | 107,666.7 | 1.73× slower |
| argmax: axis=0, width 17, float64, packed, irregular **NumPy wins** | 4,097 × 17 | 96,066.7 | 165,200.0 | 1.72× slower |
| argmin: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 512 × 64 | 55,000.0 | 93,933.4 | 1.71× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 35,700.0 | 60,900.0 | 1.71× slower |
| argmax: axis=0, width 9, float64, packed, periodic **NumPy wins** | 512 × 9 | 5,909.5 | 10,057.1 | 1.70× slower |
| argmax: axis=0, width 128, float64, packed, irregular **NumPy wins** | 512 × 128 | 105,366.7 | 179,300.0 | 1.70× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 36,100.0 | 61,400.0 | 1.70× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 56.8 | 96.4 | 1.70× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 56.9 | 96.5 | 1.70× slower |
| argmin: axis=0, width 4, float64, packed, irregular **NumPy wins** | 512 × 4 | 3,054.2 | 5,137.5 | 1.68× slower |
| argmax: axis=0, width 4, float64, stepped, irregular **NumPy wins** | 4,097 × 4 | 19,283.3 | 32,400.0 | 1.68× slower |
| argmax: axis=0, width 9, float64, stepped, irregular **NumPy wins** | 512 × 9 | 6,266.7 | 10,528.6 | 1.68× slower |
| argmax: axis=0, width 4, float64, stepped, periodic **NumPy wins** | 4,097 × 4 | 19,150.0 | 32,100.0 | 1.68× slower |
| argmax: axis=0, width 128, float64, reversed, periodic **NumPy wins** | 512 × 128 | 104,633.4 | 174,866.7 | 1.67× slower |
| argmax: axis=0, width 8, float64, packed, irregular **NumPy wins** | 512 × 8 | 5,383.3 | 8,962.5 | 1.66× slower |
| argmax: axis=0, width 9, float64, packed, irregular **NumPy wins** | 512 × 9 | 6,119.0 | 10,185.7 | 1.66× slower |
| argmax: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 512 × 9 | 6,166.7 | 10,252.4 | 1.66× slower |
| argmax: axis=0, width 32, float64, stepped, periodic **NumPy wins** | 512 × 32 | 22,150.0 | 36,733.3 | 1.66× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 5,485.7 | 9,042.9 | 1.65× slower |
| argmin: axis=0, width 9, float64, packed, irregular **NumPy wins** | 512 × 9 | 6,090.5 | 10,014.3 | 1.64× slower |
| argmax: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 512 × 9 | 6,314.3 | 10,366.7 | 1.64× slower |
| argmin: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 512 × 9 | 6,123.8 | 10,023.8 | 1.64× slower |
| argmax: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 512 × 8 | 5,541.7 | 9,062.5 | 1.64× slower |
| argmin: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 4,097 × 17 | 109,333.4 | 178,333.3 | 1.63× slower |
| argmin: axis=0, width 9, float64, packed, periodic **NumPy wins** | 512 × 9 | 5,890.5 | 9,576.2 | 1.63× slower |
| argmin: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 512 × 4 | 3,064.6 | 4,977.1 | 1.62× slower |
| argmin: axis=0, width 9, float64, stepped, irregular **NumPy wins** | 512 × 9 | 6,157.1 | 9,990.5 | 1.62× slower |
| argmin: axis=0, width 17, float64, packed, periodic **NumPy wins** | 4,097 × 17 | 95,500.0 | 154,700.0 | 1.62× slower |
| argmin: axis=0, width 4, float64, packed, periodic **NumPy wins** | 512 × 4 | 3,125.0 | 5,058.3 | 1.62× slower |
| argmax: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 512 × 8 | 5,554.2 | 8,966.7 | 1.61× slower |
| argmin: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 512 × 64 | 51,400.0 | 82,966.7 | 1.61× slower |
| argmin: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 512 × 4 | 3,143.8 | 5,070.8 | 1.61× slower |
| argmax: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 512 × 64 | 53,866.6 | 86,733.3 | 1.61× slower |
| argmin: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 4,097 × 17 | 96,066.7 | 154,566.7 | 1.61× slower |
| argmin: axis=0, width 8, float64, packed, irregular **NumPy wins** | 512 × 8 | 5,437.5 | 8,683.3 | 1.60× slower |
| argmax: axis=0, width 8, float64, packed, periodic **NumPy wins** | 512 × 8 | 5,708.3 | 9,087.5 | 1.59× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 38,300.0 | 60,966.7 | 1.59× slower |
| argmin: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 512 × 9 | 6,038.1 | 9,585.7 | 1.59× slower |
| argmin: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 512 × 8 | 5,458.3 | 8,662.5 | 1.59× slower |
| argmin: axis=0, width 128, float64, packed, periodic **NumPy wins** | 512 × 128 | 102,633.3 | 162,533.4 | 1.58× slower |
| argmax: axis=0, width 128, float64, packed, periodic **NumPy wins** | 512 × 128 | 103,466.7 | 163,300.0 | 1.58× slower |
| argmax: axis=0, width 9, float64, stepped, periodic **NumPy wins** | 512 × 9 | 6,328.6 | 9,966.7 | 1.57× slower |
| argmin: axis=0, width 128, float64, reversed, periodic **NumPy wins** | 512 × 128 | 103,133.3 | 162,200.0 | 1.57× slower |
| stack: rank 3, bool, contiguous, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 39,066.7 | 61,100.0 | 1.56× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 475.0 | 741.7 | 1.56× slower |
| argmin: axis=0, width 128, float64, stepped, periodic **NumPy wins** | 512 × 128 | 111,966.7 | 174,500.0 | 1.56× slower |
| argmax: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 4,097 × 17 | 97,266.7 | 151,066.7 | 1.55× slower |
| argmax: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 4,097 × 17 | 105,900.0 | 164,400.0 | 1.55× slower |
| argmax: axis=0, width 9, float64, stepped, irregular **NumPy wins** | 4,097 × 9 | 51,633.3 | 79,900.0 | 1.55× slower |
| argmax: axis=0, width 17, float64, packed, periodic **NumPy wins** | 4,097 × 17 | 95,966.7 | 148,466.7 | 1.55× slower |
| argmax: axis=0, width 8, float64, stepped, periodic **NumPy wins** | 512 × 8 | 6,000.0 | 9,258.3 | 1.54× slower |
| argmin: axis=0, width 8, float64, packed, periodic **NumPy wins** | 512 × 8 | 5,583.3 | 8,604.2 | 1.54× slower |
| argmin: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 512 × 8 | 5,604.2 | 8,612.5 | 1.54× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 530.0 | 810.0 | 1.53× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 5,719.1 | 8,676.2 | 1.52× slower |
| linspace: subnormal scalar endpoints **NumPy wins** | 512 samples | 11,225.0 | 17,000.0 | 1.51× slower |
| argmin: axis=0, width 9, float64, stepped, periodic **NumPy wins** | 512 × 9 | 6,342.9 | 9,581.0 | 1.51× slower |
| argmax: axis=0, width 9, float64, stepped, periodic **NumPy wins** | 4,097 × 9 | 51,600.0 | 77,733.3 | 1.51× slower |
| Arguments: trace axes offset **NumPy wins** | 512 × 3 × 4, offset=1 | 8,450.0 | 12,690.0 | 1.50× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 6,114.3 | 9,161.9 | 1.50× slower |
| stack: rank 2, int64, column, axis=2 **NumPy wins** | 4,097 × 3 | 14,987.5 | 22,387.5 | 1.49× slower |
| linspace: subnormal scalar endpoints, retstep=True **NumPy wins** | 512 samples | 11,510.0 | 17,175.0 | 1.49× slower |
| stack: rank 2, float64, column, axis=2 **NumPy wins** | 4,097 × 3 | 15,025.0 | 22,350.0 | 1.49× slower |
| concatenate: rank 4, bool, contiguous, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 535,820.0 | 795,820.0 | 1.49× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 35,800.0 | 53,066.6 | 1.48× slower |
| argmax: axis=0, width 8, float64, stepped, irregular **NumPy wins** | 512 × 8 | 6,087.5 | 9,008.3 | 1.48× slower |
| argmin: axis=0, width 9, float64, stepped, irregular **NumPy wins** | 4,097 × 9 | 52,533.3 | 77,400.0 | 1.47× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 103,700.0 | 152,233.3 | 1.47× slower |
| argmin: axis=0, width 4, float64, stepped, irregular **NumPy wins** | 512 × 4 | 3,510.4 | 5,125.0 | 1.46× slower |
| argmin: axis=0, width 8, float64, stepped, irregular **NumPy wins** | 512 × 8 | 6,112.5 | 8,900.0 | 1.46× slower |
| argmin: axis=0, width 8, float64, stepped, periodic **NumPy wins** | 512 × 8 | 5,816.7 | 8,458.3 | 1.45× slower |
| argmax: axis=0, width 8, float64, stepped, irregular **NumPy wins** | 4,097 × 8 | 49,700.0 | 72,233.3 | 1.45× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 37,400.0 | 54,266.7 | 1.45× slower |
| argmin: axis=0, width 9, float64, stepped, periodic **NumPy wins** | 4,097 × 9 | 52,633.3 | 76,000.0 | 1.44× slower |
| concatenate: rank 4, bool, stepped, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 556,780.0 | 800,920.0 | 1.44× slower |
| argmin: axis=0, width 4, float64, stepped, periodic **NumPy wins** | 512 × 4 | 3,468.7 | 4,987.5 | 1.44× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 6,204.8 | 8,904.8 | 1.44× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 6,366.7 | 9,133.3 | 1.43× slower |
| argmax: axis=0, width 8, float64, stepped, periodic **NumPy wins** | 4,097 × 8 | 49,766.7 | 71,366.7 | 1.43× slower |
| argmax: axis=0, width 64, float64, columns, irregular **NumPy wins** | 4,097 × 64 | 59,400.0 | 83,133.3 | 1.40× slower |
| argmin: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 4,097 × 17 | 111,866.7 | 155,733.3 | 1.39× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 115,333.3 | 160,066.7 | 1.39× slower |
| argmax: axis=0, width 4, float64, packed, irregular **NumPy wins** | 512 × 4 | 3,077.1 | 4,243.8 | 1.38× slower |
| argmax: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 4,097 × 17 | 106,800.0 | 147,100.0 | 1.38× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 6,423.8 | 8,847.6 | 1.38× slower |
| argmin: axis=0, width 8, float64, stepped, periodic **NumPy wins** | 4,097 × 8 | 49,500.0 | 68,133.3 | 1.38× slower |
| argmin: axis=0, width 8, float64, stepped, irregular **NumPy wins** | 4,097 × 8 | 49,766.7 | 68,400.0 | 1.37× slower |
| Arguments: sort axis **NumPy wins** | 512 × 3, float64 | 31,960.0 | 43,805.0 | 1.37× slower |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 3,316.7 | 4,508.3 | 1.36× slower |
| argmax: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 512 × 4 | 3,085.4 | 4,193.8 | 1.36× slower |
| argmax: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 512 × 4 | 3,118.7 | 4,225.0 | 1.35× slower |
| argmin: axis=0, width 64, float64, columns, irregular **NumPy wins** | 4,097 × 64 | 60,200.0 | 81,533.3 | 1.35× slower |
| argmax: axis=0, width 128, float64, columns, irregular **NumPy wins** | 4,097 × 128 | 147,233.4 | 199,233.3 | 1.35× slower |
| argmin: axis=0, width 32, float64, columns, irregular **NumPy wins** | 4,097 × 32 | 34,966.7 | 47,166.7 | 1.35× slower |
| argmax: axis=0, width 32, float64, columns, irregular **NumPy wins** | 4,097 × 32 | 32,766.6 | 44,100.0 | 1.35× slower |
| Output reuse: stack: rank 1, bool, column, axis=0 **Below 2.0×** | 4,097 elements | 3,391.7 | 4,512.5 | 1.33× slower |
| stack: rank 1, bool, column, axis=0 **NumPy wins** | 4,097 elements | 3,466.7 | 4,583.3 | 1.32× slower |
| argmax: axis=0, width 4, float64, packed, periodic **NumPy wins** | 512 × 4 | 3,114.6 | 4,116.7 | 1.32× slower |
| stack: rank 3, float64, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 7,381.8 | 9,754.5 | 1.32× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 6,185.7 | 8,161.9 | 1.32× slower |
| stack: rank 1, bool, contiguous, axis=0 **NumPy wins** | 4,097 elements | 3,470.8 | 4,579.2 | 1.32× slower |
| stack: rank 3, int64, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 8,427.3 | 11,118.2 | 1.32× slower |
| argmin: axis=0, width 128, float64, columns, irregular **NumPy wins** | 4,097 × 128 | 158,800.0 | 207,566.7 | 1.31× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 110,733.3 | 143,366.7 | 1.29× slower |
| minimum **NumPy wins** | 35,937 × 1, float64 | 13,807.0 | 17,846.3 | 1.29× slower |
| argmin: axis=0, width 3, float64, packed, periodic **NumPy wins** | 512 × 3 | 2,715.4 | 3,501.5 | 1.29× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 110,800.0 | 142,700.0 | 1.29× slower |
| argmin: axis=0, width 3, float64, packed, irregular **NumPy wins** | 512 × 3 | 2,723.1 | 3,501.5 | 1.29× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 14,000.0 | 18,000.0 | 1.29× slower |
| argmin: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 512 × 3 | 2,740.0 | 3,507.7 | 1.28× slower |
| Arguments: norm keepdims **NumPy wins** | 512 × 3, float64 | 10,305.0 | 13,165.0 | 1.28× slower |
| argmin: axis=0, width 17, float64, columns, irregular **NumPy wins** | 4,097 × 17 | 17,666.7 | 22,500.0 | 1.27× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 111,066.7 | 140,966.7 | 1.27× slower |
| argmin: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 512 × 3 | 2,763.1 | 3,506.2 | 1.27× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 110,366.7 | 139,000.0 | 1.26× slower |
| stack: rank 2, bool, column, axis=2 **NumPy wins** | 576 × 3 | 4,129.8 | 5,147.4 | 1.25× slower |
| argmin: axis=0, width 3, float64, stepped, periodic **NumPy wins** | 512 × 3 | 2,810.8 | 3,503.1 | 1.25× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 14,485.7 | 18,014.3 | 1.24× slower |
| stack: rank 2, bool, column, axis=1 **NumPy wins** | 576 × 3 | 4,131.6 | 5,110.5 | 1.24× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 43,666.6 | 54,000.0 | 1.24× slower |
| argmax: axis=0, width 17, float64, columns, irregular **NumPy wins** | 4,097 × 17 | 18,400.0 | 22,733.3 | 1.24× slower |
| Arguments: repeat counts **NumPy wins** | 512 × 3, float64 | 7,895.0 | 9,745.0 | 1.23× slower |
| stack: rank 2, int64, column, axis=0 **NumPy wins** | 4,097 × 3 | 9,325.0 | 11,487.5 | 1.23× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 111,266.7 | 136,666.7 | 1.23× slower |
| argmin: axis=0, width 3, float64, stepped, irregular **NumPy wins** | 512 × 3 | 2,860.0 | 3,506.2 | 1.23× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 44,566.7 | 54,300.0 | 1.22× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 6,780.9 | 8,257.1 | 1.22× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 108,866.6 | 132,366.7 | 1.22× slower |
| argmax: axis=0, width 4, float64, stepped, periodic **NumPy wins** | 512 × 4 | 3,518.8 | 4,277.1 | 1.22× slower |
| argmax: axis=0, width 3, float64, packed, irregular **NumPy wins** | 512 × 3 | 2,664.6 | 3,236.9 | 1.21× slower |
| argmax: axis=0, width 4, float64, stepped, irregular **NumPy wins** | 512 × 4 | 3,504.2 | 4,250.0 | 1.21× slower |
| stack: rank 2, float64, column, axis=0 **NumPy wins** | 4,097 × 3 | 9,437.5 | 11,400.0 | 1.21× slower |
| argmax: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 512 × 3 | 2,678.5 | 3,235.4 | 1.21× slower |
| argmax: axis=0, width 3, float64, packed, periodic **NumPy wins** | 512 × 3 | 2,696.9 | 3,244.6 | 1.20× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 6,071.4 | 7,285.7 | 1.20× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 113,733.3 | 135,300.0 | 1.19× slower |
| argmax: axis=0, width 3, float64, stepped, irregular **NumPy wins** | 512 × 3 | 2,753.8 | 3,266.2 | 1.19× slower |
| argmax: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 512 × 3 | 2,738.5 | 3,243.1 | 1.18× slower |
| stack: rank 3, int64, column, axis=2 **NumPy wins** | 576 × 3 × 5 | 12,636.4 | 14,927.3 | 1.18× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,027.3 | 9,400.0 | 1.17× slower |
| argmax: axis=0, width 3, float64, stepped, periodic **NumPy wins** | 512 × 3 | 2,776.9 | 3,246.2 | 1.17× slower |
| stack: rank 3, int64, column, axis=3 **NumPy wins** | 576 × 3 × 5 | 12,718.2 | 14,854.6 | 1.17× slower |
| stack: rank 3, int64, column, axis=1 **NumPy wins** | 576 × 3 × 5 | 12,600.0 | 14,700.0 | 1.17× slower |
| stack: rank 3, float64, column, axis=1 **NumPy wins** | 576 × 3 × 5 | 11,118.2 | 12,954.5 | 1.17× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 113,200.0 | 131,533.3 | 1.16× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 35,166.7 | 40,633.3 | 1.16× slower |
| argmax: axis=0, width 64, float64, columns, irregular **NumPy wins** | 512 × 64 | 10,400.0 | 12,000.0 | 1.15× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 9 | 34,966.7 | 40,200.0 | 1.15× slower |
| argmax: axis=0, width 9, float64, columns, irregular **NumPy wins** | 4,097 × 9 | 11,433.3 | 13,133.3 | 1.15× slower |
| stack: rank 3, float64, column, axis=2 **NumPy wins** | 576 × 3 × 5 | 11,581.8 | 13,281.8 | 1.15× slower |
| argmax: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 4,097 × 64 | 885,900.0 | 1,015,833.3 | 1.15× slower |
| concatenate: rank 4, int64, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 14,751.0 | 16,896.0 | 1.15× slower |
| Arguments: argsort axis **NumPy wins** | 512 × 3, float64 | 37,975.0 | 43,495.0 | 1.15× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 35,066.7 | 40,066.7 | 1.14× slower |
| concatenate: rank 4, float64, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 14,806.0 | 16,914.5 | 1.14× slower |
| argmin: axis=0, width 8, float64, columns, irregular **NumPy wins** | 4,097 × 8 | 9,500.0 | 10,833.3 | 1.14× slower |
| stack: rank 3, float64, column, axis=3 **NumPy wins** | 576 × 3 × 5 | 11,681.8 | 13,309.1 | 1.14× slower |
| 2D reflected multiplication **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 4,099.9 | 1.14× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 34,966.7 | 39,733.3 | 1.14× slower |
| argmin: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 4,097 × 64 | 812,033.3 | 921,933.3 | 1.14× slower |
| argmax: axis=0, width 8, float64, columns, irregular **NumPy wins** | 4,097 × 8 | 9,700.0 | 10,966.7 | 1.13× slower |
| argmin: axis=0, width 9, float64, columns, irregular **NumPy wins** | 4,097 × 9 | 10,800.0 | 12,200.0 | 1.13× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 6,552.4 | 7,390.5 | 1.13× slower |
| concatenate: rank 4, int64, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 × 3 | 10,477.5 | 11,801.5 | 1.13× slower |
| 2D reflected true division **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 5,600.0 | 6,300.0 | 1.12× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 9 | 35,566.7 | 40,000.0 | 1.12× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 35,133.3 | 39,433.3 | 1.12× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 35,400.0 | 39,700.0 | 1.12× slower |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 43,700.0 | 48,966.7 | 1.12× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 43,966.7 | 49,166.7 | 1.12× slower |
| argmin: axis=0, width 64, float64, columns, irregular **NumPy wins** | 512 × 64 | 10,433.3 | 11,666.7 | 1.12× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 35,700.0 | 39,633.4 | 1.11× slower |
| 2D reflected subtraction **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 3,699.9 | 4,100.0 | 1.11× slower |
| stack: rank 3, bool, inner step, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 44,766.7 | 49,166.7 | 1.10× slower |
| hstack: rank 4, bool, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 14,413.0 | 15,807.0 | 1.10× slower |
| concatenate: rank 4, float64, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 × 3 | 10,540.0 | 11,511.0 | 1.09× slower |
| stack: rank 3, bool, reversed, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 44,400.0 | 48,466.7 | 1.09× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 44,900.0 | 48,900.0 | 1.09× slower |
| argmax: axis=0, width 4, float64, columns, irregular **NumPy wins** | 4,097 × 4 | 5,050.0 | 5,483.3 | 1.09× slower |
| concatenate: rank 4, bool, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 13,057.5 | 14,117.0 | 1.08× slower |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro **NumPy wins** | 576 × 2 × 3 × 3 | 22,737.5 | 24,555.0 | 1.08× slower |
| 2D reflected addition **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 3,800.0 | 4,100.0 | 1.08× slower |
| argmin: axis=0, width 128, float64, columns, irregular **NumPy wins** | 512 × 128 | 21,766.7 | 23,466.7 | 1.08× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 21,224.2 | 22,865.6 | 1.08× slower |
| argmin: axis=0, width 4, float64, columns, irregular **NumPy wins** | 4,097 × 4 | 5,016.7 | 5,383.3 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 80.0 | 85.5 | 1.07× slower |
| stack: rank 3, bool, contiguous, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 46,500.0 | 49,433.3 | 1.06× slower |
| stack: rank 3, bool, contiguous, axis=1 **NumPy wins** | 576 × 3 × 5 | 10,763.6 | 11,436.4 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 81.3 | 86.0 | 1.06× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 15,285.7 | 16,157.1 | 1.06× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 77,513.8 | 81,828.8 | 1.06× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 15,214.3 | 16,057.1 | 1.06× slower |
| concatenate: rank 3, float64, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 | 4,590.5 | 4,838.5 | 1.05× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 15,300.0 | 16,085.7 | 1.05× slower |
| argmax: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 4,097 × 64 | 893,733.3 | 939,133.3 | 1.05× slower |
| concatenate: rank 3, int64, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 | 4,379.0 | 4,598.5 | 1.05× slower |
| argmax: axis=0, width 3, float64, columns, irregular **NumPy wins** | 4,097 × 3 | 3,975.0 | 4,162.5 | 1.05× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,431.2 | 1,498.4 | 1.05× slower |
| argmin: axis=0, width 2, float64, columns, irregular **NumPy wins** | 4,097 × 2 | 2,950.0 | 3,083.3 | 1.05× slower |
| argmax: axis=0, width 32, float64, columns, irregular **NumPy wins** | 512 × 32 | 5,600.0 | 5,850.0 | 1.04× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,441.8 | 1,502.0 | 1.04× slower |
| Array method: tobytes **NumPy wins** | 3 elements | 99.0 | 103.0 | 1.04× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 15,171.4 | 15,700.0 | 1.03× slower |
| argmax: axis=0, width 64, float64, columns, periodic **NumPy wins** | 4,097 × 64 | 60,033.3 | 62,066.7 | 1.03× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 21,218.0 | 21,934.8 | 1.03× slower |
| Output reuse: stack: rank 3, bool, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 123,966.7 | 128,100.0 | 1.03× slower |
| argmin: axis=0, width 3, float64, columns, irregular **NumPy wins** | 4,097 × 3 | 4,012.5 | 4,137.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 79.0 | 81.3 | 1.03× slower |
| argmax: axis=0, width 128, float64, columns, irregular **NumPy wins** | 512 × 128 | 24,266.7 | 24,933.3 | 1.03× slower |
| stack: rank 2, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 | 11,612.5 | 11,887.5 | 1.02× slower |
| argmax: axis=0, width 128, float64, columns, periodic **NumPy wins** | 4,097 × 128 | 149,566.7 | 152,966.7 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 80.5 | 82.3 | 1.02× slower |
| argmin: axis=0, width 32, float64, columns, irregular **NumPy wins** | 512 × 32 | 5,616.7 | 5,733.3 | 1.02× slower |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 11,175.0 | 11,387.5 | 1.02× slower |
| argmax: axis=0, width 32, float64, columns, periodic **NumPy wins** | 4,097 × 32 | 32,500.0 | 33,100.0 | 1.02× slower |
| argmin: axis=0, width 128, float64, columns, periodic **NumPy wins** | 4,097 × 128 | 152,600.0 | 154,766.7 | 1.01× slower |
| Arguments: rollaxis start **NumPy wins** | 8 × 1 × 3, float64 | 837.2 | 845.8 | 1.01× slower |
| Output reuse: stack: rank 3, bool, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 128,766.6 | 129,666.7 | 1.01× slower |
| Output reuse: stack: rank 3, bool, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 131,500.0 | 132,400.0 | 1.01× slower |
| argmin: axis=0, width 64, float64, columns, periodic **NumPy wins** | 4,097 × 64 | 59,966.7 | 60,200.0 | 1.00× slower |
| Arguments: rollaxis start | 512 × 1 × 3, float64 | 910.0 | 910.0 | same speed |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 14,244.5 | 14,226.5 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 51.8 | 51.5 | 1.01× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 **Below 2.0×** | 4,097 × 3 | 33,087.5 | 32,837.5 | 1.01× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 **Below 2.0×** | 4,097 × 3 | 33,262.5 | 32,962.5 | 1.01× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 133,866.7 | 132,633.3 | 1.01× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 2,524.7 | 2,491.8 | 1.01× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 2,285.6 | 2,255.7 | 1.01× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 2,294.8 | 2,261.9 | 1.01× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 11,729.5 | 11,554.0 | 1.02× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 512 × 3 × 9 | 15,400.0 | 15,142.9 | 1.02× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,657,466.6 | 1,629,200.0 | 1.02× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 18,366.7 | 18,033.3 | 1.02× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 2,257.7 | 2,216.5 | 1.02× faster |
| Array protocol: len | 3 int64 elements | 52.3 | 51.2 | 1.02× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 2,361.9 | 2,305.2 | 1.02× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 57,900.0 | 56,433.3 | 1.03× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 2,333.0 | 2,270.1 | 1.03× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 5,914.3 | 5,754.7 | 1.03× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,735,433.4 | 1,687,333.3 | 1.03× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,013,960.0 | 984,840.0 | 1.03× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 751,633.4 | 729,466.7 | 1.03× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 44,730.7 | 43,384.6 | 1.03× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 37,600.0 | 36,466.7 | 1.03× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 2,290.7 | 2,217.5 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 255.1 | 247.0 | 1.03× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 11,697.0 | 11,289.5 | 1.04× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 512 × 3 × 9 | 14,971.4 | 14,442.9 | 1.04× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 2,434.0 | 2,344.3 | 1.04× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,598,800.0 | 1,532,466.7 | 1.04× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 856,233.3 | 819,866.7 | 1.04× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 512 × 3 × 9 | 15,485.7 | 14,800.0 | 1.05× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 16,208.0 | 15,490.0 | 1.05× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 16,253.0 | 15,497.5 | 1.05× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 2,296.9 | 2,186.6 | 1.05× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 9,151.3 | 8,709.5 | 1.05× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 13,169.0 | 12,503.5 | 1.05× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 2,385.6 | 2,262.9 | 1.05× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 2,337.1 | 2,213.4 | 1.06× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 8,736.4 | 8,272.7 | 1.06× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 2,975.0 | 2,816.7 | 1.06× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 10,782.3 | 10,193.7 | 1.06× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 **Below 2.0×** | 4,097 × 3 | 35,462.5 | 33,525.0 | 1.06× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 12,729.5 | 12,029.0 | 1.06× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 19,618.0 | 18,534.2 | 1.06× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 17,300.0 | 16,333.3 | 1.06× faster |
| log1p | 1,024 elements | 7,240.7 | 6,795.7 | 1.07× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 11,449.5 | 10,726.5 | 1.07× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 8,192.2 | 7,668.5 | 1.07× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 **Below 2.0×** | 576 × 3 × 5 | 19,600.0 | 18,318.2 | 1.07× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,656,900.0 | 1,542,400.0 | 1.07× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 19,727.3 | 18,345.5 | 1.08× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 19,772.7 | 18,354.5 | 1.08× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 27,026.8 | 25,087.3 | 1.08× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 304,600.0 | 282,140.0 | 1.08× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 512 × 3 × 9 | 16,071.4 | 14,857.1 | 1.08× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 12,410.7 | 11,468.3 | 1.08× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 2,369.1 | 2,187.6 | 1.08× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 7,612.5 | 7,007.3 | 1.09× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 8,153.0 | 7,496.0 | 1.09× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 3,494.0 | 3,211.5 | 1.09× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 16,273.5 | 14,957.5 | 1.09× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 10,366.7 | 9,500.0 | 1.09× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 27,639.0 | 25,324.5 | 1.09× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 4,097 × 3 × 9 | 152,600.0 | 139,766.7 | 1.09× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 4,097 × 3 × 9 | 156,566.7 | 143,333.3 | 1.09× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 13,002.5 | 11,895.5 | 1.09× faster |
| arcsinh | 1,024 elements | 17,734.2 | 16,215.3 | 1.09× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 308,220.0 | 281,560.0 | 1.09× faster |
| stack: rank 3, bool, inner step, axis=0 | 576 × 3 × 5 | 9,318.2 | 8,509.1 | 1.10× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 58,333.3 | 53,233.3 | 1.10× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 4,097 × 3 × 9 | 156,700.0 | 142,833.3 | 1.10× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 9,751.2 | 8,888.3 | 1.10× faster |
| log | 1,024 elements | 5,423.5 | 4,933.5 | 1.10× faster |
| log2 | 1,024 elements | 8,674.0 | 7,886.7 | 1.10× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 58,866.6 | 53,466.7 | 1.10× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 91,627.5 | 83,068.0 | 1.10× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 4,097 × 9 | 47,733.3 | 43,266.7 | 1.10× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 4,097 × 9 | 46,833.3 | 42,400.0 | 1.10× faster |
| log10 | 1,024 elements | 5,853.8 | 5,286.0 | 1.11× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 4,097 × 9 | 46,900.0 | 42,333.3 | 1.11× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 62,566.7 | 56,433.3 | 1.11× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 9,500.0 | 8,566.7 | 1.11× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 9,694.5 | 8,718.2 | 1.11× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,632,366.6 | 1,465,600.0 | 1.11× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 6,690.5 | 6,001.2 | 1.11× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 6,250.0 | 5,593.5 | 1.12× faster |
| sinh | 1,024 elements | 8,308.0 | 7,435.3 | 1.12× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 6,201.5 | 5,531.5 | 1.12× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 512 × 3 × 9 | 18,385.7 | 16,385.7 | 1.12× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 20,618.2 | 18,363.6 | 1.12× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 1,607,466.7 | 1,428,966.7 | 1.12× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 512 × 3 × 9 | 18,871.4 | 16,757.1 | 1.13× faster |
| Array method: tolist | 3 elements | 135.8 | 120.5 | 1.13× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 10,633.3 | 9,433.4 | 1.13× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 512 × 3 × 9 | 18,428.6 | 16,328.6 | 1.13× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 152,800.0 | 135,166.6 | 1.13× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 11,275.0 | 9,962.5 | 1.13× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 1,630,633.3 | 1,440,666.7 | 1.13× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 437,033.3 | 386,000.0 | 1.13× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 11,237.5 | 9,912.5 | 1.13× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 31,600.0 | 27,866.7 | 1.13× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 12,100.0 | 10,662.5 | 1.13× faster |
| expm1 | 1,024 elements | 6,202.7 | 5,464.8 | 1.14× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 32,866.7 | 28,833.3 | 1.14× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 11,500.0 | 10,087.5 | 1.14× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 5,930.0 | 5,200.0 | 1.14× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 9,400.0 | 8,200.0 | 1.15× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 157,500.0 | 137,333.3 | 1.15× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 33,733.3 | 29,400.0 | 1.15× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 31,633.3 | 27,566.7 | 1.15× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 8,243.0 | 7,182.7 | 1.15× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 12,050.0 | 10,500.0 | 1.15× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 22,082.2 | 19,224.7 | 1.15× faster |
| arcsin | 1,024 elements | 6,599.5 | 5,737.5 | 1.15× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 46,833.3 | 40,666.7 | 1.15× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 6,400.0 | 5,545.0 | 1.15× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 426,333.4 | 369,333.4 | 1.15× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 9 | 47,600.0 | 41,200.0 | 1.16× faster |
| Arguments: asarray copy | 8 × 3, float64 | 137.5 | 118.8 | 1.16× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 11,875.0 | 10,212.5 | 1.16× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 80,479.2 | 69,204.5 | 1.16× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 3,308,866.6 | 2,845,133.3 | 1.16× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 512 × 3 × 9 | 18,800.0 | 16,100.0 | 1.17× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 9 | 47,600.0 | 40,733.3 | 1.17× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 512 × 3 × 9 | 18,442.8 | 15,771.4 | 1.17× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 792,166.6 | 676,200.0 | 1.17× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 512 × 9 | 6,895.2 | 5,885.7 | 1.17× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 771,933.4 | 658,900.0 | 1.17× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 512 × 9 | 6,871.4 | 5,861.9 | 1.17× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 512 × 9 | 7,061.9 | 6,023.8 | 1.17× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 512 × 3 × 9 | 18,842.9 | 16,071.4 | 1.17× faster |
| Arguments: array copy | 8 × 3, float64 | 140.7 | 120.0 | 1.17× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,494.7 | 61,700.2 | 1.17× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 155,833.4 | 132,566.7 | 1.18× faster |
| Array method: tolist | 1,024 elements | 17,016.0 | 14,473.0 | 1.18× faster |
| exp | 1,024 elements | 5,449.2 | 4,632.3 | 1.18× faster |
| negative | 1,024 elements | 693.2 | 588.1 | 1.18× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 20,733.3 | 17,533.4 | 1.18× faster |
| Array protocol: reversed | 3 int64 elements | 329.5 | 278.4 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 219.0 | 185.0 | 1.18× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,664,166.6 | 1,402,733.3 | 1.19× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,232.5 | 48,960.7 | 1.19× faster |
| arange: descending float | 10,000 elements | 5,391.8 | 4,527.8 | 1.19× faster |
| Arguments: array copy | 512 × 3, float64 | 155.0 | 130.0 | 1.19× faster |
| Arguments: asarray copy | 512 × 3, float64 | 155.0 | 130.0 | 1.19× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 31,874.2 | 26,674.7 | 1.19× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,874.3 | 3,221.7 | 1.20× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 427,300.0 | 354,966.7 | 1.20× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,690.9 | 7,218.2 | 1.20× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 7,166.7 | 5,947.6 | 1.20× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 512 × 17 | 3,736.4 | 3,100.0 | 1.21× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 512 × 9 | 7,019.0 | 5,814.3 | 1.21× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 512 × 17 | 4,018.2 | 3,327.3 | 1.21× faster |
| sin out **Below 2.0×** | 512 elements | 2,970.0 | 2,445.0 | 1.21× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 764,533.3 | 628,033.3 | 1.22× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 4,940.8 | 4,056.8 | 1.22× faster |
| arange: integer step float dtype | 10,000 elements | 5,376.2 | 4,408.0 | 1.22× faster |
| arange: float stop | 10,000 elements | 5,244.2 | 4,294.8 | 1.22× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 512 × 9 | 7,104.8 | 5,809.5 | 1.22× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,016.7 | 4,100.0 | 1.22× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 398,066.6 | 324,300.0 | 1.23× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 386,533.3 | 314,766.7 | 1.23× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,918.2 | 7,245.5 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| arange: fractional step | 10,000 elements | 5,419.5 | 4,401.5 | 1.23× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,905.7 | 1,547.3 | 1.23× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 811,866.6 | 658,666.6 | 1.23× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 799,833.3 | 648,533.3 | 1.23× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,099.9 | 1,700.0 | 1.24× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 997,880.0 | 806,640.0 | 1.24× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 1,811.0 | 1,460.5 | 1.24× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 416,300.0 | 334,933.4 | 1.24× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 **Below 2.0×** | 576 × 3 | 2,764.9 | 2,221.1 | 1.24× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 303.7 | 244.0 | 1.24× faster |
| Arguments: ravel multi index modes | 512 elements | 4,110.0 | 3,300.0 | 1.25× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 3,308,500.0 | 2,651,000.0 | 1.25× faster |
| arange: float dtype | 10,000 elements | 5,226.5 | 4,184.0 | 1.25× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,910.5 | 1,527.0 | 1.25× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 2,700.0 | 2,150.0 | 1.26× faster |
| Array method: reshape | 1,024 elements | 225.9 | 179.6 | 1.26× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 153,266.7 | 121,866.7 | 1.26× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 152,300.0 | 121,033.3 | 1.26× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 14,500.0 | 11,450.0 | 1.27× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 30,419.4 | 24,002.3 | 1.27× faster |
| arctan | 1,024 elements | 5,839.2 | 4,603.3 | 1.27× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 14,437.5 | 11,375.0 | 1.27× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,928.0 | 1,519.0 | 1.27× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 158,800.0 | 124,933.4 | 1.27× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 2,011.5 | 1,579.5 | 1.27× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,166.7 | 4,050.0 | 1.28× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 79,700.0 | 62,466.6 | 1.28× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,924.8 | 1,505.0 | 1.28× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 155,133.4 | 121,266.7 | 1.28× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 11,233.3 | 8,766.7 | 1.28× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,667.1 | 2,081.4 | 1.28× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 156,266.7 | 121,900.0 | 1.28× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 22,733.4 | 17,733.3 | 1.28× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 79,666.7 | 62,133.3 | 1.28× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 154,700.0 | 120,533.3 | 1.28× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,517.2 | 10,522.0 | 1.28× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 24,208.0 | 18,835.5 | 1.29× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,936.5 | 1,506.3 | 1.29× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| sort | 16 × 64, bool, strided axis 0 | 13,066.7 | 10,136.0 | 1.29× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 5,466.7 | 4,233.3 | 1.29× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 9,509.1 | 7,363.6 | 1.29× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 156,266.7 | 120,900.0 | 1.29× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 157,533.3 | 121,866.7 | 1.29× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 9,545.5 | 7,381.8 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,599.7 | 10,509.0 | 1.29× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 9,427.3 | 7,272.7 | 1.30× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 157,200.0 | 121,266.7 | 1.30× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 47,766.7 | 36,733.3 | 1.30× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 400,133.4 | 307,566.7 | 1.30× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 14,937.5 | 11,475.0 | 1.30× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 153,466.7 | 117,833.3 | 1.30× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 47,466.7 | 36,433.3 | 1.30× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 1,629.7 | 1,250.8 | 1.30× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 48,400.0 | 37,100.0 | 1.30× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 48,266.7 | 36,966.7 | 1.31× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 74,100.0 | 56,733.3 | 1.31× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 47,700.0 | 36,500.0 | 1.31× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 47,466.7 | 36,266.7 | 1.31× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 174.8 | 133.5 | 1.31× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 14,787.5 | 11,287.5 | 1.31× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 47,800.0 | 36,466.7 | 1.31× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 81,100.0 | 61,800.0 | 1.31× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 828,343.5 | 631,166.3 | 1.31× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 406,600.0 | 309,700.0 | 1.31× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 84,300.0 | 64,133.3 | 1.31× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 3,030.5 | 2,305.5 | 1.31× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 47,400.0 | 36,000.0 | 1.32× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 4,097 × 3 × 9 | 152,166.7 | 115,233.4 | 1.32× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 48,600.0 | 36,766.6 | 1.32× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 793,366.7 | 599,966.7 | 1.32× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 4,097 × 9 | 48,766.6 | 36,833.3 | 1.32× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,137.5 | 3,125.0 | 1.32× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 19,828.6 | 14,971.4 | 1.32× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 5,263.5 | 3,966.5 | 1.33× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 4,097 × 3 × 9 | 155,233.4 | 116,933.3 | 1.33× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 15,725.0 | 11,837.5 | 1.33× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 277.0 | 208.5 | 1.33× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 850,456.5 | 640,025.8 | 1.33× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 19,300.0 | 14,514.3 | 1.33× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 401,666.7 | 301,700.0 | 1.33× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 802.0 | 602.0 | 1.33× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 85,800.0 | 64,400.0 | 1.33× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 19,757.1 | 14,828.6 | 1.33× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 71,700.0 | 53,800.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 72,366.6 | 54,266.7 | 1.33× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 48,900.0 | 36,666.7 | 1.33× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 73,866.7 | 55,366.7 | 1.33× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 73,266.7 | 54,900.0 | 1.33× faster |
| logical and: int64 / float scalar first | 10,000 elements | 15,861.2 | 11,883.2 | 1.33× faster |
| power | 3 elements | 483.5 | 362.1 | 1.34× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 4,097 × 9 | 49,000.0 | 36,666.7 | 1.34× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 368,866.7 | 275,633.3 | 1.34× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 81,733.3 | 61,066.7 | 1.34× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 15,860.5 | 11,848.0 | 1.34× faster |
| Output reuse: clip **Below 2.0×** | 512 × 3, float64 | 2,851.2 | 2,128.8 | 1.34× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 77,500.0 | 57,833.3 | 1.34× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 816.5 | 609.0 | 1.34× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 72,666.7 | 54,166.7 | 1.34× faster |
| Arguments: astype copy | 8 × 3, float64 | 146.2 | 109.0 | 1.34× faster |
| pow | 3 elements | 480.3 | 357.7 | 1.34× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 6,066.7 | 4,514.3 | 1.34× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 74,233.4 | 55,233.3 | 1.34× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 840,673.3 | 624,834.2 | 1.35× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 25,275.0 | 18,775.0 | 1.35× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 85,233.3 | 63,266.7 | 1.35× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 25,350.0 | 18,812.5 | 1.35× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 25,350.0 | 18,800.0 | 1.35× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 4,956.1 | 3,673.7 | 1.35× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 836,497.2 | 619,761.8 | 1.35× faster |
| logical and: int64 / float scalar | 10,000 elements | 16,070.7 | 11,904.8 | 1.35× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 19,700.0 | 14,585.7 | 1.35× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 19,671.4 | 14,557.1 | 1.35× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 795,166.7 | 588,166.6 | 1.35× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 3,335,200.0 | 2,463,300.0 | 1.35× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 157,900.0 | 116,600.0 | 1.35× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 78,233.3 | 57,666.6 | 1.36× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,022,900.0 | 753,240.0 | 1.36× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 790.7 | 581.8 | 1.36× faster |
| arange: integer step | 10,000 elements | 3,718.5 | 2,735.3 | 1.36× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 19,771.4 | 14,542.9 | 1.36× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 74,766.7 | 54,933.4 | 1.36× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 764.8 | 561.0 | 1.36× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 512 × 3 × 9 | 19,828.6 | 14,542.9 | 1.36× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 4,097 × 9 | 47,766.6 | 35,033.3 | 1.36× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 19,771.4 | 14,500.0 | 1.36× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 25,825.0 | 18,900.0 | 1.37× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,237.5 | 3,100.0 | 1.37× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 4,097 × 3 × 9 | 159,033.3 | 116,266.7 | 1.37× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 19,957.1 | 14,585.7 | 1.37× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,476.2 | 1,809.5 | 1.37× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 26,250.0 | 19,175.0 | 1.37× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 74,133.3 | 54,133.3 | 1.37× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 149,300.0 | 108,933.3 | 1.37× faster |
| Arguments: empty dtype | 8 × 3, int64 | 291.3 | 212.5 | 1.37× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 20,214.3 | 14,742.9 | 1.37× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 16,543.5 | 12,064.8 | 1.37× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 10,352.4 | 7,547.6 | 1.37× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 5,008.8 | 3,649.1 | 1.37× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 89,233.3 | 65,000.0 | 1.37× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 19,671.4 | 14,328.6 | 1.37× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 12,445.5 | 9,063.6 | 1.37× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 10,352.4 | 7,538.1 | 1.37× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 152,500.0 | 111,000.0 | 1.37× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 12,809.1 | 9,318.2 | 1.37× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 10,361.9 | 7,533.3 | 1.38× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 74,066.7 | 53,833.3 | 1.38× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,427.3 | 2,490.9 | 1.38× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 25,712.5 | 18,687.5 | 1.38× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 802.0 | 582.5 | 1.38× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 11,666.6 | 8,466.7 | 1.38× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 4,097 × 3 × 9 | 155,966.7 | 113,166.7 | 1.38× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 3,400,000.0 | 2,466,933.3 | 1.38× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 777.5 | 563.8 | 1.38× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 126,093.0 | 91,399.8 | 1.38× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 72,733.3 | 52,700.0 | 1.38× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 512 × 3 × 9 | 20,100.0 | 14,557.2 | 1.38× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 13,927.0 | 10,084.0 | 1.38× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 148,566.7 | 107,566.7 | 1.38× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 150,333.3 | 108,833.3 | 1.38× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 4,097 × 3 × 9 | 154,033.3 | 111,400.0 | 1.38× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 **Below 2.0×** | 4,097 elements | 6,275.0 | 4,537.5 | 1.38× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 73,066.7 | 52,800.0 | 1.38× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 6,228.6 | 4,500.0 | 1.38× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 16,322.0 | 11,792.0 | 1.38× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 152,666.7 | 110,200.0 | 1.39× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 4,097 × 9 | 47,566.7 | 34,333.4 | 1.39× faster |
| Array method: transpose | 3 elements | 301.2 | 217.2 | 1.39× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 26,125.0 | 18,837.5 | 1.39× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 4,097 × 9 | 48,333.4 | 34,833.3 | 1.39× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 26,525.0 | 19,112.5 | 1.39× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 6,391.7 | 4,604.2 | 1.39× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 5,833.3 | 4,200.0 | 1.39× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 125,565.5 | 90,368.7 | 1.39× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 26,575.0 | 19,125.0 | 1.39× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 13,409.1 | 9,636.4 | 1.39× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,320.8 | 1,666.7 | 1.39× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,796.5 | 9,892.5 | 1.39× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 27,000.0 | 19,350.0 | 1.40× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 **Below 2.0×** | 576 × 3 | 7,182.5 | 5,138.6 | 1.40× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 13,163.6 | 9,409.1 | 1.40× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 4,097 × 9 | 47,966.7 | 34,266.7 | 1.40× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 **Below 2.0×** | 576 × 3 | 7,219.3 | 5,154.4 | 1.40× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 73,866.7 | 52,733.3 | 1.40× faster |
| Output reuse: nanmax along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 33,358.7 | 23,803.3 | 1.40× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 6,458.3 | 4,608.3 | 1.40× faster |
| Array method: reshape | 3 elements | 226.7 | 161.7 | 1.40× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 152,400.0 | 108,700.0 | 1.40× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 4,097 × 9 | 48,333.4 | 34,466.7 | 1.40× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 79,066.7 | 56,366.7 | 1.40× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 10,644.3 | 7,587.8 | 1.40× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 6,366.7 | 4,537.5 | 1.40× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 16,887.5 | 12,025.0 | 1.40× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 79,333.4 | 56,433.3 | 1.41× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 3,187.7 | 2,266.7 | 1.41× faster |
| Arguments: empty dtype | 512 × 3, int64 | 380.0 | 270.0 | 1.41× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 4,097 × 3 × 9 | 156,966.7 | 111,433.3 | 1.41× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 13,263.6 | 9,400.0 | 1.41× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 512 × 3 × 9 | 19,914.3 | 14,085.7 | 1.41× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 7,650.0 | 5,400.0 | 1.42× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 4,097 × 9 | 48,233.4 | 34,033.3 | 1.42× faster |
| float64 | scalar 3 | 138.3 | 97.5 | 1.42× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 6,033.3 | 4,252.4 | 1.42× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 153,033.3 | 107,800.0 | 1.42× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 157,766.7 | 111,133.3 | 1.42× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 7,623.8 | 5,366.7 | 1.42× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,700.0 | 1,900.0 | 1.42× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 7,843.5 | 5,509.0 | 1.42× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 26,462.5 | 18,575.0 | 1.42× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 11,000.0 | 7,719.1 | 1.43× faster |
| Output reuse: nanmin along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 33,361.5 | 23,377.2 | 1.43× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 158,533.3 | 111,066.7 | 1.43× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 18,468.5 | 12,936.5 | 1.43× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 10,923.8 | 7,642.9 | 1.43× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 7,461.9 | 5,200.0 | 1.43× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 26,387.5 | 18,375.0 | 1.44× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 16,948.3 | 11,790.0 | 1.44× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 512 × 3 × 9 | 19,842.9 | 13,800.0 | 1.44× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 512 × 3 × 9 | 19,885.7 | 13,800.0 | 1.44× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 13,172.7 | 9,136.4 | 1.44× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 7,542.9 | 5,228.6 | 1.44× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 63,566.6 | 44,033.3 | 1.44× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 13,232.0 | 9,164.0 | 1.44× faster |
| float64 | scalar 1,024 | 139.0 | 96.2 | 1.44× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 4,097 × 3 × 9 | 163,266.7 | 113,000.0 | 1.44× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 7,509.5 | 5,195.2 | 1.45× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 64,300.0 | 44,466.7 | 1.45× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 3,231.0 | 2,234.0 | 1.45× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 8,549.9 | 5,900.0 | 1.45× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 13,736.4 | 9,463.6 | 1.45× faster |
| Arguments: ravel multi index modes | 8 elements | 1,181.5 | 813.8 | 1.45× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 7,885.7 | 5,428.6 | 1.45× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 18,764.0 | 12,905.0 | 1.45× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 18,736.5 | 12,883.5 | 1.45× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 67,633.3 | 46,500.0 | 1.45× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 26,750.0 | 18,375.0 | 1.46× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 47,700.0 | 32,733.3 | 1.46× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 4,252.3 | 2,916.9 | 1.46× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 5,928.6 | 4,066.7 | 1.46× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 67,233.3 | 46,100.0 | 1.46× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 20,085.7 | 13,771.4 | 1.46× faster |
| Array method: transpose | 1,024 elements | 303.7 | 208.2 | 1.46× faster |
| arange: integer step float dtype | 576 elements | 704.7 | 482.7 | 1.46× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,259,800.0 | 1,547,800.0 | 1.46× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 4,256.9 | 2,915.4 | 1.46× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 11,161.9 | 7,642.9 | 1.46× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 4,175.4 | 2,858.5 | 1.46× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 437,966.7 | 299,633.3 | 1.46× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 **Below 2.0×** | 576 × 3 | 7,552.6 | 5,163.2 | 1.46× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 7,600.0 | 5,195.2 | 1.46× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 10,847.6 | 7,414.3 | 1.46× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 11,209.5 | 7,647.6 | 1.47× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 154,866.7 | 105,633.3 | 1.47× faster |
| Output reuse: logical or **Below 2.0×** | 128 × 256, float64, column-major input and output | 28,329.9 | 19,318.2 | 1.47× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,500.0 | 1.47× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 512 × 9 | 7,804.8 | 5,319.0 | 1.47× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 154,333.3 | 105,133.3 | 1.47× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 1,700.0 | 1.47× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 72,966.7 | 49,600.0 | 1.47× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 155,166.6 | 105,433.4 | 1.47× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 47,733.3 | 32,433.3 | 1.47× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 48,200.0 | 32,733.3 | 1.47× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 11,290.5 | 7,666.7 | 1.47× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 47,800.0 | 32,433.3 | 1.47× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 10,995.2 | 7,452.4 | 1.48× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 4,435.4 | 3,006.2 | 1.48× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 11,247.6 | 7,619.0 | 1.48× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 20,357.1 | 13,785.7 | 1.48× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 71,733.3 | 48,566.7 | 1.48× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 413,560.0 | 279,700.0 | 1.48× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 73,466.6 | 49,666.7 | 1.48× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 48,100.0 | 32,466.7 | 1.48× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 49,033.3 | 33,066.7 | 1.48× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,851.5 | 2,596.5 | 1.48× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 58,933.3 | 39,700.0 | 1.48× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,191.7 | 2,150.0 | 1.48× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 72,800.0 | 49,033.4 | 1.48× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 25,287.5 | 17,025.0 | 1.49× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 25,325.0 | 17,050.0 | 1.49× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 610.0 | 410.0 | 1.49× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 10,061.9 | 6,757.1 | 1.49× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 25,362.5 | 17,025.0 | 1.49× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 14,090.9 | 9,454.5 | 1.49× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 20,114.3 | 13,485.7 | 1.49× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 7,861.9 | 5,266.7 | 1.49× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 408,533.3 | 273,466.7 | 1.49× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 7,909.5 | 5,290.5 | 1.50× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 10,295.2 | 6,885.7 | 1.50× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 4,400.0 | 2,941.5 | 1.50× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 7,842.9 | 5,242.9 | 1.50× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 20,457.1 | 13,671.4 | 1.50× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 4,520.0 | 3,020.0 | 1.50× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 74,366.7 | 49,633.3 | 1.50× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,944.5 | 1,297.7 | 1.50× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 51,566.7 | 34,366.7 | 1.50× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 11,147.6 | 7,423.8 | 1.50× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 4,392.3 | 2,924.6 | 1.50× faster |
| sqrt | 1,024 elements | 1,150.8 | 766.2 | 1.50× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 7,819.0 | 5,204.8 | 1.50× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 471,020.0 | 313,480.0 | 1.50× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 10,376.2 | 6,904.8 | 1.50× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 107,866.7 | 71,733.3 | 1.50× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 72,966.7 | 48,500.0 | 1.50× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 6,061.9 | 4,028.6 | 1.50× faster |
| floor | 1,024 elements | 717.1 | 476.4 | 1.51× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 12,448.5 | 8,263.5 | 1.51× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 19,871.4 | 13,171.4 | 1.51× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 45,331.5 | 30,045.0 | 1.51× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 6,209.5 | 4,114.3 | 1.51× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 13,034.5 | 8,607.5 | 1.51× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 1,650.0 | 1.52× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,597.2 | 1,710.2 | 1.52× faster |
| 2D add with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,412.9 | 929.7 | 1.52× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 7,995.2 | 5,252.4 | 1.52× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 45,250.0 | 29,712.5 | 1.52× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,236.3 | 2,124.6 | 1.52× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 11,381.8 | 7,463.6 | 1.52× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 4,475.4 | 2,926.2 | 1.53× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 78,133.3 | 50,866.7 | 1.54× faster |
| Output reuse: logical not **Below 2.0×** | 128 × 256, float64, column-major input and output | 20,171.6 | 13,130.1 | 1.54× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 61,066.7 | 39,733.3 | 1.54× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 7,714.3 | 5,014.3 | 1.54× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,470.8 | 1,604.2 | 1.54× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 20,214.3 | 13,114.3 | 1.54× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,672.7 | 2,381.8 | 1.54× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,200.0 | 2,075.0 | 1.54× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 51,433.3 | 33,333.4 | 1.54× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 16,334.3 | 10,578.5 | 1.54× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 4,273.8 | 2,767.7 | 1.54× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 11,476.2 | 7,428.6 | 1.54× faster |
| add | 3 elements | 436.7 | 282.6 | 1.54× faster |
| Arguments: empty like shape | 8 × 3, float64 | 426.5 | 276.0 | 1.55× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 561.7 | 363.5 | 1.55× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,671.4 | 1,728.6 | 1.55× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 61,866.7 | 40,000.0 | 1.55× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 20,014.3 | 12,928.6 | 1.55× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 51,400.0 | 33,100.0 | 1.55× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 35,937 × 3 | 150,580.0 | 96,780.0 | 1.56× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 7,738.1 | 4,971.4 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 74,500.0 | 47,833.3 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 73,833.4 | 47,400.0 | 1.56× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 51,733.3 | 33,166.7 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 72,900.0 | 46,733.3 | 1.56× faster |
| argsort | 64 × 64, bool, strided axis 0 | 27,945.3 | 17,908.7 | 1.56× faster |
| ceil | 1,024 elements | 737.5 | 472.5 | 1.56× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 111,900.0 | 71,566.7 | 1.56× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 3,182.5 | 2,035.0 | 1.56× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 8,142.9 | 5,204.8 | 1.56× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 21,820.9 | 13,942.9 | 1.57× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 48,787.0 | 31,163.0 | 1.57× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,637.7 | 2,319.3 | 1.57× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 74,666.7 | 47,600.0 | 1.57× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 605.5 | 386.0 | 1.57× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 74,433.4 | 47,400.0 | 1.57× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 4,369.2 | 2,781.5 | 1.57× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 510.3 | 324.8 | 1.57× faster |
| sqrt out **Below 2.0×** | 512 elements | 770.0 | 490.0 | 1.57× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 20,542.9 | 13,071.4 | 1.57× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 73,000.0 | 46,433.3 | 1.57× faster |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 198,865.5 | 126,484.7 | 1.57× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 114,866.7 | 72,966.7 | 1.57× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 44,740.0 | 28,400.0 | 1.58× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,709.1 | 9,327.3 | 1.58× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 26,600.2 | 16,862.2 | 1.58× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 4,313.8 | 2,732.3 | 1.58× faster |
| subtract | 3 elements | 429.4 | 271.9 | 1.58× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 20,542.9 | 12,985.7 | 1.58× faster |
| Array method: ravel | 3 elements | 148.8 | 94.0 | 1.58× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 25,900.0 | 16,362.5 | 1.58× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 4,680.0 | 2,950.8 | 1.59× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 4,618.5 | 2,906.2 | 1.59× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 26,200.0 | 16,475.0 | 1.59× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 116,333.3 | 73,100.0 | 1.59× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 16,521.0 | 10,373.3 | 1.59× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 572.5 | 359.3 | 1.59× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 26,237.5 | 16,462.5 | 1.59× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 115,533.3 | 72,466.6 | 1.59× faster |
| minimum | 512 × 1, float64 | 703.2 | 440.8 | 1.60× faster |
| Array method: ravel | 1,024 elements | 148.7 | 93.1 | 1.60× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 4,753.8 | 2,975.4 | 1.60× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 400.0 | 250.0 | 1.60× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 6,495.2 | 4,057.1 | 1.60× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 4,753.8 | 2,963.1 | 1.60× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 1,169.0 | 728.5 | 1.60× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 12,857.0 | 8,007.0 | 1.61× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 40,500.0 | 25,200.0 | 1.61× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 16,912.5 | 10,512.5 | 1.61× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 534,562.5 | 331,917.8 | 1.61× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 16,972.7 | 10,536.4 | 1.61× faster |
| iterable | 3 elements | 129.0 | 80.0 | 1.61× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 23,509.1 | 14,572.7 | 1.61× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 64,100.0 | 39,733.3 | 1.61× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 7,742.9 | 4,785.7 | 1.62× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,049.9 | 1.62× faster |
| iterable | 1,024 elements | 129.8 | 80.0 | 1.62× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 4,716.9 | 2,906.2 | 1.62× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 26,675.0 | 16,425.0 | 1.62× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 26,737.5 | 16,450.0 | 1.63× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 27,000.0 | 16,587.5 | 1.63× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 6,490.5 | 3,985.7 | 1.63× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 1,456.5 | 894.0 | 1.63× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 2,173.0 | 1,330.7 | 1.63× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 17,536.4 | 10,736.4 | 1.63× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 117,066.7 | 71,633.3 | 1.63× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 8,123.8 | 4,966.7 | 1.64× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 8,090.5 | 4,942.9 | 1.64× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 17,265.5 | 10,538.5 | 1.64× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 7,781.0 | 4,747.6 | 1.64× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 523.3 | 319.2 | 1.64× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 24,579.5 | 14,989.0 | 1.64× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 15,112.5 | 9,212.5 | 1.64× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 453.5 | 276.3 | 1.64× faster |
| multiply | 3 elements | 444.8 | 270.7 | 1.64× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 15,200.0 | 9,250.0 | 1.64× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 10,985.7 | 6,676.2 | 1.65× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 8,119.0 | 4,933.3 | 1.65× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 11,090.5 | 6,738.1 | 1.65× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 11,033.3 | 6,700.0 | 1.65× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 8,371.4 | 5,081.0 | 1.65× faster |
| minimum | 1,024 elements | 798.0 | 483.4 | 1.65× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 9,713.5 | 5,880.5 | 1.65× faster |
| Output reuse: logical and **Below 2.0×** | 128 × 256, float64, column-major input and output | 32,318.6 | 19,563.7 | 1.65× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,375.0 | 2,042.7 | 1.65× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 9,810.5 | 5,936.0 | 1.65× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 17,627.3 | 10,663.6 | 1.65× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 9,570.5 | 5,786.5 | 1.65× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 877,220.0 | 528,860.0 | 1.66× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 13,754.5 | 8,281.8 | 1.66× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 15,618.2 | 9,400.0 | 1.66× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 14,309.1 | 8,609.1 | 1.66× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 510.3 | 306.8 | 1.66× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 10,626.5 | 6,384.5 | 1.66× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 4,155.7 | 2,496.5 | 1.66× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 8,191.5 | 4,918.0 | 1.67× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 21,245.5 | 12,754.5 | 1.67× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 600.0 | 1.67× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 600.0 | 360.0 | 1.67× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 17,990.9 | 10,790.9 | 1.67× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 25,050.5 | 15,007.5 | 1.67× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 8,208.0 | 4,915.5 | 1.67× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 873,500.0 | 522,360.0 | 1.67× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 13,303.5 | 7,951.5 | 1.67× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 21,554.6 | 12,872.7 | 1.67× faster |
| arange: integer step | 576 elements | 679.2 | 405.5 | 1.68× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 17,837.5 | 10,600.0 | 1.68× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 509.8 | 302.7 | 1.68× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 24,645.5 | 14,618.2 | 1.69× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 16,000.0 | 9,445.5 | 1.69× faster |
| trunc | 1,024 elements | 774.5 | 457.0 | 1.69× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 9,983.0 | 5,888.0 | 1.70× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 2,255.0 | 1,330.0 | 1.70× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 17,512.5 | 10,325.0 | 1.70× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 4,483.1 | 2,643.1 | 1.70× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 15,825.0 | 9,300.0 | 1.70× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 131,266.7 | 77,133.3 | 1.70× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 16,125.0 | 9,475.0 | 1.70× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 472.0 | 277.3 | 1.70× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 3,807.8 | 2,236.5 | 1.70× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 594,060.0 | 348,580.0 | 1.70× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 39,512.5 | 23,162.5 | 1.71× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 38,587.5 | 22,612.5 | 1.71× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 4,423.1 | 2,590.8 | 1.71× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 685.7 | 401.0 | 1.71× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 16,363.6 | 9,554.5 | 1.71× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 469,783.0 | 273,666.7 | 1.72× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 3,812.3 | 2,219.3 | 1.72× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 6,301.9 | 3,666.4 | 1.72× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 11,395.2 | 6,628.6 | 1.72× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 478.0 | 277.8 | 1.72× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 3,994.7 | 2,321.1 | 1.72× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 11,452.4 | 6,647.6 | 1.72× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 8,637.5 | 5,012.5 | 1.72× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 17,987.5 | 10,437.5 | 1.72× faster |
| Output reuse: assign int to bool **Below 2.0×** | 576 elements | 552.0 | 320.0 | 1.72× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 18,518.2 | 10,709.1 | 1.73× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 8,004.8 | 4,628.6 | 1.73× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 11,557.1 | 6,671.4 | 1.73× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 70,533.3 | 40,700.0 | 1.73× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 14,387.5 | 8,300.0 | 1.73× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 18,927.3 | 10,918.2 | 1.73× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 517.8 | 298.5 | 1.73× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 458.0 | 264.0 | 1.73× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 651.5 | 375.5 | 1.74× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 799,860.0 | 460,880.0 | 1.74× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 152,366.7 | 87,766.7 | 1.74× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 9,137.5 | 5,262.5 | 1.74× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 69,500.0 | 40,000.0 | 1.74× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 13,827.3 | 7,954.5 | 1.74× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 12,500.0 | 7,190.9 | 1.74× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 4,609.2 | 2,650.8 | 1.74× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 14,462.5 | 8,300.0 | 1.74× faster |
| arange: bool | 1 elements | 283.7 | 162.8 | 1.74× faster |
| Output reuse: logical xor **Below 2.0×** | 128 × 256, float64, column-major input and output | 44,234.2 | 25,371.3 | 1.74× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 9,525.0 | 5,462.5 | 1.74× faster |
| integer abs | 1,024 elements, int64 | 1,033.1 | 592.3 | 1.74× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 8,033.3 | 4,604.8 | 1.74× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 13,587.0 | 7,783.5 | 1.75× faster |
| Arguments: full array fill | 8 × 3, float64 | 882.0 | 505.0 | 1.75× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 151,233.3 | 86,566.7 | 1.75× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 8,100.0 | 4,633.3 | 1.75× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 73,833.4 | 42,233.3 | 1.75× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 27,473.5 | 15,710.0 | 1.75× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 512.3 | 292.7 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,750.0 | 1,000.0 | 1.75× faster |
| zeros | 3 elements | 183.2 | 104.6 | 1.75× faster |
| fmax | 1,024 elements | 966.7 | 552.0 | 1.75× faster |
| linalg.norm | 1,024 elements | 1,427.8 | 815.1 | 1.75× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,171,560.0 | 668,060.0 | 1.75× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 14,345.4 | 8,172.7 | 1.76× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 19,409.1 | 11,027.3 | 1.76× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 19,281.8 | 10,945.5 | 1.76× faster |
| empty | 3 elements | 186.0 | 105.5 | 1.76× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 70,633.3 | 40,033.3 | 1.76× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 13,565.5 | 7,684.0 | 1.77× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 582.8 | 330.0 | 1.77× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,447.6 | 1,385.7 | 1.77× faster |
| integer absolute | 1,024 elements, int64 | 1,043.4 | 590.3 | 1.77× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 154,700.0 | 87,433.3 | 1.77× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 389,861.5 | 220,090.5 | 1.77× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 537.0 | 302.7 | 1.77× faster |
| true divide | 1,024 elements | 1,005.9 | 566.7 | 1.77× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 26,209.1 | 14,727.3 | 1.78× faster |
| nvarray | 3 elements | 188.3 | 105.8 | 1.78× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 14,850.0 | 8,337.5 | 1.78× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 26,172.7 | 14,690.9 | 1.78× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 505.3 | 283.5 | 1.78× faster |
| arange: bool | 2 elements | 290.7 | 163.0 | 1.78× faster |
| arange: fractional step | 576 elements | 799.2 | 448.0 | 1.78× faster |
| divide | 1,024 elements | 1,011.4 | 566.6 | 1.79× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 3,503.3 | 1,960.8 | 1.79× faster |
| fmin | 1,024 elements | 969.5 | 541.5 | 1.79× faster |
| maximum | 1,024 elements | 834.9 | 466.1 | 1.79× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 14,837.5 | 8,275.0 | 1.79× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 13,353.0 | 7,442.5 | 1.79× faster |
| integer divide | 1,024 elements, int64 | 2,639.3 | 1,471.0 | 1.79× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 29,562.0 | 16,448.5 | 1.80× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 163,100.0 | 90,633.3 | 1.80× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 307,820.0 | 170,900.0 | 1.80× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 39,507.5 | 21,917.5 | 1.80× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 311,620.0 | 172,700.0 | 1.80× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 563.3 | 312.0 | 1.81× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,183.3 | 1,208.3 | 1.81× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 72,400.0 | 40,066.7 | 1.81× faster |
| arange: descending float | 576 elements | 826.5 | 457.2 | 1.81× faster |
| interp.periodic | 1,024 elements | 52,541.5 | 29,056.3 | 1.81× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,208.3 | 1,220.8 | 1.81× faster |
| integer true divide | 1,024 elements, int64 | 2,659.9 | 1,470.3 | 1.81× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 72,800.0 | 40,233.3 | 1.81× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 74,100.0 | 40,900.0 | 1.81× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 25,245.5 | 13,918.2 | 1.81× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,030.0 | 1,670.0 | 1.81× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 132,533.3 | 73,033.3 | 1.81× faster |
| zeros | 1,024 elements | 330.2 | 181.8 | 1.82× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,490.5 | 1,371.4 | 1.82× faster |
| logical and | 1,024 elements | 1,537.8 | 846.5 | 1.82× faster |
| 3D vector subtraction | pre-existing rows | 457.6 | 251.6 | 1.82× faster |
| floor divide | 3 elements | 480.5 | 264.1 | 1.82× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 520,700.0 | 286,040.0 | 1.82× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 308,760.0 | 169,420.0 | 1.82× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 131,833.3 | 72,333.3 | 1.82× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 12,462.7 | 6,836.6 | 1.82× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 15,681.0 | 8,597.0 | 1.82× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 72,966.7 | 40,000.0 | 1.82× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 74,500.0 | 40,833.3 | 1.82× faster |
| isfinite | 1,024 elements | 771.0 | 422.3 | 1.83× faster |
| Output reuse: remainder **Below 2.0×** | 512 × 3, float64 | 23,205.0 | 12,692.5 | 1.83× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 11,890.9 | 6,500.0 | 1.83× faster |
| 2D vector subtraction | pre-existing rows | 453.4 | 247.8 | 1.83× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 13,479.0 | 7,360.0 | 1.83× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 13,336.4 | 7,281.8 | 1.83× faster |
| absolute | 1,024 elements | 725.2 | 396.0 | 1.83× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 593.8 | 324.0 | 1.83× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 11,954.5 | 6,523.2 | 1.83× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 11,681.8 | 6,372.7 | 1.83× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 27,062.5 | 14,762.5 | 1.83× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 880.0 | 480.0 | 1.83× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 13,118.2 | 7,154.5 | 1.83× faster |
| abs | 1,024 elements | 720.1 | 392.6 | 1.83× faster |
| sinh | 3 elements | 459.3 | 250.3 | 1.84× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 11,998.5 | 6,522.5 | 1.84× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 376.2 | 204.5 | 1.84× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,443.0 | 1,870.7 | 1.84× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,823,260.0 | 990,180.0 | 1.84× faster |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 4,073.0 | 2,211.7 | 1.84× faster |
| Array method: max | 1,024 elements | 922.8 | 501.1 | 1.84× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 926,680.0 | 502,960.0 | 1.84× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 24,727.3 | 13,400.0 | 1.85× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 145,966.7 | 79,033.4 | 1.85× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 929,540.0 | 503,140.0 | 1.85× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 12,252.8 | 6,628.5 | 1.85× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 309,860.0 | 167,580.0 | 1.85× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 1,104.7 | 597.3 | 1.85× faster |
| mod | 1,024 elements | 14,951.0 | 8,081.0 | 1.85× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 1,662.2 | 898.3 | 1.85× faster |
| integer remainder | 1,024 elements, int64 | 7,974.0 | 4,303.9 | 1.85× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 26,362.5 | 14,212.5 | 1.85× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 14,677.5 | 7,911.0 | 1.86× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 452.0 | 243.5 | 1.86× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 10,912.5 | 5,875.0 | 1.86× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 82,578.5 | 44,430.0 | 1.86× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 75,233.3 | 40,466.7 | 1.86× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 134,000.0 | 72,066.7 | 1.86× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,668.7 | 895.8 | 1.86× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 11,071.4 | 5,938.1 | 1.86× faster |
| fmin.different | 1,024 elements | 934.0 | 500.5 | 1.87× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 2,250.0 | 1.87× faster |
| remainder | 1,024 elements | 14,539.0 | 7,787.1 | 1.87× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 13,050.0 | 6,987.5 | 1.87× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 11,190.5 | 5,990.5 | 1.87× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 26,950.0 | 14,425.0 | 1.87× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,636.4 | 5,690.9 | 1.87× faster |
| Output reuse: floor divide **Below 2.0×** | 8 × 3, float64 | 916.5 | 490.2 | 1.87× faster |
| integer mod | 1,024 elements, int64 | 8,043.7 | 4,298.4 | 1.87× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 146,866.7 | 78,433.3 | 1.87× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 522.0 | 278.8 | 1.87× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 27,112.5 | 14,475.0 | 1.87× faster |
| 2D reflected remainder | 48 × 64 int64, reversed, scalar 17 | 23,800.0 | 12,700.1 | 1.87× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 8,639.3 | 4,608.7 | 1.87× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 12,209.1 | 6,509.1 | 1.88× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 4,938.5 | 2,632.3 | 1.88× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 11,252.5 | 5,992.5 | 1.88× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 28,200.0 | 14,990.9 | 1.88× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 4,958.5 | 2,633.8 | 1.88× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 11,014.3 | 5,842.9 | 1.89× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 501.3 | 265.8 | 1.89× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 11,081.8 | 5,872.7 | 1.89× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,109.1 | 4,293.8 | 1.89× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 424,974.7 | 225,013.5 | 1.89× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 43,040.7 | 22,788.1 | 1.89× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 26,850.0 | 14,187.5 | 1.89× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 12,987.5 | 6,862.5 | 1.89× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 26,875.0 | 14,200.0 | 1.89× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 4,549.2 | 2,403.1 | 1.89× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,270.0 | 670.0 | 1.90× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 4,629.2 | 2,441.5 | 1.90× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 767.0 | 404.5 | 1.90× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 4,638.5 | 2,443.1 | 1.90× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 442,219.0 | 232,783.7 | 1.90× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,976.6 | 2,093.0 | 1.90× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 4,185.6 | 2,198.3 | 1.90× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 538,769.2 | 282,476.0 | 1.91× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 9,160.0 | 4,800.8 | 1.91× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 428,160.3 | 224,339.2 | 1.91× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 5,009.2 | 2,623.1 | 1.91× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 | 33,262.5 | 17,412.5 | 1.91× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 493.8 | 258.2 | 1.91× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 14,100.0 | 7,372.7 | 1.91× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 15,594.1 | 8,151.2 | 1.91× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 445,260.0 | 232,642.5 | 1.91× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 437,933.5 | 228,808.7 | 1.91× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 126,100.0 | 65,866.7 | 1.91× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 126,900.0 | 66,233.3 | 1.92× faster |
| 3D vector component-wise multiplication | pre-existing rows | 424.8 | 221.5 | 1.92× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 29,400.0 | 15,327.3 | 1.92× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 429,523.0 | 223,909.0 | 1.92× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 13,625.0 | 7,100.0 | 1.92× faster |
| subtract | 1,024 elements | 794.3 | 413.4 | 1.92× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 | 33,775.0 | 17,575.0 | 1.92× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,634.7 | 1,371.0 | 1.92× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,157.7 | 602.1 | 1.92× faster |
| normalize | 1,024 elements | 3,186.2 | 1,657.0 | 1.92× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 103,193.5 | 53,635.8 | 1.92× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 538.8 | 280.0 | 1.92× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 412,380.0 | 214,320.0 | 1.92× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 802.0 | 416.7 | 1.92× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 12,727.3 | 6,600.0 | 1.93× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 14,153.0 | 7,337.0 | 1.93× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 539.8 | 279.7 | 1.93× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 384,664.7 | 199,358.5 | 1.93× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,514.8 | 1,821.5 | 1.93× faster |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 182,511.8 | 94,573.5 | 1.93× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 384,971.3 | 199,374.0 | 1.93× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 32,700.0 | 16,925.0 | 1.93× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 371.5 | 192.3 | 1.93× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 11,219.0 | 5,803.5 | 1.93× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 132,233.4 | 68,400.0 | 1.93× faster |
| size | 1,024 elements | 243.0 | 125.5 | 1.94× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,725.6 | 1,406.7 | 1.94× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 15,722.6 | 8,097.3 | 1.94× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 127,366.7 | 65,566.7 | 1.94× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 33,637.5 | 17,300.0 | 1.94× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,750.0 | 900.0 | 1.94× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 592.8 | 304.7 | 1.95× faster |
| empty | 1,024 elements | 240.4 | 123.5 | 1.95× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 595.8 | 305.0 | 1.95× faster |
| sin out **Below 2.0×** | 8 elements | 430.0 | 220.0 | 1.95× faster |
| arctan | 3 elements | 419.3 | 214.2 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,309.0 | 1,688.7 | 1.96× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 893,740.0 | 455,880.0 | 1.96× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 14,128.0 | 7,201.5 | 1.96× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 84,516.0 | 43,069.5 | 1.96× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 **Below 2.0×** | 4,097 elements | 6,320.8 | 3,220.8 | 1.96× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,910,620.0 | 1,992,520.0 | 1.96× faster |
| nvarray | 1,024 elements | 336.8 | 171.6 | 1.96× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,816,600.0 | 923,720.0 | 1.97× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 6,337.5 | 3,220.8 | 1.97× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 2,645.8 | 1,344.5 | 1.97× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 11,390.5 | 5,781.0 | 1.97× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 653.3 | 331.5 | 1.97× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 11,557.1 | 5,861.9 | 1.97× faster |
| size | 3 elements | 247.5 | 125.5 | 1.97× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 3,931.6 | 1,989.5 | 1.98× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 | 34,837.5 | 17,587.5 | 1.98× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 27,489.5 | 13,868.0 | 1.98× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,697.3 | 3,376.5 | 1.98× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 **Below 2.0×** | 4,097 elements | 6,375.0 | 3,212.5 | 1.98× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 13,600.0 | 6,850.0 | 1.99× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 4,263.5 | 2,146.3 | 1.99× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 **Below 2.0×** | 4,097 elements | 6,387.5 | 3,212.5 | 1.99× faster |
| Array method: min | 1,024 elements | 934.2 | 469.1 | 1.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,221.9 | 2,119.9 | 1.99× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 835,760.0 | 419,480.0 | 1.99× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 598.8 | 300.5 | 1.99× faster |
| Output reuse: dot **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 1,128.5 | 566.2 | 1.99× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,465.2 | 1,738.3 | 1.99× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 31,026.5 | 15,516.5 | 2.00× faster |
| 2D reflected remainder | 48 × 64 int64, contiguous, scalar 17 | 24,500.0 | 12,250.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,300.0 | 2.00× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 34,375.0 | 17,187.5 | 2.00× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,312.2 | 1,656.0 | 2.00× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,105.0 | 1,550.0 | 2.00× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64, strided output | 433,021.0 | 216,118.5 | 2.00× faster |
| isscalar | 3 elements | 688.3 | 343.5 | 2.00× faster |
| Output reuse: isinf | 512 × 3, float64 | 680.3 | 339.3 | 2.01× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 11,552.4 | 5,757.1 | 2.01× faster |
| Output reuse: assign int to float | 576 elements | 620.8 | 309.0 | 2.01× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 13,809.1 | 6,872.7 | 2.01× faster |
| Output reuse: isfinite | 512 × 3, float64 | 680.5 | 338.5 | 2.01× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 947,280.0 | 470,080.0 | 2.02× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,877,580.0 | 930,920.0 | 2.02× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 23,021.5 | 11,409.5 | 2.02× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 3,957.9 | 1,961.4 | 2.02× faster |
| frombuffer.writable | 3 elements | 271.5 | 134.5 | 2.02× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 31,401.0 | 15,539.0 | 2.02× faster |
| expm1 | 3 elements | 447.7 | 221.2 | 2.02× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 384,529.0 | 189,997.0 | 2.02× faster |
| Output reuse: assign bool to bool | 10,000 elements | 727.0 | 358.8 | 2.03× faster |
| isscalar | 1,024 elements | 675.5 | 333.0 | 2.03× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 2,763.1 | 1,361.5 | 2.03× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 598.2 | 294.7 | 2.03× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 10,344.0 | 5,090.5 | 2.03× faster |
| signbit | 1,024 elements | 718.0 | 353.2 | 2.03× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,524.2 | 1,732.4 | 2.03× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 618.4 | 303.9 | 2.03× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 7,558.3 | 3,704.2 | 2.04× faster |
| arctan2 | 3 elements | 474.5 | 232.5 | 2.04× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 390,736.7 | 191,420.5 | 2.04× faster |
| arcsinh | 3 elements | 501.2 | 245.5 | 2.04× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 7,500.0 | 3,672.7 | 2.04× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 7,566.7 | 3,704.2 | 2.04× faster |
| power | 1,024 elements | 17,655.5 | 8,642.5 | 2.04× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 10,558.5 | 5,168.0 | 2.04× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 10,555.5 | 5,166.5 | 2.04× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,887.8 | 3,857.5 | 2.04× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 3,351.7 | 1,639.0 | 2.04× faster |
| exp | 3 elements | 442.5 | 216.2 | 2.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,964.5 | 1,936.7 | 2.05× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 124,756.5 | 60,710.7 | 2.05× faster |
| Output reuse: assign int to int | 576 elements | 602.3 | 293.0 | 2.06× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 561.8 | 273.0 | 2.06× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 14,765.0 | 7,173.0 | 2.06× faster |
| Column-major output: less | 16 × 8, float64, transposed | 554.3 | 269.0 | 2.06× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,477.0 | 1,687.1 | 2.06× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 21,500.0 | 10,427.3 | 2.06× faster |
| arcsin | 3 elements | 441.0 | 213.8 | 2.06× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 12,071.0 | 5,848.0 | 2.06× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 24,518.2 | 11,872.7 | 2.07× faster |
| pow | 1,024 elements | 17,620.0 | 8,525.4 | 2.07× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 71,899.5 | 34,757.0 | 2.07× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 459,052.2 | 221,855.8 | 2.07× faster |
| Output reuse: assign bool to bool | 576 elements | 575.3 | 277.7 | 2.07× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 557.8 | 269.0 | 2.07× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 2,600.0 | 1,253.8 | 2.07× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 558.0 | 269.0 | 2.07× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 35,937 × 3 | 198,160.0 | 95,500.0 | 2.07× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 24,945.5 | 12,009.1 | 2.08× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 72,058.0 | 34,682.0 | 2.08× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 656.3 | 315.8 | 2.08× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 932.3 | 448.5 | 2.08× faster |
| Output reuse: cos | 8 × 3, float64 | 472.0 | 227.0 | 2.08× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 21,863.6 | 10,490.9 | 2.08× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,480.0 | 710.0 | 2.08× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 587.8 | 281.5 | 2.09× faster |
| arctan2 | 1,024 elements | 13,412.5 | 6,413.4 | 2.09× faster |
| log2 | 3 elements | 444.5 | 212.5 | 2.09× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 560.5 | 267.5 | 2.10× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 22,667.0 | 10,815.0 | 2.10× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 3,975,700.0 | 1,896,360.0 | 2.10× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 4,943.1 | 2,356.9 | 2.10× faster |
| integer maximum | 1,024 elements, int64 | 801.7 | 381.9 | 2.10× faster |
| Output reuse: Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 26,359.5 | 12,545.0 | 2.10× faster |
| Array method: astype | 1,024 elements | 1,027.0 | 488.4 | 2.10× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 3,996,640.0 | 1,900,580.0 | 2.10× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 4,947.7 | 2,352.3 | 2.10× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 2,894,840.0 | 1,375,800.0 | 2.10× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 23,236.4 | 11,036.4 | 2.11× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 20,236.4 | 9,609.1 | 2.11× faster |
| frombuffer.writable | 1,024 elements | 276.8 | 131.2 | 2.11× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 13,075.0 | 6,200.0 | 2.11× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 23,081.8 | 10,936.4 | 2.11× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 124,723.8 | 59,086.7 | 2.11× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 12,554.5 | 5,945.5 | 2.11× faster |
| integer floor divide | 3 elements, int64 | 459.8 | 217.7 | 2.11× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 20,818.2 | 9,854.5 | 2.11× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 8,245.5 | 3,900.0 | 2.11× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 10,090.9 | 4,772.7 | 2.11× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 201,688.0 | 95,242.0 | 2.12× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 14,309.1 | 6,754.5 | 2.12× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 621.5 | 293.2 | 2.12× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,572.3 | 741.5 | 2.12× faster |
| Arguments: allclose atol | 512 × 3, float64 | 23,395.0 | 11,020.0 | 2.12× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,458.2 | 3,511.5 | 2.12× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 800.0 | 2.12× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 800.0 | 2.12× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 800.0 | 2.12× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 14,160.5 | 6,658.5 | 2.13× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,470.0 | 690.0 | 2.13× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,822,500.0 | 854,960.0 | 2.13× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 20,718.2 | 9,718.2 | 2.13× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,296.5 | 607.8 | 2.13× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,568.0 | 734.4 | 2.14× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 570.2 | 267.0 | 2.14× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 5,053.8 | 2,366.2 | 2.14× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 470.0 | 220.0 | 2.14× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 618.3 | 289.3 | 2.14× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 7,191.0 | 3,355.0 | 2.14× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 6,475.0 | 3,020.8 | 2.14× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 12,887.5 | 6,012.5 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,798.0 | 1,771.5 | 2.14× faster |
| log | 3 elements | 447.2 | 208.5 | 2.15× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 6,475.0 | 3,016.7 | 2.15× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,029,140.0 | 1,410,860.0 | 2.15× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,882.0 | 3,668.0 | 2.15× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 641.5 | 298.5 | 2.15× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 23,954.5 | 11,145.5 | 2.15× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 8,250.0 | 3,837.5 | 2.15× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 2,846,760.0 | 1,323,880.0 | 2.15× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 6,487.5 | 3,016.7 | 2.15× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 7,557.5 | 3,508.7 | 2.15× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 6,516.7 | 3,025.0 | 2.15× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 2,861,820.0 | 1,327,800.0 | 2.16× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 2,827.7 | 1,307.7 | 2.16× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 3,712.5 | 1,716.0 | 2.16× faster |
| Arguments: transpose axes | 8 × 3, float64 | 509.5 | 235.5 | 2.16× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,923.0 | 1,813.3 | 2.16× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 4,142.1 | 1,914.0 | 2.16× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,481.2 | 1,608.2 | 2.16× faster |
| log1p | 3 elements | 447.2 | 206.5 | 2.17× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,876.0 | 1,787.5 | 2.17× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 8,270.8 | 3,808.3 | 2.17× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 2,718.5 | 1,250.8 | 2.17× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 500.0 | 230.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,559.8 | 1,636.7 | 2.17× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 2,363,280.0 | 1,086,160.0 | 2.18× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 26,688.0 | 12,258.0 | 2.18× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,100.0 | 2.18× faster |
| count nonzero | 16,384 values, packed bool | 859.3 | 393.7 | 2.18× faster |
| integer mod | 3 elements, int64 | 443.4 | 203.2 | 2.18× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 3,839.0 | 1,759.0 | 2.18× faster |
| multiply | 1,024 elements | 788.8 | 361.3 | 2.18× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 7,282.7 | 3,332.9 | 2.19× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,739.6 | 795.8 | 2.19× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 38,638.5 | 17,667.0 | 2.19× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 2,672.3 | 1,221.5 | 2.19× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 671.3 | 306.3 | 2.19× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 610.0 | 278.3 | 2.19× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 4,196.5 | 1,910.5 | 2.20× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,226.5 | 1,923.5 | 2.20× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 4,226.3 | 1,922.8 | 2.20× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 4,245.6 | 1,931.6 | 2.20× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 3,599.3 | 1,637.5 | 2.20× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 658.0 | 299.2 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,500.0 | 2,500.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,500.0 | 2.20× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 15,081.8 | 6,854.5 | 2.20× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,900.8 | 1,770.3 | 2.20× faster |
| frombuffer | 1,024 elements | 287.2 | 130.2 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,399.9 | 2,900.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 2,900.0 | 2.21× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 4,217.5 | 1,910.5 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,400.0 | 2.21× faster |
| integer remainder | 3 elements, int64 | 448.6 | 203.0 | 2.21× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 492.8 | 223.0 | 2.21× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 40,483.0 | 18,315.5 | 2.21× faster |
| 2D vector addition | pre-existing rows | 508.3 | 229.7 | 2.21× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 4,097 × 3 | 12,062.5 | 5,450.0 | 2.21× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 5,371.4 | 2,423.8 | 2.22× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 549.7 | 248.0 | 2.22× faster |
| log10 | 3 elements | 467.8 | 211.0 | 2.22× faster |
| Output reuse: sin | 8 × 3, float64 | 473.5 | 213.5 | 2.22× faster |
| frombuffer | 3 elements | 293.3 | 132.0 | 2.22× faster |
| where(condition): 1d | 8 elements | 400.0 | 180.0 | 2.22× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 583.8 | 262.5 | 2.22× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 3,903.5 | 1,754.4 | 2.22× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 5,730.5 | 2,575.5 | 2.23× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,577.7 | 1,607.8 | 2.23× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 62,144.0 | 27,920.0 | 2.23× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 8,050.0 | 3,616.7 | 2.23× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 2,930.8 | 1,315.4 | 2.23× faster |
| Column-major output: add | 16 × 8, float64, transposed | 633.5 | 284.3 | 2.23× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 2,410,580.0 | 1,080,880.0 | 2.23× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 559.8 | 250.8 | 2.23× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 477.7 | 214.0 | 2.23× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,596.1 | 714.8 | 2.23× faster |
| where(condition): 2d | 8 × 2 | 670.0 | 300.0 | 2.23× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 3,957.9 | 1,771.9 | 2.23× faster |
| arccos | 3 elements | 418.0 | 187.0 | 2.24× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,317.6 | 1,482.4 | 2.24× faster |
| 3D vector addition | pre-existing rows | 508.6 | 227.2 | 2.24× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,549.2 | 1,583.6 | 2.24× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 8,283.3 | 3,695.8 | 2.24× faster |
| Output reuse: degrees | 8 × 3, float64 | 391.8 | 174.5 | 2.24× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 8,091.7 | 3,604.2 | 2.25× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 12,011.0 | 5,349.7 | 2.25× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,365.5 | 3,280.5 | 2.25× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 722.0 | 321.3 | 2.25× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 7,329.2 | 3,258.3 | 2.25× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 3,970.2 | 1,764.9 | 2.25× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,350.0 | 600.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 2,800.0 | 2.25× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| Output reuse: greater equal | 512 × 3, float64 | 831.7 | 369.5 | 2.25× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 13,312.5 | 5,912.5 | 2.25× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 581.5 | 258.3 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,560.9 | 1,580.9 | 2.25× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 11,201.0 | 4,971.5 | 2.25× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 5,807.5 | 2,577.5 | 2.25× faster |
| argmax | 1,024 elements | 1,293.0 | 573.8 | 2.25× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 62,424.5 | 27,699.0 | 2.25× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 23,890.0 | 10,600.0 | 2.25× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,647.0 | 1,174.2 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,910.9 | 1,734.0 | 2.26× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 5,381.0 | 2,380.9 | 2.26× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 7,168.4 | 3,166.7 | 2.26× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 11,839.5 | 5,229.8 | 2.26× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,580.1 | 1,579.7 | 2.27× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 8,366.7 | 3,691.7 | 2.27× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,409,100.0 | 1,503,260.0 | 2.27× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 537.0 | 236.8 | 2.27× faster |
| Arguments: array dtype | 8 × 3, int64 | 2,445.0 | 1,077.8 | 2.27× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 7,128.1 | 3,140.4 | 2.27× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 4,097 elements | 7,387.5 | 3,254.2 | 2.27× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 7,408.3 | 3,262.5 | 2.27× faster |
| clip | 64 × 64, int64, broadcast array bounds | 12,417.0 | 5,466.8 | 2.27× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,627.7 | 2,036.5 | 2.27× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 719.2 | 316.5 | 2.27× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,658.3 | 729.2 | 2.27× faster |
| Arguments: interp boundaries | 512 elements | 3,640.0 | 1,600.0 | 2.28× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,921.0 | 3,480.5 | 2.28× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.1 | 2,900.0 | 2.28× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 11,021.5 | 4,841.0 | 2.28× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 10,660.0 | 4,681.0 | 2.28× faster |
| cumprod | 1,024 elements | 5,030.8 | 2,208.8 | 2.28× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 4,097 elements | 7,412.5 | 3,254.2 | 2.28× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 12,404.0 | 5,440.7 | 2.28× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 11,571.7 | 5,069.7 | 2.28× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 13,737.5 | 6,012.5 | 2.28× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 700.0 | 2.29× faster |
| Output reuse: amax | 512 × 3, float64 | 16,035.5 | 7,005.2 | 2.29× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,002.3 | 1,748.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,382.8 | 603.1 | 2.29× faster |
| rint | 1,024 elements | 833.7 | 363.5 | 2.29× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,524.6 | 664.6 | 2.29× faster |
| sqrt out | 8 elements | 390.0 | 170.0 | 2.29× faster |
| integer minimum | 1,024 elements, int64 | 843.5 | 367.6 | 2.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 611.7 | 266.4 | 2.30× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 571.3 | 248.5 | 2.30× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 219,086,316.7 | 95,276,050.0 | 2.30× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 699,094.3 | 303,999.8 | 2.30× faster |
| Arguments: bincount minlength | 8 elements | 514.0 | 223.5 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,450.0 | 1,500.0 | 2.30× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 10,963.0 | 4,765.5 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,254.3 | 1,413.7 | 2.30× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 529.5 | 230.0 | 2.30× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 7,214.0 | 3,131.6 | 2.30× faster |
| Arguments: empty like shape | 512 × 3, float64 | 530.0 | 230.0 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,050.0 | 8,700.1 | 2.30× faster |
| sin | 3 elements | 395.6 | 171.6 | 2.30× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 578.0 | 250.7 | 2.31× faster |
| isinf | 1,024 elements | 742.7 | 322.0 | 2.31× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,500.0 | 4,550.0 | 2.31× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 8,191.2 | 3,549.1 | 2.31× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 8,122.8 | 3,517.5 | 2.31× faster |
| Arguments: fromiter count | 8 Python integers | 775.2 | 335.5 | 2.31× faster |
| where(condition): 2d | 512 × 2 | 6,240.0 | 2,695.0 | 2.32× faster |
| Arguments: full like array fill | 8 × 3, float64 | 1,043.5 | 450.5 | 2.32× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 10,421.2 | 4,498.7 | 2.32× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 22,221.0 | 9,588.5 | 2.32× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,377.3 | 593.8 | 2.32× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 530.0 | 228.5 | 2.32× faster |
| empty like | 3 elements | 310.2 | 133.8 | 2.32× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 617.6 | 266.0 | 2.32× faster |
| integer negative | 1,024 elements, int64 | 699.8 | 301.3 | 2.32× faster |
| ndim | 1,024 elements | 205.0 | 88.3 | 2.32× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 179,262.3 | 77,123.8 | 2.32× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 578.3 | 248.3 | 2.33× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 7,389.5 | 3,171.9 | 2.33× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 3,618.0 | 1,553.0 | 2.33× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,434,160.0 | 1,473,860.0 | 2.33× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 635.0 | 272.5 | 2.33× faster |
| ndim | 3 elements | 204.0 | 87.5 | 2.33× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,416.0 | 607.2 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 2,400.0 | 2.33× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 2,100.0 | 900.0 | 2.33× faster |
| Output reuse: add | 1,024 elements, packed float64 | 788.7 | 338.0 | 2.33× faster |
| Output reuse: greater | 512 × 3, float64 | 877.0 | 375.7 | 2.33× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,716.7 | 735.4 | 2.33× faster |
| floor | 3 elements | 399.7 | 171.0 | 2.34× faster |
| matmul | 1,024 elements | 1,095.5 | 468.5 | 2.34× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 2,824.6 | 1,207.7 | 2.34× faster |
| square | 3 elements | 447.0 | 191.0 | 2.34× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,864.5 | 1,650.4 | 2.34× faster |
| dot | 1,024 elements | 851.0 | 363.4 | 2.34× faster |
| floor divide | 1,024 elements | 14,652.0 | 6,253.0 | 2.34× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 629.2 | 268.5 | 2.34× faster |
| Arguments: isclose atol | 512 × 3, float64 | 21,625.0 | 9,220.0 | 2.35× faster |
| cos | 3 elements | 396.7 | 169.1 | 2.35× faster |
| Arguments: sort axis | 8 × 3, float64 | 1,366.2 | 581.5 | 2.35× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 11,192.5 | 4,759.5 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,050.0 | 8,099.9 | 2.35× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 33,497.5 | 14,241.5 | 2.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,867.5 | 2,493.0 | 2.35× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 4,097 × 9 | 34,233.3 | 14,533.3 | 2.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,932.8 | 820.3 | 2.36× faster |
| Output reuse: Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 41,896.5 | 17,776.0 | 2.36× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,705,320.0 | 1,147,440.0 | 2.36× faster |
| tan | 3 elements | 404.4 | 171.4 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,071.1 | 1,725.0 | 2.36× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 624.8 | 264.5 | 2.36× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 21,596.8 | 9,142.8 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,899.9 | 8,000.1 | 2.36× faster |
| less | 1,024 elements | 712.2 | 301.4 | 2.36× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,400.0 | 4,400.0 | 2.36× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D vector component-wise multiplication | pre-existing rows | 509.9 | 215.6 | 2.37× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 1,295.2 | 547.5 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,460.5 | 617.2 | 2.37× faster |
| Output reuse: amin | 512 × 3, float64 | 16,449.2 | 6,950.2 | 2.37× faster |
| Output reuse: add | 512 × 3, float64 | 1,001.8 | 422.8 | 2.37× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,853.1 | 2,047.7 | 2.37× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,838.8 | 775.2 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,560,920.0 | 1,499,160.0 | 2.38× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 5,277.8 | 2,221.2 | 2.38× faster |
| Output reuse: isnan | 512 × 3, float64 | 627.8 | 264.0 | 2.38× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 3,659.7 | 1,538.0 | 2.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,384.4 | 1,841.8 | 2.38× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 12,424.0 | 5,216.8 | 2.38× faster |
| integer operator.power | 3 elements, int64 | 470.2 | 197.3 | 2.38× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 3,032,060.0 | 1,272,100.0 | 2.38× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,550.0 | 650.0 | 2.38× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 1,614.5 | 676.7 | 2.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,920.0 | 2,480.2 | 2.39× faster |
| signbit | 3 elements | 433.2 | 181.5 | 2.39× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 7,235.3 | 3,027.8 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,600.0 | 8,200.1 | 2.39× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 671,452.3 | 280,739.5 | 2.39× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 6,374.3 | 2,664.9 | 2.39× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,466.8 | 612.9 | 2.39× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 33,789.5 | 14,112.0 | 2.39× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 7,954.8 | 3,322.0 | 2.39× faster |
| integer operator.power | 1,024 elements, int64 | 2,291.1 | 955.9 | 2.40× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,799.9 | 2,000.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,000.0 | 2.40× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 4,919.3 | 2,047.4 | 2.40× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,957.0 | 1,646.9 | 2.40× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 2,909.2 | 1,210.8 | 2.40× faster |
| greater equal | 1,024 elements | 722.1 | 300.5 | 2.40× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 8,065.7 | 3,355.4 | 2.40× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 6,322.9 | 2,627.0 | 2.41× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 9,472.5 | 3,934.5 | 2.41× faster |
| greater | 1,024 elements | 722.4 | 300.1 | 2.41× faster |
| Output reuse: square | 512 × 3, float64 | 770.0 | 319.8 | 2.41× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 555.3 | 230.5 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,000.0 | 8,299.9 | 2.41× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,656,020.0 | 1,102,140.0 | 2.41× faster |
| squared length | 128 values, packed bool | 273.0 | 113.2 | 2.41× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 12,875.0 | 5,337.5 | 2.41× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 7,602.7 | 3,150.8 | 2.41× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 12,912.5 | 5,350.0 | 2.41× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,392.6 | 576.6 | 2.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,504.3 | 1,449.2 | 2.42× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 13,037.5 | 5,387.5 | 2.42× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 7,566.7 | 3,126.3 | 2.42× faster |
| Output reuse: square | 8 × 3, float64 | 372.2 | 153.8 | 2.42× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,508,400.0 | 1,447,740.0 | 2.42× faster |
| Arguments: astype dtype | 8 × 3, float64 | 405.0 | 167.0 | 2.43× faster |
| Output reuse: trunc | 8 × 3, float64 | 376.3 | 155.0 | 2.43× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,645.5 | 2,325.2 | 2.43× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,791.0 | 1,560.9 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,408.2 | 579.7 | 2.43× faster |
| isfinite | 3 elements | 441.0 | 181.5 | 2.43× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 9,608.0 | 3,954.0 | 2.43× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,419.9 | 583.6 | 2.43× faster |
| Arguments: transpose axes | 512 × 3, float64 | 560.0 | 230.0 | 2.43× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,043.4 | 1,660.2 | 2.44× faster |
| Column-major output: square | 16 × 8, float64, transposed | 568.5 | 233.3 | 2.44× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,501,120.0 | 2,257,000.0 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D vector component-wise division | pre-existing rows | 484.8 | 198.9 | 2.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,739.8 | 713.3 | 2.44× faster |
| integer pow | 1,024 elements, int64 | 2,142.3 | 877.9 | 2.44× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,230.5 | 1,733.6 | 2.44× faster |
| Output reuse: radians | 8 × 3, float64 | 391.7 | 160.5 | 2.44× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 10,018.5 | 4,104.2 | 2.44× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 8,879.0 | 3,636.5 | 2.44× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 3,169,160.0 | 1,297,440.0 | 2.44× faster |
| fromiter | 3 elements | 657.3 | 269.0 | 2.44× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 7,277.0 | 2,977.5 | 2.44× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 7,808.8 | 3,194.7 | 2.44× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 12,029.3 | 4,918.5 | 2.45× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 16,938.5 | 6,923.5 | 2.45× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 8,458.3 | 3,454.2 | 2.45× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 259,940.0 | 106,100.0 | 2.45× faster |
| isinf | 3 elements | 412.3 | 168.3 | 2.45× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 9,889.0 | 4,035.7 | 2.45× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,416.0 | 577.7 | 2.45× faster |
| less equal | 1,024 elements | 721.1 | 294.0 | 2.45× faster |
| ceil | 3 elements | 403.0 | 164.2 | 2.45× faster |
| integer power | 1,024 elements, int64 | 2,143.3 | 873.1 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,527.0 | 1,436.7 | 2.45× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 4,893.0 | 1,993.0 | 2.46× faster |
| equal | 1,024 elements | 716.2 | 291.7 | 2.46× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,700.4 | 1,914.1 | 2.46× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,441.8 | 587.1 | 2.46× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,291.3 | 4,594.8 | 2.46× faster |
| rad2deg | 3 elements | 388.5 | 158.1 | 2.46× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 4,097 × 9 | 34,166.7 | 13,900.0 | 2.46× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,508,800.0 | 2,240,780.0 | 2.46× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 478.3 | 194.5 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,200.0 | 7,400.1 | 2.46× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 3,815.0 | 1,550.0 | 2.46× faster |
| Arguments: repeat counts | 8 × 3, float64 | 1,179.2 | 479.0 | 2.46× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 8,944.7 | 3,632.7 | 2.46× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,666.0 | 676.5 | 2.46× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,350.0 | 4,200.0 | 2.46× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 1,500.0 | 2.47× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 650,334.3 | 263,618.0 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,000.0 | 7,699.9 | 2.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,065.6 | 1,242.2 | 2.47× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 57,934,350.0 | 23,458,933.3 | 2.47× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,920.7 | 1,586.7 | 2.47× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,772.3 | 717.2 | 2.47× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 10,681.8 | 4,318.2 | 2.47× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,291.0 | 1,734.4 | 2.47× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 | 12,312.5 | 4,975.0 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,800.0 | 8,400.1 | 2.48× faster |
| operator.matmul | 1,024 elements | 980.2 | 395.0 | 2.48× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,489.2 | 600.0 | 2.48× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,314.8 | 1,736.3 | 2.49× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 6,743.5 | 2,713.5 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 677.7 | 272.7 | 2.49× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 7,195.5 | 2,894.5 | 2.49× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,450.4 | 1,387.1 | 2.49× faster |
| logical and | 3 elements | 445.7 | 179.2 | 2.49× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,778.9 | 1,518.7 | 2.49× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,878.5 | 1,558.6 | 2.49× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,127.7 | 2,858.5 | 2.49× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 7,086.0 | 2,841.5 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 672.3 | 269.5 | 2.49× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 11,136.4 | 4,463.6 | 2.49× faster |
| not equal | 1,024 elements | 750.6 | 300.7 | 2.50× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 12,245.8 | 4,904.5 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,879.7 | 1,553.1 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| in-place multiply | 1,024 elements | 1,500.0 | 600.0 | 2.50× faster |
| in-place floor divide | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,371.1 | 548.5 | 2.50× faster |
| flip | 1,024 elements | 461.5 | 184.5 | 2.50× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 12,351.5 | 4,935.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 672.7 | 268.7 | 2.50× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,936.7 | 1,572.5 | 2.50× faster |
| interp.unordered | 1,024 elements | 40,031.7 | 15,986.8 | 2.50× faster |
| Array protocol: pickle | 3 int64 elements | 5,768.5 | 2,303.4 | 2.50× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 472,660.0 | 188,700.0 | 2.50× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 3,224.6 | 1,286.2 | 2.51× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,605.0 | 640.0 | 2.51× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,378.9 | 549.2 | 2.51× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,550.0 | 4,200.0 | 2.51× faster |
| logical not | 1,024 elements | 1,189.8 | 473.4 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,900.0 | 10,700.1 | 2.51× faster |
| Arguments: unravel index order | 8 coordinates, F order | 1,430.0 | 568.7 | 2.51× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,366.4 | 1,736.3 | 2.51× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,226.0 | 884.3 | 2.52× faster |
| isnan | 3 elements | 426.5 | 169.3 | 2.52× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,493.8 | 1,386.3 | 2.52× faster |
| Array method: astype | 3 elements | 386.6 | 153.4 | 2.52× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 7,505.0 | 2,975.5 | 2.52× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,409.0 | 558.6 | 2.52× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 50,642.5 | 20,067.0 | 2.52× faster |
| deg2rad | 3 elements | 394.2 | 156.0 | 2.53× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,550.0 | 1,800.0 | 2.53× faster |
| logical or | 1,024 elements | 1,540.5 | 609.4 | 2.53× faster |
| transpose | 1 × 3 | 396.8 | 156.8 | 2.53× faster |
| Arguments: bincount weights | 512 elements | 1,140.0 | 450.0 | 2.53× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 10,136.4 | 4,000.0 | 2.53× faster |
| Arguments: interp period | 512 elements | 21,990.0 | 8,675.0 | 2.53× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,934.8 | 1,551.6 | 2.54× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 426.6 | 168.0 | 2.54× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,166.8 | 1,640.2 | 2.54× faster |
| integer negative | 3 elements, int64 | 398.3 | 156.7 | 2.54× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 13,375.0 | 5,262.5 | 2.54× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,295.7 | 1,689.8 | 2.54× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 8,666.7 | 3,408.3 | 2.54× faster |
| Array method: flatten | 3 elements | 293.5 | 115.3 | 2.54× faster |
| reshape | 1,024 elements | 735.3 | 288.5 | 2.55× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,687.5 | 1,445.7 | 2.55× faster |
| bitwise not | 3 elements | 400.3 | 156.9 | 2.55× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,037.8 | 406.5 | 2.55× faster |
| hypot | 3 elements | 444.8 | 174.2 | 2.55× faster |
| Output reuse: less equal | 512 × 3, float64 | 876.5 | 343.0 | 2.56× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 21,550.0 | 8,430.0 | 2.56× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,364.2 | 4,439.2 | 2.56× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 8,970.8 | 3,504.2 | 2.56× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 11,900.0 | 4,645.5 | 2.56× faster |
| integer less equal | 1,024 elements, int64 | 796.1 | 310.7 | 2.56× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 5,024.6 | 1,959.6 | 2.56× faster |
| Array protocol: unpickle | 3 int64 elements | 3,725.5 | 1,452.3 | 2.57× faster |
| Column-major output: less | 128 × 256, float64, transposed | 8,213.5 | 3,199.2 | 2.57× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,301.7 | 2,453.5 | 2.57× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 4,097 elements | 5,000.0 | 1,945.8 | 2.57× faster |
| squeeze | 1 × 16 × 64 | 401.0 | 156.0 | 2.57× faster |
| bitwise invert | 3 elements | 396.3 | 154.1 | 2.57× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 700.0 | 2.57× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 8,979.2 | 3,491.7 | 2.57× faster |
| radians | 3 elements | 394.9 | 153.5 | 2.57× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 8,257.7 | 3,209.1 | 2.57× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 51,390.0 | 19,965.5 | 2.57× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 8,277.2 | 3,214.3 | 2.58× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,055.1 | 1,574.6 | 2.58× faster |
| where(condition): 1d | 512 elements | 1,880.0 | 730.0 | 2.58× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 8,640.9 | 3,354.3 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,800.0 | 10,400.1 | 2.58× faster |
| rint | 3 elements | 456.2 | 177.0 | 2.58× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 8,278.2 | 3,211.2 | 2.58× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,700.0 | 10,350.0 | 2.58× faster |
| integer greater equal | 1,024 elements, int64 | 795.7 | 308.4 | 2.58× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 5,012.5 | 1,941.7 | 2.58× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 12,180.7 | 4,716.2 | 2.58× faster |
| transpose | 16 × 64 | 396.5 | 153.5 | 2.58× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,401.2 | 542.2 | 2.58× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 8,327.2 | 3,221.9 | 2.58× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,543.4 | 596.9 | 2.59× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 23,779.5 | 9,196.1 | 2.59× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 4,097 elements | 5,020.8 | 1,941.7 | 2.59× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 4,891.7 | 1,891.7 | 2.59× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,250.8 | 1,643.8 | 2.59× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 164,831.7 | 63,616.5 | 2.59× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 8,657.8 | 3,341.2 | 2.59× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,570.8 | 606.2 | 2.59× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 164,352.2 | 63,411.3 | 2.59× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,494.7 | 2,503.8 | 2.59× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 5,675.0 | 2,187.5 | 2.59× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 7,783.3 | 3,000.0 | 2.59× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 479,942.5 | 184,968.0 | 2.59× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 481,800.0 | 185,640.0 | 2.60× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 3,737,080.0 | 1,439,760.0 | 2.60× faster |
| Array method: copy | 3 elements | 291.0 | 112.0 | 2.60× faster |
| integer less | 1,024 elements, int64 | 795.8 | 306.1 | 2.60× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 574,559.5 | 220,985.3 | 2.60× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| invert | 3 elements | 400.4 | 154.0 | 2.60× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 675,754.0 | 259,612.0 | 2.60× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,404.7 | 2,459.5 | 2.60× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 7,808.3 | 2,995.8 | 2.61× faster |
| logical and: int64 / float scalar first | 576 elements | 2,187.8 | 839.2 | 2.61× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,650.0 | 10,600.0 | 2.61× faster |
| column stack | 1,024 elements | 3,380.8 | 1,295.7 | 2.61× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,191.0 | 1,606.2 | 2.61× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 7,850.0 | 3,008.3 | 2.61× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 423,280.0 | 162,120.0 | 2.61× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 4,957.9 | 1,898.2 | 2.61× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,712.9 | 1,804.3 | 2.61× faster |
| integer operator.negative | 1,024 elements, int64 | 716.8 | 274.3 | 2.61× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,260.2 | 1,247.7 | 2.61× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,818.4 | 1,843.0 | 2.61× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 7,866.7 | 3,008.3 | 2.61× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,200.0 | 10,400.0 | 2.62× faster |
| Output reuse: not equal | 512 × 3, float64 | 860.0 | 328.8 | 2.62× faster |
| Output reuse: less | 512 × 3, float64 | 854.0 | 326.0 | 2.62× faster |
| Arguments: array dtype | 512 × 3, int64 | 126,945.0 | 48,445.0 | 2.62× faster |
| atleast 1d | 1,024 elements | 273.3 | 104.3 | 2.62× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 7,483.0 | 2,854.5 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,734.0 | 1,805.5 | 2.62× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 358,107.5 | 136,560.5 | 2.62× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 443.3 | 169.0 | 2.62× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 575,167.0 | 219,293.8 | 2.62× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 8,462.7 | 3,219.2 | 2.63× faster |
| atleast 1d | 3 elements | 273.5 | 104.0 | 2.63× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 49,240.8 | 18,718.7 | 2.63× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,959.0 | 744.5 | 2.63× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,771.1 | 1,812.9 | 2.63× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,479.7 | 562.1 | 2.63× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 8,756.5 | 3,326.4 | 2.63× faster |
| integer greater | 1,024 elements, int64 | 799.8 | 303.8 | 2.63× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 2,215.7 | 841.5 | 2.63× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 33,058.5 | 12,551.3 | 2.63× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 2,059.2 | 780.3 | 2.64× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,614.5 | 1,748.0 | 2.64× faster |
| operator.floordiv | 3 elements | 496.8 | 188.2 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,600.1 | 2,500.0 | 2.64× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 3,197.8 | 1,210.5 | 2.64× faster |
| logical and: int64 / float scalar | 576 elements | 2,206.8 | 834.8 | 2.64× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,979.3 | 1,504.7 | 2.64× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 442,680.0 | 167,280.0 | 2.65× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,921.2 | 2,236.7 | 2.65× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,042.5 | 393.8 | 2.65× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,139.8 | 430.5 | 2.65× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,138.3 | 429.7 | 2.65× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 442,980.0 | 167,180.0 | 2.65× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,309.8 | 493.8 | 2.65× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,828,320.0 | 689,120.0 | 2.65× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,300.0 | 7,650.0 | 2.65× faster |
| around.decimals | 3 elements | 2,952.3 | 1,111.5 | 2.66× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,250.0 | 10,250.1 | 2.66× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,311.3 | 493.0 | 2.66× faster |
| squared length | 1,024 elements | 921.1 | 346.1 | 2.66× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,298.4 | 1,614.1 | 2.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,004.0 | 377.0 | 2.66× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 3,684,540.0 | 1,383,500.0 | 2.66× faster |
| unravel index | 3 elements | 1,003.0 | 376.5 | 2.66× faster |
| empty like | 1,024 elements | 352.5 | 132.3 | 2.67× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 644.5 | 241.8 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 600.0 | 2.67× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 8,392.5 | 3,146.5 | 2.67× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 8,784.8 | 3,289.8 | 2.67× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 363,120.0 | 135,947.8 | 2.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,029.5 | 385.3 | 2.67× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 21,464.1 | 8,021.1 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,105.9 | 1,905.9 | 2.68× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 2,270.8 | 847.0 | 2.68× faster |
| Arguments: eye dtype | 512 × 3, int64 | 1,610.0 | 600.0 | 2.68× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,323.8 | 493.0 | 2.69× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,950.0 | 7,800.1 | 2.69× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 7,162.1 | 2,664.9 | 2.69× faster |
| operator.divmod | 3 elements | 1,175.7 | 437.5 | 2.69× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 695.8 | 258.8 | 2.69× faster |
| allclose | 128 × 128, strided float64, broadcast column | 78,917.7 | 29,328.5 | 2.69× faster |
| Column-major output: add | 16 × 8, int64, transposed | 707.5 | 262.7 | 2.69× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,644.5 | 1,724.2 | 2.69× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 1,215,940.0 | 451,300.0 | 2.69× faster |
| Output reuse: equal | 512 × 3, float64 | 894.0 | 331.7 | 2.69× faster |
| count nonzero | 3 elements | 318.7 | 118.2 | 2.70× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,503.9 | 557.8 | 2.70× faster |
| isclose | 128 × 128, strided float64, broadcast column | 75,720.0 | 28,060.7 | 2.70× faster |
| maximum | 3 elements | 444.1 | 164.5 | 2.70× faster |
| round.decimals | 3 elements | 2,910.8 | 1,078.0 | 2.70× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 367,707.8 | 136,176.0 | 2.70× faster |
| minimum | 3 elements | 445.0 | 164.8 | 2.70× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,204.7 | 1,555.1 | 2.70× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,677.3 | 1,729.7 | 2.70× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 3,232.0 | 1,195.0 | 2.70× faster |
| Output reuse: logical not | 8 × 3, float64 | 381.5 | 141.0 | 2.71× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 7,529.8 | 2,782.7 | 2.71× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 33,566.0 | 12,402.8 | 2.71× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 42,812.5 | 15,801.3 | 2.71× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 21,640.6 | 7,983.2 | 2.71× faster |
| arange: float stop | 576 elements | 738.7 | 272.5 | 2.71× faster |
| inner | 1,024 elements | 1,175.5 | 433.3 | 2.71× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,560.9 | 575.0 | 2.71× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 11,369.5 | 4,185.7 | 2.72× faster |
| copysign | 3 elements | 495.7 | 182.5 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,450.0 | 10,100.1 | 2.72× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 27,475.0 | 10,103.0 | 2.72× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,800.1 | 2,500.0 | 2.72× faster |
| shape | 3 elements | 223.7 | 82.3 | 2.72× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 3,751.0 | 1,378.0 | 2.72× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,546.5 | 568.0 | 2.72× faster |
| integer divmod | 3 elements, int64 | 1,129.5 | 414.3 | 2.73× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 14,959.5 | 5,486.8 | 2.73× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 723.3 | 265.3 | 2.73× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 4,454.2 | 1,633.3 | 2.73× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,338.7 | 490.6 | 2.73× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,922.3 | 1,801.2 | 2.73× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 16,223.5 | 5,930.0 | 2.74× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 21,796.5 | 7,966.4 | 2.74× faster |
| 3D vector component-wise division | pre-existing rows | 486.6 | 177.8 | 2.74× faster |
| Arguments: tobytes order | 8 × 3, float64 | 425.8 | 155.5 | 2.74× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,541.0 | 562.5 | 2.74× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,509.4 | 1,280.1 | 2.74× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,647.3 | 1,694.5 | 2.74× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,507.8 | 549.6 | 2.74× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,546.9 | 563.3 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,373.4 | 500.0 | 2.75× faster |
| random.rand | 1,024 elements | 7,487.0 | 2,725.5 | 2.75× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 1,210,880.0 | 440,580.0 | 2.75× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 159,349.3 | 57,968.5 | 2.75× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 27,930.0 | 10,157.5 | 2.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,850.0 | 1,400.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,866.8 | 1,404.7 | 2.75× faster |
| shape | 1,024 elements | 234.0 | 85.0 | 2.75× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,433.2 | 520.3 | 2.75× faster |
| integer abs | 3 elements, int64 | 398.6 | 144.6 | 2.76× faster |
| Arguments: bincount minlength | 512 elements | 1,130.0 | 410.0 | 2.76× faster |
| Arguments: argsort axis | 8 × 3, float64 | 1,540.0 | 558.7 | 2.76× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 3,542.0 | 1,284.8 | 2.76× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.8 | 489.8 | 2.76× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 11,070.0 | 4,010.0 | 2.76× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 7,352.0 | 2,662.8 | 2.76× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,457.0 | 1,613.7 | 2.76× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,438.3 | 520.7 | 2.76× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,353.1 | 489.8 | 2.76× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 3,220.0 | 1,164.6 | 2.76× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 1,223,940.0 | 442,600.0 | 2.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,857.4 | 1,755.9 | 2.77× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 370,365.0 | 133,862.0 | 2.77× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 8,981.7 | 3,246.0 | 2.77× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,902.7 | 1,409.8 | 2.77× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 158,919.8 | 57,404.7 | 2.77× faster |
| Output reuse: sign | 512 × 3, float64 | 1,478.5 | 533.2 | 2.77× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,250.0 | 7,299.9 | 2.77× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 769,361.2 | 277,061.5 | 2.78× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 7,515.7 | 2,706.0 | 2.78× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 453,860.0 | 163,320.0 | 2.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,824.2 | 1,735.5 | 2.78× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 7,718.2 | 2,776.3 | 2.78× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,419.5 | 510.5 | 2.78× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 1,152.5 | 414.5 | 2.78× faster |
| concatenate | 1,024 elements | 1,284.0 | 461.5 | 2.78× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 2,664.0 | 957.0 | 2.78× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,529.7 | 549.2 | 2.79× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 397,908.2 | 142,841.5 | 2.79× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 11,700.0 | 4,200.0 | 2.79× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 743.0 | 266.4 | 2.79× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 1,167.6 | 418.4 | 2.79× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,455.1 | 521.1 | 2.79× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,173.4 | 419.9 | 2.79× faster |
| Arguments: searchsorted right | 512 elements | 1,160.0 | 415.0 | 2.80× faster |
| integer absolute | 3 elements, int64 | 398.2 | 142.4 | 2.80× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 476,120.0 | 170,200.0 | 2.80× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 2,675.0 | 955.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,186.7 | 423.4 | 2.80× faster |
| Output reuse: floor | 8 × 3, float64 | 389.8 | 139.0 | 2.80× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,511.7 | 539.1 | 2.80× faster |
| array | 3 elements | 376.5 | 134.2 | 2.81× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,650.0 | 9,500.0 | 2.81× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 676.2 | 241.0 | 2.81× faster |
| bincount | 3 elements | 421.0 | 150.0 | 2.81× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 2,365.0 | 841.8 | 2.81× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 961,019.0 | 341,768.5 | 2.81× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,422.7 | 1,217.2 | 2.81× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 424,526.3 | 150,939.5 | 2.81× faster |
| squared distance | 1,024 elements | 1,926.1 | 684.6 | 2.81× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 3,459.8 | 1,229.7 | 2.81× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,436.3 | 1,221.1 | 2.81× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,423.0 | 505.5 | 2.82× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,464.8 | 520.3 | 2.82× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 647.8 | 230.0 | 2.82× faster |
| Arguments: bincount weights | 8 elements | 638.0 | 226.5 | 2.82× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,817.5 | 2,775.0 | 2.82× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 487.2 | 172.7 | 2.82× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,907.4 | 1,739.8 | 2.82× faster |
| logical xor | 1,024 elements | 2,092.4 | 741.8 | 2.82× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,535.5 | 543.7 | 2.82× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,207.4 | 427.3 | 2.83× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,997.0 | 3,538.0 | 2.83× faster |
| Output reuse: sqrt | 8 × 3, float64 | 398.5 | 141.0 | 2.83× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 746.5 | 264.1 | 2.83× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,580.5 | 558.7 | 2.83× faster |
| fmax | 3 elements | 522.8 | 184.7 | 2.83× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,892,580.0 | 1,375,400.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,243.8 | 439.5 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,377.7 | 486.7 | 2.83× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 1,223.8 | 432.3 | 2.83× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,587.7 | 560.5 | 2.83× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,120.5 | 395.5 | 2.83× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 176,691.2 | 62,353.5 | 2.83× faster |
| isclose | 128 × 128, strided int64, broadcast column | 77,649.3 | 27,377.7 | 2.84× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,850.0 | 7,350.0 | 2.84× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,299.2 | 1,162.5 | 2.84× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,355.7 | 477.3 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,550.0 | 9,700.0 | 2.84× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.0 | 1,900.0 | 2.84× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,472.7 | 869.7 | 2.84× faster |
| absolute | 3 elements | 409.9 | 144.2 | 2.84× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,026.2 | 1,416.0 | 2.84× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 763,464.3 | 268,374.0 | 2.84× faster |
| sign | 3 elements | 408.6 | 143.6 | 2.84× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,416.4 | 497.7 | 2.85× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 168,275.0 | 59,123.0 | 2.85× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 3,941.7 | 1,384.7 | 2.85× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 7,193.0 | 2,526.5 | 2.85× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 5,741.7 | 2,016.7 | 2.85× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,001.0 | 351.5 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,412.9 | 496.1 | 2.85× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,800.0 | 6,600.1 | 2.85× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 1,276,060.0 | 447,760.0 | 2.85× faster |
| result type | 3 elements | 234.4 | 82.2 | 2.85× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,015.5 | 356.0 | 2.85× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,710.0 | 950.0 | 2.85× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,400.0 | 6,800.1 | 2.85× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,419.9 | 497.7 | 2.85× faster |
| reshape | 3 elements | 755.5 | 264.7 | 2.85× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 2,573.0 | 901.0 | 2.86× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 760.9 | 266.4 | 2.86× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 177,196.5 | 62,009.3 | 2.86× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,194.5 | 1,467.2 | 2.86× faster |
| atleast 2d | 3 elements | 539.8 | 188.7 | 2.86× faster |
| integer operator.remainder | 3 elements, int64 | 498.8 | 174.4 | 2.86× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 5,733.3 | 2,004.2 | 2.86× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,959.0 | 1,732.8 | 2.86× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 1,101.2 | 384.8 | 2.86× faster |
| Arguments: diag offset | 512 × 3, float64 | 1,145.0 | 400.0 | 2.86× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 36,550.0 | 12,762.5 | 2.86× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 36,037.5 | 12,575.0 | 2.87× faster |
| result type | 1,024 elements | 233.7 | 81.5 | 2.87× faster |
| concatenate | 3 elements | 761.7 | 265.7 | 2.87× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,492.2 | 1,218.0 | 2.87× faster |
| 2D vector absolute value | pre-existing rows | 372.8 | 130.0 | 2.87× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 992.7 | 346.0 | 2.87× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 3,286.0 | 1,145.2 | 2.87× faster |
| trunc | 3 elements | 429.8 | 149.7 | 2.87× faster |
| Arguments: tile reps | 512 × 3, float64 | 12,830.0 | 4,470.0 | 2.87× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 1,040,660.0 | 362,520.0 | 2.87× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,445.3 | 2,592.7 | 2.87× faster |
| isnan | 1,024 elements | 708.0 | 246.5 | 2.87× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.8 | 591.4 | 2.88× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 32,437.5 | 11,262.5 | 2.88× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,016.4 | 1,739.5 | 2.88× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,022.7 | 354.5 | 2.89× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 28,463.0 | 9,854.7 | 2.89× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 940.2 | 325.5 | 2.89× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 1,800.0 | 2.89× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 485.5 | 168.0 | 2.89× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,407.4 | 486.7 | 2.89× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 7,071.0 | 2,444.5 | 2.89× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 13,886.7 | 4,799.8 | 2.89× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 33,025.0 | 11,412.5 | 2.89× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,037.0 | 358.3 | 2.89× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,016.7 | 351.2 | 2.89× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 1,900.0 | 2.89× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 36,225.0 | 12,512.5 | 2.90× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,339.1 | 462.5 | 2.90× faster |
| fabs | 3 elements | 416.5 | 143.8 | 2.90× faster |
| atleast 2d | 1,024 elements | 537.5 | 185.5 | 2.90× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 679.5 | 234.5 | 2.90× faster |
| integer positive | 3 elements, int64 | 393.9 | 135.9 | 2.90× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,485.0 | 2,236.8 | 2.90× faster |
| sqrt | 3 elements | 393.1 | 135.5 | 2.90× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,609,540.0 | 898,840.0 | 2.90× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 995.5 | 342.7 | 2.90× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 1,685.0 | 580.0 | 2.91× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 21,768.4 | 7,492.6 | 2.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 2,000.0 | 688.3 | 2.91× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,421.9 | 489.1 | 2.91× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,431.6 | 492.2 | 2.91× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 1,162.0 | 399.3 | 2.91× faster |
| logical xor | 3 elements | 431.7 | 148.2 | 2.91× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 7,120.5 | 2,444.0 | 2.91× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,528.9 | 524.6 | 2.91× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,400.0 | 9,400.1 | 2.91× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 4,195.2 | 1,438.7 | 2.92× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 2,628.0 | 901.0 | 2.92× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 3,606.0 | 1,236.3 | 2.92× faster |
| arange | 3 elements | 461.4 | 158.2 | 2.92× faster |
| Output reuse: rint | 8 × 3, float64 | 373.5 | 128.0 | 2.92× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,414.4 | 484.5 | 2.92× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 401,448.0 | 137,513.5 | 2.92× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 1,478.5 | 506.3 | 2.92× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,066.7 | 365.3 | 2.92× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,389.8 | 475.8 | 2.92× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,256.3 | 429.7 | 2.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,073.4 | 1,734.0 | 2.93× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,612,760.0 | 892,880.0 | 2.93× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 4,564.9 | 1,559.6 | 2.93× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,476.2 | 1,870.7 | 2.93× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 36,262.5 | 12,387.5 | 2.93× faster |
| Output reuse: sign | 8 × 3, float64 | 393.3 | 134.2 | 2.93× faster |
| Output reuse: abs | 8 × 3, float64 | 405.0 | 138.2 | 2.93× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,367.2 | 1,831.6 | 2.93× faster |
| integer operator.greater equal | 1,024 elements, int64 | 849.8 | 290.0 | 2.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,402.3 | 1,843.0 | 2.93× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,411.3 | 481.3 | 2.93× faster |
| Arguments: diag offset | 8 × 3, float64 | 1,052.0 | 358.5 | 2.93× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,600.0 | 9,400.0 | 2.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 2,015.3 | 686.0 | 2.94× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,733.6 | 589.8 | 2.94× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,840.5 | 1,306.5 | 2.94× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 10,890.2 | 3,704.7 | 2.94× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,734.4 | 589.8 | 2.94× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 27,500.0 | 9,350.0 | 2.94× faster |
| abs | 3 elements | 405.5 | 137.8 | 2.94× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,549.0 | 2,224.5 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 336,983.0 | 114,397.5 | 2.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,585.5 | 1,556.6 | 2.95× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,900.0 | 2.95× faster |
| squared length | 16,384 values, packed bool | 902.7 | 306.3 | 2.95× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 335,707.5 | 113,873.0 | 2.95× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,071.8 | 363.5 | 2.95× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 1,188.7 | 403.1 | 2.95× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 42,085.2 | 14,257.0 | 2.95× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,199.6 | 406.3 | 2.95× faster |
| Array method: flatten | 1,024 elements | 555.9 | 188.1 | 2.96× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,121.9 | 1,394.1 | 2.96× faster |
| divide | 3 elements | 423.3 | 143.1 | 2.96× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,769.9 | 598.4 | 2.96× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,421.1 | 480.5 | 2.96× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,773.4 | 599.2 | 2.96× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,117.6 | 377.3 | 2.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,891.8 | 1,651.6 | 2.96× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 24,105.7 | 8,135.7 | 2.96× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,402.0 | 472.7 | 2.97× faster |
| positive | 3 elements | 395.8 | 133.4 | 2.97× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,462.9 | 1,840.6 | 2.97× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,700.0 | 6,299.9 | 2.97× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 731.8 | 246.5 | 2.97× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 12,457.8 | 4,194.7 | 2.97× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,750.0 | 2.97× faster |
| fmin | 3 elements | 526.0 | 177.0 | 2.97× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 1,212.5 | 408.0 | 2.97× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,100.0 | 370.0 | 2.97× faster |
| negative | 3 elements | 413.1 | 138.9 | 2.97× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 3,351.5 | 1,125.7 | 2.98× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 618,031.5 | 207,565.3 | 2.98× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 424,296.3 | 142,486.5 | 2.98× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 910,828.2 | 305,746.0 | 2.98× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,104.3 | 1,041.8 | 2.98× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 4,657.9 | 1,563.2 | 2.98× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 1,196.1 | 401.2 | 2.98× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,092.7 | 366.3 | 2.98× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 3,958.5 | 1,325.2 | 2.99× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,600.0 | 8,900.0 | 2.99× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,501.2 | 502.0 | 2.99× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,283.6 | 428.9 | 2.99× faster |
| integer equal | 1,024 elements, int64 | 753.4 | 251.7 | 2.99× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,202.0 | 2,739.0 | 2.99× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 4,854.4 | 1,621.1 | 2.99× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,159.0 | 386.7 | 3.00× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 4,691.2 | 1,564.9 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,731.3 | 1,577.7 | 3.00× faster |
| integer not equal | 1,024 elements, int64 | 775.0 | 258.4 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,700.0 | 8,900.1 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 800.0 | 3.00× faster |
| in-place true divide | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,071.9 | 1,690.6 | 3.00× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,300.0 | 6,099.9 | 3.00× faster |
| diagonal | 32 × 32 | 806.0 | 268.5 | 3.00× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 3,970.5 | 1,322.5 | 3.00× faster |
| diagonal | 1 × 3 | 807.8 | 269.0 | 3.00× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 1,107.2 | 368.5 | 3.00× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 14,458.5 | 4,811.0 | 3.01× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,505.2 | 2,495.0 | 3.01× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,431.6 | 475.8 | 3.01× faster |
| integer operator.less | 1,024 elements, int64 | 850.1 | 282.4 | 3.01× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,800.0 | 8,900.0 | 3.01× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 29,773.7 | 9,886.8 | 3.01× faster |
| frombuffer.offset | 3 elements | 589.0 | 195.5 | 3.01× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 4,250.0 | 1,410.0 | 3.01× faster |
| Output reuse: negative | 8 × 3, float64 | 410.0 | 136.0 | 3.01× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 743.5 | 246.5 | 3.02× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,850.0 | 8,900.0 | 3.02× faster |
| Array method: copy | 1,024 elements | 562.5 | 186.4 | 3.02× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 1,009,580.0 | 334,480.0 | 3.02× faster |
| true divide | 3 elements | 436.1 | 144.3 | 3.02× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 989.7 | 327.5 | 3.02× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 650,416.0 | 215,217.0 | 3.02× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,100.0 | 4,000.0 | 3.02× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,512.1 | 1,160.2 | 3.03× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,176.6 | 388.3 | 3.03× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,473.0 | 485.8 | 3.03× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,302.7 | 1,087.5 | 3.04× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,885.5 | 1,608.6 | 3.04× faster |
| nonzero | 3 elements | 642.7 | 211.5 | 3.04× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,052,140.0 | 346,180.0 | 3.04× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,482.8 | 487.5 | 3.04× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 810,080.0 | 266,300.0 | 3.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,271.3 | 417.5 | 3.04× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,050.5 | 345.0 | 3.04× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 10,245.4 | 3,363.6 | 3.05× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,850,400.0 | 935,380.0 | 3.05× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,874,440.0 | 942,520.0 | 3.05× faster |
| logical or | 3 elements | 438.7 | 143.8 | 3.05× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,172.7 | 384.4 | 3.05× faster |
| where | 1,024 elements | 2,107.2 | 690.5 | 3.05× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,164.1 | 381.3 | 3.05× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,978,360.0 | 975,300.0 | 3.05× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 4,286.7 | 1,402.5 | 3.06× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 2,125.0 | 695.0 | 3.06× faster |
| argmin | 1,024 elements | 1,288.7 | 420.8 | 3.06× faster |
| frombuffer.offset | 1,024 elements | 605.7 | 197.8 | 3.06× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,382.4 | 1,756.6 | 3.06× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 5,359.6 | 1,749.1 | 3.06× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,048.5 | 342.0 | 3.07× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,174.6 | 382.8 | 3.07× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,525.4 | 1,148.4 | 3.07× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,304.7 | 425.0 | 3.07× faster |
| square | 1,024 elements | 793.0 | 258.3 | 3.07× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 34,675.0 | 11,287.5 | 3.07× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 1,696.0 | 552.0 | 3.07× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 34,575.0 | 11,250.0 | 3.07× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 403,935.0 | 131,418.5 | 3.07× faster |
| 2D tile | 48 × 64, reps (2, 3) | 9,057.5 | 2,945.5 | 3.08× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 35,150.0 | 11,425.0 | 3.08× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 4,303.5 | 1,398.2 | 3.08× faster |
| integer minimum | 3 elements, int64 | 439.8 | 142.9 | 3.08× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,763.7 | 572.7 | 3.08× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 5,198.2 | 1,687.7 | 3.08× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,259.0 | 408.6 | 3.08× faster |
| Output reuse: ceil | 8 × 3, float64 | 386.0 | 125.3 | 3.08× faster |
| Output reuse: positive | 8 × 3, float64 | 400.8 | 130.0 | 3.08× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 5,178.9 | 1,678.9 | 3.08× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 4,335.1 | 1,405.3 | 3.08× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,092.3 | 2,299.0 | 3.08× faster |
| integer maximum | 3 elements, int64 | 442.4 | 143.4 | 3.09× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,378.9 | 446.9 | 3.09× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 10,690.8 | 3,463.5 | 3.09× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,876,460.0 | 931,800.0 | 3.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,307.0 | 1,070.7 | 3.09× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 871,940.0 | 282,040.0 | 3.09× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 4,882.8 | 1,579.3 | 3.09× faster |
| logical not | 3 elements | 397.9 | 128.7 | 3.09× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 4,430.5 | 1,432.0 | 3.09× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 34,812.5 | 11,250.0 | 3.09× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 34,650.0 | 11,187.5 | 3.10× faster |
| integer operator.greater | 1,024 elements, int64 | 879.9 | 284.0 | 3.10× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 5,263.2 | 1,698.2 | 3.10× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,562.9 | 1,471.5 | 3.10× faster |
| Output reuse: signbit | 8 × 3, float64 | 381.0 | 122.5 | 3.11× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 1,031,360.0 | 331,560.0 | 3.11× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 35,937 × 2 × 3 | 792,380.0 | 254,660.0 | 3.11× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 35,212.5 | 11,312.5 | 3.11× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 7,990.0 | 2,566.5 | 3.11× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,582.4 | 1,471.5 | 3.11× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 20,695.7 | 6,642.7 | 3.12× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 1,159.7 | 372.0 | 3.12× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,152.0 | 1,652.3 | 3.12× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 3,041.0 | 975.0 | 3.12× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,396.5 | 447.7 | 3.12× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,401.5 | 449.0 | 3.12× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,153.9 | 369.5 | 3.12× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,405.5 | 1,410.5 | 3.12× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 800.0 | 3.12× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 21,795.7 | 6,973.4 | 3.13× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,465.8 | 1,107.5 | 3.13× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 12,227.5 | 3,905.8 | 3.13× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,869.2 | 1,873.3 | 3.13× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,812.5 | 578.1 | 3.14× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 1,189.0 | 379.0 | 3.14× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,459.5 | 465.0 | 3.14× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,581.3 | 2,096.0 | 3.14× faster |
| Array method: prod | 1,024 elements | 1,972.5 | 628.0 | 3.14× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,204.3 | 383.2 | 3.14× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,474.7 | 469.0 | 3.14× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,457.4 | 463.3 | 3.15× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 13,940.0 | 4,430.0 | 3.15× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 7,795.0 | 2,475.0 | 3.15× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,139.5 | 361.7 | 3.15× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,142.2 | 362.5 | 3.15× faster |
| Arguments: interp boundaries | 8 elements | 1,763.3 | 559.5 | 3.15× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,085.2 | 344.1 | 3.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,805.1 | 1,839.1 | 3.16× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,161.7 | 368.0 | 3.16× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 1,018,880.0 | 322,580.0 | 3.16× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,068,920.0 | 338,100.0 | 3.16× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 7,880.5 | 2,492.5 | 3.16× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 12,511.6 | 3,956.5 | 3.16× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 3,085.0 | 975.0 | 3.16× faster |
| Output reuse: isnan | 8 × 3, float64 | 394.8 | 124.8 | 3.16× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,214.1 | 1,014.5 | 3.17× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,683,220.0 | 1,792,820.0 | 3.17× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,635.7 | 516.0 | 3.17× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,657,280.0 | 1,783,240.0 | 3.17× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 21,691.0 | 6,835.9 | 3.17× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,144.1 | 360.5 | 3.17× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 10,701.7 | 3,371.0 | 3.17× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,750.0 | 1,810.0 | 3.18× faster |
| integer subtract | 1,024 elements, int64 | 1,049.6 | 330.2 | 3.18× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 32,244.0 | 10,142.8 | 3.18× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 1,224.6 | 385.2 | 3.18× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,420.0 | 1,390.0 | 3.18× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,471.5 | 1,405.5 | 3.18× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,506.3 | 473.4 | 3.18× faster |
| Output reuse: isfinite | 8 × 3, float64 | 389.0 | 122.3 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,600.0 | 3.19× faster |
| integer operator.less equal | 1,024 elements, int64 | 903.2 | 283.0 | 3.19× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,185.2 | 371.1 | 3.19× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,075,440.0 | 336,720.0 | 3.19× faster |
| not equal | 3 elements | 455.9 | 142.6 | 3.20× faster |
| Arguments: eye dtype | 8 × 3, int64 | 1,246.0 | 389.5 | 3.20× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 1,437,801.7 | 449,292.5 | 3.20× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 1,620.7 | 506.2 | 3.20× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 3,495.5 | 1,091.5 | 3.20× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 179,724.8 | 56,109.0 | 3.20× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,743.4 | 1,168.0 | 3.21× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,020.0 | 630.0 | 3.21× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 9,136.8 | 2,846.6 | 3.21× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 7,512.5 | 2,337.5 | 3.21× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,117.6 | 347.7 | 3.21× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 10,714.7 | 3,330.3 | 3.22× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 6,556.5 | 2,037.5 | 3.22× faster |
| divmod | 1,024 elements | 14,199.0 | 4,408.8 | 3.22× faster |
| Output reuse: invert | 8 × 3, int64 | 381.7 | 118.5 | 3.22× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 7,156.8 | 2,216.2 | 3.23× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,037.5 | 321.3 | 3.23× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 2,962.0 | 917.0 | 3.23× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 7,066.7 | 2,187.5 | 3.23× faster |
| integer subtract | 3 elements, int64 | 426.9 | 132.2 | 3.23× faster |
| integer power | 3 elements, int64 | 425.8 | 131.8 | 3.23× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 1,300.0 | 3.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,477.7 | 766.8 | 3.23× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 16,033.5 | 4,960.3 | 3.23× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,850.0 | 1,500.0 | 3.23× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 4,455.3 | 1,374.3 | 3.24× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,323.4 | 408.2 | 3.24× faster |
| integer operator.negative | 3 elements, int64 | 430.0 | 132.6 | 3.24× faster |
| operator.divmod | 1,024 elements | 9,226.8 | 2,843.5 | 3.24× faster |
| integer add | 3 elements, int64 | 429.0 | 132.2 | 3.25× faster |
| Output reuse: fabs | 8 × 3, float64 | 398.5 | 122.7 | 3.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,488.0 | 766.3 | 3.25× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 2,968.0 | 914.0 | 3.25× faster |
| integer multiply | 3 elements, int64 | 428.7 | 132.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,085.9 | 334.4 | 3.25× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 1,450.7 | 446.5 | 3.25× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,334.0 | 410.5 | 3.25× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 2,599.9 | 800.0 | 3.25× faster |
| in-place power | 1,024 elements | 1,300.0 | 400.0 | 3.25× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 1,181,580.0 | 363,220.0 | 3.25× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,162.5 | 357.0 | 3.26× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,305.1 | 400.8 | 3.26× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 7,083.3 | 2,175.0 | 3.26× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,838.0 | 2,710.2 | 3.26× faster |
| integer greater | 3 elements, int64 | 434.0 | 133.1 | 3.26× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 1,445,837.2 | 443,019.8 | 3.26× faster |
| integer divmod | 1,024 elements, int64 | 9,192.2 | 2,813.4 | 3.27× faster |
| greater | 3 elements | 443.3 | 135.7 | 3.27× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,393.4 | 425.4 | 3.28× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,159.8 | 353.9 | 3.28× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,937.1 | 1,811.7 | 3.28× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,186.7 | 361.7 | 3.28× faster |
| equal | 3 elements | 445.3 | 135.7 | 3.28× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 6,403.0 | 1,949.0 | 3.29× faster |
| bitwise and | 3 elements | 429.2 | 130.6 | 3.29× faster |
| integer multiply | 1,024 elements, int64 | 1,084.4 | 330.0 | 3.29× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 1,420,304.8 | 432,254.3 | 3.29× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,414.8 | 430.5 | 3.29× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,821.5 | 2,682.8 | 3.29× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 1,319.3 | 401.0 | 3.29× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,575.0 | 8,075.0 | 3.29× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,698.2 | 1,123.5 | 3.29× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 7,986.0 | 2,426.0 | 3.29× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,424.2 | 432.4 | 3.29× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,523.8 | 462.5 | 3.29× faster |
| integer equal | 3 elements, int64 | 434.2 | 131.7 | 3.30× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,179.7 | 357.8 | 3.30× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 365,734.5 | 110,873.0 | 3.30× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,277.0 | 690.3 | 3.30× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 9,019.7 | 2,734.1 | 3.30× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,590.0 | 8,060.0 | 3.30× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,518.4 | 460.2 | 3.30× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,144.9 | 346.9 | 3.30× faster |
| integer pow | 3 elements, int64 | 429.7 | 130.1 | 3.30× faster |
| greater equal | 3 elements | 442.0 | 133.8 | 3.30× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 7,637.5 | 2,312.5 | 3.30× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,193.4 | 360.9 | 3.31× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 368,387.0 | 111,402.2 | 3.31× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,299.9 | 1,300.0 | 3.31× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 4,434.4 | 1,340.2 | 3.31× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,409.4 | 425.8 | 3.31× faster |
| Output reuse: isinf | 8 × 3, float64 | 394.7 | 119.3 | 3.31× faster |
| less | 3 elements | 444.4 | 134.2 | 3.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,826.2 | 551.6 | 3.31× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,660.0 | 2,010.0 | 3.31× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 957,440.0 | 288,860.0 | 3.31× faster |
| vecdot | 1,024 elements | 1,035.5 | 312.3 | 3.32× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 8,907.8 | 2,686.0 | 3.32× faster |
| bitwise or | 3 elements | 438.1 | 132.0 | 3.32× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 72,632.0 | 21,860.5 | 3.32× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,061.7 | 1,522.7 | 3.32× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,104,300.0 | 331,980.0 | 3.33× faster |
| integer less equal | 3 elements, int64 | 439.1 | 131.9 | 3.33× faster |
| less equal | 3 elements | 445.4 | 133.7 | 3.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,319.5 | 396.1 | 3.33× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,999.9 | 2,100.0 | 3.33× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 1,500.0 | 3.33× faster |
| in-place right shift | 1,024 elements | 2,000.0 | 599.9 | 3.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,344.5 | 403.1 | 3.34× faster |
| integer not equal | 3 elements, int64 | 442.3 | 132.6 | 3.34× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,139.8 | 341.4 | 3.34× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,580.0 | 8,260.0 | 3.34× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 16,384.2 | 4,904.5 | 3.34× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 1,124,820.0 | 336,620.0 | 3.34× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 511.7 | 153.1 | 3.34× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,544.5 | 461.7 | 3.35× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 16,437.3 | 4,912.9 | 3.35× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 1,446,272.8 | 432,167.0 | 3.35× faster |
| around.decimals | 1,024 elements | 4,302.2 | 1,285.0 | 3.35× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,778.5 | 1,128.5 | 3.35× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,400.8 | 1,015.6 | 3.35× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 368,059.0 | 109,887.5 | 3.35× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,022.0 | 305.0 | 3.35× faster |
| column stack | 3 elements | 2,135.7 | 637.0 | 3.35× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,173.8 | 350.0 | 3.35× faster |
| integer greater equal | 3 elements, int64 | 437.1 | 130.3 | 3.35× faster |
| left shift | 3 elements | 428.3 | 127.6 | 3.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,555.5 | 463.3 | 3.36× faster |
| logical and: int64 / int scalar | 10,000 elements | 16,621.0 | 4,949.3 | 3.36× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 4,492.0 | 1,337.5 | 3.36× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,386.3 | 412.5 | 3.36× faster |
| integer less | 3 elements, int64 | 437.6 | 130.2 | 3.36× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,111.3 | 330.5 | 3.36× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 22,053.0 | 6,554.3 | 3.36× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,328.9 | 394.9 | 3.36× faster |
| bool | scalar 3 | 308.2 | 91.5 | 3.37× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 1,015,540.0 | 301,100.0 | 3.37× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 3,788.3 | 1,122.5 | 3.37× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,399.9 | 1,600.0 | 3.37× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,750.0 | 2,000.0 | 3.37× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 31,605.0 | 9,361.2 | 3.38× faster |
| round.decimals | 1,024 elements | 4,369.8 | 1,294.2 | 3.38× faster |
| right shift | 3 elements | 431.7 | 127.7 | 3.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,371.1 | 996.9 | 3.38× faster |
| bitwise xor | 3 elements | 440.3 | 130.1 | 3.38× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,166.0 | 344.5 | 3.38× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,298.7 | 383.8 | 3.38× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,329.3 | 392.6 | 3.39× faster |
| eye | 2 × 2 | 1,102.0 | 325.2 | 3.39× faster |
| bool | scalar 1,024 | 306.8 | 90.5 | 3.39× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,026.0 | 892.5 | 3.39× faster |
| logical and: int64 / int scalar first | 10,000 elements | 16,692.5 | 4,919.0 | 3.39× faster |
| fliplr | 3 elements | 415.7 | 122.5 | 3.39× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 470,669.7 | 138,668.5 | 3.39× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,159.4 | 341.4 | 3.40× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 885.0 | 260.5 | 3.40× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,621,500.0 | 477,280.0 | 3.40× faster |
| random.uniform | 1,024 elements | 9,851.5 | 2,899.5 | 3.40× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 469,835.5 | 138,228.0 | 3.40× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 4,415.2 | 1,298.5 | 3.40× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 7,924.5 | 2,330.0 | 3.40× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,587.7 | 1,054.0 | 3.40× faster |
| fliplr | 1,024 elements | 419.8 | 123.2 | 3.41× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,050.4 | 1,481.6 | 3.41× faster |
| fmin.different | 3 elements | 494.5 | 145.0 | 3.41× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,114.1 | 326.6 | 3.41× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,316.8 | 385.5 | 3.42× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,586,710.0 | 464,344.0 | 3.42× faster |
| nanmin | 1,024 elements, finite/NaN | 3,670.8 | 1,073.0 | 3.42× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,381.5 | 403.8 | 3.42× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 518.7 | 151.6 | 3.42× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,355.9 | 396.1 | 3.42× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 5,182.5 | 1,513.2 | 3.42× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 12,462.8 | 3,636.3 | 3.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,199.9 | 2,100.0 | 3.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,318.0 | 384.4 | 3.43× faster |
| 3D vector unary plus | pre-existing rows | 403.3 | 117.6 | 3.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,312.9 | 382.8 | 3.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,179.3 | 343.8 | 3.43× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 522.7 | 152.3 | 3.43× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 9,401.4 | 2,737.8 | 3.43× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,704.7 | 1,660.9 | 3.43× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 11,001.0 | 3,201.7 | 3.44× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,988.8 | 2,322.5 | 3.44× faster |
| squeeze | 1 × 3 | 395.7 | 115.0 | 3.44× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,276.2 | 370.7 | 3.44× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 475,020.0 | 137,940.0 | 3.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,610.9 | 1,048.4 | 3.44× faster |
| integer operator.invert | 3 elements, int64 | 439.3 | 127.5 | 3.44× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 12,299.0 | 3,566.0 | 3.45× faster |
| integer operator.not equal | 1,024 elements, int64 | 825.2 | 239.1 | 3.45× faster |
| 3D vector absolute value | pre-existing rows | 438.9 | 127.2 | 3.45× faster |
| flip | 3 elements | 527.7 | 152.7 | 3.45× faster |
| count nonzero | 1,024 elements | 1,085.0 | 314.0 | 3.46× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 17,997.8 | 5,208.4 | 3.46× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 22,739.3 | 6,579.3 | 3.46× faster |
| diag | 3 elements | 1,312.0 | 379.5 | 3.46× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,010.5 | 1,449.2 | 3.46× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,499.9 | 1,300.0 | 3.46× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 43,984.3 | 12,702.3 | 3.46× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,402.0 | 404.7 | 3.46× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 6,411.3 | 1,850.5 | 3.46× faster |
| isneginf | 1,024 elements | 2,287.7 | 660.2 | 3.46× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,322.3 | 381.3 | 3.47× faster |
| Output reuse: fmax | 8 × 3, float64 | 642.5 | 184.7 | 3.48× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 3,405.3 | 978.9 | 3.48× faster |
| integer floor divide | 1,024 elements, int64 | 8,566.7 | 2,461.5 | 3.48× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,742.6 | 1,647.3 | 3.49× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 154,217.7 | 44,228.5 | 3.49× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 21,412.5 | 6,136.2 | 3.49× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 530,320.0 | 151,940.0 | 3.49× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,328.9 | 380.5 | 3.49× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 1,159.8 | 332.0 | 3.49× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,434.0 | 410.5 | 3.49× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,455.1 | 416.4 | 3.49× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,416,560.0 | 691,420.0 | 3.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,436.7 | 410.9 | 3.50× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,900.0 | 1,400.0 | 3.50× faster |
| Arguments: full dtype | 512 × 3, int64 | 1,680.0 | 480.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,000.1 | 2,000.0 | 3.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,400.0 | 400.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,462.1 | 416.8 | 3.51× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,512.1 | 430.9 | 3.51× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 12,885.1 | 3,669.8 | 3.51× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,474.2 | 419.5 | 3.51× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 555,660.0 | 158,040.0 | 3.52× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,271.9 | 361.7 | 3.52× faster |
| invert | 1,024 elements | 1,034.1 | 294.0 | 3.52× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 1,194.3 | 339.5 | 3.52× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,839.7 | 2,510.5 | 3.52× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 6,453.8 | 1,831.7 | 3.52× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,368.4 | 388.3 | 3.52× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 10,155.4 | 2,881.2 | 3.52× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 1,045,928.0 | 296,558.8 | 3.53× faster |
| arange | 1,024 elements | 796.3 | 225.7 | 3.53× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,704.3 | 3,033.8 | 3.53× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,794.0 | 2,492.3 | 3.53× faster |
| Output reuse: sum | 512 × 3, float64 | 7,574.3 | 2,145.3 | 3.53× faster |
| bitwise invert | 1,024 elements | 1,037.0 | 293.6 | 3.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,500.0 | 3.53× faster |
| bitwise not | 1,024 elements | 1,038.9 | 293.7 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,100.0 | 3,700.0 | 3.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,120.5 | 1,446.0 | 3.54× faster |
| sort | 3 elements, non-monotonic | 1,079.5 | 304.7 | 3.54× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 10,666.8 | 3,008.5 | 3.55× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 54,930.3 | 15,491.8 | 3.55× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,137.9 | 1,165.6 | 3.55× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,412.5 | 397.7 | 3.55× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,920.0 | 540.0 | 3.56× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 873.2 | 245.5 | 3.56× faster |
| 2D vector addition | indexed row, tuple as right operand | 899.9 | 252.7 | 3.56× faster |
| operator.floordiv | 1,024 elements | 8,086.8 | 2,267.3 | 3.57× faster |
| remainder | 3 elements | 469.2 | 131.5 | 3.57× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 4,255.4 | 1,192.3 | 3.57× faster |
| Array method: min | 3 elements | 690.0 | 193.2 | 3.57× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 886.4 | 248.1 | 3.57× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 5,071.2 | 1,419.3 | 3.57× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,480.3 | 414.0 | 3.58× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,946.9 | 1,382.8 | 3.58× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 9,485.3 | 2,650.0 | 3.58× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 881.3 | 246.1 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,900.1 | 3,600.0 | 3.58× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 898.4 | 250.4 | 3.59× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,295.3 | 360.9 | 3.59× faster |
| Output reuse: fmin | 8 × 3, float64 | 674.7 | 188.0 | 3.59× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,709.8 | 1,311.3 | 3.59× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,296.9 | 360.9 | 3.59× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 609,010.0 | 169,459.5 | 3.59× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 1,111,326.0 | 309,093.0 | 3.60× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,042.7 | 290.0 | 3.60× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 168,271.8 | 46,783.0 | 3.60× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 500.0 | 3.60× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 390.0 | 108.2 | 3.60× faster |
| eye | 32 × 32 | 1,587.0 | 440.2 | 3.60× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,020.0 | 560.0 | 3.61× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 20,183.5 | 5,595.3 | 3.61× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,862.0 | 2,179.0 | 3.61× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 883.9 | 245.0 | 3.61× faster |
| 3D vector addition | indexed row, tuple as right operand | 933.0 | 258.6 | 3.61× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,449.2 | 401.6 | 3.61× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,358.2 | 376.0 | 3.61× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,389.3 | 1,767.0 | 3.62× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 598,814.7 | 165,526.5 | 3.62× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,439.1 | 397.7 | 3.62× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,946.1 | 1,365.6 | 3.62× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,140.0 | 590.0 | 3.63× faster |
| ix | 1,024 elements | 2,038.7 | 561.8 | 3.63× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 874.8 | 241.1 | 3.63× faster |
| mod | 3 elements | 491.0 | 135.3 | 3.63× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,448.0 | 398.8 | 3.63× faster |
| integer add | 1,024 elements, int64 | 1,144.5 | 315.0 | 3.63× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,765.7 | 2,137.0 | 3.63× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 10,459.1 | 2,876.1 | 3.64× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 10,065.6 | 2,767.4 | 3.64× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,108.5 | 304.7 | 3.64× faster |
| sign | 1,024 elements | 1,539.7 | 423.3 | 3.64× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 922.7 | 253.6 | 3.64× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 167,108.5 | 45,882.8 | 3.64× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,750.0 | 3,500.0 | 3.64× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 168,342.2 | 46,205.3 | 3.64× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,255.1 | 343.7 | 3.65× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,429.3 | 391.4 | 3.65× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,453.1 | 397.7 | 3.65× faster |
| Column-major output: square | 128 × 256, float64, transposed | 10,208.1 | 2,793.2 | 3.65× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 8,018.8 | 2,192.0 | 3.66× faster |
| integer operator.absolute | 3 elements, int64 | 443.9 | 121.4 | 3.66× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,941.2 | 2,170.7 | 3.66× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 867.4 | 237.0 | 3.66× faster |
| integer operator.equal | 1,024 elements, int64 | 848.3 | 231.7 | 3.66× faster |
| bincount | 1,024 elements | 1,514.8 | 413.5 | 3.66× faster |
| degrees | 3 elements | 601.9 | 164.2 | 3.66× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,300.0 | 3,900.0 | 3.67× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 2,200.0 | 600.0 | 3.67× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,400.0 | 1,200.0 | 3.67× faster |
| broadcast arrays | 1,024 elements | 1,270.5 | 346.5 | 3.67× faster |
| variable-count repeat | 512 elements, int64, reversed | 18,350.0 | 5,000.0 | 3.67× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,924.5 | 2,159.0 | 3.67× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 175,488.5 | 47,782.7 | 3.67× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 12,718.9 | 3,459.0 | 3.68× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,200.0 | 870.0 | 3.68× faster |
| Array method: prod | 3 elements | 847.3 | 230.3 | 3.68× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,613.3 | 1,252.7 | 3.68× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,600.1 | 3,150.0 | 3.68× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 575,811.3 | 156,254.0 | 3.69× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,218,780.0 | 873,340.0 | 3.69× faster |
| integer operator.positive | 3 elements, int64 | 422.5 | 114.6 | 3.69× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,301.6 | 353.1 | 3.69× faster |
| cumsum | 1,024 elements | 3,865.8 | 1,048.5 | 3.69× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 512,084.2 | 138,875.5 | 3.69× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 927.1 | 251.4 | 3.69× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 3,249.0 | 881.0 | 3.69× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 7,098.2 | 1,922.8 | 3.69× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,300.0 | 3.69× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 4,884.2 | 1,322.8 | 3.69× faster |
| count nonzero | 128 values, packed bool | 272.8 | 73.7 | 3.70× faster |
| variable-count repeat | 512 elements, float64, reversed | 18,500.0 | 5,000.0 | 3.70× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,248.8 | 337.5 | 3.70× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 1,433.0 | 387.0 | 3.70× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 918.3 | 247.9 | 3.70× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,600.0 | 3,400.0 | 3.71× faster |
| 2D vector addition | indexed row, tuple as left operand | 901.4 | 243.2 | 3.71× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,100.0 | 3,800.0 | 3.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,968.4 | 530.5 | 3.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,923.8 | 1,327.0 | 3.71× faster |
| ptp | 1,024 elements | 2,880.7 | 776.3 | 3.71× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 155,607.5 | 41,913.8 | 3.71× faster |
| nanmax | 1,024 elements, finite/NaN | 3,747.5 | 1,009.0 | 3.71× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 154,652.8 | 41,604.7 | 3.72× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,449.2 | 389.8 | 3.72× faster |
| diff | 3 elements | 2,043.8 | 549.8 | 3.72× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 3,397.7 | 913.5 | 3.72× faster |
| variable-count repeat | 512 elements, int64, contiguous | 17,500.0 | 4,700.0 | 3.72× faster |
| variable-count repeat | 512 elements, float64, contiguous | 17,500.0 | 4,699.9 | 3.72× faster |
| Array method: max | 3 elements | 714.1 | 191.7 | 3.73× faster |
| broadcast arrays | 3 elements | 1,241.0 | 333.0 | 3.73× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 10,242.1 | 2,745.2 | 3.73× faster |
| ix | 3 elements | 2,020.2 | 541.4 | 3.73× faster |
| diag | 32 elements | 1,777.7 | 476.3 | 3.73× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 2,624.5 | 703.0 | 3.73× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,339.1 | 358.6 | 3.73× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 4,621.5 | 1,236.9 | 3.74× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,100.1 | 1,900.0 | 3.74× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,410.0 | 2,785.0 | 3.74× faster |
| Array method: sum | 1,024 elements | 976.5 | 261.2 | 3.74× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,331,180.0 | 623,340.0 | 3.74× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 8,464.0 | 2,262.0 | 3.74× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 903.6 | 241.4 | 3.74× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,417.5 | 378.7 | 3.74× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,850.0 | 3,700.0 | 3.74× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,449.2 | 386.7 | 3.75× faster |
| sort | 64 × 64, bool, strided axis 0 | 23,188.7 | 6,184.7 | 3.75× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,363.0 | 1,697.0 | 3.75× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,000.0 | 3,199.9 | 3.75× faster |
| Array protocol: reversed | 1,024 int64 elements | 31,950.0 | 8,519.3 | 3.75× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,194.5 | 318.0 | 3.76× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,042,907.7 | 277,548.2 | 3.76× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,650.0 | 3,100.0 | 3.76× faster |
| Column-major output: add | 128 × 256, float64, transposed | 12,431.6 | 3,306.5 | 3.76× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 607,054.8 | 161,435.7 | 3.76× faster |
| bitwise and | 1,024 elements | 1,080.6 | 286.9 | 3.77× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 937.0 | 248.5 | 3.77× faster |
| 3D vector addition | indexed row, tuple as left operand | 932.8 | 247.3 | 3.77× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,121,845.0 | 297,174.8 | 3.78× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,257.4 | 332.8 | 3.78× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 3,295.0 | 872.0 | 3.78× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,232.2 | 2,704.0 | 3.78× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 908,122.5 | 239,920.3 | 3.79× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 10,267.7 | 2,711.2 | 3.79× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 1,230.5 | 324.5 | 3.79× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 560.2 | 147.7 | 3.79× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,428.8 | 376.2 | 3.80× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 11,516.3 | 3,031.0 | 3.80× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 6,896.5 | 1,815.0 | 3.80× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,799.9 | 1,000.0 | 3.80× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 6,250.2 | 1,644.5 | 3.80× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 3,445.6 | 905.3 | 3.81× faster |
| Output reuse: add | 8 × 3, float64 | 653.0 | 171.5 | 3.81× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 823,250.0 | 216,166.0 | 3.81× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 1,272.5 | 333.8 | 3.81× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 27,185.5 | 7,120.0 | 3.82× faster |
| 2D vector unary plus | pre-existing rows | 399.4 | 104.5 | 3.82× faster |
| amax | 1,024 elements | 1,574.6 | 411.6 | 3.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,477.0 | 385.9 | 3.83× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,167.3 | 305.0 | 3.83× faster |
| integer operator.add | 1,024 elements, int64 | 1,139.1 | 297.6 | 3.83× faster |
| bitwise or | 1,024 elements | 1,106.3 | 288.9 | 3.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,145.7 | 299.2 | 3.83× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 3,175.0 | 829.0 | 3.83× faster |
| distance | 1,024 elements | 2,831.4 | 739.1 | 3.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,900.1 | 1,800.0 | 3.83× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,182.7 | 308.2 | 3.84× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,390.0 | 3,485.0 | 3.84× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,138.7 | 1,596.5 | 3.85× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,457.0 | 378.9 | 3.85× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 574.2 | 149.2 | 3.85× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,500.0 | 3,499.9 | 3.86× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 8,457.3 | 2,192.0 | 3.86× faster |
| random.rand | 3 elements | 728.7 | 188.7 | 3.86× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 4,994.7 | 1,293.0 | 3.86× faster |
| Output reuse: invert | 512 × 3, int64 | 1,176.8 | 304.5 | 3.86× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,211.5 | 1,865.5 | 3.87× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 1,148.0 | 296.9 | 3.87× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 4,098.2 | 1,059.7 | 3.87× faster |
| Arguments: take clip | 8 × 3, float64 | 1,193.3 | 308.5 | 3.87× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 55,320.0 | 14,300.0 | 3.87× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 3,319.1 | 857.8 | 3.87× faster |
| Output reuse: divide | 8 × 3, float64 | 652.0 | 168.5 | 3.87× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,870.0 | 1,000.0 | 3.87× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 3,674.2 | 949.2 | 3.87× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,000.0 | 3,099.9 | 3.87× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,438.5 | 886.8 | 3.88× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,400.0 | 1,650.0 | 3.88× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,370.3 | 353.1 | 3.88× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 3,163.0 | 815.0 | 3.88× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,417.0 | 2,683.8 | 3.88× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,630.0 | 1,960.0 | 3.89× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,302.2 | 1,874.0 | 3.90× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 185,005.0 | 47,403.3 | 3.90× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 53,160.0 | 13,620.0 | 3.90× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 2,771.5 | 709.5 | 3.91× faster |
| Array protocol: iter | 1,024 int64 elements | 32,401.0 | 8,291.9 | 3.91× faster |
| searchsorted | 1,024 elements | 14,502.5 | 3,708.5 | 3.91× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,191.4 | 1,070.3 | 3.92× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,699.9 | 1,200.0 | 3.92× faster |
| 2D vector negation | pre-existing rows | 415.1 | 106.0 | 3.92× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 3,912.3 | 998.2 | 3.92× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 3,610.5 | 921.1 | 3.92× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 7,503.5 | 1,914.0 | 3.92× faster |
| intp | scalar 1,024 | 347.0 | 88.5 | 3.92× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 15,300.0 | 3,900.0 | 3.92× faster |
| intp | scalar 3 | 347.3 | 88.5 | 3.92× faster |
| arange: float dtype | 576 elements | 683.7 | 174.3 | 3.92× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 848.4 | 216.2 | 3.92× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 7,624.6 | 1,942.1 | 3.93× faster |
| array equal | 1,024 elements | 2,152.5 | 548.2 | 3.93× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,334.5 | 339.5 | 3.93× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 7,510.5 | 1,910.5 | 3.93× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,248.8 | 571.9 | 3.93× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 949,877.8 | 241,246.0 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.1 | 1,700.0 | 3.94× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 10,696.0 | 2,712.5 | 3.94× faster |
| Array method: all | 1,024 elements | 2,589.7 | 656.4 | 3.95× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 257,560.0 | 65,260.0 | 3.95× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 1,159.4 | 293.8 | 3.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,626.5 | 1,425.5 | 3.95× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,000.0 | 3,800.0 | 3.95× faster |
| Output reuse: subtract | 8 × 3, float64 | 627.7 | 158.8 | 3.95× faster |
| bitwise xor | 1,024 elements | 1,137.8 | 287.7 | 3.95× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 803,969.2 | 203,124.0 | 3.96× faster |
| Output reuse: multiply | 8 × 3, float64 | 623.5 | 157.5 | 3.96× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 3,037.0 | 767.0 | 3.96× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 174,583.3 | 44,089.0 | 3.96× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,232.7 | 2,836.0 | 3.96× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 3,034.0 | 766.0 | 3.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,300.0 | 2,599.9 | 3.96× faster |
| integer operator.invert | 1,024 elements, int64 | 1,065.1 | 268.7 | 3.96× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,283.0 | 2,846.2 | 3.96× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 582.8 | 146.9 | 3.97× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,319.2 | 2,096.5 | 3.97× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,500.1 | 3,400.0 | 3.97× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 84,654.0 | 21,285.2 | 3.98× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,366.5 | 2,103.5 | 3.98× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,474.2 | 370.3 | 3.98× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,950.0 | 3,000.0 | 3.98× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.8 | 351.6 | 3.98× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 3,536.0 | 886.3 | 3.99× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 3,058.0 | 766.0 | 3.99× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 5,297.0 | 1,326.0 | 3.99× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,712.9 | 928.9 | 4.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,600.1 | 1,900.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 900.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 799.9 | 4.00× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,074,320.0 | 1,268,440.0 | 4.00× faster |
| amin | 1,024 elements | 1,568.6 | 391.7 | 4.00× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 3,058.0 | 763.0 | 4.01× faster |
| Arguments: searchsorted right | 8 elements | 1,158.5 | 289.0 | 4.01× faster |
| int64 | scalar 3 | 354.0 | 88.3 | 4.01× faster |
| Arguments: full array fill | 512 × 3, float64 | 3,410.0 | 850.0 | 4.01× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,094,400.0 | 1,269,780.0 | 4.01× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,705.2 | 1,671.2 | 4.01× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,226.2 | 1,053.1 | 4.01× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 3,247.0 | 808.0 | 4.02× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,181.5 | 2,035.0 | 4.02× faster |
| isposinf | 1,024 elements | 2,806.5 | 697.7 | 4.02× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,500.0 | 3,600.0 | 4.03× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 7,428.1 | 1,843.9 | 4.03× faster |
| Arguments: full like dtype | 512 × 3, int64 | 2,095.0 | 520.0 | 4.03× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,650.0 | 657.5 | 4.03× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,900.0 | 3,200.0 | 4.03× faster |
| 3D vector negation | pre-existing rows | 412.6 | 102.3 | 4.03× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 61,613.8 | 15,262.7 | 4.04× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 10,367.5 | 2,566.3 | 4.04× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,950.0 | 3,700.0 | 4.04× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 809,401.0 | 200,251.0 | 4.04× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 3,274.0 | 809.0 | 4.05× faster |
| Output reuse: add | 32,768 elements, packed float64 | 12,277.6 | 3,033.5 | 4.05× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 7,294.7 | 1,800.0 | 4.05× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,150.0 | 2,750.3 | 4.05× faster |
| positive | 1,024 elements | 832.4 | 205.2 | 4.06× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 7,303.5 | 1,800.0 | 4.06× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,900.1 | 1,700.0 | 4.06× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 8,000.0 | 1,970.2 | 4.06× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,400.0 | 3,300.0 | 4.06× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 4,135.1 | 1,017.5 | 4.06× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 890.8 | 219.0 | 4.07× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 61,834.0 | 15,201.5 | 4.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,296.9 | 1,056.2 | 4.07× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 3,936.8 | 966.7 | 4.07× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 3,145.0 | 772.0 | 4.07× faster |
| array equal | 3 elements | 1,570.5 | 385.5 | 4.07× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,144.5 | 280.9 | 4.08× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 61,638.8 | 15,118.8 | 4.08× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,250.1 | 3,250.0 | 4.08× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 3,306.0 | 810.0 | 4.08× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 696.5 | 170.7 | 4.08× faster |
| int64 | scalar 1,024 | 360.2 | 88.2 | 4.08× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 513,867.0 | 125,834.3 | 4.08× faster |
| rollaxis | 16 × 64 | 711.3 | 174.0 | 4.09× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 10,628.0 | 2,599.3 | 4.09× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,817.5 | 2,643.3 | 4.09× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 8,042.1 | 1,964.9 | 4.09× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 489,100.0 | 119,480.0 | 4.09× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,434.0 | 2,792.8 | 4.09× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,468.4 | 358.6 | 4.09× faster |
| copy | 3 elements | 556.2 | 135.7 | 4.10× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,143.0 | 278.9 | 4.10× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 3,345.0 | 816.0 | 4.10× faster |
| Output reuse: less equal | 8 × 3, float64 | 624.8 | 152.2 | 4.10× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,518.0 | 369.7 | 4.11× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,511.2 | 368.0 | 4.11× faster |
| flatnonzero | 3 elements | 1,249.7 | 304.2 | 4.11× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,200.0 | 3,700.0 | 4.11× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,287.1 | 313.3 | 4.11× faster |
| 2D vector addition | existing row, tuple as right operand | 705.0 | 171.5 | 4.11× faster |
| Array protocol: iter | 3 int64 elements | 598.7 | 145.7 | 4.11× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 398,600.0 | 96,980.0 | 4.11× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 1,175.5 | 286.0 | 4.11× faster |
| determinant | 32 × 32 | 10,741.5 | 2,613.0 | 4.11× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,400.0 | 1,800.0 | 4.11× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 900.0 | 4.11× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 811,560.5 | 197,383.5 | 4.11× faster |
| rollaxis | 1 × 3 | 754.5 | 183.5 | 4.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,999.9 | 1,700.0 | 4.12× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 7,789.5 | 1,891.2 | 4.12× faster |
| array equiv | 1,024 elements | 2,705.5 | 656.8 | 4.12× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 3,206.0 | 778.0 | 4.12× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,599.9 | 1,600.0 | 4.12× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,599.9 | 1,600.0 | 4.12× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 7,600.0 | 1,840.4 | 4.13× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 3,197.0 | 774.0 | 4.13× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 1,238.5 | 299.7 | 4.13× faster |
| Output reuse: greater | 8 × 3, float64 | 625.0 | 151.2 | 4.13× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 574.0 | 138.7 | 4.14× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,577.3 | 2,073.3 | 4.14× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,000.0 | 2,900.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,271.5 | 548.4 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,776.6 | 5,247.7 | 4.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,800.0 | 2,600.0 | 4.15× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,663.8 | 400.5 | 4.15× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 588,085.8 | 141,554.3 | 4.15× faster |
| Output reuse: copysign | 8 × 3, float64 | 669.0 | 161.0 | 4.16× faster |
| Output reuse: maximum | 8 × 3, float64 | 654.8 | 157.5 | 4.16× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,400.1 | 2,500.0 | 4.16× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 858,480.0 | 206,320.0 | 4.16× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 87,909.2 | 21,122.0 | 4.16× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,691.4 | 5,211.7 | 4.16× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,486.7 | 1,077.7 | 4.16× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,500.0 | 840.0 | 4.17× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 600.0 | 4.17× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 11,353.0 | 2,723.0 | 4.17× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 4,587.7 | 1,100.0 | 4.17× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,709.8 | 889.5 | 4.17× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,403.9 | 816.0 | 4.17× faster |
| Array protocol: contains | 1,024 int64 elements | 2,240.1 | 536.8 | 4.17× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 3,227.0 | 773.0 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,844.5 | 1,400.0 | 4.17× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,200.0 | 3,400.0 | 4.18× faster |
| 2D vector subtraction | existing row, tuple as right operand | 704.5 | 168.5 | 4.18× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,900.1 | 1,650.0 | 4.18× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 7,845.6 | 1,875.4 | 4.18× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,811.7 | 910.9 | 4.18× faster |
| integer true divide | 3 elements, int64 | 1,013.0 | 241.5 | 4.19× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,620.2 | 2,532.0 | 4.19× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,930.0 | 460.0 | 4.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,290.6 | 307.4 | 4.20× faster |
| Output reuse: equal | 8 × 3, float64 | 670.5 | 159.5 | 4.20× faster |
| Output reuse: not equal | 8 × 3, float64 | 647.7 | 154.0 | 4.21× faster |
| Arguments: unravel index order | 512 coordinates, F order | 14,470.0 | 3,440.0 | 4.21× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,759.8 | 1,130.1 | 4.21× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,900.0 | 3,300.0 | 4.21× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,960.0 | 940.0 | 4.21× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,123.5 | 1,927.0 | 4.22× faster |
| around | 1,024 elements | 1,792.0 | 425.0 | 4.22× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,479.3 | 350.8 | 4.22× faster |
| Output reuse: round | 512 × 3, float64 | 1,727.8 | 409.5 | 4.22× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,429.3 | 1,760.7 | 4.22× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 10,914.3 | 2,585.7 | 4.22× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,400.0 | 2,700.0 | 4.22× faster |
| linalg.det | 32 × 32 | 11,012.0 | 2,606.4 | 4.22× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,500.0 | 1,300.0 | 4.23× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 44,220.0 | 10,446.5 | 4.23× faster |
| vstack | 1,024 elements | 3,050.0 | 719.7 | 4.24× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,136.5 | 2,156.0 | 4.24× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 589,445.5 | 139,057.8 | 4.24× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 701.9 | 165.4 | 4.24× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 592,570.5 | 139,625.8 | 4.24× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 635,624.5 | 149,621.3 | 4.25× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,928.5 | 5,161.3 | 4.25× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 590,549.0 | 138,870.8 | 4.25× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,659.4 | 1,095.3 | 4.25× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,136.2 | 267.0 | 4.26× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 594,231.5 | 139,592.0 | 4.26× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,300.0 | 540.0 | 4.26× faster |
| integer operator.add | 3 elements, int64 | 471.0 | 110.4 | 4.27× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,409.0 | 330.0 | 4.27× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,378.5 | 5,239.5 | 4.27× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 730.0 | 170.8 | 4.27× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,700.1 | 1,800.0 | 4.28× faster |
| Output reuse: minimum | 8 × 3, float64 | 671.8 | 157.0 | 4.28× faster |
| clip | 16 × 16, int64, broadcast array bounds | 3,902.3 | 911.3 | 4.28× faster |
| Arguments: full like array fill | 512 × 3, float64 | 3,640.0 | 850.0 | 4.28× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 701.4 | 163.7 | 4.28× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,999.9 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| Array method: any | 3 elements | 1,619.8 | 377.7 | 4.29× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,150.0 | 1,200.0 | 4.29× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,812.0 | 2,516.7 | 4.30× faster |
| allclose | 1,024 elements | 21,628.0 | 5,030.0 | 4.30× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,599.9 | 2,000.0 | 4.30× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,300.0 | 1,000.0 | 4.30× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,050.0 | 2,800.0 | 4.30× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 651,680.0 | 151,340.0 | 4.31× faster |
| 3D vector addition | existing row, tuple as right operand | 738.6 | 171.5 | 4.31× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,600.0 | 1,300.0 | 4.31× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 346.9 | 80.5 | 4.31× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,900.1 | 1,600.0 | 4.31× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 4,649.1 | 1,075.4 | 4.32× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 494,480.0 | 114,320.0 | 4.33× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,278.9 | 5,149.2 | 4.33× faster |
| all | 1,024 elements | 3,159.9 | 730.2 | 4.33× faster |
| operator.xor | 3 elements | 480.8 | 111.1 | 4.33× faster |
| operator.right shift | 3 elements | 499.2 | 115.3 | 4.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,199.9 | 1,200.0 | 4.33× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,421.5 | 2,635.7 | 4.33× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 410,248.0 | 94,609.3 | 4.34× faster |
| integer operator.bitwise or | 3 elements, int64 | 487.9 | 112.5 | 4.34× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,231.8 | 1,667.0 | 4.34× faster |
| integer divide | 3 elements, int64 | 1,011.5 | 233.1 | 4.34× faster |
| 3D vector subtraction | existing row, tuple as right operand | 734.7 | 169.2 | 4.34× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 11,090.5 | 2,552.4 | 4.35× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,168.0 | 268.8 | 4.35× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 353.1 | 81.2 | 4.35× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,000.0 | 1,150.0 | 4.35× faster |
| integer operator.bitwise and | 3 elements, int64 | 486.5 | 111.9 | 4.35× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,357.3 | 2,602.5 | 4.36× faster |
| 2D vector subtraction | existing row, tuple as left operand | 708.5 | 162.2 | 4.37× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,206.5 | 733.8 | 4.37× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,499.9 | 800.0 | 4.37× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.37× faster |
| clip | 1,024 elements | 2,809.7 | 642.2 | 4.37× faster |
| operator.left shift | 3 elements | 486.6 | 111.1 | 4.38× faster |
| integer operator.less | 3 elements, int64 | 483.3 | 110.4 | 4.38× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 410,736.5 | 93,754.0 | 4.38× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,178.1 | 268.7 | 4.38× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 22,173.4 | 5,057.8 | 4.38× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,699.9 | 1,300.0 | 4.38× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,699.9 | 1,300.0 | 4.38× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 356.2 | 81.3 | 4.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,152.3 | 262.5 | 4.39× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 738.7 | 168.2 | 4.39× faster |
| vstack | 3 elements | 2,316.2 | 527.5 | 4.39× faster |
| Output reuse: greater equal | 8 × 3, float64 | 645.5 | 147.0 | 4.39× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,500.0 | 3,300.0 | 4.39× faster |
| integer operator.subtract | 3 elements, int64 | 495.1 | 112.7 | 4.39× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,157.4 | 263.3 | 4.40× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 628,892.0 | 143,020.3 | 4.40× faster |
| Arguments: full dtype | 8 × 3, int64 | 1,162.0 | 264.2 | 4.40× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 1,250.0 | 4.40× faster |
| array equiv | 3 elements | 1,968.5 | 447.3 | 4.40× faster |
| Output reuse: less | 8 × 3, float64 | 655.0 | 148.7 | 4.40× faster |
| divmod | 3 elements | 1,215.1 | 275.9 | 4.40× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 647,168.2 | 146,938.7 | 4.40× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,436.2 | 326.0 | 4.41× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,540.0 | 1,030.0 | 4.41× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,339.8 | 303.9 | 4.41× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,937.5 | 1,799.2 | 4.41× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,500.1 | 1,700.0 | 4.41× faster |
| integer operator.greater equal | 3 elements, int64 | 483.7 | 109.6 | 4.41× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 608,218.7 | 137,729.0 | 4.42× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,566.8 | 1,260.2 | 4.42× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 10,100.8 | 2,286.0 | 4.42× faster |
| Output reuse: positive | 512 × 3, float64 | 1,034.8 | 234.0 | 4.42× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,750.0 | 1,300.0 | 4.42× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,505.5 | 2,149.0 | 4.42× faster |
| integer positive | 1,024 elements, int64 | 904.3 | 204.4 | 4.42× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,600.0 | 3,300.0 | 4.42× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 729.5 | 164.8 | 4.43× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,153.0 | 2,068.2 | 4.43× faster |
| 3D vector subtraction | existing row, tuple as left operand | 740.6 | 167.3 | 4.43× faster |
| integer operator.multiply | 3 elements, int64 | 494.3 | 111.6 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,099.9 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 699.9 | 4.43× faster |
| 2D vector addition | existing row, tuple as left operand | 711.2 | 160.5 | 4.43× faster |
| integer operator.greater | 3 elements, int64 | 485.4 | 109.5 | 4.43× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,420.0 | 320.0 | 4.44× faster |
| identity | 32 × 32 | 2,115.8 | 476.8 | 4.44× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 705.9 | 159.0 | 4.44× faster |
| integer operator.equal | 3 elements, int64 | 484.3 | 109.1 | 4.44× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,349.6 | 303.9 | 4.44× faster |
| squared length | 128 values, stepped bool | 342.0 | 77.0 | 4.44× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,409.4 | 542.2 | 4.44× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,690.0 | 830.0 | 4.45× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 854.5 | 192.0 | 4.45× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,165.6 | 261.7 | 4.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,362.1 | 305.5 | 4.46× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,170.7 | 262.5 | 4.46× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 749.0 | 167.8 | 4.46× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,868.5 | 1,762.3 | 4.47× faster |
| 3D vector addition | existing row, tuple as left operand | 740.1 | 165.8 | 4.47× faster |
| cross | 1,024 × 3 | 26,897.5 | 6,020.5 | 4.47× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,599.9 | 1,700.0 | 4.47× faster |
| integer operator.less equal | 3 elements, int64 | 485.1 | 108.5 | 4.47× faster |
| interp | 3 elements | 1,138.2 | 254.5 | 4.47× faster |
| copy | 1,024 elements | 902.0 | 201.5 | 4.48× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,186.3 | 264.8 | 4.48× faster |
| integer operator.not equal | 3 elements, int64 | 486.4 | 108.5 | 4.48× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 349,298.5 | 77,891.5 | 4.48× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,710.0 | 1,050.0 | 4.49× faster |
| interp.unordered | 3 elements | 1,123.7 | 250.2 | 4.49× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,910.0 | 425.0 | 4.49× faster |
| ravel multi index | 3 elements | 1,257.0 | 279.5 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,181.2 | 262.5 | 4.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,686.8 | 597.0 | 4.50× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 347,947.3 | 77,244.5 | 4.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,357.0 | 301.2 | 4.51× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,783.2 | 395.5 | 4.51× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 10,193.5 | 2,260.0 | 4.51× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 66,635.0 | 14,761.5 | 4.51× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 3,729.5 | 826.0 | 4.52× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,475.8 | 4,753.1 | 4.52× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,155.9 | 255.5 | 4.52× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 348,939.5 | 77,098.3 | 4.53× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,181.3 | 260.9 | 4.53× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,617.8 | 578.0 | 4.53× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,853.1 | 1,291.8 | 4.53× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 7,809.0 | 1,722.5 | 4.53× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,188.3 | 262.1 | 4.53× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,384.4 | 305.1 | 4.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,546.5 | 1,442.2 | 4.54× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,374.6 | 302.7 | 4.54× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,930.0 | 425.0 | 4.54× faster |
| trace | 32 × 32 | 1,476.0 | 325.0 | 4.54× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 340.6 | 75.0 | 4.54× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,182.0 | 260.2 | 4.54× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 3,996.5 | 878.9 | 4.55× faster |
| degrees | 1,024 elements | 1,979.8 | 435.1 | 4.55× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,960.0 | 430.0 | 4.56× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,508.5 | 1,645.3 | 4.56× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,147.7 | 908.6 | 4.56× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 349,183.3 | 76,492.3 | 4.56× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,797.2 | 2,365.2 | 4.56× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 66,729.0 | 14,597.5 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,604.5 | 1,662.0 | 4.58× faster |
| copysign | 1,024 elements | 2,989.3 | 653.3 | 4.58× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 8,235.0 | 1,799.0 | 4.58× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,334.0 | 2,472.7 | 4.58× faster |
| Arguments: stack axis | 8 × 3, float64 | 3,110.5 | 678.0 | 4.59× faster |
| diff | 1,024 elements | 3,066.5 | 667.3 | 4.60× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,733.0 | 1,682.5 | 4.60× faster |
| identity | 2 × 2 | 1,682.8 | 366.0 | 4.60× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 496,068.7 | 107,832.5 | 4.60× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 24,814.0 | 5,390.0 | 4.60× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 426,708.5 | 92,572.7 | 4.61× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,550.0 | 770.0 | 4.61× faster |
| prod | 1,024 elements | 2,369.0 | 513.5 | 4.61× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.2 | 240.6 | 4.61× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,630.0 | 570.0 | 4.61× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,412.3 | 2,472.5 | 4.62× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,252.3 | 1,353.0 | 4.62× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,702.0 | 4,696.1 | 4.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,871.5 | 1,268.7 | 4.63× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 430,278.3 | 92,901.2 | 4.63× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 3,829.8 | 826.3 | 4.63× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,134.0 | 244.5 | 4.64× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,119.5 | 241.4 | 4.64× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 340.6 | 73.4 | 4.64× faster |
| vecdot | 3 elements | 885.0 | 190.7 | 4.64× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 24,037.8 | 5,179.5 | 4.64× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,250.0 | 700.0 | 4.64× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 700.0 | 4.64× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 6,135.5 | 1,321.5 | 4.64× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,500.0 | 1,400.0 | 4.64× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 1,400.0 | 4.64× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 308,620.0 | 66,440.0 | 4.65× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 494,434.2 | 106,441.5 | 4.65× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 312,260.0 | 67,220.0 | 4.65× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,234.8 | 265.6 | 4.65× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 35,642.0 | 7,655.5 | 4.66× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,683.2 | 789.8 | 4.66× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 476,983.8 | 102,274.7 | 4.66× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 142,630.0 | 30,578.5 | 4.66× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 350.0 | 75.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,000.1 | 1,500.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,400.0 | 300.0 | 4.67× faster |
| full like | 3 elements | 1,082.7 | 232.0 | 4.67× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,718.0 | 1,439.1 | 4.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,250.8 | 267.6 | 4.67× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 26,615.0 | 5,690.0 | 4.68× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,550.0 | 1,400.0 | 4.68× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,150.0 | 1,100.0 | 4.68× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 3,956.5 | 845.0 | 4.68× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,750.0 | 800.0 | 4.69× faster |
| rad2deg | 1,024 elements | 2,044.8 | 436.1 | 4.69× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,395.3 | 296.9 | 4.70× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 6,212.0 | 1,321.5 | 4.70× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 462,498.3 | 98,329.5 | 4.70× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 477,951.0 | 101,587.5 | 4.70× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,316.7 | 1,767.5 | 4.71× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 3,291.5 | 699.3 | 4.71× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,539.3 | 327.0 | 4.71× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,534.3 | 325.7 | 4.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,380.5 | 293.0 | 4.71× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,320.0 | 1,765.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,600.1 | 1,400.0 | 4.71× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 26,112.5 | 5,537.5 | 4.72× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,374.6 | 291.4 | 4.72× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 12,574.5 | 2,665.5 | 4.72× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,680.0 | 780.0 | 4.72× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,662.9 | 564.1 | 4.72× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,264.7 | 267.8 | 4.72× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,254.7 | 265.6 | 4.72× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,550.0 | 1,810.0 | 4.72× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 9,069.0 | 1,919.0 | 4.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,200.1 | 4,899.9 | 4.73× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,863.8 | 2,505.2 | 4.74× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 904,766.2 | 190,962.8 | 4.74× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,865.0 | 1,660.0 | 4.74× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,992.2 | 1,264.5 | 4.74× faster |
| matmul | 3 elements | 905.9 | 191.1 | 4.74× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 461,988.0 | 97,441.8 | 4.74× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,325.7 | 1,332.7 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,799.9 | 800.0 | 4.75× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 9,913.5 | 2,083.8 | 4.76× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,479.0 | 2,410.5 | 4.76× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,100.1 | 1,700.0 | 4.76× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 26,059.0 | 5,468.5 | 4.77× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 74,337.5 | 15,598.0 | 4.77× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,797.5 | 1,635.5 | 4.77× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 650.0 | 4.77× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,663.0 | 1,815.0 | 4.77× faster |
| add | 1,024 elements | 1,481.1 | 310.1 | 4.78× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,730.0 | 990.0 | 4.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,300.0 | 900.0 | 4.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,300.0 | 900.0 | 4.78× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,257.5 | 1,727.3 | 4.78× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,461.7 | 514.5 | 4.78× faster |
| Arguments: fromiter count | 512 Python integers | 9,045.0 | 1,890.0 | 4.79× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,369.9 | 285.9 | 4.79× faster |
| operator.xor | 1,024 elements | 1,264.6 | 263.9 | 4.79× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 487,787.5 | 101,794.5 | 4.79× faster |
| isclose | 1,024 elements | 19,576.5 | 4,081.5 | 4.80× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 9,280.7 | 1,934.0 | 4.80× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,199.9 | 1,500.0 | 4.80× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,500.0 | 4.80× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 145,816.0 | 30,370.7 | 4.80× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,625.5 | 2,003.8 | 4.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,355.1 | 282.0 | 4.80× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,805.0 | 1,000.0 | 4.80× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 53,044.5 | 11,036.0 | 4.81× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 17,859.5 | 3,714.9 | 4.81× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,716.0 | 564.8 | 4.81× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,600.1 | 4,700.0 | 4.81× faster |
| unique: return index | 512 elements | 15,580.0 | 3,240.0 | 4.81× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 35,831.5 | 7,449.0 | 4.81× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,870.0 | 1,220.0 | 4.81× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,217.6 | 876.6 | 4.81× faster |
| round | 1,024 elements | 1,643.6 | 341.6 | 4.81× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,952.0 | 405.5 | 4.81× faster |
| full like | 1,024 elements | 1,381.8 | 287.0 | 4.81× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,150.0 | 1,900.0 | 4.82× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 15,116.7 | 3,139.0 | 4.82× faster |
| Arguments: ones dtype | 512 × 3, int64 | 1,640.0 | 340.0 | 4.82× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 9,170.3 | 1,899.6 | 4.83× faster |
| fromiter | 1,024 elements | 18,304.2 | 3,790.8 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,200.1 | 4,800.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 73,833.4 | 15,266.7 | 4.84× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,699.9 | 4,900.0 | 4.84× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,810.0 | 2,234.2 | 4.84× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,807.5 | 373.5 | 4.84× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 26,262.5 | 5,425.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,299.9 | 1,300.0 | 4.85× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,300.0 | 1,300.0 | 4.85× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,300.0 | 1,300.0 | 4.85× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,300.0 | 1,300.0 | 4.85× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 3,222.0 | 664.0 | 4.85× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,799.9 | 4,900.0 | 4.86× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,800.1 | 4,900.0 | 4.86× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,800.1 | 1,400.0 | 4.86× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 53,305.0 | 10,972.5 | 4.86× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 24,300.0 | 5,000.0 | 4.86× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 622,901.8 | 128,161.8 | 4.86× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,949.7 | 2,248.0 | 4.87× faster |
| full | 3 elements | 840.2 | 172.3 | 4.88× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,329.0 | 682.2 | 4.88× faster |
| coplanar: integer points | 10,000 elements | 115,395.8 | 23,625.3 | 4.88× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,285.3 | 1,695.5 | 4.89× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,370.7 | 280.5 | 4.89× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 72,233.3 | 14,766.7 | 4.89× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,999.9 | 4,700.0 | 4.89× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 3,235.0 | 661.0 | 4.89× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,499.9 | 4,800.0 | 4.90× faster |
| stack | 1,024 elements | 3,350.8 | 683.6 | 4.90× faster |
| trace | 1 × 3 | 1,440.2 | 293.7 | 4.90× faster |
| moveaxis | 16 × 64 | 2,363.2 | 482.0 | 4.90× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,050.0 | 4,700.0 | 4.90× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 10,954.8 | 2,232.0 | 4.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,800.0 | 2,200.0 | 4.91× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,129.3 | 4,507.0 | 4.91× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 650.0 | 4.92× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 540,661.5 | 109,737.7 | 4.93× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 144,883.3 | 29,403.5 | 4.93× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,828.9 | 776.6 | 4.93× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,233.6 | 4,504.7 | 4.94× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,200.1 | 4,700.0 | 4.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,900.1 | 1,600.0 | 4.94× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,140.6 | 230.9 | 4.94× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,400.0 | 1,900.0 | 4.95× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,900.0 | 1,999.9 | 4.95× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 35,900.0 | 7,250.0 | 4.95× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 746,840.0 | 150,660.0 | 4.96× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,450.0 | 1,300.0 | 4.96× faster |
| logical and: int64 / int scalar first | 576 elements | 2,287.2 | 460.8 | 4.96× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 28,810.0 | 5,792.0 | 4.97× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,979.7 | 1,604.0 | 4.97× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 153,806.2 | 30,901.0 | 4.98× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 36,587.5 | 7,350.0 | 4.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 24,400.0 | 4,900.0 | 4.98× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 538,287.5 | 108,031.2 | 4.98× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 4,758,840.0 | 954,600.0 | 4.99× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 153,973.5 | 30,860.3 | 4.99× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,700.1 | 4,750.0 | 4.99× faster |
| Arguments: full like dtype | 8 × 3, int64 | 1,530.0 | 306.5 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,740.2 | 548.4 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,999.9 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,999.9 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,000.1 | 1,400.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| in-place add | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place subtract | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place subtract | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place multiply | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place mod | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,305.0 | 1,860.0 | 5.00× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,283.0 | 2,252.5 | 5.01× faster |
| integer operator.positive | 1,024 elements, int64 | 939.5 | 187.4 | 5.01× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 3,129.0 | 624.0 | 5.01× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 155,153.5 | 30,935.3 | 5.02× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 36,662.5 | 7,300.0 | 5.02× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 631,209.5 | 125,405.5 | 5.03× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 67,339.7 | 13,354.7 | 5.04× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 18,843.6 | 3,731.6 | 5.05× faster |
| meshgrid | two 32-element vectors | 14,493.0 | 2,867.3 | 5.05× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 35,900.0 | 7,100.0 | 5.06× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 9,751,740.0 | 1,927,800.0 | 5.06× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,510.5 | 1,089.1 | 5.06× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 30,880.5 | 6,099.0 | 5.06× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 3,490.0 | 689.0 | 5.07× faster |
| flatnonzero | 1,024 elements | 5,212.7 | 1,029.0 | 5.07× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 154,372.5 | 30,466.5 | 5.07× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,550.0 | 700.0 | 5.07× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 611,833.0 | 120,630.5 | 5.07× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 17,717.1 | 3,493.0 | 5.07× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 56,901.0 | 11,216.0 | 5.07× faster |
| nonzero | 1,024 elements | 4,750.5 | 935.2 | 5.08× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 29,123.5 | 5,726.5 | 5.09× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 559,709.5 | 109,828.5 | 5.10× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 704,928.8 | 138,306.0 | 5.10× faster |
| full | 1,024 elements | 1,103.7 | 216.5 | 5.10× faster |
| Output reuse: hypot | 8 × 3, float64 | 734.3 | 144.0 | 5.10× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 155,804.5 | 30,518.0 | 5.11× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 8,308.2 | 1,627.3 | 5.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,599.9 | 900.0 | 5.11× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,650.0 | 1,300.0 | 5.12× faster |
| where | 3 elements | 911.7 | 177.9 | 5.12× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 800.0 | 5.12× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,730.0 | 1,895.0 | 5.13× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,156.0 | 2,170.7 | 5.14× faster |
| moveaxis | 1 × 3 | 2,378.0 | 462.0 | 5.15× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 3,123.0 | 606.0 | 5.15× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 19,344.8 | 3,753.6 | 5.15× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,700.0 | 1,300.0 | 5.15× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 614,553.3 | 119,240.8 | 5.15× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,649.2 | 1,096.1 | 5.15× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 17,668.2 | 3,428.1 | 5.15× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 3,213.0 | 623.0 | 5.16× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 92,147.5 | 17,860.5 | 5.16× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 242,520.3 | 46,983.5 | 5.16× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 649,298.5 | 125,743.8 | 5.16× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,099.9 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 9,492.3 | 1,835.5 | 5.17× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,485.5 | 1,640.0 | 5.17× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 3,105.0 | 600.0 | 5.18× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,300.1 | 4,499.9 | 5.18× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 64,747.8 | 12,497.5 | 5.18× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 500,490.8 | 96,579.0 | 5.18× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 1,161.2 | 224.0 | 5.18× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,555.7 | 1,649.2 | 5.19× faster |
| Output reuse: divmod | 512 × 3, float64 | 21,803.0 | 4,202.0 | 5.19× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,384.5 | 1,615.8 | 5.19× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 93,266.7 | 17,969.3 | 5.19× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 3,125.0 | 602.0 | 5.19× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 559,557.0 | 107,726.2 | 5.19× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 3,294.0 | 634.0 | 5.20× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,900.0 | 4,600.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,810.0 | 540.0 | 5.20× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 3,294.0 | 633.0 | 5.20× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 3,155.0 | 606.0 | 5.21× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,016.2 | 1,537.3 | 5.21× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 400,398.5 | 76,746.0 | 5.22× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 618,869.8 | 118,536.8 | 5.22× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 222,920.0 | 42,680.0 | 5.22× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 609,701.0 | 116,602.3 | 5.23× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 498,213.2 | 95,161.7 | 5.24× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 3,408.0 | 650.0 | 5.24× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,567.8 | 1,633.5 | 5.25× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 3,405.0 | 649.0 | 5.25× faster |
| broadcast shapes | 3 elements | 1,315.8 | 250.7 | 5.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 800.0 | 5.25× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,460.0 | 1,230.0 | 5.25× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 76,671.5 | 14,591.0 | 5.25× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 3,321.0 | 632.0 | 5.25× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 3,471.5 | 660.5 | 5.26× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,605.5 | 3,917.3 | 5.26× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 11,043.0 | 2,099.0 | 5.26× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,711.7 | 325.0 | 5.27× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 7,371.8 | 1,399.5 | 5.27× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 3,336.0 | 633.0 | 5.27× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,800.0 | 1,100.0 | 5.27× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 9,266.5 | 1,757.2 | 5.27× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 9,123.0 | 1,725.0 | 5.29× faster |
| broadcast shapes | 1,024 elements | 1,329.0 | 251.0 | 5.29× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 6,337.2 | 1,195.8 | 5.30× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 81,117.0 | 15,293.5 | 5.30× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,605.7 | 1,432.0 | 5.31× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,503.3 | 1,598.7 | 5.32× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,222.3 | 229.7 | 5.32× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 190,462.8 | 35,758.2 | 5.33× faster |
| fabs | 1,024 elements | 2,491.5 | 467.8 | 5.33× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 8,159.2 | 1,530.3 | 5.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,399.9 | 1,200.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| in-place bitwise xor | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,639.7 | 1,618.8 | 5.34× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,917.7 | 546.5 | 5.34× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 760.0 | 142.2 | 5.34× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 19,233.9 | 3,598.7 | 5.34× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 2,344.5 | 437.8 | 5.36× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,707.8 | 318.0 | 5.37× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 757.5 | 141.0 | 5.37× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,450.0 | 1,200.0 | 5.38× faster |
| logical and: int64 / int scalar | 576 elements | 2,288.7 | 425.8 | 5.38× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,058.8 | 1,498.8 | 5.38× faster |
| Arguments: ones dtype | 8 × 3, int64 | 1,135.0 | 211.0 | 5.38× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 623,720.0 | 115,940.0 | 5.38× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 2,100.0 | 5.38× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 3,514.0 | 653.0 | 5.38× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 9,742.5 | 1,809.3 | 5.38× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,234.0 | 2,084.7 | 5.39× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,617.7 | 3,639.5 | 5.39× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 19,317.3 | 3,583.7 | 5.39× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 35,937 elements | 179,740.0 | 33,320.0 | 5.39× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 14,320.5 | 2,653.5 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 2,337.5 | 432.8 | 5.40× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,994.5 | 1,109.0 | 5.41× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,250.0 | 4,300.0 | 5.41× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 705,677.2 | 130,345.5 | 5.41× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 3,063.0 | 565.5 | 5.42× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,980.0 | 550.0 | 5.42× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 2,959.0 | 546.0 | 5.42× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,158.0 | 1,503.0 | 5.43× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,154.2 | 1,501.0 | 5.43× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 9,549.5 | 1,756.7 | 5.44× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,457,200.0 | 1,923,060.0 | 5.44× faster |
| repeat | 3 elements | 1,033.0 | 189.7 | 5.44× faster |
| hypot | 1,024 elements | 5,312.7 | 974.5 | 5.45× faster |
| Array method: mean | 1,024 elements | 2,929.2 | 536.5 | 5.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,278.0 | 1,149.5 | 5.46× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 148,600.0 | 27,183.5 | 5.47× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 2,958.0 | 540.0 | 5.48× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 3,030.0 | 552.0 | 5.49× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 24,892.0 | 4,533.8 | 5.49× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,599.9 | 1,200.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| in-place add | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place true divide | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,322.3 | 1,149.2 | 5.50× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 3,627.5 | 658.0 | 5.51× faster |
| integer operator.matmul | 3 elements, int64 | 950.0 | 172.1 | 5.52× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,646.1 | 4,096.1 | 5.53× faster |
| Output reuse: left shift | 8 × 3, int64 | 748.0 | 135.2 | 5.53× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 247,960.0 | 44,780.0 | 5.54× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 18,100.0 | 3,268.5 | 5.54× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,860.8 | 1,058.0 | 5.54× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 13,300.0 | 2,400.0 | 5.54× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,774.3 | 500.5 | 5.54× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 12,740.0 | 2,295.0 | 5.55× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,314.5 | 1,137.1 | 5.55× faster |
| Array protocol: repr | 1,024 int64 elements | 33,608.5 | 6,050.9 | 5.55× faster |
| indices | 32 × 32 | 4,162.0 | 748.8 | 5.56× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 6,510.5 | 1,171.0 | 5.56× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 13,900.0 | 2,500.0 | 5.56× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,248.0 | 2,021.7 | 5.56× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 3,040.0 | 546.0 | 5.57× faster |
| Column-major output: add | 128 × 256, int64, transposed | 19,658.6 | 3,529.8 | 5.57× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 782.8 | 140.5 | 5.57× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 77,438.5 | 13,879.0 | 5.58× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,518.0 | 1,882.3 | 5.59× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,883.6 | 694.5 | 5.59× faster |
| Arguments: index range | 512 × 3, float64 | 29,760.0 | 5,320.0 | 5.59× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,398.4 | 3,999.2 | 5.60× faster |
| Arguments: index range | 8 × 3, float64 | 2,439.2 | 434.8 | 5.61× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,050.8 | 721.9 | 5.61× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 6,494.5 | 1,155.0 | 5.62× faster |
| Output reuse: mean | 512 × 3, float64 | 10,640.3 | 1,891.7 | 5.62× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 6,527.0 | 1,158.5 | 5.63× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 550.0 | 5.64× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,367,760.0 | 952,300.0 | 5.64× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,499.9 | 1,150.0 | 5.65× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,417.0 | 1,135.3 | 5.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,389.2 | 1,130.2 | 5.65× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 22,542.6 | 3,978.9 | 5.67× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,643.0 | 3,996.1 | 5.67× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 22,638.7 | 3,987.5 | 5.68× faster |
| Output reuse: radians | 512 × 3, float64 | 2,697.3 | 474.5 | 5.68× faster |
| argmin | 3 elements | 992.0 | 174.5 | 5.68× faster |
| broadcast to | 3 elements | 2,379.2 | 418.0 | 5.69× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 2,600.0 | 5.69× faster |
| left shift | 1,024 elements | 1,591.0 | 279.0 | 5.70× faster |
| integer operator.true divide | 3 elements, int64 | 1,073.3 | 188.2 | 5.70× faster |
| outer | 1,024 elements | 16,426.0 | 2,876.5 | 5.71× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,756.7 | 1,532.5 | 5.71× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,126.2 | 721.1 | 5.72× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,090.0 | 540.0 | 5.72× faster |
| argmax | 3 elements | 1,037.2 | 181.2 | 5.72× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,178.0 | 1,428.5 | 5.72× faster |
| Output reuse: right shift | 8 × 3, int64 | 790.5 | 138.0 | 5.73× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 11,046.7 | 1,927.2 | 5.73× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 6,815.5 | 1,188.5 | 5.73× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 786.3 | 137.0 | 5.74× faster |
| Arguments: unique equal nan | 512 elements | 14,475.0 | 2,520.0 | 5.74× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 2,815.0 | 490.0 | 5.74× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,994.1 | 694.9 | 5.75× faster |
| take | 3 elements | 1,088.0 | 189.2 | 5.75× faster |
| broadcast to | 1,024 elements | 2,509.2 | 436.0 | 5.76× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,400.0 | 2,500.0 | 5.76× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 2,100.0 | 5.76× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,800.0 | 1,700.0 | 5.76× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,144.2 | 1,410.5 | 5.77× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 449.9 | 5.78× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 1,350.7 | 233.8 | 5.78× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,950.0 | 1,200.0 | 5.79× faster |
| interp | 1,024 elements | 8,297.5 | 1,432.5 | 5.79× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,387.2 | 1,101.0 | 5.80× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 486,554.7 | 83,866.5 | 5.80× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 21,235.0 | 3,660.0 | 5.80× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,640.2 | 3,902.0 | 5.80× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 35,937 elements | 176,420.0 | 30,360.0 | 5.81× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 159,893.0 | 27,497.0 | 5.81× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,927.5 | 1,019.2 | 5.82× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 515,283.5 | 88,080.0 | 5.85× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,828.5 | 2,192.7 | 5.85× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 22,135.0 | 3,775.0 | 5.86× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,450.0 | 1,100.0 | 5.86× faster |
| linspace: dtype=int64 | 512 samples | 7,975.0 | 1,360.0 | 5.86× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 9,044.0 | 1,541.8 | 5.87× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 479,880.0 | 81,780.0 | 5.87× faster |
| searchsorted | 3 elements | 1,100.2 | 187.5 | 5.87× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 2,817.0 | 479.0 | 5.88× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 790.8 | 134.2 | 5.89× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,950.0 | 500.0 | 5.90× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,341.7 | 565.2 | 5.91× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,550.0 | 600.0 | 5.92× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 521,218.2 | 88,054.2 | 5.92× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 14,800.0 | 2,500.0 | 5.92× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 14,800.1 | 2,500.0 | 5.92× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 2,895.0 | 488.0 | 5.93× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,915.0 | 1,330.7 | 5.95× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 867.3 | 145.7 | 5.95× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 12,485.5 | 2,097.0 | 5.95× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,636,060.0 | 442,620.0 | 5.96× faster |
| right shift | 1,024 elements | 2,030.7 | 340.8 | 5.96× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,598.8 | 268.0 | 5.97× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 10,111.2 | 1,694.2 | 5.97× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 164,111.0 | 27,471.5 | 5.97× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 533,516.3 | 89,254.2 | 5.98× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,654,920.0 | 443,960.0 | 5.98× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,822.7 | 1,307.3 | 5.98× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,619.1 | 270.3 | 5.99× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 398,201.5 | 66,394.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,999.9 | 500.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,400.0 | 900.0 | 6.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,600.1 | 1,600.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 454,333.5 | 75,712.2 | 6.00× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 4,435.2 | 739.0 | 6.00× faster |
| argsort | 3 elements, non-monotonic | 1,378.0 | 229.5 | 6.00× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 83,386.5 | 13,867.0 | 6.01× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 600,391.8 | 99,824.0 | 6.01× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 456,315.8 | 75,814.5 | 6.02× faster |
| sum | 1,024 elements | 1,679.3 | 279.0 | 6.02× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,163.2 | 1,023.5 | 6.02× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 2,909.0 | 481.5 | 6.04× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,700.0 | 1,600.0 | 6.06× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 8,095.5 | 1,335.3 | 6.06× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 2,920.0 | 481.0 | 6.07× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,947,840.0 | 320,780.0 | 6.07× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,115.5 | 513.0 | 6.07× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,051.0 | 1,322.5 | 6.09× faster |
| hstack | 1,024 elements | 2,581.2 | 423.8 | 6.09× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,750.0 | 1,600.0 | 6.09× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,126.0 | 1,004.5 | 6.10× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 10,673.3 | 1,748.5 | 6.10× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,995.0 | 490.0 | 6.11× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,674.6 | 926.6 | 6.12× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,800.0 | 1,600.0 | 6.12× faster |
| Arguments: randint dtype | 512 Boolean elements | 7,660.0 | 1,250.0 | 6.13× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,643.4 | 268.0 | 6.13× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,648.4 | 268.8 | 6.13× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 7,915.5 | 1,289.8 | 6.14× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 447,103.2 | 72,830.0 | 6.14× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 564,487.3 | 91,943.0 | 6.14× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,145.5 | 512.0 | 6.14× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 4,150,300.0 | 675,340.0 | 6.15× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,820.0 | 1,760.0 | 6.15× faster |
| zeros like: dtype=bool | 8 elements | 1,230.0 | 200.0 | 6.15× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,490.5 | 1,380.3 | 6.15× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 2,820.0 | 458.0 | 6.16× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,237.0 | 1,011.7 | 6.16× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 736.8 | 119.5 | 6.17× faster |
| 2D vector cross product | pre-existing rows | 489.4 | 79.4 | 6.17× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,550.0 | 900.0 | 6.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,638.3 | 265.6 | 6.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,273.8 | 368.0 | 6.18× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,397.0 | 1,358.8 | 6.18× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 446,400.2 | 72,212.3 | 6.18× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,900.0 | 1,600.0 | 6.19× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 15,500.0 | 2,500.0 | 6.20× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 499.9 | 6.20× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 499.9 | 6.20× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,414.0 | 1,194.7 | 6.21× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 12,198.8 | 1,965.5 | 6.21× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,600.0 | 900.0 | 6.22× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,490.0 | 560.0 | 6.23× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 7,594.7 | 1,217.5 | 6.24× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 2,060.0 | 330.0 | 6.24× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 400.0 | 6.25× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,569,460.0 | 890,760.0 | 6.25× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,220.8 | 994.3 | 6.26× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,535.5 | 1,363.5 | 6.26× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 18,051.0 | 2,878.3 | 6.27× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 15,700.0 | 2,500.0 | 6.28× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,547.3 | 723.0 | 6.29× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 404,409.8 | 64,252.3 | 6.29× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 7,743.9 | 1,229.8 | 6.30× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,707.8 | 906.3 | 6.30× faster |
| stack | 3 elements | 2,525.8 | 400.9 | 6.30× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,642.0 | 260.5 | 6.30× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 9,097.0 | 1,441.5 | 6.31× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 501,840.0 | 79,520.0 | 6.31× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 8,632.2 | 1,365.2 | 6.32× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,342.6 | 370.3 | 6.33× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,684.0 | 1,214.5 | 6.33× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 900.0 | 6.33× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,060.0 | 2,850.0 | 6.34× faster |
| array | 1,024 elements | 36,055.0 | 5,680.5 | 6.35× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 12,696.0 | 1,998.0 | 6.35× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 622,921.8 | 97,923.0 | 6.36× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 17,567.3 | 2,759.4 | 6.37× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,494.1 | 860.5 | 6.38× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 8,040.4 | 1,257.9 | 6.39× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,199.9 | 500.0 | 6.40× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 8,050.9 | 1,257.9 | 6.40× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 499.9 | 6.40× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 4,339.8 | 678.0 | 6.40× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 12,640.5 | 1,974.0 | 6.40× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,963,920.0 | 1,712,160.0 | 6.40× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,545.0 | 1,020.0 | 6.42× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,650.0 | 1,500.0 | 6.43× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,400.0 | 1,150.0 | 6.44× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 9,193.5 | 1,426.8 | 6.44× faster |
| Array method: sum | 3 elements | 677.3 | 105.0 | 6.45× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 13,779.0 | 2,136.7 | 6.45× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 6,112,400.0 | 946,880.0 | 6.46× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,700.1 | 1,500.0 | 6.47× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,887.2 | 601.0 | 6.47× faster |
| zeros like: dtype=int | 8 elements | 1,230.0 | 190.0 | 6.47× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,212.7 | 341.0 | 6.49× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 13,248.2 | 2,041.5 | 6.49× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,596,360.0 | 861,680.0 | 6.49× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,850.0 | 900.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 600.0 | 6.50× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 558,632.3 | 85,900.5 | 6.50× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,181.5 | 1,258.0 | 6.50× faster |
| around | 3 elements | 1,259.0 | 193.5 | 6.51× faster |
| expand dims | 3 elements | 1,455.0 | 223.5 | 6.51× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,955.5 | 1,221.5 | 6.51× faster |
| zeros like: dtype=float | 8 elements | 1,240.0 | 190.0 | 6.53× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 588,588.8 | 90,152.5 | 6.53× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 559,551.0 | 85,685.5 | 6.53× faster |
| operator.left shift | 1,024 elements | 1,709.1 | 261.6 | 6.53× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,121.0 | 1,239.0 | 6.55× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,375.0 | 2,040.0 | 6.56× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 617,979.0 | 94,226.7 | 6.56× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,445.0 | 2,050.0 | 6.56× faster |
| linspace: dtype=bool | 512 samples | 7,290.0 | 1,110.0 | 6.57× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 6,230,300.0 | 946,960.0 | 6.58× faster |
| ones | 1,024 elements | 1,221.9 | 185.6 | 6.58× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 14,249.5 | 2,163.3 | 6.59× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 71,145.0 | 10,795.0 | 6.59× faster |
| zeros like: dtype=bool | 512 elements | 1,320.0 | 200.0 | 6.60× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| expand dims | 1,024 elements | 1,488.2 | 224.7 | 6.62× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,776.0 | 3,287.3 | 6.62× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,489,920.0 | 1,732,380.0 | 6.63× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 9,950.0 | 1,500.0 | 6.63× faster |
| Output reuse: stack | 8 × 3, float64 | 2,916.3 | 438.5 | 6.65× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 902,229.5 | 135,450.7 | 6.66× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 8,600.0 | 1,290.9 | 6.66× faster |
| mean: empty rows | 10,000 elements | 14,600.5 | 2,189.0 | 6.67× faster |
| operator.matmul | 3 elements | 930.5 | 139.5 | 6.67× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 16,700.0 | 2,500.0 | 6.68× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 71,625.0 | 10,705.0 | 6.69× faster |
| argwhere | 1,024 elements | 7,419.3 | 1,107.8 | 6.70× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,350.0 | 500.0 | 6.70× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,500.4 | 819.1 | 6.71× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 13,277.0 | 1,973.5 | 6.73× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 469,755.2 | 69,802.0 | 6.73× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,264,560.0 | 336,380.0 | 6.73× faster |
| take | 1,024 elements | 4,665.0 | 692.8 | 6.73× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 465,839.8 | 69,175.5 | 6.73× faster |
| Arguments: flip axis | 8 × 3, float64 | 1,479.5 | 219.5 | 6.74× faster |
| Output reuse: stack | 512 × 3, float64 | 7,644.0 | 1,133.0 | 6.75× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,399.9 | 800.0 | 6.75× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 18,900.0 | 2,800.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,353,080.0 | 348,320.0 | 6.76× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,700.0 | 4,100.0 | 6.76× faster |
| deg2rad | 1,024 elements | 2,026.6 | 299.9 | 6.76× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 64,425.0 | 9,530.0 | 6.76× faster |
| Output reuse: prod | 512 × 3, float64 | 6,674.5 | 985.3 | 6.77× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,320.0 | 490.0 | 6.78× faster |
| Array method: mean | 3 elements | 2,453.0 | 362.0 | 6.78× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,606.0 | 1,121.7 | 6.78× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 474,352.5 | 69,888.8 | 6.79× faster |
| ravel multi index | 1,024 elements | 6,495.7 | 956.8 | 6.79× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 904,880.8 | 133,221.3 | 6.79× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 19,700.0 | 2,900.0 | 6.79× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 9,081.8 | 1,336.4 | 6.80× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 500.0 | 6.80× faster |
| operator.right shift | 1,024 elements | 2,253.5 | 331.3 | 6.80× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 469,514.0 | 68,984.5 | 6.81× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,450.0 | 800.0 | 6.81× faster |
| radians | 1,024 elements | 2,042.7 | 299.8 | 6.81× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 13,835.0 | 2,028.3 | 6.82× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,100.0 | 2,500.0 | 6.84× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,515.5 | 221.5 | 6.84× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,799.9 | 2,600.0 | 6.85× faster |
| meshgrid | two 3-element vectors | 12,902.5 | 1,882.5 | 6.85× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 348,923.2 | 50,767.2 | 6.87× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 707,019.0 | 102,859.5 | 6.87× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 349,057.7 | 50,774.5 | 6.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,500.0 | 800.0 | 6.88× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 13,635.0 | 1,983.0 | 6.88× faster |
| Arguments: flip axis | 512 × 3, float64 | 1,720.0 | 250.0 | 6.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 6,864.8 | 995.3 | 6.90× faster |
| zeros like: dtype=float | 512 elements | 1,450.0 | 210.0 | 6.90× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 921,014.3 | 133,324.7 | 6.91× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,608.6 | 232.8 | 6.91× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 16,600.0 | 2,400.0 | 6.92× faster |
| split | 3 elements | 6,506.5 | 939.3 | 6.93× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 6,720.0 | 970.0 | 6.93× faster |
| zeros like: dtype=int | 512 elements | 1,460.0 | 210.0 | 6.95× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 739.1 | 106.2 | 6.96× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 335,393.2 | 48,147.8 | 6.97× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 8,195.3 | 1,176.2 | 6.97× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 334,443.5 | 47,954.5 | 6.97× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 24,345.0 | 3,490.0 | 6.98× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,000.0 | 860.0 | 6.98× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,900.0 | 2,700.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 399.9 | 7.00× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 911,433.5 | 129,802.5 | 7.02× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 746.1 | 106.3 | 7.02× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 466,879.0 | 66,439.8 | 7.03× faster |
| Arguments: split axis | 8 × 3, float64 | 6,958.5 | 988.0 | 7.04× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,652.0 | 234.4 | 7.05× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,719.5 | 1,094.5 | 7.05× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,865.0 | 686.7 | 7.08× faster |
| array split | 1,024 elements | 6,687.2 | 943.5 | 7.09× faster |
| Arguments: split axis | 512 × 3, float64 | 7,665.0 | 1,080.0 | 7.10× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 743.8 | 104.7 | 7.10× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 7,717.7 | 1,085.8 | 7.11× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,316.7 | 1,029.3 | 7.11× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 65,620.0 | 9,210.0 | 7.12× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 757.8 | 106.3 | 7.13× faster |
| random.randint | 1,024 elements | 12,994.8 | 1,821.2 | 7.14× faster |
| cos | 1,024 elements | 4,228.8 | 592.1 | 7.14× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 736.7 | 103.1 | 7.14× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 501,080.0 | 70,120.0 | 7.15× faster |
| sin | 1,024 elements | 4,212.4 | 588.8 | 7.15× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 464,935.2 | 64,950.0 | 7.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,300.0 | 600.0 | 7.17× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,111,541.5 | 154,456.0 | 7.20× faster |
| split | 1,024 elements | 7,684.7 | 1,066.7 | 7.20× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 743.0 | 103.1 | 7.20× faster |
| ones like | 1,024 elements | 1,617.3 | 224.2 | 7.21× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,625.0 | 640.0 | 7.23× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,487.7 | 897.0 | 7.23× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,283.5 | 1,143.2 | 7.25× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 844,607.5 | 116,411.5 | 7.26× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 473,985.7 | 65,317.5 | 7.26× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 14,371.5 | 1,980.2 | 7.26× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,111.2 | 1,117.3 | 7.26× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,568.7 | 902.0 | 7.28× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 1,482.5 | 203.5 | 7.29× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 813,740.0 | 111,640.0 | 7.29× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,279.3 | 311.7 | 7.31× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 821,920.0 | 112,380.0 | 7.31× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,696.8 | 914.5 | 7.32× faster |
| Array method: any | 1,024 elements | 2,845.8 | 388.3 | 7.33× faster |
| Output reuse: floor divide | 512 × 3, float64 | 23,217.2 | 3,167.3 | 7.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,400.0 | 600.0 | 7.33× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,817.0 | 1,065.5 | 7.34× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,611.5 | 899.0 | 7.35× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 6,510.0 | 885.0 | 7.36× faster |
| indices | 2 × 2 | 2,721.8 | 369.0 | 7.38× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 480,244.0 | 64,869.5 | 7.40× faster |
| Arguments: interp period | 8 elements | 11,678.7 | 1,577.0 | 7.41× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 11,850.0 | 1,600.0 | 7.41× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 17,800.0 | 2,400.0 | 7.42× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 16,319.7 | 2,199.0 | 7.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,494.1 | 1,009.8 | 7.42× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,133,873.2 | 151,527.8 | 7.48× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,700.0 | 4,100.0 | 7.49× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,266.3 | 835.7 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 11,087.5 | 1,475.0 | 7.52× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 822,503.5 | 109,169.2 | 7.53× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,594,900.0 | 741,160.0 | 7.55× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 12,603.5 | 1,668.7 | 7.55× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 16,204.2 | 2,145.0 | 7.55× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 834,578.7 | 110,373.5 | 7.56× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,710.0 | 490.0 | 7.57× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,763.3 | 1,024.2 | 7.58× faster |
| Output reuse: amax | 8 × 3, float64 | 2,261.5 | 298.0 | 7.59× faster |
| array split | 3 elements | 5,729.5 | 754.2 | 7.60× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 12,529.7 | 1,648.3 | 7.60× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 351,219.7 | 46,055.0 | 7.63× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 352,016.5 | 45,993.0 | 7.65× faster |
| zeros like | 1,024 elements | 1,409.1 | 183.9 | 7.66× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 843,471.0 | 109,739.3 | 7.69× faster |
| Output reuse: amin | 8 × 3, float64 | 2,316.2 | 301.2 | 7.69× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,770.0 | 230.0 | 7.70× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 3,820.0 | 496.0 | 7.70× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 349,123.5 | 45,329.0 | 7.70× faster |
| ones like | 3 elements | 1,310.0 | 170.0 | 7.71× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,872.7 | 1,021.5 | 7.71× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,859.8 | 1,018.7 | 7.72× faster |
| Output reuse: std | 512 × 3, float64 | 29,854.5 | 3,868.5 | 7.72× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,800.0 | 880.0 | 7.73× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,512,700.0 | 711,580.0 | 7.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 31,850.0 | 4,090.0 | 7.79× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 349,899.7 | 44,926.7 | 7.79× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,100.0 | 910.0 | 7.80× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 26,198.7 | 3,352.3 | 7.82× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 754,800.0 | 96,540.0 | 7.82× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 2,107.3 | 269.3 | 7.83× faster |
| ones | 3 elements | 935.2 | 119.3 | 7.84× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 4,869.3 | 619.7 | 7.86× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 1,133,578.3 | 144,029.0 | 7.87× faster |
| round | 3 elements | 1,142.3 | 145.1 | 7.87× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,282.4 | 1,813.3 | 7.88× faster |
| Arguments: take clip | 512 × 3, float64 | 6,700.0 | 850.0 | 7.88× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,144.5 | 272.0 | 7.88× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 23,700.1 | 3,000.0 | 7.90× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,101.0 | 265.8 | 7.91× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 502,505.0 | 63,559.0 | 7.91× faster |
| cumsum | 3 elements | 1,541.7 | 194.5 | 7.93× faster |
| inner | 3 elements | 1,063.2 | 133.7 | 7.95× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,066,386.8 | 133,241.8 | 8.00× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 3,285.7 | 410.0 | 8.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 22,900.1 | 2,850.0 | 8.04× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 502,717.5 | 62,509.5 | 8.04× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 13,935.5 | 1,730.0 | 8.06× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 321,290.0 | 39,765.0 | 8.08× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 527,680.5 | 65,169.3 | 8.10× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 2,109.7 | 258.5 | 8.16× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 3,714.5 | 453.5 | 8.19× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 528,672.7 | 64,443.0 | 8.20× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 464,990.5 | 56,516.0 | 8.23× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 17,451.5 | 2,118.0 | 8.24× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,955.0 | 600.0 | 8.26× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,446.1 | 1,744.9 | 8.28× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 24,100.0 | 2,900.0 | 8.31× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,825.0 | 580.0 | 8.32× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 300.0 | 8.33× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,586,540.0 | 190,340.0 | 8.34× faster |
| prod | 3 elements | 1,316.8 | 157.7 | 8.35× faster |
| Output reuse: round | 8 × 3, float64 | 1,111.3 | 133.0 | 8.36× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 485,149.5 | 57,865.0 | 8.38× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 141,660.0 | 16,860.0 | 8.40× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 28,579.8 | 3,401.0 | 8.40× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 481,520.0 | 57,160.0 | 8.42× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 467,821.8 | 55,324.0 | 8.46× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 649.9 | 8.46× faster |
| dot | 3 elements | 740.7 | 87.4 | 8.48× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,640.0 | 3,495.0 | 8.48× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,659.0 | 903.0 | 8.48× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 470,665.3 | 55,469.2 | 8.49× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 44,166.7 | 5,200.0 | 8.49× faster |
| Output reuse: var | 512 × 3, float64 | 28,790.0 | 3,389.5 | 8.49× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 13,007.5 | 1,531.3 | 8.49× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,550.0 | 300.0 | 8.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,800.0 | 799.9 | 8.50× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 14,192.5 | 1,669.2 | 8.50× faster |
| Output reuse: prod | 8 × 3, float64 | 1,994.0 | 234.3 | 8.51× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,500.0 | 410.0 | 8.54× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 25,650.0 | 2,999.9 | 8.55× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,450.0 | 520.0 | 8.56× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,052,963.5 | 123,010.5 | 8.56× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,960.0 | 3,500.0 | 8.56× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 350.0 | 8.57× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 17,712.0 | 2,063.5 | 8.58× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 716,748.8 | 83,369.8 | 8.60× faster |
| isneginf | 3 elements | 1,472.5 | 170.0 | 8.66× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 600.0 | 8.67× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 620,180.0 | 71,560.0 | 8.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,762.0 | 203.3 | 8.67× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,069.3 | 930.5 | 8.67× faster |
| linspace: endpoint=False | 512 samples | 5,035.0 | 580.0 | 8.68× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,950.0 | 799.9 | 8.69× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,135.0 | 3,220.0 | 8.74× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,289.3 | 948.5 | 8.74× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 400.0 | 8.75× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 15,605.0 | 1,779.8 | 8.77× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 519,512.8 | 59,209.8 | 8.77× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,669.3 | 874.0 | 8.77× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,480.0 | 510.0 | 8.78× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,515.0 | 400.0 | 8.79× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,213.5 | 251.8 | 8.79× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 13,059.0 | 1,484.2 | 8.80× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,960.0 | 222.5 | 8.81× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,680.0 | 190.0 | 8.84× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,100.1 | 800.0 | 8.88× faster |
| clip | 3 elements | 2,152.3 | 242.4 | 8.88× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 633,600.0 | 71,300.0 | 8.89× faster |
| Arguments: identity dtype | 512 × 512, int64 | 335,660.0 | 37,770.0 | 8.89× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,004,903.0 | 112,909.7 | 8.90× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,003,353.8 | 112,578.2 | 8.91× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 13,044.0 | 1,462.5 | 8.92× faster |
| repeat | 1,024 elements | 6,677.7 | 747.3 | 8.94× faster |
| Output reuse: sum | 8 × 3, float64 | 2,122.7 | 237.5 | 8.94× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 343,410.0 | 38,260.0 | 8.98× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,512,380.0 | 391,300.0 | 8.98× faster |
| 3D vector dot product | pre-existing rows | 709.1 | 79.0 | 8.98× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 43,700.0 | 4,866.7 | 8.98× faster |
| mean | 1,024 elements | 3,089.0 | 344.0 | 8.98× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,237.3 | 248.8 | 8.99× faster |
| 2D vector dot product | pre-existing rows | 701.3 | 78.0 | 8.99× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,599.9 | 400.0 | 9.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,499.9 | 500.0 | 9.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 400.0 | 9.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 600.0 | 9.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 400.0 | 9.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 400.0 | 9.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 600.0 | 9.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 100.0 | 9.00× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,141,687.7 | 126,726.0 | 9.01× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,141,168.7 | 126,444.7 | 9.03× faster |
| Arguments: std correction | 512 × 3, float64 | 31,465.0 | 3,460.0 | 9.09× faster |
| linspace: retstep=True | 512 samples | 5,780.0 | 635.0 | 9.10× faster |
| mean: empty rows | 576 elements | 8,946.2 | 982.0 | 9.11× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,114,479.3 | 122,198.7 | 9.12× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 29,405.0 | 3,210.0 | 9.16× faster |
| zeros like | 3 elements | 1,103.7 | 120.1 | 9.19× faster |
| linspace | 1,024 elements | 6,120.8 | 664.5 | 9.21× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 11,570.2 | 1,251.7 | 9.24× faster |
| tile | 1,024 elements | 3,266.5 | 353.2 | 9.25× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,995.0 | 540.0 | 9.25× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,470.0 | 590.0 | 9.27× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 486,685.7 | 52,489.3 | 9.27× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 34,612.5 | 3,727.2 | 9.29× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 484,234.8 | 52,044.0 | 9.30× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,535.8 | 379.5 | 9.32× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 13,616.5 | 1,460.0 | 9.33× faster |
| diagflat | 32 elements | 5,320.7 | 570.2 | 9.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,600.0 | 600.0 | 9.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 300.0 | 9.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 300.0 | 9.33× faster |
| linspace: dtype=int64 | 8 samples | 6,350.0 | 680.0 | 9.34× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 13,010.5 | 1,392.5 | 9.34× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 12,910.0 | 1,380.0 | 9.36× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 465,915.3 | 49,605.2 | 9.39× faster |
| unique: return index | 8 elements | 5,555.0 | 590.0 | 9.42× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,650.0 | 600.0 | 9.42× faster |
| hstack | 3 elements | 1,855.9 | 197.1 | 9.42× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,430.0 | 470.0 | 9.43× faster |
| random.uniform | 3 elements | 2,337.5 | 247.5 | 9.44× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 13,643.0 | 1,444.5 | 9.44× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,067.7 | 113.0 | 9.45× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,840.3 | 194.5 | 9.46× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,960.0 | 3,060.0 | 9.46× faster |
| interp.periodic | 3 elements | 11,717.8 | 1,233.5 | 9.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,850.0 | 300.0 | 9.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,850.0 | 300.0 | 9.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,699.9 | 600.0 | 9.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,699.9 | 700.0 | 9.57× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,900.0 | 3,330.0 | 9.58× faster |
| outer | 3 elements | 2,216.5 | 231.0 | 9.60× faster |
| ptp | 3 elements | 2,368.2 | 246.7 | 9.60× faster |
| tan | 1,024 elements | 6,137.3 | 637.0 | 9.63× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 807.8 | 83.5 | 9.67× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 747,167.8 | 77,151.7 | 9.68× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,565.0 | 470.0 | 9.71× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,800.1 | 700.0 | 9.71× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 744,702.5 | 76,514.2 | 9.73× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,899.9 | 400.0 | 9.75× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 813.7 | 83.3 | 9.77× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 2,339.3 | 238.5 | 9.81× faster |
| var | 1,024 elements | 12,135.0 | 1,236.0 | 9.82× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,950.0 | 300.0 | 9.83× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 4,253.8 | 432.2 | 9.84× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,977.3 | 301.6 | 9.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,899.9 | 800.0 | 9.87× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,921.5 | 194.0 | 9.90× faster |
| Arguments: var correction | 512 × 3, float64 | 30,905.0 | 3,100.0 | 9.97× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,000.0 | 600.0 | 10.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 100.0 | 10.00× faster |
| cumprod | 3 elements | 1,564.1 | 155.8 | 10.04× faster |
| squared length | 16,384 values, stepped bool | 7,456.0 | 739.7 | 10.08× faster |
| std | 1,024 elements | 12,944.0 | 1,280.0 | 10.11× faster |
| diagflat | 3 elements | 4,762.2 | 470.7 | 10.12× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,100.1 | 700.0 | 10.14× faster |
| amin | 3 elements | 1,336.7 | 131.1 | 10.20× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 3,620.8 | 353.8 | 10.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,199.9 | 800.0 | 10.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,199.9 | 800.0 | 10.25× faster |
| any | 3 elements | 2,168.3 | 211.0 | 10.28× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,909.2 | 185.3 | 10.31× faster |
| amax | 3 elements | 1,338.5 | 129.8 | 10.32× faster |
| arccos | 1,024 elements | 6,733.7 | 652.4 | 10.32× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,099.9 | 300.0 | 10.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 300.0 | 10.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 300.0 | 10.33× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 1,037,587.0 | 100,307.0 | 10.34× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 2,567.8 | 247.7 | 10.36× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 483,594.7 | 46,635.8 | 10.37× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,300.0 | 800.0 | 10.37× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,081.2 | 296.9 | 10.38× faster |
| linspace: dtype=float64 | 512 samples | 6,340.0 | 610.0 | 10.39× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 187,100.0 | 17,920.0 | 10.44× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,540.0 | 530.0 | 10.45× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,470.0 | 520.0 | 10.52× faster |
| Arguments: unique options | 512 elements | 34,630.0 | 3,280.0 | 10.56× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 4,037.0 | 380.0 | 10.62× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,076,121.3 | 101,216.8 | 10.63× faster |
| squared length | 3 elements | 808.9 | 76.1 | 10.63× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 158,400.0 | 14,880.0 | 10.65× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 4,058.8 | 381.0 | 10.65× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 425,768.5 | 39,957.8 | 10.66× faster |
| Output reuse: take | 512 × 3, float64 | 6,085.2 | 570.5 | 10.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 300.0 | 10.67× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 6,420.0 | 600.0 | 10.70× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 426,205.2 | 39,821.7 | 10.70× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 918,569.2 | 85,707.0 | 10.72× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 881,676.5 | 82,201.5 | 10.73× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 489,069.3 | 45,539.8 | 10.74× faster |
| Output reuse: clip | 8 × 3, float64 | 2,290.2 | 213.2 | 10.74× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,040,286.5 | 96,370.2 | 10.79× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,042,295.7 | 95,969.5 | 10.86× faster |
| unique: axis=0, return counts | 512 × 2 | 223,415.0 | 20,460.0 | 10.92× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,075.0 | 190.0 | 10.92× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,160.0 | 375.0 | 11.09× faster |
| Output reuse: all | 512 × 3, float64 | 9,615.8 | 866.7 | 11.09× faster |
| Output reuse: all | 8 × 3, float64 | 2,324.3 | 209.5 | 11.09× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,550.0 | 2,300.0 | 11.11× faster |
| sum | 3 elements | 1,389.9 | 124.9 | 11.13× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,600.0 | 2,300.0 | 11.13× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 54,655.0 | 4,910.0 | 11.13× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,500.0 | 1,200.0 | 11.25× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,520.0 | 490.0 | 11.27× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,180.0 | 370.0 | 11.30× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 54,740.0 | 4,835.0 | 11.32× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,650.0 | 2,700.0 | 11.35× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 783,116.7 | 68,555.0 | 11.42× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 786,496.0 | 68,621.8 | 11.46× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,475.0 | 5,010.0 | 11.47× faster |
| nansum | 1,024 elements, finite/NaN | 9,511.5 | 824.8 | 11.53× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,465.0 | 560.0 | 11.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,900.0 | 1,200.0 | 11.58× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 51,100.0 | 4,400.0 | 11.61× faster |
| isposinf | 3 elements | 1,983.5 | 170.7 | 11.62× faster |
| Output reuse: take | 8 × 3, float64 | 1,875.3 | 161.3 | 11.63× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 54,840.0 | 4,715.0 | 11.63× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 28,500.0 | 2,450.0 | 11.63× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,218.0 | 276.2 | 11.65× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 55,560.0 | 4,760.0 | 11.67× faster |
| linspace: dtype=bool | 8 samples | 5,965.0 | 510.0 | 11.70× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 2,843.8 | 243.0 | 11.70× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 452,760.0 | 38,599.2 | 11.73× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,100.0 | 1,200.0 | 11.75× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 454,096.7 | 38,517.7 | 11.79× faster |
| Output reuse: logical and | 512 × 3, float64 | 5,009.5 | 423.5 | 11.83× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 456,804.3 | 38,593.2 | 11.84× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,951.6 | 249.2 | 11.84× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 52,349.9 | 4,400.0 | 11.90× faster |
| unique: axis=0, return index | 512 × 2 | 249,075.0 | 20,865.0 | 11.94× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 60,020.0 | 5,020.0 | 11.96× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 453,447.7 | 37,857.2 | 11.98× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,425.0 | 4,870.0 | 12.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 400.0 | 12.00× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 488,043.5 | 40,525.3 | 12.04× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,250.0 | 1,100.0 | 12.05× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 151,126.5 | 12,542.0 | 12.05× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 481,579.7 | 39,811.7 | 12.10× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 58,430.0 | 4,825.0 | 12.11× faster |
| Output reuse: any | 8 × 3, float64 | 2,391.7 | 197.0 | 12.14× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 482,430.3 | 39,663.5 | 12.16× faster |
| 2D vector squared length | pre-existing rows | 846.2 | 69.5 | 12.17× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 488,608.8 | 40,114.7 | 12.18× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,923.5 | 157.8 | 12.19× faster |
| 3D vector squared length | pre-existing rows | 851.1 | 69.7 | 12.22× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,978.5 | 242.0 | 12.31× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 79,140.5 | 6,409.0 | 12.35× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,950.0 | 400.0 | 12.37× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,530.8 | 123.5 | 12.39× faster |
| Arguments: tile reps | 8 × 3, float64 | 3,534.5 | 282.5 | 12.51× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,100.0 | 1,200.0 | 12.58× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 499.9 | 12.60× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 672,590.5 | 52,970.0 | 12.70× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 4,552.7 | 358.0 | 12.72× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 233,923.5 | 18,363.5 | 12.74× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,100.0 | 400.0 | 12.75× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 721,813.2 | 56,555.7 | 12.76× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,544.0 | 198.5 | 12.82× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 745,227.0 | 58,059.0 | 12.84× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 272,660.0 | 21,240.0 | 12.84× faster |
| unravel index | 1,024 elements | 15,858.0 | 1,234.5 | 12.85× faster |
| Array method: all | 3 elements | 1,380.1 | 107.2 | 12.87× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,844.3 | 219.7 | 12.94× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,900.0 | 1,150.0 | 12.96× faster |
| linspace: retstep=True | 8 samples | 5,065.0 | 390.0 | 12.99× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,109.0 | 316.0 | 13.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,414.5 | 261.7 | 13.05× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,740.0 | 210.0 | 13.05× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,184.0 | 319.1 | 13.11× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 3,604.0 | 273.8 | 13.17× faster |
| linspace: endpoint=False | 8 samples | 4,610.0 | 350.0 | 13.17× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 85,764.5 | 6,504.0 | 13.19× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 166,517.5 | 12,599.0 | 13.22× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,225.0 | 1,680.0 | 13.23× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 716,356.0 | 54,095.8 | 13.24× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,300.0 | 400.0 | 13.25× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 709,849.2 | 53,098.5 | 13.37× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,390.0 | 1,580.0 | 13.54× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,900.0 | 1,100.0 | 13.55× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 757,156.5 | 55,805.8 | 13.57× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,100.1 | 1,700.0 | 13.59× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,078.5 | 1,256.3 | 13.59× faster |
| random.seed | seed value | 1,461.7 | 107.2 | 13.63× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 608,360.0 | 44,600.0 | 13.64× faster |
| mean | 3 elements | 2,489.8 | 182.0 | 13.68× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,040.2 | 1,245.3 | 13.68× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,265,560.0 | 384,260.0 | 13.70× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,100.0 | 1,100.0 | 13.73× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,500.0 | 400.0 | 13.75× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,286.5 | 238.8 | 13.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,130.1 | 877.0 | 13.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,287.1 | 886.3 | 13.86× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,970.0 | 500.0 | 13.94× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,765.0 | 1,560.0 | 13.95× faster |
| tile | 3 elements | 2,640.8 | 188.5 | 14.01× faster |
| linspace: subnormal scalar endpoints | 8 samples | 6,520.0 | 460.0 | 14.17× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,100.0 | 1,700.0 | 14.18× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,873.0 | 272.3 | 14.23× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,343.5 | 164.3 | 14.27× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,888.0 | 272.3 | 14.28× faster |
| sum | 128 values, packed bool | 2,709.5 | 188.7 | 14.35× faster |
| Arguments: size axis | 8 × 3, float64 | 2,336.0 | 161.8 | 14.44× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,050.0 | 900.0 | 14.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 400.0 | 14.50× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,785.0 | 1,220.0 | 14.58× faster |
| linalg.norm | 3 elements | 1,344.5 | 92.1 | 14.60× faster |
| squared distance | 3 elements | 1,362.9 | 92.7 | 14.70× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,719,660.0 | 388,660.0 | 14.72× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,350.0 | 900.0 | 14.83× faster |
| 3D vector length (norm) | pre-existing rows | 1,339.8 | 90.3 | 14.84× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 12,275,700.0 | 826,580.0 | 14.85× faster |
| linspace: dtype=float64 | 8 samples | 5,650.0 | 380.0 | 14.87× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,400.0 | 900.0 | 14.89× faster |
| Arguments: size axis | 512 × 3, float64 | 2,390.0 | 160.0 | 14.94× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 9,219.5 | 616.3 | 14.96× faster |
| any | 1,024 elements | 3,328.7 | 221.7 | 15.01× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,917,120.0 | 793,560.0 | 15.02× faster |
| all | 3 elements | 2,142.9 | 142.7 | 15.02× faster |
| distance | 3 elements | 2,136.5 | 141.7 | 15.08× faster |
| mean method: out | 512 × 4 × 3, float64 | 58,595.0 | 3,850.0 | 15.22× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 400.0 | 15.25× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,935.0 | 190.0 | 15.45× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 400.0 | 15.50× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 10,275.7 | 661.5 | 15.53× faster |
| Arguments: randint dtype | 8 Boolean elements | 6,760.8 | 434.3 | 15.57× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 58,075.0 | 3,720.0 | 15.61× faster |
| linspace: array endpoints, axis=1 | 512 samples | 26,075.0 | 1,670.0 | 15.61× faster |
| 2D vector length (norm) | pre-existing rows | 1,366.9 | 87.5 | 15.63× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,911.0 | 122.3 | 15.63× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 58,495.0 | 3,740.0 | 15.64× faster |
| mean function: out | 512 × 4 × 3, float64 | 57,795.0 | 3,660.0 | 15.79× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 32,625.0 | 2,060.0 | 15.84× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 464,998.2 | 29,138.5 | 15.96× faster |
| argwhere | 3 elements | 2,462.8 | 154.3 | 15.96× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 400.0 | 16.00× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 203,538.2 | 12,616.5 | 16.13× faster |
| roll | 1,024 elements | 7,843.8 | 486.0 | 16.14× faster |
| 2D vector distance | pre-existing rows | 2,018.9 | 124.8 | 16.18× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 467,172.5 | 28,578.0 | 16.35× faster |
| Output reuse: ptp | 8 × 3, float64 | 4,073.0 | 248.7 | 16.37× faster |
| 3D vector distance | pre-existing rows | 2,069.5 | 126.3 | 16.39× faster |
| Output reuse: ptp | 512 × 3, float64 | 32,264.7 | 1,966.3 | 16.41× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,460.0 | 210.0 | 16.48× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 443,242.7 | 26,863.5 | 16.50× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 464,824.0 | 28,129.0 | 16.52× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 470,408.3 | 28,374.5 | 16.58× faster |
| determinant | 3 × 3 | 3,013.2 | 180.9 | 16.65× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 440,807.7 | 26,414.8 | 16.69× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 440,934.0 | 26,394.5 | 16.71× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,500.0 | 800.0 | 16.87× faster |
| linalg.det | 3 × 3 | 3,089.8 | 181.9 | 16.99× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 444,286.5 | 26,051.0 | 17.05× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 6,168.8 | 359.5 | 17.16× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 4,198.4 | 244.1 | 17.20× faster |
| 2D vector squared distance | pre-existing rows | 1,420.0 | 82.4 | 17.24× faster |
| 3D vector squared distance | pre-existing rows | 1,470.5 | 84.6 | 17.39× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,139.8 | 974.2 | 17.59× faster |
| in-place mod | 1,024 elements | 8,800.0 | 500.0 | 17.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,100.0 | 800.0 | 17.62× faster |
| random.randint | 3 elements | 5,521.3 | 311.3 | 17.74× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,200.0 | 800.0 | 17.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,219.1 | 968.4 | 17.78× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,250.0 | 800.0 | 17.81× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,350.0 | 800.0 | 17.94× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 6,688.5 | 367.0 | 18.22× faster |
| normalize | 3 elements | 2,279.8 | 124.5 | 18.32× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 4,402.3 | 238.6 | 18.45× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 6,701.3 | 355.7 | 18.84× faster |
| unique | 1,024 elements | 13,546.0 | 712.2 | 19.02× faster |
| 3D vector normalization | pre-existing rows | 2,172.7 | 113.6 | 19.12× faster |
| 2D vector normalization | pre-existing rows | 2,172.7 | 112.8 | 19.26× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,216.4 | 215.6 | 19.55× faster |
| roll | 3 elements | 7,241.5 | 369.2 | 19.61× faster |
| Output reuse: mean | 8 × 3, float64 | 4,666.3 | 237.5 | 19.65× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,900.0 | 600.0 | 19.83× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,900.0 | 600.0 | 19.83× faster |
| Output reuse: var | 8 × 3, float64 | 11,257.3 | 567.2 | 19.85× faster |
| nanmin | 3 elements, finite/NaN | 3,250.3 | 162.5 | 20.00× faster |
| nanmax | 3 elements, finite/NaN | 3,223.3 | 160.5 | 20.08× faster |
| unique: return counts | 8 elements | 10,140.0 | 500.0 | 20.28× faster |
| Output reuse: any | 512 × 3, float64 | 9,227.0 | 453.7 | 20.33× faster |
| linspace | 3 elements | 4,686.4 | 229.7 | 20.40× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 14,500.0 | 699.9 | 20.72× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 70,705.0 | 3,400.0 | 20.80× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,600.0 | 600.0 | 21.00× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,585.9 | 217.2 | 21.12× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,434.3 | 532.0 | 21.49× faster |
| Output reuse: std | 8 × 3, float64 | 11,956.7 | 556.0 | 21.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,749.2 | 217.2 | 21.87× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 71,970.0 | 3,290.0 | 21.88× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,655.0 | 760.0 | 21.91× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 53,885.0 | 2,450.0 | 21.99× faster |
| sum method: out | 512 × 4 × 3, float64 | 53,355.0 | 2,390.0 | 22.32× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,750.0 | 700.0 | 22.50× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 6,756.7 | 293.8 | 23.00× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 79,390.0 | 3,450.0 | 23.01× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 16,200.0 | 700.0 | 23.14× faster |
| allclose | 16 × 16, strided float64, broadcast column | 25,811.8 | 1,112.5 | 23.20× faster |
| sum function: out | 512 × 4 × 3, float64 | 54,175.0 | 2,310.0 | 23.45× faster |
| Arguments: unique options | 8 elements | 18,993.5 | 807.0 | 23.54× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,500.0 | 600.0 | 24.17× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 80,145.0 | 3,305.0 | 24.25× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 39,570.0 | 1,620.0 | 24.43× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,694.0 | 230.3 | 24.73× faster |
| Arguments: var correction | 8 × 3, float64 | 11,379.7 | 460.0 | 24.74× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 55,375.0 | 2,235.0 | 24.78× faster |
| unique: return index, return counts, return inverse | 8 elements | 21,940.0 | 880.0 | 24.93× faster |
| Array protocol: contains | 3 int64 elements | 1,750.5 | 68.8 | 25.45× faster |
| Arguments: isclose atol | 8 × 3, float64 | 16,006.2 | 613.0 | 26.11× faster |
| isclose | 16 × 16, strided float64, broadcast column | 23,546.3 | 889.5 | 26.47× faster |
| nansum | 3 elements, finite/NaN | 4,256.3 | 156.5 | 27.20× faster |
| Arguments: unique equal nan | 8 elements | 10,295.5 | 373.5 | 27.56× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 15,764.8 | 571.5 | 27.58× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,180.3 | 439.0 | 27.75× faster |
| coplanar: integer points | 576 elements | 38,563.5 | 1,377.5 | 28.00× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,751.0 | 168.3 | 28.24× faster |
| unique: return counts | 512 elements | 13,600.0 | 480.0 | 28.33× faster |
| Arguments: std correction | 8 × 3, float64 | 11,809.0 | 383.3 | 30.81× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,918.0 | 382.5 | 31.16× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,508.8 | 368.8 | 31.21× faster |
| isclose | 16 × 16, strided int64, broadcast column | 24,378.0 | 774.5 | 31.48× faster |
| sum | 16,384 values, packed bool | 15,840.7 | 463.8 | 34.16× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 17,100.0 | 500.0 | 34.20× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 18,059.5 | 516.5 | 34.97× faster |
| unique | 3 elements | 8,199.9 | 221.7 | 36.99× faster |
| isclose | 3 elements | 14,843.8 | 388.5 | 38.21× faster |
| Arguments: allclose atol | 8 × 3, float64 | 17,894.3 | 438.0 | 40.85× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 17,806.2 | 433.0 | 41.12× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 45,058.5 | 938.0 | 48.04× faster |
| std | 3 elements | 10,795.0 | 221.2 | 48.79× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 133,000.5 | 2,462.3 | 54.02× faster |
| unique: axis=0, return index | 8 × 2 | 34,275.0 | 610.0 | 56.19× faster |
| var | 3 elements | 10,222.8 | 178.3 | 57.35× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 20,188.5 | 340.5 | 59.29× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 52,130.0 | 855.0 | 60.97× faster |
| allclose | 3 elements | 16,605.3 | 249.5 | 66.55× faster |
| unique: axis=0, return counts | 8 × 2 | 40,990.0 | 610.0 | 67.20× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 35,295.3 | 327.0 | 107.94× faster |
| cross | 3 elements | 18,519.0 | 134.0 | 138.18× faster |
| 3D vector cross product | pre-existing rows | 19,465.0 | 119.2 | 163.28× faster |
| Array protocol: repr | 3 int64 elements | 22,015.5 | 104.4 | 210.92× faster |
| coplanar | 4 points | 24,816.0 | 74.5 | 333.10× faster |
| coplanar | 1,024 points | 1,507,967.2 | 2,175.7 | 693.08× faster |
| get vector math | Python setting | — | 62.9 | — |
| set vector math | Python setting | — | 62.9 | — |
| vector math | Python setting | — | 1,205.9 | — |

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

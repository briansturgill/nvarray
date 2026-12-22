# nvarray full benchmark (amd64, windows)

**Run started** 2026-12-22 12:52 Mountain Standard Time on **bill**

Transcendental math: **scalar default**

**9005 benchmark measurements** · **4501 NumPy comparisons**

nvarray faster than NumPy: **4154/4501**
Output reuse at or above 2.0× NumPy: **857/1118**
Median nvarray vs NumPy: **2.99× faster** · Average nvarray vs NumPy: **4.49× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| stack: rank 3, bool, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 8,133.3 | 138,933.3 | 17.08× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 6,933.3 | 58,733.3 | 8.47× slower |
| stack: rank 2, bool, column, axis=0 **NumPy wins** | 4,097 × 3 | 4,475.0 | 36,087.5 | 8.06× slower |
| stack: rank 3, bool, contiguous, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 7,733.4 | 57,633.3 | 7.45× slower |
| stack: rank 3, bool, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 3,972.7 | 20,281.8 | 5.11× slower |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 3,537.5 | 12,112.5 | 3.42× slower |
| 2D reflected true division **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 5,299.9 | 17,350.0 | 3.27× slower |
| stack: rank 2, bool, contiguous, axis=0 **NumPy wins** | 4,097 × 3 | 4,350.0 | 13,162.5 | 3.03× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 49,333.3 | 143,066.7 | 2.90× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 49,300.0 | 142,200.0 | 2.88× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 49,966.7 | 142,400.0 | 2.85× slower |
| stack: rank 2, bool, column, axis=1 **NumPy wins** | 4,097 × 3 | 13,225.0 | 36,912.5 | 2.79× slower |
| argmin: axis=0, width 2, float64, reversed, periodic **NumPy wins** | 4,097 × 2 | 7,100.0 | 19,300.0 | 2.72× slower |
| argmin: axis=0, width 2, float64, packed, periodic **NumPy wins** | 4,097 × 2 | 7,041.7 | 19,075.0 | 2.71× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 3,354.5 | 9,081.8 | 2.71× slower |
| stack: rank 2, bool, column, axis=2 **NumPy wins** | 4,097 × 3 | 13,625.0 | 36,225.0 | 2.66× slower |
| argmin: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 10,387.5 | 26,537.5 | 2.55× slower |
| argmin: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 10,437.5 | 26,662.5 | 2.55× slower |
| argmax: axis=0, width 4, float64, packed, irregular **NumPy wins** | 4,097 × 4 | 13,383.3 | 34,150.0 | 2.55× slower |
| argmin: axis=0, width 2, float64, reversed, irregular **NumPy wins** | 4,097 × 2 | 7,158.3 | 18,208.3 | 2.54× slower |
| argmin: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 10,487.5 | 26,600.0 | 2.54× slower |
| argmin: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 10,487.5 | 26,487.5 | 2.53× slower |
| argmin: axis=0, width 2, float64, packed, irregular **NumPy wins** | 4,097 × 2 | 7,366.7 | 18,600.0 | 2.52× slower |
| argmin: axis=0, width 4, float64, packed, irregular **NumPy wins** | 4,097 × 4 | 13,950.0 | 35,183.3 | 2.52× slower |
| argmin: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 4,097 × 4 | 13,850.0 | 34,150.0 | 2.47× slower |
| argmax: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 512 × 17 | 9,272.7 | 22,754.5 | 2.45× slower |
| argmin: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 14,333.3 | 35,100.0 | 2.45× slower |
| argmin: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 14,283.3 | 34,866.7 | 2.44× slower |
| argmax: axis=0, width 2, float64, packed, periodic **NumPy wins** | 4,097 × 2 | 7,066.7 | 17,200.0 | 2.43× slower |
| argmax: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 9,327.3 | 22,672.7 | 2.43× slower |
| stack: rank 3, int64, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 33,466.7 | 81,033.3 | 2.42× slower |
| argmax: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 4,097 × 4 | 13,766.7 | 33,266.7 | 2.42× slower |
| stack: rank 3, float64, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 32,800.0 | 79,200.0 | 2.41× slower |
| argmax: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 14,050.0 | 33,916.7 | 2.41× slower |
| argmax: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 13,900.0 | 33,483.3 | 2.41× slower |
| argmax: axis=0, width 2, float64, reversed, periodic **NumPy wins** | 4,097 × 2 | 7,308.3 | 17,516.7 | 2.40× slower |
| argmax: axis=0, width 2, float64, packed, irregular **NumPy wins** | 4,097 × 2 | 7,391.7 | 17,691.7 | 2.39× slower |
| argmax: axis=0, width 2, float64, reversed, irregular **NumPy wins** | 4,097 × 2 | 7,091.7 | 16,950.0 | 2.39× slower |
| argmax: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 10,287.5 | 24,187.5 | 2.35× slower |
| argmin: axis=0, width 2, float64, stepped, periodic **NumPy wins** | 4,097 × 2 | 7,991.7 | 18,675.0 | 2.34× slower |
| argmax: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 10,400.0 | 24,300.0 | 2.34× slower |
| argmax: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 10,637.5 | 24,850.0 | 2.34× slower |
| argmax: axis=0, width 17, float64, packed, periodic **NumPy wins** | 512 × 17 | 9,409.1 | 21,963.6 | 2.33× slower |
| argmax: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 10,475.0 | 24,350.0 | 2.32× slower |
| argmax: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 9,381.8 | 21,418.2 | 2.28× slower |
| argmax: axis=0, width 17, float64, packed, irregular **NumPy wins** | 512 × 17 | 9,427.3 | 21,345.5 | 2.26× slower |
| argmin: axis=0, width 3, float64, stepped, periodic **NumPy wins** | 4,097 × 3 | 12,562.5 | 28,037.5 | 2.23× slower |
| argmax: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 9,572.7 | 21,118.2 | 2.21× slower |
| argmax: axis=0, width 64, float64, reversed, irregular **NumPy wins** | 512 × 64 | 38,166.7 | 83,366.6 | 2.18× slower |
| argmin: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 512 × 17 | 9,309.1 | 20,145.5 | 2.16× slower |
| argmax: axis=0, width 64, float64, packed, irregular **NumPy wins** | 512 × 64 | 38,300.0 | 82,666.6 | 2.16× slower |
| argmax: axis=0, width 32, float64, packed, periodic **NumPy wins** | 512 × 32 | 18,450.0 | 39,666.7 | 2.15× slower |
| concatenate: rank 4, bool, stepped, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 6,440.0 | 13,790.0 | 2.14× slower |
| argmax: axis=0, width 2, float64, stepped, periodic **NumPy wins** | 4,097 × 2 | 7,958.3 | 17,016.7 | 2.14× slower |
| argmin: axis=0, width 2, float64, stepped, irregular **NumPy wins** | 4,097 × 2 | 8,533.3 | 18,233.3 | 2.14× slower |
| argmax: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 512 × 32 | 18,450.0 | 39,333.3 | 2.13× slower |
| concatenate: rank 4, bool, contiguous, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 6,526.5 | 13,861.5 | 2.12× slower |
| argmin: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 9,000.0 | 19,054.5 | 2.12× slower |
| argmax: axis=0, width 2, float64, stepped, irregular **NumPy wins** | 4,097 × 2 | 8,033.3 | 17,000.0 | 2.12× slower |
| argmax: axis=0, width 64, float64, reversed, periodic **NumPy wins** | 512 × 64 | 40,666.7 | 85,366.7 | 2.10× slower |
| argmax: axis=0, width 32, float64, reversed, periodic **NumPy wins** | 512 × 32 | 18,966.7 | 39,433.3 | 2.08× slower |
| argmin: axis=0, width 17, float64, packed, periodic **NumPy wins** | 512 × 17 | 9,254.5 | 19,236.4 | 2.08× slower |
| argmin: axis=0, width 3, float64, stepped, irregular **NumPy wins** | 4,097 × 3 | 12,700.0 | 26,212.5 | 2.06× slower |
| argmin: axis=0, width 17, float64, packed, irregular **NumPy wins** | 512 × 17 | 9,318.2 | 19,100.0 | 2.05× slower |
| argmin: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 9,381.8 | 19,172.7 | 2.04× slower |
| argmax: axis=0, width 32, float64, packed, irregular **NumPy wins** | 512 × 32 | 19,416.7 | 39,583.3 | 2.04× slower |
| argmax: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 4,097 × 8 | 35,466.7 | 72,233.3 | 2.04× slower |
| argmin: axis=0, width 64, float64, packed, periodic **NumPy wins** | 512 × 64 | 37,033.3 | 75,366.7 | 2.04× slower |
| argmax: axis=0, width 8, float64, packed, irregular **NumPy wins** | 4,097 × 8 | 35,566.7 | 72,233.3 | 2.03× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 576 × 3 × 5 | 9,927.3 | 20,127.3 | 2.03× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 576 × 3 × 5 | 9,954.5 | 20,136.4 | 2.02× slower |
| argmin: axis=0, width 8, float64, packed, periodic **NumPy wins** | 4,097 × 8 | 35,400.0 | 71,366.7 | 2.02× slower |
| argmin: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 9,509.1 | 19,163.6 | 2.02× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 576 × 3 × 5 | 10,290.9 | 20,663.6 | 2.01× slower |
| argmin: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 4,097 × 8 | 35,633.3 | 71,466.7 | 2.01× slower |
| argmax: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 4,097 × 8 | 36,000.0 | 72,166.7 | 2.00× slower |
| argmin: axis=0, width 32, float64, packed, periodic **NumPy wins** | 512 × 32 | 18,233.3 | 36,466.7 | 2.00× slower |
| argmin: axis=0, width 64, float64, reversed, periodic **NumPy wins** | 512 × 64 | 38,100.0 | 76,100.0 | 2.00× slower |
| argmin: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 4,097 × 8 | 36,100.0 | 72,100.0 | 2.00× slower |
| argmax: axis=0, width 8, float64, packed, periodic **NumPy wins** | 4,097 × 8 | 37,000.0 | 73,766.7 | 1.99× slower |
| argmin: axis=0, width 8, float64, packed, irregular **NumPy wins** | 4,097 × 8 | 35,733.3 | 71,133.3 | 1.99× slower |
| argmax: axis=0, width 64, float64, packed, periodic **NumPy wins** | 512 × 64 | 41,733.3 | 82,800.0 | 1.98× slower |
| argmin: axis=0, width 32, float64, reversed, periodic **NumPy wins** | 512 × 32 | 18,116.6 | 35,883.3 | 1.98× slower |
| argmax: axis=0, width 3, float64, stepped, periodic **NumPy wins** | 4,097 × 3 | 12,737.5 | 24,400.0 | 1.92× slower |
| argmin: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 512 × 32 | 18,533.3 | 35,333.3 | 1.91× slower |
| argmax: axis=0, width 32, float64, stepped, irregular **NumPy wins** | 512 × 32 | 21,216.7 | 40,250.0 | 1.90× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 37,800.0 | 71,633.3 | 1.90× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 36,933.3 | 69,933.3 | 1.89× slower |
| argmax: axis=0, width 3, float64, stepped, irregular **NumPy wins** | 4,097 × 3 | 13,262.5 | 25,062.5 | 1.89× slower |
| argmax: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 4,097 × 9 | 43,333.4 | 81,533.3 | 1.88× slower |
| argmax: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 4,097 × 17 | 97,933.3 | 183,366.7 | 1.87× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 38,366.7 | 71,700.0 | 1.87× slower |
| stack: rank 3, int64, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 65,366.7 | 121,666.7 | 1.86× slower |
| argmax: axis=0, width 128, float64, stepped, periodic **NumPy wins** | 512 × 128 | 107,633.3 | 200,333.3 | 1.86× slower |
| argmax: axis=0, width 17, float64, packed, periodic **NumPy wins** | 4,097 × 17 | 97,633.3 | 180,666.6 | 1.85× slower |
| argmin: axis=0, width 32, float64, packed, irregular **NumPy wins** | 512 × 32 | 19,116.7 | 35,350.0 | 1.85× slower |
| argmax: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 4,097 × 9 | 43,166.7 | 79,800.0 | 1.85× slower |
| argmax: axis=0, width 9, float64, packed, periodic **NumPy wins** | 4,097 × 9 | 43,133.4 | 79,700.0 | 1.85× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 38,433.4 | 70,933.3 | 1.85× slower |
| stack: rank 3, float64, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 65,066.7 | 120,000.0 | 1.84× slower |
| argmax: axis=0, width 9, float64, packed, irregular **NumPy wins** | 4,097 × 9 | 43,333.4 | 79,700.0 | 1.84× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 37,933.4 | 69,466.7 | 1.83× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 37,700.0 | 68,966.7 | 1.83× slower |
| argmin: axis=0, width 9, float64, packed, irregular **NumPy wins** | 4,097 × 9 | 43,800.0 | 79,833.4 | 1.82× slower |
| stack: rank 3, bool, contiguous, axis=0 **NumPy wins** | 576 × 3 × 5 | 4,900.0 | 8,918.2 | 1.82× slower |
| argmin: axis=0, width 64, float64, packed, irregular **NumPy wins** | 512 × 64 | 39,400.0 | 71,633.3 | 1.82× slower |
| argmin: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 4,097 × 9 | 44,100.0 | 79,566.7 | 1.80× slower |
| stack: rank 2, bool, column, axis=0 **NumPy wins** | 576 × 3 | 3,010.5 | 5,431.6 | 1.80× slower |
| argmin: axis=0, width 32, float64, stepped, periodic **NumPy wins** | 512 × 32 | 20,833.3 | 37,516.7 | 1.80× slower |
| argmin: axis=0, width 9, float64, packed, periodic **NumPy wins** | 4,097 × 9 | 42,966.7 | 77,166.7 | 1.80× slower |
| argmin: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 4,097 × 9 | 43,266.6 | 77,433.3 | 1.79× slower |
| argmax: axis=0, width 32, float64, stepped, periodic **NumPy wins** | 512 × 32 | 22,483.3 | 39,850.0 | 1.77× slower |
| argmin: axis=0, width 64, float64, reversed, irregular **NumPy wins** | 512 × 64 | 41,400.0 | 72,966.6 | 1.76× slower |
| argmin: axis=0, width 4, float64, stepped, irregular **NumPy wins** | 4,097 × 4 | 19,866.7 | 34,800.0 | 1.75× slower |
| argmax: axis=0, width 128, float64, packed, periodic **NumPy wins** | 512 × 128 | 104,833.4 | 183,633.3 | 1.75× slower |
| argmax: axis=0, width 128, float64, reversed, periodic **NumPy wins** | 512 × 128 | 104,900.0 | 182,733.4 | 1.74× slower |
| argmax: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 4,097 × 17 | 98,200.0 | 169,900.0 | 1.73× slower |
| stack: rank 3, float64, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 66,800.0 | 115,333.3 | 1.73× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 55.3 | 95.3 | 1.72× slower |
| stack: rank 3, int64, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 66,566.7 | 114,600.0 | 1.72× slower |
| argmax: axis=0, width 17, float64, packed, irregular **NumPy wins** | 4,097 × 17 | 96,900.0 | 166,600.0 | 1.72× slower |
| stack: rank 3, float64, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 68,266.7 | 117,166.7 | 1.72× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 55.5 | 95.3 | 1.72× slower |
| argmax: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 512 × 9 | 5,795.2 | 9,942.9 | 1.72× slower |
| argmax: axis=0, width 9, float64, packed, irregular **NumPy wins** | 512 × 9 | 5,838.1 | 10,009.5 | 1.71× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 38,033.4 | 65,166.7 | 1.71× slower |
| argmax: axis=0, width 4, float64, stepped, irregular **NumPy wins** | 4,097 × 4 | 19,883.3 | 33,983.3 | 1.71× slower |
| argmin: axis=0, width 4, float64, stepped, periodic **NumPy wins** | 4,097 × 4 | 19,916.7 | 34,033.3 | 1.71× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 38,533.3 | 65,600.0 | 1.70× slower |
| argmax: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 512 × 9 | 6,266.7 | 10,657.1 | 1.70× slower |
| argmax: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 512 × 64 | 55,400.0 | 93,800.0 | 1.69× slower |
| argmin: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 512 × 9 | 5,966.7 | 10,081.0 | 1.69× slower |
| argmax: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 512 × 128 | 104,900.0 | 176,800.0 | 1.69× slower |
| argmin: axis=0, width 9, float64, packed, irregular **NumPy wins** | 512 × 9 | 6,066.7 | 10,195.2 | 1.68× slower |
| argmax: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 4,097 × 17 | 107,000.0 | 179,733.3 | 1.68× slower |
| argmin: axis=0, width 128, float64, packed, periodic **NumPy wins** | 512 × 128 | 101,900.0 | 170,966.6 | 1.68× slower |
| argmax: axis=0, width 4, float64, stepped, periodic **NumPy wins** | 4,097 × 4 | 19,983.3 | 33,466.7 | 1.67× slower |
| argmin: axis=0, width 32, float64, stepped, irregular **NumPy wins** | 512 × 32 | 21,666.7 | 36,250.0 | 1.67× slower |
| argmin: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 512 × 9 | 6,100.0 | 10,204.8 | 1.67× slower |
| argmax: axis=0, width 9, float64, packed, periodic **NumPy wins** | 512 × 9 | 6,228.6 | 10,400.0 | 1.67× slower |
| argmin: axis=0, width 8, float64, packed, periodic **NumPy wins** | 512 × 8 | 5,575.0 | 9,308.3 | 1.67× slower |
| argmax: axis=0, width 128, float64, stepped, irregular **NumPy wins** | 512 × 128 | 108,133.3 | 180,466.7 | 1.67× slower |
| argmax: axis=0, width 8, float64, packed, periodic **NumPy wins** | 512 × 8 | 5,408.3 | 9,008.3 | 1.67× slower |
| argmin: axis=0, width 8, float64, packed, irregular **NumPy wins** | 512 × 8 | 5,654.2 | 9,391.7 | 1.66× slower |
| argmin: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 512 × 8 | 5,625.0 | 9,333.3 | 1.66× slower |
| argmin: axis=0, width 9, float64, packed, periodic **NumPy wins** | 512 × 9 | 5,981.0 | 9,923.8 | 1.66× slower |
| argmax: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 512 × 8 | 5,570.8 | 9,237.5 | 1.66× slower |
| argmin: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 512 × 64 | 54,333.4 | 90,033.3 | 1.66× slower |
| argmin: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 512 × 8 | 5,650.0 | 9,358.3 | 1.66× slower |
| argmax: axis=0, width 128, float64, packed, irregular **NumPy wins** | 512 × 128 | 106,166.7 | 175,466.7 | 1.65× slower |
| argmax: axis=0, width 9, float64, stepped, periodic **NumPy wins** | 512 × 9 | 6,276.2 | 10,338.1 | 1.65× slower |
| argmax: axis=0, width 9, float64, stepped, irregular **NumPy wins** | 512 × 9 | 6,395.2 | 10,528.6 | 1.65× slower |
| stack: rank 3, int64, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 69,700.0 | 114,366.7 | 1.64× slower |
| argmin: axis=0, width 128, float64, reversed, periodic **NumPy wins** | 512 × 128 | 103,666.7 | 170,100.0 | 1.64× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 476.5 | 777.5 | 1.63× slower |
| argmax: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 512 × 8 | 5,625.0 | 9,129.2 | 1.62× slower |
| argmin: axis=0, width 128, float64, stepped, irregular **NumPy wins** | 512 × 128 | 105,566.7 | 171,100.0 | 1.62× slower |
| argmin: axis=0, width 128, float64, stepped, periodic **NumPy wins** | 512 × 128 | 109,633.4 | 177,666.7 | 1.62× slower |
| argmin: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 4,097 × 17 | 98,066.6 | 158,200.0 | 1.61× slower |
| argmax: axis=0, width 8, float64, packed, irregular **NumPy wins** | 512 × 8 | 5,775.0 | 9,275.0 | 1.61× slower |
| argmin: axis=0, width 8, float64, stepped, irregular **NumPy wins** | 512 × 8 | 5,933.3 | 9,520.8 | 1.60× slower |
| argmin: axis=0, width 9, float64, stepped, irregular **NumPy wins** | 512 × 9 | 6,247.6 | 10,014.3 | 1.60× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 6,128.6 | 9,809.5 | 1.60× slower |
| argmin: axis=0, width 9, float64, stepped, periodic **NumPy wins** | 512 × 9 | 6,209.5 | 9,933.3 | 1.60× slower |
| argmin: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 512 × 128 | 104,400.0 | 166,000.0 | 1.59× slower |
| argmin: axis=0, width 128, float64, packed, irregular **NumPy wins** | 512 × 128 | 106,633.3 | 168,266.7 | 1.58× slower |
| stack: rank 3, bool, contiguous, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 42,366.6 | 66,700.0 | 1.57× slower |
| argmax: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 512 × 64 | 56,800.0 | 88,800.0 | 1.56× slower |
| argmax: axis=0, width 8, float64, stepped, irregular **NumPy wins** | 512 × 8 | 5,962.5 | 9,316.7 | 1.56× slower |
| argmax: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 4,097 × 17 | 111,200.0 | 173,600.0 | 1.56× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 6,090.5 | 9,490.5 | 1.56× slower |
| argmin: axis=0, width 8, float64, stepped, periodic **NumPy wins** | 512 × 8 | 5,775.0 | 8,945.8 | 1.55× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 44,100.0 | 68,066.6 | 1.54× slower |
| argmin: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 512 × 64 | 53,833.3 | 83,000.0 | 1.54× slower |
| stack: rank 2, int64, column, axis=2 **NumPy wins** | 4,097 × 3 | 16,262.5 | 25,050.0 | 1.54× slower |
| linspace: subnormal scalar endpoints **NumPy wins** | 512 samples | 11,050.0 | 16,980.0 | 1.54× slower |
| argmin: axis=0, width 17, float64, packed, periodic **NumPy wins** | 4,097 × 17 | 100,800.0 | 154,400.0 | 1.53× slower |
| stack: rank 2, float64, column, axis=2 **NumPy wins** | 4,097 × 3 | 16,350.0 | 24,975.0 | 1.53× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 6,400.0 | 9,771.4 | 1.53× slower |
| linspace: subnormal scalar endpoints, retstep=True **NumPy wins** | 512 samples | 11,315.0 | 17,190.0 | 1.52× slower |
| argmin: axis=0, width 17, float64, packed, irregular **NumPy wins** | 4,097 × 17 | 97,966.7 | 148,033.3 | 1.51× slower |
| argmax: axis=0, width 8, float64, stepped, periodic **NumPy wins** | 512 × 8 | 5,975.0 | 9,016.7 | 1.51× slower |
| concatenate: rank 4, bool, contiguous, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 512,620.0 | 773,500.0 | 1.51× slower |
| argmin: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 4,097 × 17 | 98,233.3 | 147,766.7 | 1.50× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 510.0 | 765.0 | 1.50× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 38,933.3 | 58,400.0 | 1.50× slower |
| argmax: axis=0, width 9, float64, stepped, periodic **NumPy wins** | 4,097 × 9 | 53,966.7 | 80,366.7 | 1.49× slower |
| argmax: axis=0, width 9, float64, stepped, irregular **NumPy wins** | 4,097 × 9 | 54,400.0 | 80,800.0 | 1.49× slower |
| Arguments: trace axes offset **NumPy wins** | 512 × 3 × 4, offset=1 | 8,325.0 | 12,255.0 | 1.47× slower |
| argmin: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 512 × 4 | 3,166.7 | 4,643.8 | 1.47× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 6,680.9 | 9,790.5 | 1.47× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 6,838.1 | 10,000.0 | 1.46× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 39,800.0 | 58,200.0 | 1.46× slower |
| argmin: axis=0, width 4, float64, packed, irregular **NumPy wins** | 512 × 4 | 3,114.6 | 4,535.4 | 1.46× slower |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 2,954.2 | 4,300.0 | 1.46× slower |
| argmin: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 4,097 × 17 | 108,400.0 | 157,766.7 | 1.46× slower |
| argmin: axis=0, width 9, float64, stepped, irregular **NumPy wins** | 4,097 × 9 | 55,433.4 | 80,366.7 | 1.45× slower |
| argmin: axis=0, width 9, float64, stepped, periodic **NumPy wins** | 4,097 × 9 | 54,000.0 | 78,166.6 | 1.45× slower |
| argmax: axis=0, width 8, float64, stepped, irregular **NumPy wins** | 4,097 × 8 | 50,533.3 | 73,133.3 | 1.45× slower |
| concatenate: rank 4, bool, stepped, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 549,420.0 | 794,720.0 | 1.45× slower |
| argmin: axis=0, width 4, float64, packed, periodic **NumPy wins** | 512 × 4 | 3,122.9 | 4,504.2 | 1.44× slower |
| argmax: axis=0, width 8, float64, stepped, periodic **NumPy wins** | 4,097 × 8 | 50,500.0 | 72,833.3 | 1.44× slower |
| argmin: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 512 × 4 | 3,125.0 | 4,485.4 | 1.44× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 106,866.7 | 153,333.3 | 1.43× slower |
| argmin: axis=0, width 8, float64, stepped, irregular **NumPy wins** | 4,097 × 8 | 50,666.7 | 72,666.7 | 1.43× slower |
| argmin: axis=0, width 8, float64, stepped, periodic **NumPy wins** | 4,097 × 8 | 50,566.7 | 72,200.0 | 1.43× slower |
| Output reuse: stack: rank 1, bool, column, axis=0 **Below 2.0×** | 4,097 elements | 2,950.0 | 4,200.0 | 1.42× slower |
| stack: rank 1, bool, column, axis=0 **NumPy wins** | 4,097 elements | 2,966.7 | 4,170.8 | 1.41× slower |
| stack: rank 1, bool, contiguous, axis=0 **NumPy wins** | 4,097 elements | 3,108.3 | 4,366.7 | 1.40× slower |
| Arguments: norm keepdims **NumPy wins** | 512 × 3, float64 | 10,095.0 | 14,130.0 | 1.40× slower |
| argmax: axis=0, width 4, float64, packed, periodic **NumPy wins** | 512 × 4 | 3,131.2 | 4,368.7 | 1.40× slower |
| stack: rank 3, int64, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 7,627.3 | 10,636.4 | 1.39× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 6,757.1 | 9,404.8 | 1.39× slower |
| argmin: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 4,097 × 17 | 109,100.0 | 151,833.3 | 1.39× slower |
| argmax: axis=0, width 4, float64, packed, irregular **NumPy wins** | 512 × 4 | 3,135.4 | 4,354.2 | 1.39× slower |
| argmax: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 512 × 4 | 3,189.6 | 4,429.2 | 1.39× slower |
| argmax: axis=0, width 32, float64, columns, irregular **NumPy wins** | 4,097 × 32 | 33,866.7 | 46,966.7 | 1.39× slower |
| argmax: axis=0, width 64, float64, columns, irregular **NumPy wins** | 4,097 × 64 | 64,766.7 | 88,733.3 | 1.37× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 109,566.6 | 150,066.7 | 1.37× slower |
| argmax: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 512 × 4 | 3,195.8 | 4,377.1 | 1.37× slower |
| stack: rank 3, float64, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 7,818.2 | 10,600.0 | 1.36× slower |
| argmin: axis=0, width 64, float64, columns, irregular **NumPy wins** | 4,097 × 64 | 64,466.7 | 87,333.3 | 1.35× slower |
| argmin: axis=0, width 32, float64, columns, irregular **NumPy wins** | 4,097 × 32 | 32,233.3 | 43,433.4 | 1.35× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 6,823.8 | 9,128.6 | 1.34× slower |
| stack: rank 2, int64, column, axis=0 **NumPy wins** | 4,097 × 3 | 9,450.0 | 12,562.5 | 1.33× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 110,066.7 | 145,600.0 | 1.32× slower |
| argmax: axis=0, width 4, float64, stepped, periodic **NumPy wins** | 512 × 4 | 3,479.2 | 4,600.0 | 1.32× slower |
| argmin: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 512 × 3 | 2,707.7 | 3,536.9 | 1.31× slower |
| stack: rank 3, bool, contiguous, axis=1 **NumPy wins** | 576 × 3 × 5 | 8,745.5 | 11,418.2 | 1.31× slower |
| argmax: axis=0, width 128, float64, columns, irregular **NumPy wins** | 4,097 × 128 | 149,466.7 | 194,633.3 | 1.30× slower |
| Arguments: sort axis **NumPy wins** | 512 × 3, float64 | 31,640.0 | 41,100.0 | 1.30× slower |
| argmin: axis=0, width 4, float64, stepped, irregular **NumPy wins** | 512 × 4 | 3,527.1 | 4,543.7 | 1.29× slower |
| stack: rank 2, bool, column, axis=2 **NumPy wins** | 576 × 3 | 4,386.0 | 5,640.4 | 1.29× slower |
| stack: rank 2, float64, column, axis=0 **NumPy wins** | 4,097 × 3 | 9,800.0 | 12,575.0 | 1.28× slower |
| Arguments: repeat counts **NumPy wins** | 512 × 3, float64 | 7,760.0 | 9,955.0 | 1.28× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 15,371.4 | 19,714.3 | 1.28× slower |
| argmax: axis=0, width 4, float64, stepped, irregular **NumPy wins** | 512 × 4 | 3,543.8 | 4,541.7 | 1.28× slower |
| argmin: axis=0, width 3, float64, packed, periodic **NumPy wins** | 512 × 3 | 2,703.1 | 3,461.5 | 1.28× slower |
| argmin: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 512 × 3 | 2,810.8 | 3,598.5 | 1.28× slower |
| argmin: axis=0, width 3, float64, packed, irregular **NumPy wins** | 512 × 3 | 2,793.8 | 3,563.1 | 1.28× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 7,023.8 | 8,876.2 | 1.26× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 15,357.1 | 19,400.0 | 1.26× slower |
| stack: rank 2, bool, column, axis=1 **NumPy wins** | 576 × 3 | 4,436.8 | 5,603.5 | 1.26× slower |
| argmin: axis=0, width 4, float64, stepped, periodic **NumPy wins** | 512 × 4 | 3,575.0 | 4,497.9 | 1.26× slower |
| argmin: axis=0, width 128, float64, columns, irregular **NumPy wins** | 4,097 × 128 | 154,900.0 | 193,866.7 | 1.25× slower |
| argmin: axis=0, width 17, float64, columns, irregular **NumPy wins** | 4,097 × 17 | 19,066.7 | 23,833.3 | 1.25× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 110,333.3 | 137,766.7 | 1.25× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,354.5 | 10,327.3 | 1.24× slower |
| argmax: axis=0, width 17, float64, columns, irregular **NumPy wins** | 4,097 × 17 | 19,166.7 | 23,666.7 | 1.23× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 110,566.7 | 136,366.7 | 1.23× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 47,900.0 | 59,066.7 | 1.23× slower |
| minimum **NumPy wins** | 35,937 × 1, float64 | 15,447.8 | 19,043.3 | 1.23× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 48,266.7 | 59,333.4 | 1.23× slower |
| stack: rank 3, int64, column, axis=1 **NumPy wins** | 576 × 3 × 5 | 11,790.9 | 14,445.5 | 1.23× slower |
| argmin: axis=0, width 3, float64, stepped, irregular **NumPy wins** | 512 × 3 | 2,936.9 | 3,590.8 | 1.22× slower |
| 2D reflected subtraction **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 3,450.0 | 4,200.0 | 1.22× slower |
| stack: rank 3, float64, column, axis=2 **NumPy wins** | 576 × 3 × 5 | 12,036.4 | 14,627.3 | 1.22× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 112,200.0 | 136,200.0 | 1.21× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 110,233.3 | 133,533.3 | 1.21× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 111,366.7 | 134,866.6 | 1.21× slower |
| stack: rank 3, int64, column, axis=3 **NumPy wins** | 576 × 3 × 5 | 12,100.0 | 14,600.0 | 1.21× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 107,866.7 | 129,700.0 | 1.20× slower |
| 2D reflected multiplication **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 3,500.0 | 4,200.0 | 1.20× slower |
| argmax: axis=0, width 9, float64, columns, irregular **NumPy wins** | 4,097 × 9 | 10,533.3 | 12,633.3 | 1.20× slower |
| argmax: axis=0, width 3, float64, packed, irregular **NumPy wins** | 512 × 3 | 2,720.0 | 3,261.5 | 1.20× slower |
| argmax: axis=0, width 3, float64, packed, periodic **NumPy wins** | 512 × 3 | 2,683.1 | 3,207.7 | 1.20× slower |
| argmin: axis=0, width 3, float64, stepped, periodic **NumPy wins** | 512 × 3 | 2,855.4 | 3,412.3 | 1.20× slower |
| argmax: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 512 × 3 | 2,695.4 | 3,206.2 | 1.19× slower |
| stack: rank 3, int64, column, axis=2 **NumPy wins** | 576 × 3 × 5 | 12,000.0 | 14,254.5 | 1.19× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 6,723.8 | 7,966.7 | 1.18× slower |
| argmax: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 512 × 3 | 2,715.4 | 3,212.3 | 1.18× slower |
| stack: rank 3, float64, column, axis=3 **NumPy wins** | 576 × 3 × 5 | 12,018.2 | 14,209.1 | 1.18× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 108,066.7 | 127,233.3 | 1.18× slower |
| stack: rank 3, float64, column, axis=1 **NumPy wins** | 576 × 3 × 5 | 11,954.6 | 14,045.5 | 1.17× slower |
| argmin: axis=0, width 128, float64, columns, irregular **NumPy wins** | 512 × 128 | 20,733.3 | 24,333.3 | 1.17× slower |
| concatenate: rank 4, int64, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 14,497.5 | 16,950.5 | 1.17× slower |
| 2D reflected addition **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 4,200.0 | 1.17× slower |
| 2D reflected true division **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 5,400.0 | 6,300.0 | 1.17× slower |
| argmax: axis=0, width 3, float64, stepped, irregular **NumPy wins** | 512 × 3 | 2,849.2 | 3,295.4 | 1.16× slower |
| argmin: axis=0, width 9, float64, columns, irregular **NumPy wins** | 4,097 × 9 | 10,800.0 | 12,466.6 | 1.15× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 9 | 37,833.3 | 43,666.7 | 1.15× slower |
| argmax: axis=0, width 8, float64, columns, irregular **NumPy wins** | 4,097 × 8 | 9,766.7 | 11,266.7 | 1.15× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 37,033.3 | 42,600.0 | 1.15× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 37,433.3 | 42,966.6 | 1.15× slower |
| argmin: axis=0, width 8, float64, columns, irregular **NumPy wins** | 4,097 × 8 | 9,733.3 | 11,133.3 | 1.14× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 36,700.0 | 41,766.7 | 1.14× slower |
| argmax: axis=0, width 128, float64, columns, irregular **NumPy wins** | 512 × 128 | 23,033.3 | 26,200.0 | 1.14× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 6,961.9 | 7,890.5 | 1.13× slower |
| argmax: axis=0, width 3, float64, stepped, periodic **NumPy wins** | 512 × 3 | 2,795.4 | 3,153.8 | 1.13× slower |
| concatenate: rank 4, int64, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 × 3 | 10,426.5 | 11,746.0 | 1.13× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 47,566.7 | 52,766.6 | 1.11× slower |
| stack: rank 3, bool, contiguous, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 49,533.3 | 54,933.4 | 1.11× slower |
| concatenate: rank 4, float64, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 × 3 | 10,760.0 | 11,912.0 | 1.11× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 36,466.7 | 40,333.3 | 1.11× slower |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro **NumPy wins** | 576 × 2 × 3 × 3 | 22,271.5 | 24,626.0 | 1.11× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 36,533.3 | 40,266.7 | 1.10× slower |
| argmin: axis=0, width 4, float64, columns, irregular **NumPy wins** | 4,097 × 4 | 4,950.0 | 5,450.0 | 1.10× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 9 | 38,000.0 | 41,833.3 | 1.10× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 37,033.3 | 40,766.7 | 1.10× slower |
| argmin: axis=0, width 64, float64, columns, irregular **NumPy wins** | 512 × 64 | 10,666.7 | 11,733.3 | 1.10× slower |
| argmin: axis=0, width 2, float64, packed, irregular **NumPy wins** | 512 × 2 | 2,336.1 | 2,567.0 | 1.10× slower |
| stack: rank 3, bool, inner step, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 48,366.6 | 53,133.3 | 1.10× slower |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 47,466.7 | 52,133.3 | 1.10× slower |
| argmax: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 4,097 × 64 | 813,433.3 | 890,066.7 | 1.09× slower |
| concatenate: rank 3, int64, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 | 4,195.5 | 4,570.0 | 1.09× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 47,133.3 | 51,333.3 | 1.09× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,402.3 | 1,518.8 | 1.08× slower |
| argmax: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 4,097 × 64 | 829,800.0 | 895,333.4 | 1.08× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 16,142.9 | 17,385.7 | 1.08× slower |
| argmax: axis=0, width 4, float64, columns, irregular **NumPy wins** | 4,097 × 4 | 5,233.3 | 5,633.3 | 1.08× slower |
| stack: rank 3, bool, reversed, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 50,166.7 | 53,900.0 | 1.07× slower |
| concatenate: rank 4, bool, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 12,974.0 | 13,934.0 | 1.07× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 21,192.2 | 22,736.3 | 1.07× slower |
| argmax: axis=0, width 128, float64, columns, periodic **NumPy wins** | 4,097 × 128 | 132,366.7 | 141,166.7 | 1.07× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 16,442.8 | 17,457.1 | 1.06× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 77,644.0 | 82,360.3 | 1.06× slower |
| argmax: axis=0, width 64, float64, columns, irregular **NumPy wins** | 512 × 64 | 12,033.3 | 12,733.3 | 1.06× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 16,257.1 | 17,171.4 | 1.06× slower |
| Arguments: argsort axis **NumPy wins** | 512 × 3, float64 | 38,335.0 | 40,400.0 | 1.05× slower |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 11,900.0 | 12,462.5 | 1.05× slower |
| argmin: axis=0, width 2, float64, columns, irregular **NumPy wins** | 4,097 × 2 | 3,050.0 | 3,191.7 | 1.05× slower |
| Output reuse: stack: rank 3, bool, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 139,666.7 | 146,066.7 | 1.05× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,414.8 | 1,476.6 | 1.04× slower |
| Temporary arrays: multiply **NumPy wins** | 35,937 elements, float64, vector/vector | 14,845.5 | 15,489.0 | 1.04× slower |
| argmin: axis=0, width 2, float64, reversed, periodic **NumPy wins** | 512 × 2 | 2,383.5 | 2,482.5 | 1.04× slower |
| argmin: axis=0, width 32, float64, columns, irregular **NumPy wins** | 512 × 32 | 5,683.3 | 5,916.7 | 1.04× slower |
| argmin: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 4,097 × 64 | 841,633.3 | 876,166.7 | 1.04× slower |
| argmin: axis=0, width 2, float64, reversed, irregular **NumPy wins** | 512 × 2 | 2,397.9 | 2,493.8 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 82.3 | 85.3 | 1.04× slower |
| argmin: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 4,097 × 64 | 804,933.3 | 832,933.3 | 1.03× slower |
| argmin: axis=0, width 2, float64, packed, periodic **NumPy wins** | 512 × 2 | 2,354.6 | 2,429.9 | 1.03× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 21,194.9 | 21,853.9 | 1.03× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 16,657.1 | 17,171.4 | 1.03× slower |
| concatenate: rank 3, float64, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 | 4,419.0 | 4,549.5 | 1.03× slower |
| argmax: axis=0, width 32, float64, columns, periodic **NumPy wins** | 4,097 × 32 | 32,900.0 | 33,833.4 | 1.03× slower |
| argmax: axis=0, width 64, float64, columns, periodic **NumPy wins** | 4,097 × 64 | 63,666.6 | 65,300.0 | 1.03× slower |
| Output reuse: stack: rank 3, bool, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 138,666.7 | 141,833.3 | 1.02× slower |
| argmin: axis=0, width 64, float64, columns, periodic **NumPy wins** | 4,097 × 64 | 64,200.0 | 65,600.0 | 1.02× slower |
| Output reuse: stack: rank 3, bool, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 137,700.0 | 140,400.0 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 82.8 | 84.3 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 82.5 | 83.7 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 82.5 | 83.5 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.6 | 51.8 | 1.00× slower |
| argmin: axis=0, width 2, float64, stepped, periodic **NumPy wins** | 512 × 2 | 2,526.8 | 2,534.0 | 1.00× slower |
| stack: rank 2, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 | 12,850.0 | 12,875.0 | 1.00× slower |
| Output reuse: stack: rank 2, bool, column, axis=1 **Below 2.0×** | 4,097 × 3 | 35,975.0 | 35,975.0 | same speed |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 4,287.5 | 4,287.5 | same speed |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 2,448.5 | 2,447.4 | 1.00× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 2,275.3 | 2,274.2 | 1.00× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 14,877.5 | 14,841.0 | 1.00× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 15,784.5 | 15,715.5 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 51.9 | 51.6 | 1.01× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 17,000.0 | 16,872.0 | 1.01× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 5,940.0 | 5,890.5 | 1.01× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 512 × 3 × 9 | 16,328.6 | 16,185.7 | 1.01× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 2,253.6 | 2,224.7 | 1.01× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 2,267.0 | 2,236.1 | 1.01× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 **Below 2.0×** | 4,097 × 3 | 35,712.5 | 35,137.5 | 1.02× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 32,066.7 | 31,533.3 | 1.02× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 142,933.3 | 140,433.3 | 1.02× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 19,533.3 | 19,166.7 | 1.02× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 9,454.5 | 9,236.4 | 1.02× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 972,220.0 | 948,960.0 | 1.02× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 512 × 3 × 9 | 16,242.9 | 15,785.7 | 1.03× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 55,266.7 | 53,700.0 | 1.03× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 3,025.0 | 2,925.0 | 1.03× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 10,651.2 | 10,295.5 | 1.03× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 2,320.6 | 2,237.1 | 1.04× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 **Below 2.0×** | 4,097 × 3 | 37,137.5 | 35,787.5 | 1.04× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 11,100.5 | 10,689.0 | 1.04× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 12,573.0 | 12,105.0 | 1.04× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 42,941.5 | 41,327.7 | 1.04× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 2,587.6 | 2,489.7 | 1.04× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 512 × 32 | 6,250.0 | 6,000.0 | 1.04× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 4,287.5 | 4,112.5 | 1.04× faster |
| Array method: tobytes | 3 elements | 101.1 | 96.9 | 1.04× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 16,206.5 | 15,495.0 | 1.05× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 158,533.3 | 151,533.3 | 1.05× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 26,773.5 | 25,565.2 | 1.05× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 2,736.5 | 2,613.0 | 1.05× faster |
| logical and | 1,024 elements | 1,530.1 | 1,458.6 | 1.05× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 19,815.2 | 18,874.7 | 1.05× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 13,397.0 | 12,728.0 | 1.05× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 11,499.5 | 10,922.0 | 1.05× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 4,097 × 3 × 9 | 148,333.3 | 140,666.7 | 1.05× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 19,166.7 | 18,166.6 | 1.06× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,582,133.3 | 1,497,166.7 | 1.06× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 512 × 3 × 9 | 16,957.1 | 16,042.9 | 1.06× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 2,371.1 | 2,239.2 | 1.06× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 12,107.0 | 11,420.0 | 1.06× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 12,904.2 | 12,122.5 | 1.06× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,640,666.7 | 1,539,433.3 | 1.07× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 61,666.7 | 57,833.3 | 1.07× faster |
| log2 | 1,024 elements | 8,812.0 | 8,250.8 | 1.07× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 **Below 2.0×** | 576 × 3 × 5 | 21,354.5 | 19,990.9 | 1.07× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 21,681.8 | 20,254.5 | 1.07× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 60,300.0 | 56,266.7 | 1.07× faster |
| Array method: tobytes | 1,024 elements | 263.2 | 245.5 | 1.07× faster |
| Arguments: rollaxis start | 8 × 1 × 3, float64 | 867.0 | 806.5 | 1.08× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 512 × 3 × 9 | 16,900.0 | 15,657.1 | 1.08× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 8,086.8 | 7,472.2 | 1.08× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 10,500.0 | 9,666.7 | 1.09× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 12,445.0 | 11,451.2 | 1.09× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 27,207.5 | 25,015.3 | 1.09× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 1,654,866.7 | 1,520,200.0 | 1.09× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 22,627.3 | 20,763.6 | 1.09× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 4,097 × 3 × 9 | 151,900.0 | 139,366.7 | 1.09× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 12,200.0 | 11,187.5 | 1.09× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 301,080.0 | 275,960.0 | 1.09× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 9,490.2 | 8,696.0 | 1.09× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 9,719.2 | 8,904.2 | 1.09× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 19,933.3 | 18,233.3 | 1.09× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 771,566.6 | 705,533.4 | 1.09× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,691,933.3 | 1,546,100.0 | 1.09× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 11,975.0 | 10,912.5 | 1.10× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 304,300.0 | 277,160.0 | 1.10× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 6,115.0 | 5,555.0 | 1.10× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 92,233.2 | 83,724.0 | 1.10× faster |
| Arguments: rollaxis start | 512 × 1 × 3, float64 | 860.0 | 780.0 | 1.10× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 8,396.2 | 7,613.0 | 1.10× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 6,130.0 | 5,548.5 | 1.10× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 4,097 × 9 | 51,166.7 | 46,300.0 | 1.11× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 7,728.0 | 6,988.5 | 1.11× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 9,659.2 | 8,726.5 | 1.11× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 12,025.0 | 10,862.5 | 1.11× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 4,097 × 9 | 51,233.3 | 46,266.6 | 1.11× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 4,097 × 9 | 51,200.0 | 46,200.0 | 1.11× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 31,566.7 | 28,466.7 | 1.11× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 4,097 × 3 × 9 | 152,000.0 | 136,966.7 | 1.11× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,000.0 | 1,800.0 | 1.11× faster |
| Array method: tolist | 3 elements | 136.6 | 122.7 | 1.11× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 9,733.3 | 8,733.3 | 1.11× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,650,866.7 | 1,479,400.0 | 1.12× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 512 × 3 × 9 | 20,028.6 | 17,942.9 | 1.12× faster |
| log10 | 1,024 elements | 5,961.7 | 5,337.5 | 1.12× faster |
| arcsin | 1,024 elements | 6,970.7 | 6,240.0 | 1.12× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 22,418.2 | 20,063.6 | 1.12× faster |
| sinh | 1,024 elements | 8,105.8 | 7,253.2 | 1.12× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 10,766.7 | 9,633.3 | 1.12× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 512 × 3 × 9 | 20,042.9 | 17,914.3 | 1.12× faster |
| arcsinh | 1,024 elements | 18,577.3 | 16,582.2 | 1.12× faster |
| Array method: transpose | 3 elements | 258.7 | 230.8 | 1.12× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 512 × 3 × 9 | 20,085.7 | 17,900.0 | 1.12× faster |
| expm1 | 1,024 elements | 6,503.0 | 5,788.2 | 1.12× faster |
| Arguments: asarray copy | 8 × 3, float64 | 135.5 | 120.5 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 79,326.5 | 70,504.5 | 1.13× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 32,266.6 | 28,666.7 | 1.13× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 1,642,033.3 | 1,456,200.0 | 1.13× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 21,095.7 | 18,696.0 | 1.13× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 32,466.6 | 28,766.7 | 1.13× faster |
| linalg.norm | 1,024 elements | 1,536.7 | 1,360.9 | 1.13× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 12,762.5 | 11,275.0 | 1.13× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 51,400.0 | 45,366.7 | 1.13× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 6,310.0 | 5,565.0 | 1.13× faster |
| exp | 1,024 elements | 5,439.3 | 4,794.0 | 1.13× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 278.0 | 244.0 | 1.14× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,757.7 | 1,541.8 | 1.14× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,812.0 | 1,586.0 | 1.14× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 152,133.4 | 133,100.0 | 1.14× faster |
| arange: integer step float dtype | 10,000 elements | 5,238.3 | 4,580.7 | 1.14× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 13,012.5 | 11,350.0 | 1.15× faster |
| stack: rank 3, bool, inner step, axis=0 | 576 × 3 × 5 | 10,736.4 | 9,354.6 | 1.15× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 150,466.6 | 130,833.4 | 1.15× faster |
| sin out **Below 2.0×** | 512 elements | 2,810.0 | 2,440.0 | 1.15× faster |
| sort | 16 × 64, bool, strided axis 0 | 14,287.5 | 12,402.5 | 1.15× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 9 | 51,200.0 | 44,400.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 30,966.7 | 26,833.3 | 1.15× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 5,600.0 | 4,850.0 | 1.15× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,749.0 | 1,513.5 | 1.16× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 9 | 51,200.0 | 44,266.7 | 1.16× faster |
| Arguments: array copy | 8 × 3, float64 | 141.5 | 122.3 | 1.16× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 13,000.0 | 11,212.5 | 1.16× faster |
| negative | 1,024 elements | 677.9 | 584.4 | 1.16× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 512 × 3 × 9 | 20,042.9 | 17,271.4 | 1.16× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 151,866.7 | 130,866.7 | 1.16× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 512 × 3 × 9 | 20,085.7 | 17,300.0 | 1.16× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 512 × 3 × 9 | 20,042.9 | 17,242.9 | 1.16× faster |
| Array method: tolist | 1,024 elements | 17,089.0 | 14,686.0 | 1.16× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,063.5 | 61,014.0 | 1.16× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,781.5 | 1,529.0 | 1.17× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 3,533.0 | 3,032.0 | 1.17× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 9,866.7 | 8,466.7 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,990.7 | 48,893.5 | 1.17× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,748.2 | 1,495.0 | 1.17× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 **Below 2.0×** | 576 × 3 | 2,840.4 | 2,428.1 | 1.17× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 792,633.4 | 677,466.7 | 1.17× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 9,490.9 | 8,100.0 | 1.17× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 798,866.7 | 681,700.0 | 1.17× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,823.2 | 1,555.8 | 1.17× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 512 × 9 | 7,547.6 | 6,423.8 | 1.17× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 512 × 9 | 7,581.0 | 6,447.6 | 1.18× faster |
| log1p | 1,024 elements | 7,309.0 | 6,211.2 | 1.18× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 512 × 9 | 7,571.4 | 6,433.3 | 1.18× faster |
| Array method: transpose | 1,024 elements | 249.8 | 211.5 | 1.18× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 781,400.0 | 660,633.3 | 1.18× faster |
| log | 1,024 elements | 5,853.3 | 4,936.5 | 1.19× faster |
| arange: float stop | 10,000 elements | 5,209.8 | 4,392.5 | 1.19× faster |
| Array method: reshape | 1,024 elements | 220.2 | 184.6 | 1.19× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 9,209.1 | 7,709.1 | 1.19× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 22,066.7 | 18,433.3 | 1.20× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 9,600.0 | 8,018.2 | 1.20× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 8,531.3 | 7,119.7 | 1.20× faster |
| Array protocol: reversed | 3 int64 elements | 335.9 | 280.0 | 1.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 512 × 17 | 3,872.7 | 3,227.3 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,673,733.3 | 1,385,700.0 | 1.21× faster |
| arange: float dtype | 10,000 elements | 5,151.7 | 4,261.2 | 1.21× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 512 × 17 | 4,100.0 | 3,390.9 | 1.21× faster |
| arange: descending float | 10,000 elements | 5,418.7 | 4,478.3 | 1.21× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 14,900.0 | 12,312.5 | 1.21× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 14,950.0 | 12,337.5 | 1.21× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,908.3 | 3,220.4 | 1.21× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 7,733.3 | 6,371.4 | 1.21× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 4,905.0 | 4,037.8 | 1.21× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 3,184,166.7 | 2,619,566.7 | 1.22× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 32,762.1 | 26,916.3 | 1.22× faster |
| arange: fractional step | 10,000 elements | 5,423.7 | 4,453.2 | 1.22× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 512 × 9 | 7,581.0 | 6,223.8 | 1.22× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 10,000.0 | 8,200.0 | 1.22× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,795,100.0 | 1,468,200.0 | 1.22× faster |
| Array method: tolist.rows | 3 × 3 float64 | 216.5 | 176.5 | 1.23× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 383,366.6 | 310,766.7 | 1.23× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 10,236.4 | 8,236.4 | 1.24× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 769,066.7 | 618,066.7 | 1.24× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 152,466.7 | 122,500.0 | 1.24× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 70,033.3 | 56,266.7 | 1.24× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,300.0 | 4,250.0 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| arctan | 1,024 elements | 5,506.2 | 4,398.5 | 1.25× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 10,127.3 | 8,081.8 | 1.25× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 1,838.8 | 1,466.0 | 1.25× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 512 × 9 | 7,819.0 | 6,233.3 | 1.25× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 3,469,433.3 | 2,764,333.3 | 1.26× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 783,400.0 | 623,766.7 | 1.26× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 152,400.0 | 121,300.0 | 1.26× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 31,944.5 | 25,424.5 | 1.26× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,701.0 | 10,856.7 | 1.26× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 275.7 | 218.0 | 1.26× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 997,880.0 | 788,380.0 | 1.27× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 16,625.0 | 13,125.0 | 1.27× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,389.8 | 10,514.5 | 1.27× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 85,133.3 | 66,800.0 | 1.27× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 16,325.0 | 12,800.0 | 1.28× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 5,087.7 | 3,984.2 | 1.28× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 5,094.7 | 3,989.5 | 1.28× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 153,266.7 | 119,533.4 | 1.28× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 16,325.0 | 12,725.0 | 1.28× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 398,300.0 | 310,266.7 | 1.28× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 3,390,300.0 | 2,640,600.0 | 1.28× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 152,433.3 | 118,700.0 | 1.28× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 153,100.0 | 118,966.6 | 1.29× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,679.9 | 2,080.5 | 1.29× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 153,133.3 | 118,766.7 | 1.29× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 90,300.0 | 69,966.7 | 1.29× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 16,375.0 | 12,687.5 | 1.29× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 11,200.0 | 8,666.7 | 1.29× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 802,633.4 | 621,066.7 | 1.29× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 4,097 × 3 × 9 | 152,500.0 | 117,700.0 | 1.30× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 152,200.0 | 117,466.7 | 1.30× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 152,900.0 | 118,000.0 | 1.30× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 91,633.3 | 70,700.0 | 1.30× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 150,200.0 | 115,633.4 | 1.30× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 152,366.7 | 117,300.0 | 1.30× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 51,700.0 | 39,800.0 | 1.30× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 394,700.0 | 303,833.3 | 1.30× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 53,266.7 | 41,000.0 | 1.30× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 4,097 × 3 × 9 | 152,500.0 | 117,366.7 | 1.30× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 385,433.3 | 296,433.3 | 1.30× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 51,600.0 | 39,633.3 | 1.30× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 87,000.0 | 66,766.7 | 1.30× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 50,766.7 | 38,933.3 | 1.30× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 4,097 × 9 | 51,466.7 | 39,433.3 | 1.31× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 86,766.7 | 66,433.3 | 1.31× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 1,631.8 | 1,249.2 | 1.31× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 7,821.5 | 5,982.0 | 1.31× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 51,700.0 | 39,533.3 | 1.31× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 768.8 | 587.7 | 1.31× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 91,566.7 | 70,000.0 | 1.31× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 382,933.3 | 292,333.3 | 1.31× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 3,019.0 | 2,304.5 | 1.31× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 77,633.3 | 59,233.4 | 1.31× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 53,133.3 | 40,533.3 | 1.31× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 50,866.7 | 38,800.0 | 1.31× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 52,100.0 | 39,733.3 | 1.31× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 51,766.7 | 39,433.4 | 1.31× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 379,800.0 | 288,966.7 | 1.31× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 27,237.5 | 20,712.5 | 1.32× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 21,385.7 | 16,242.8 | 1.32× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 420,833.4 | 319,500.0 | 1.32× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 21,157.1 | 16,057.1 | 1.32× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 51,900.0 | 39,366.7 | 1.32× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 21,114.3 | 16,014.3 | 1.32× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 21,028.6 | 15,942.8 | 1.32× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,008,900.0 | 764,760.0 | 1.32× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,233.3 | 3,966.7 | 1.32× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,304.2 | 1,745.8 | 1.32× faster |
| arange: integer step | 10,000 elements | 3,655.0 | 2,769.0 | 1.32× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 4,097 × 9 | 51,966.6 | 39,366.7 | 1.32× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 174.3 | 132.0 | 1.32× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 374,966.7 | 284,033.4 | 1.32× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 20,985.7 | 15,871.4 | 1.32× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,419.0 | 1,828.6 | 1.32× faster |
| power | 3 elements | 475.4 | 359.3 | 1.32× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 773.0 | 584.0 | 1.32× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 793.7 | 599.0 | 1.33× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 3,293.0 | 2,482.5 | 1.33× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 78,800.0 | 59,400.0 | 1.33× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 78,066.7 | 58,833.4 | 1.33× faster |
| argsort | 16 × 64, bool, strided axis 0 | 16,448.5 | 12,395.0 | 1.33× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 24,301.0 | 18,301.2 | 1.33× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 11,927.3 | 8,981.8 | 1.33× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 80,666.7 | 60,733.3 | 1.33× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 11,918.2 | 8,963.6 | 1.33× faster |
| Column-major output: logical and | 99 × 331, float64, transposed | 32,508.2 | 24,441.2 | 1.33× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 400,566.7 | 301,133.3 | 1.33× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 78,633.4 | 59,100.0 | 1.33× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 11,266.7 | 8,466.7 | 1.33× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 89,666.7 | 67,366.7 | 1.33× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 **Below 2.0×** | 4,097 elements | 5,745.8 | 4,316.7 | 1.33× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 78,366.6 | 58,866.6 | 1.33× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 769.5 | 578.0 | 1.33× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 27,987.5 | 21,000.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 80,933.3 | 60,700.0 | 1.33× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 15,995.8 | 11,991.2 | 1.33× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 5,267.0 | 3,946.8 | 1.33× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 78,433.3 | 58,766.7 | 1.33× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 79,200.0 | 59,333.4 | 1.33× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 12,254.5 | 9,172.7 | 1.34× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 817.5 | 611.5 | 1.34× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 773.5 | 578.5 | 1.34× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 5,787.5 | 4,325.0 | 1.34× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 12,824.0 | 9,580.5 | 1.34× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 27,037.5 | 20,187.5 | 1.34× faster |
| Arguments: astype copy | 8 × 3, float64 | 146.0 | 109.0 | 1.34× faster |
| hstack: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 20,779.0 | 15,490.0 | 1.34× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 12,266.6 | 9,133.3 | 1.34× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 5,929.2 | 4,412.5 | 1.34× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 10,823.0 | 8,053.4 | 1.34× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,107,480.0 | 1,566,940.0 | 1.34× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,375.0 | 3,250.0 | 1.35× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 21,800.0 | 16,185.7 | 1.35× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 12,463.6 | 9,245.5 | 1.35× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 873,796.8 | 647,101.0 | 1.35× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 84,500.0 | 62,566.7 | 1.35× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 21,785.7 | 16,114.3 | 1.35× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 **Below 2.0×** | 576 × 3 | 7,450.9 | 5,510.5 | 1.35× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 408,800.0 | 302,033.3 | 1.35× faster |
| Array method: reshape | 3 elements | 220.9 | 163.2 | 1.35× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 28,387.5 | 20,962.5 | 1.35× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 895,191.5 | 660,716.5 | 1.35× faster |
| pow | 3 elements | 483.8 | 356.6 | 1.36× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 512 × 3 × 9 | 20,742.9 | 15,285.7 | 1.36× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 21,557.1 | 15,828.6 | 1.36× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 85,000.0 | 62,400.0 | 1.36× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 5,995.8 | 4,395.8 | 1.36× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 16,232.0 | 11,899.5 | 1.36× faster |
| Output reuse: clip **Below 2.0×** | 512 × 3, float64 | 2,972.5 | 2,179.0 | 1.36× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 4,097 × 3 × 9 | 154,900.0 | 113,533.3 | 1.36× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 28,700.0 | 21,025.0 | 1.37× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 160,433.3 | 117,433.3 | 1.37× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 28,762.5 | 21,050.0 | 1.37× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 160,833.3 | 117,700.0 | 1.37× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 3,194,100.0 | 2,336,366.6 | 1.37× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 11,266.7 | 8,238.1 | 1.37× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 159,833.3 | 116,866.7 | 1.37× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 21,742.9 | 15,885.7 | 1.37× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 870,371.8 | 635,505.7 | 1.37× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 4,097 × 3 × 9 | 152,800.0 | 111,533.3 | 1.37× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 126,237.0 | 92,042.0 | 1.37× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 21,271.4 | 15,500.0 | 1.37× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 15,749.0 | 11,468.5 | 1.37× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 4,097 × 3 × 9 | 152,766.7 | 111,233.3 | 1.37× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 124,770.2 | 90,804.0 | 1.37× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 872,262.8 | 634,449.5 | 1.37× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,600.0 | 1.38× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 28,500.0 | 20,712.5 | 1.38× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 4,097 × 9 | 52,900.0 | 38,400.0 | 1.38× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 512 × 3 × 9 | 22,200.0 | 16,114.3 | 1.38× faster |
| logical and: int64 / float scalar first | 10,000 elements | 16,391.2 | 11,881.0 | 1.38× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 156,733.4 | 113,600.0 | 1.38× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 7,715.0 | 5,588.0 | 1.38× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 4,097 × 3 × 9 | 153,133.3 | 110,866.7 | 1.38× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 7,600.1 | 5,500.0 | 1.38× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 29,037.5 | 20,975.0 | 1.38× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 164,900.0 | 119,000.0 | 1.39× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 4,097 × 9 | 50,633.3 | 36,533.3 | 1.39× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 29,087.5 | 20,975.0 | 1.39× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 376,300.0 | 271,266.7 | 1.39× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 4,097 × 9 | 51,200.0 | 36,900.0 | 1.39× faster |
| Arguments: ravel multi index modes | 512 elements | 4,080.0 | 2,940.0 | 1.39× faster |
| Arguments: empty dtype | 8 × 3, int64 | 287.0 | 206.8 | 1.39× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 4,097 × 9 | 51,766.7 | 37,266.7 | 1.39× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 78,533.3 | 56,533.3 | 1.39× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 11,266.7 | 8,109.5 | 1.39× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 6,116.7 | 4,400.0 | 1.39× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,362.5 | 3,137.5 | 1.39× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 8,150.0 | 5,850.0 | 1.39× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 78,833.4 | 56,433.3 | 1.40× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 92,366.7 | 66,033.3 | 1.40× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,867.2 | 1,334.7 | 1.40× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 4,097 × 9 | 52,300.0 | 37,333.3 | 1.40× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 79,200.0 | 56,500.0 | 1.40× faster |
| Output reuse: nanmax along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 32,966.5 | 23,510.0 | 1.40× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 4,097 × 9 | 52,333.3 | 37,266.7 | 1.40× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 86,666.7 | 61,700.0 | 1.40× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 65,933.4 | 46,933.3 | 1.40× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 512 × 3 × 9 | 21,214.3 | 15,100.0 | 1.40× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 87,266.7 | 62,066.7 | 1.41× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 6,619.0 | 4,704.8 | 1.41× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 11,833.3 | 8,409.5 | 1.41× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 11,857.1 | 8,419.1 | 1.41× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,241.7 | 1,591.7 | 1.41× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 28,050.0 | 19,912.5 | 1.41× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 803,300.0 | 569,700.0 | 1.41× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 171,833.3 | 121,833.4 | 1.41× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 6,276.2 | 4,447.6 | 1.41× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 4,097 × 3 × 9 | 156,666.7 | 110,966.7 | 1.41× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,500.0 | 10,263.6 | 1.41× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,200.0 | 2,258.3 | 1.42× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,527.3 | 10,227.3 | 1.42× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,700.0 | 1,900.0 | 1.42× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 16,991.0 | 11,953.8 | 1.42× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 65,200.0 | 45,833.3 | 1.42× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,518.2 | 2,472.7 | 1.42× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 **Below 2.0×** | 576 × 3 | 7,726.3 | 5,428.1 | 1.42× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 18,831.0 | 13,223.0 | 1.42× faster |
| logical and: int64 / float scalar | 10,000 elements | 16,994.3 | 11,930.0 | 1.42× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 4,584.6 | 3,216.9 | 1.43× faster |
| argsort | 64 × 64, bool, strided axis 0 | 30,682.5 | 21,527.5 | 1.43× faster |
| Arguments: ravel multi index modes | 8 elements | 1,183.5 | 829.0 | 1.43× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 6,366.7 | 4,457.1 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 28,662.5 | 20,062.5 | 1.43× faster |
| Output reuse: nanmin along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 32,907.5 | 23,027.5 | 1.43× faster |
| arange: integer step float dtype | 576 elements | 692.3 | 484.2 | 1.43× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 13,184.5 | 9,212.5 | 1.43× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 167,666.7 | 117,066.7 | 1.43× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 76,166.7 | 53,100.0 | 1.43× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 28,537.5 | 19,887.5 | 1.43× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 512 × 3 × 9 | 21,157.1 | 14,728.6 | 1.44× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 8,000.0 | 5,566.7 | 1.44× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 18,651.5 | 12,976.5 | 1.44× faster |
| float64 | scalar 3 | 138.7 | 96.5 | 1.44× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 50,533.3 | 35,133.3 | 1.44× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 12,271.4 | 8,528.6 | 1.44× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,528.6 | 1,757.1 | 1.44× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 6,395.2 | 4,442.9 | 1.44× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 512 × 9 | 8,309.5 | 5,771.4 | 1.44× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 28,800.0 | 19,987.5 | 1.44× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 75,433.3 | 52,333.3 | 1.44× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 154,233.3 | 106,966.7 | 1.44× faster |
| float64 | scalar 1,024 | 140.2 | 97.3 | 1.44× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 21,757.2 | 15,085.7 | 1.44× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 11,814.3 | 8,181.0 | 1.44× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 2,600.0 | 1,800.0 | 1.44× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 520.0 | 360.0 | 1.44× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 154,300.0 | 106,566.7 | 1.45× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 51,666.7 | 35,666.7 | 1.45× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 11,919.0 | 8,223.8 | 1.45× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 152,100.0 | 104,933.3 | 1.45× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 64,433.3 | 44,433.3 | 1.45× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 152,566.7 | 105,133.3 | 1.45× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 62,100.0 | 42,766.7 | 1.45× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 18,823.5 | 12,915.0 | 1.46× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 51,800.0 | 35,533.3 | 1.46× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 12,504.8 | 8,576.2 | 1.46× faster |
| floor | 1,024 elements | 705.5 | 483.8 | 1.46× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 52,400.0 | 35,900.0 | 1.46× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 76,600.0 | 52,466.7 | 1.46× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 69,133.4 | 47,333.3 | 1.46× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 8,185.7 | 5,595.2 | 1.46× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 8,395.2 | 5,738.1 | 1.46× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 6,500.0 | 4,438.1 | 1.46× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 8,352.4 | 5,700.0 | 1.47× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 77,233.3 | 52,666.7 | 1.47× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 11,938.1 | 8,138.1 | 1.47× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 8,304.8 | 5,657.1 | 1.47× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 11,885.7 | 8,095.2 | 1.47× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 8,295.2 | 5,642.9 | 1.47× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 4,863.1 | 3,307.7 | 1.47× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 1,700.0 | 1.47× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 21,185.7 | 14,400.0 | 1.47× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 52,300.0 | 35,500.0 | 1.47× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 78,300.0 | 53,133.3 | 1.47× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 21,242.9 | 14,414.3 | 1.47× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,233.3 | 2,191.7 | 1.48× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 80,066.7 | 54,266.7 | 1.48× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 15,309.1 | 10,372.7 | 1.48× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 4,715.4 | 3,192.3 | 1.48× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 4,813.8 | 3,258.5 | 1.48× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 51,233.3 | 34,666.7 | 1.48× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 27,650.0 | 18,700.0 | 1.48× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 8,400.0 | 5,681.0 | 1.48× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 153,200.0 | 103,600.0 | 1.48× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 400,620.0 | 270,880.0 | 1.48× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 21,742.9 | 14,685.7 | 1.48× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 4,743.1 | 3,201.5 | 1.48× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 27,725.0 | 18,712.5 | 1.48× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 8,304.8 | 5,600.0 | 1.48× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 413,333.3 | 278,600.0 | 1.48× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 152,700.0 | 102,900.0 | 1.48× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 12,166.5 | 8,196.0 | 1.48× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 6,583.3 | 4,433.3 | 1.48× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 15,390.9 | 10,363.6 | 1.49× faster |
| sqrt | 1,024 elements | 1,146.7 | 771.3 | 1.49× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 21,071.4 | 14,171.4 | 1.49× faster |
| Output reuse: logical or **Below 2.0×** | 99 × 331, float64, column-major input and output | 27,806.7 | 18,686.7 | 1.49× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 27,737.5 | 18,637.5 | 1.49× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 8,481.0 | 5,695.2 | 1.49× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 12,284.0 | 8,242.0 | 1.49× faster |
| add | 3 elements | 414.8 | 278.2 | 1.49× faster |
| ceil | 1,024 elements | 716.7 | 480.2 | 1.49× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 21,557.1 | 14,442.9 | 1.49× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 11,257.1 | 7,533.3 | 1.49× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 28,061.0 | 18,768.3 | 1.50× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 11,271.4 | 7,533.3 | 1.50× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 6,528.6 | 4,357.1 | 1.50× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 512 × 3 × 9 | 22,142.8 | 14,771.4 | 1.50× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 11,033.3 | 7,357.1 | 1.50× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 84,633.3 | 56,400.0 | 1.50× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 **Below 2.0×** | 576 × 3 | 8,142.1 | 5,421.1 | 1.50× faster |
| Output reuse: logical or **Below 2.0×** | 128 × 256, float64, column-major input and output | 26,941.7 | 17,927.8 | 1.50× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 117,833.3 | 78,400.0 | 1.50× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 555.7 | 369.5 | 1.50× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 119,700.0 | 79,400.0 | 1.51× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 4,986.2 | 3,301.5 | 1.51× faster |
| Column-major output: logical or | 99 × 331, float64, transposed | 30,026.7 | 19,868.3 | 1.51× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 21,785.7 | 14,414.3 | 1.51× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 11,919.0 | 7,881.0 | 1.51× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 8,628.6 | 5,704.8 | 1.51× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 11,971.4 | 7,914.3 | 1.51× faster |
| Output reuse: logical not **Below 2.0×** | 128 × 256, float64, column-major input and output | 20,955.7 | 13,836.4 | 1.51× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 63,333.3 | 41,800.0 | 1.52× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 80,500.0 | 53,100.0 | 1.52× faster |
| Output reuse: logical not **Below 2.0×** | 99 × 331, float64, column-major input and output | 21,122.0 | 13,886.7 | 1.52× faster |
| Arguments: empty dtype | 512 × 3, int64 | 350.0 | 230.0 | 1.52× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 62,900.0 | 41,333.3 | 1.52× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 45,293.0 | 29,731.0 | 1.52× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 45,689.0 | 29,974.0 | 1.52× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 512.2 | 335.3 | 1.53× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 4,893.8 | 3,201.5 | 1.53× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 52,633.3 | 34,400.0 | 1.53× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 3,411.0 | 2,227.5 | 1.53× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,252.1 | 2,123.6 | 1.53× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 4,921.5 | 3,212.3 | 1.53× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 8,500.0 | 5,538.1 | 1.53× faster |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 447.7 | 291.5 | 1.54× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,624.0 | 1,708.2 | 1.54× faster |
| Array method: ravel | 1,024 elements | 152.2 | 99.1 | 1.54× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,910.0 | 2,542.5 | 1.54× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 608.2 | 395.0 | 1.54× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 41,720.0 | 27,080.0 | 1.54× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 21,728.6 | 14,100.0 | 1.54× faster |
| Column-major output: logical not | 99 × 331, float64, transposed | 21,457.6 | 13,919.3 | 1.54× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 54,233.3 | 35,166.7 | 1.54× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 6,785.7 | 4,400.0 | 1.54× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 8,233.3 | 5,338.1 | 1.54× faster |
| Array method: ravel | 3 elements | 152.7 | 99.0 | 1.54× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,772.7 | 2,445.5 | 1.54× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 82,400.0 | 53,366.6 | 1.54× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 6,809.5 | 4,404.8 | 1.55× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 22,303.9 | 14,426.3 | 1.55× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 477,460.0 | 308,720.0 | 1.55× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 80,733.3 | 52,200.0 | 1.55× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 81,266.7 | 52,533.3 | 1.55× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 64,100.0 | 41,433.3 | 1.55× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 8,457.1 | 5,457.1 | 1.55× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 21,742.9 | 14,028.6 | 1.55× faster |
| multiply | 3 elements | 420.7 | 271.3 | 1.55× faster |
| sqrt out **Below 2.0×** | 512 elements | 760.0 | 490.0 | 1.55× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 16,118.2 | 10,381.8 | 1.55× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 8,333.3 | 5,366.7 | 1.55× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 595.5 | 383.5 | 1.55× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 7,744.5 | 4,985.5 | 1.55× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 53,100.0 | 34,166.7 | 1.55× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 15,790.8 | 10,127.0 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 4,949.2 | 3,169.2 | 1.56× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 1,600.0 | 1.56× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 124,033.3 | 79,333.3 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 5,056.9 | 3,233.8 | 1.56× faster |
| Output reuse: assign int to bool **Below 2.0×** | 576 elements | 495.7 | 317.0 | 1.56× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,787.0 | 2,413.0 | 1.57× faster |
| subtract | 3 elements | 422.3 | 268.8 | 1.57× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 11,790.5 | 7,490.5 | 1.57× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 16,218.2 | 10,300.0 | 1.57× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 4,713.8 | 2,992.3 | 1.58× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 4,712.3 | 2,990.8 | 1.58× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 28,300.0 | 17,925.0 | 1.58× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 49,378.0 | 31,258.0 | 1.58× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 569.0 | 359.7 | 1.58× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 614.3 | 388.3 | 1.58× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 28,600.0 | 18,050.0 | 1.58× faster |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 199,655.0 | 125,909.8 | 1.59× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 5,030.8 | 3,172.3 | 1.59× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 79,400.0 | 50,066.7 | 1.59× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 28,687.5 | 18,075.0 | 1.59× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 505.3 | 318.2 | 1.59× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 5,087.7 | 3,200.0 | 1.59× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 22,636.4 | 14,227.3 | 1.59× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 5,146.2 | 3,230.8 | 1.59× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 15,818.2 | 9,927.3 | 1.59× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 13,481.8 | 8,454.5 | 1.59× faster |
| iterable | 1,024 elements | 122.0 | 76.5 | 1.59× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 80,966.7 | 50,766.7 | 1.59× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 43,180.0 | 27,060.0 | 1.60× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 8,366.7 | 5,242.9 | 1.60× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 125,533.4 | 78,566.7 | 1.60× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 8,385.7 | 5,247.6 | 1.60× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 125,833.4 | 78,733.4 | 1.60× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 8,487.5 | 5,300.0 | 1.60× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 507.5 | 316.8 | 1.60× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 2,250.0 | 1,400.0 | 1.61× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 29,487.5 | 18,337.5 | 1.61× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 16,917.0 | 10,517.5 | 1.61× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 370.0 | 230.0 | 1.61× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 4,724.6 | 2,935.4 | 1.61× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 81,900.0 | 50,866.7 | 1.61× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 54,600.0 | 33,900.0 | 1.61× faster |
| absolute | 1,024 elements | 700.1 | 434.7 | 1.61× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 13,763.6 | 8,536.4 | 1.61× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,518.2 | 9,000.0 | 1.61× faster |
| abs | 1,024 elements | 703.4 | 435.5 | 1.62× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 16,072.7 | 9,945.5 | 1.62× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 9,203.5 | 5,693.0 | 1.62× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 8,314.3 | 5,142.9 | 1.62× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 12,911.0 | 7,983.0 | 1.62× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,971.5 | 1,218.7 | 1.62× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 29,300.0 | 18,087.5 | 1.62× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 127,333.3 | 78,466.7 | 1.62× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 19,318.2 | 11,900.0 | 1.62× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 16,325.0 | 10,037.5 | 1.63× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,763.6 | 9,072.7 | 1.63× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 22,681.8 | 13,936.4 | 1.63× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 24,642.5 | 15,139.5 | 1.63× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 28,675.0 | 17,612.5 | 1.63× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 12,875.5 | 7,907.0 | 1.63× faster |
| minimum | 1,024 elements | 785.5 | 482.4 | 1.63× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 24,723.5 | 15,182.0 | 1.63× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 15,900.0 | 9,750.0 | 1.63× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 11,938.1 | 7,309.5 | 1.63× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 359.5 | 219.8 | 1.64× faster |
| iterable | 3 elements | 124.8 | 76.0 | 1.64× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 10,460.0 | 6,372.0 | 1.64× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 3,668.7 | 2,234.8 | 1.64× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 8,881.0 | 5,409.5 | 1.64× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 17,862.5 | 10,875.0 | 1.64× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 12,242.9 | 7,452.4 | 1.64× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 19,062.5 | 11,600.0 | 1.64× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 16,500.0 | 10,037.5 | 1.64× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 9,526.5 | 5,787.5 | 1.65× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 14,954.5 | 9,081.8 | 1.65× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 8,142.0 | 4,943.0 | 1.65× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 17,875.0 | 10,850.0 | 1.65× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 515.8 | 312.8 | 1.65× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 471.8 | 285.7 | 1.65× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 23,254.5 | 14,072.7 | 1.65× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 23,245.5 | 14,063.6 | 1.65× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 9,434.0 | 5,705.0 | 1.65× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 8,861.9 | 5,342.9 | 1.66× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 464.3 | 279.8 | 1.66× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 836,120.0 | 503,600.0 | 1.66× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 15,336.4 | 9,236.4 | 1.66× faster |
| arange: bool | 1 elements | 273.5 | 164.5 | 1.66× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 476,381.0 | 286,500.5 | 1.66× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 1,170.7 | 704.0 | 1.66× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 502.8 | 301.7 | 1.67× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 9,623.0 | 5,775.5 | 1.67× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 15,100.0 | 9,050.0 | 1.67× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 1,424.0 | 852.3 | 1.67× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 4,040.4 | 2,417.5 | 1.67× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 501.5 | 300.0 | 1.67× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 17,375.0 | 10,387.5 | 1.67× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 9,375.0 | 5,600.0 | 1.67× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 5,020.0 | 2,990.8 | 1.68× faster |
| trunc | 1,024 elements | 733.2 | 436.3 | 1.68× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 555.0 | 330.0 | 1.68× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 73,400.0 | 43,633.3 | 1.68× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 20,372.7 | 12,109.1 | 1.68× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 15,350.0 | 9,112.5 | 1.68× faster |
| Output reuse: logical and **Below 2.0×** | 128 × 256, float64, column-major input and output | 30,973.9 | 18,386.8 | 1.68× faster |
| arange: integer step | 576 elements | 680.2 | 403.5 | 1.69× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 536.0 | 317.7 | 1.69× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 12,927.3 | 7,654.5 | 1.69× faster |
| minimum | 512 × 1, float64 | 732.3 | 433.3 | 1.69× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, float64, column-major input and output | 537.3 | 317.8 | 1.69× faster |
| Array method: max | 1,024 elements | 902.6 | 533.2 | 1.69× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 19,112.5 | 11,287.5 | 1.69× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,478.0 | 2,053.2 | 1.69× faster |
| Column-major output: subtract | 99 × 331, float64, transposed | 12,130.3 | 7,161.0 | 1.69× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 487.2 | 287.5 | 1.69× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 17,075.0 | 10,075.0 | 1.69× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 72,566.7 | 42,800.0 | 1.70× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,328.6 | 1,371.4 | 1.70× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 9,725.0 | 5,725.0 | 1.70× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 8,604.8 | 5,061.9 | 1.70× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| Output reuse: logical and **Below 2.0×** | 99 × 331, float64, column-major input and output | 32,325.1 | 19,011.8 | 1.70× faster |
| zeros | 3 elements | 197.6 | 116.2 | 1.70× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 20,345.5 | 11,954.5 | 1.70× faster |
| empty | 3 elements | 185.2 | 108.7 | 1.70× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 4,276.2 | 2,510.3 | 1.70× faster |
| maximum | 1,024 elements | 806.3 | 472.7 | 1.71× faster |
| arange: bool | 2 elements | 279.3 | 163.5 | 1.71× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 4,986.2 | 2,916.9 | 1.71× faster |
| Output reuse: multiply **Below 2.0×** | 15 × 9, float64, column-major input and output | 538.5 | 315.0 | 1.71× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,259,800.0 | 736,420.0 | 1.71× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 490.0 | 285.7 | 1.71× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 4,443.9 | 2,591.2 | 1.71× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 12,447.6 | 7,257.1 | 1.72× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 20,527.3 | 11,954.6 | 1.72× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,433.3 | 1,414.3 | 1.72× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 42,750.0 | 24,812.5 | 1.72× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 42,737.5 | 24,800.0 | 1.72× faster |
| Arguments: full array fill | 8 × 3, float64 | 843.8 | 489.5 | 1.72× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 9,323.8 | 5,404.8 | 1.73× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 12,609.5 | 7,300.0 | 1.73× faster |
| Output reuse: floor **Below 2.0×** | 15 × 9, float64, column-major input and output | 459.5 | 266.0 | 1.73× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 20,863.6 | 12,063.6 | 1.73× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 8,500.0 | 4,914.3 | 1.73× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 20,836.4 | 12,027.3 | 1.73× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 4,958.5 | 2,861.5 | 1.73× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 559.3 | 322.5 | 1.73× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 27,683.0 | 15,945.0 | 1.74× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 497.5 | 286.5 | 1.74× faster |
| divide | 1,024 elements | 989.4 | 569.1 | 1.74× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 73,666.7 | 42,366.6 | 1.74× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 496.0 | 285.2 | 1.74× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 16,137.5 | 9,275.0 | 1.74× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 495.7 | 284.7 | 1.74× faster |
| fmin | 1,024 elements | 951.2 | 545.0 | 1.75× faster |
| arange: fractional step | 576 elements | 782.2 | 448.0 | 1.75× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 13,602.5 | 7,789.5 | 1.75× faster |
| Output reuse: subtract **Below 2.0×** | 15 × 9, float64, column-major input and output | 537.3 | 307.5 | 1.75× faster |
| nvarray | 3 elements | 187.3 | 107.2 | 1.75× faster |
| true divide | 1,024 elements | 995.2 | 569.1 | 1.75× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 13,863.6 | 7,927.3 | 1.75× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 8,881.0 | 5,071.4 | 1.75× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 17,164.5 | 9,791.0 | 1.75× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 8,775.0 | 5,000.0 | 1.75× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 24,590.9 | 13,990.9 | 1.76× faster |
| arange: descending float | 576 elements | 806.0 | 458.2 | 1.76× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 12,447.6 | 7,076.2 | 1.76× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 487.5 | 277.0 | 1.76× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 24,809.1 | 14,090.9 | 1.76× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 13,480.0 | 7,649.5 | 1.76× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 579.5 | 328.5 | 1.76× faster |
| fmax | 1,024 elements | 961.5 | 544.5 | 1.77× faster |
| integer divide | 1,024 elements, int64 | 2,598.6 | 1,469.9 | 1.77× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 648,940.0 | 367,040.0 | 1.77× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 394,570.8 | 222,900.8 | 1.77× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 1,054.5 | 595.5 | 1.77× faster |
| integer true divide | 1,024 elements, int64 | 2,604.3 | 1,469.1 | 1.77× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 396,839.5 | 223,673.2 | 1.77× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 29,840.5 | 16,791.5 | 1.78× faster |
| integer abs | 1,024 elements, int64 | 1,068.1 | 600.9 | 1.78× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 13,218.0 | 7,432.5 | 1.78× faster |
| fmin.different | 1,024 elements | 901.2 | 506.8 | 1.78× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 652.5 | 366.0 | 1.78× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 12,527.3 | 7,009.1 | 1.79× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 78,966.6 | 44,133.3 | 1.79× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 886,000.0 | 495,060.0 | 1.79× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 169,100.0 | 94,466.7 | 1.79× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 13,143.0 | 7,340.0 | 1.79× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 80,533.3 | 44,933.3 | 1.79× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 6,415.4 | 3,579.2 | 1.79× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 144,066.7 | 80,366.7 | 1.79× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 576,300.0 | 320,840.0 | 1.80× faster |
| floor divide | 3 elements | 468.1 | 260.6 | 1.80× faster |
| Output reuse: negative **Below 2.0×** | 15 × 9, float64, column-major input and output | 448.2 | 249.3 | 1.80× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 3,493.3 | 1,941.5 | 1.80× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 13,025.2 | 7,236.1 | 1.80× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 78,933.3 | 43,833.3 | 1.80× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 568.5 | 315.2 | 1.80× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 171,866.7 | 95,166.7 | 1.81× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 12,563.6 | 6,954.5 | 1.81× faster |
| integer absolute | 1,024 elements, int64 | 1,076.8 | 594.3 | 1.81× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 29,000.0 | 16,000.0 | 1.81× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 169,666.6 | 93,600.0 | 1.81× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 576 elements | 502.5 | 277.0 | 1.81× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 485,830.5 | 267,802.7 | 1.81× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 13,145.5 | 7,245.5 | 1.81× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 11,045.5 | 6,081.8 | 1.82× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 78,400.0 | 43,133.3 | 1.82× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 79,733.3 | 43,866.7 | 1.82× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 896,980.0 | 493,200.0 | 1.82× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,040.0 | 1,670.0 | 1.82× faster |
| interp.periodic | 1,024 elements | 51,914.0 | 28,505.5 | 1.82× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 398,476.8 | 218,751.5 | 1.82× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 28,062.5 | 15,400.0 | 1.82× faster |
| isfinite | 1,024 elements | 775.3 | 425.3 | 1.82× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,556.6 | 1,950.8 | 1.82× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 11,964.3 | 6,562.3 | 1.82× faster |
| Output reuse: logical not **Below 2.0×** | 15 × 9, float64, column-major input and output | 548.3 | 300.5 | 1.82× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,674,040.0 | 2,013,280.0 | 1.82× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 11,336.4 | 6,209.1 | 1.83× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 73,633.3 | 40,300.0 | 1.83× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 146,066.7 | 79,833.3 | 1.83× faster |
| Output reuse: absolute **Below 2.0×** | 15 × 9, float64, column-major input and output | 501.3 | 273.5 | 1.83× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 10,910.0 | 5,948.5 | 1.83× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 13,027.3 | 7,100.0 | 1.83× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 5,347.7 | 2,913.8 | 1.84× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 12,837.5 | 6,987.5 | 1.84× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 39,591.5 | 21,544.5 | 1.84× faster |
| 3D vector addition | pre-existing rows | 455.9 | 247.8 | 1.84× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 582.5 | 316.0 | 1.84× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 155,233.4 | 84,200.0 | 1.84× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 145,466.6 | 78,866.7 | 1.84× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 3,980.7 | 2,157.9 | 1.84× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 28,800.0 | 15,600.0 | 1.85× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 146,166.7 | 79,166.7 | 1.85× faster |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 4,343.0 | 2,351.2 | 1.85× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 446,514.0 | 241,678.8 | 1.85× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 14,462.5 | 7,825.5 | 1.85× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 13,700.0 | 7,412.5 | 1.85× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 22,181.2 | 11,990.5 | 1.85× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 14,602.5 | 7,886.5 | 1.85× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,391.7 | 1,291.7 | 1.85× faster |
| Output reuse: divide **Below 2.0×** | 15 × 9, float64, column-major input and output | 563.0 | 303.5 | 1.86× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 413,013.7 | 222,588.2 | 1.86× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 11,919.0 | 6,419.0 | 1.86× faster |
| 2D vector addition | pre-existing rows | 448.9 | 241.6 | 1.86× faster |
| 2D reflected remainder | 48 × 64 int64, reversed, scalar 17 | 23,600.1 | 12,700.0 | 1.86× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 157,600.0 | 84,766.7 | 1.86× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 12,127.3 | 6,518.2 | 1.86× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 11,661.9 | 6,261.9 | 1.86× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,662.6 | 1,429.3 | 1.86× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 4,043.9 | 2,168.4 | 1.86× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 545.7 | 291.5 | 1.87× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 8,903.5 | 4,755.0 | 1.87× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 83,766.7 | 44,733.4 | 1.87× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 175,433.3 | 93,633.3 | 1.87× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 5,446.2 | 2,906.2 | 1.87× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.87× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,065.2 | 567.9 | 1.88× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 524.7 | 279.8 | 1.88× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,864,000.0 | 993,600.0 | 1.88× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 755.5 | 402.5 | 1.88× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 522.0 | 278.0 | 1.88× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 400,340.0 | 213,120.0 | 1.88× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 696,560.0 | 370,440.0 | 1.88× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 5,386.2 | 2,863.1 | 1.88× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 1,672.5 | 889.0 | 1.88× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 490.3 | 260.5 | 1.88× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 4,160.6 | 2,209.8 | 1.88× faster |
| integer mod | 1,024 elements, int64 | 8,115.5 | 4,307.9 | 1.88× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 486.3 | 257.8 | 1.89× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 5,015.4 | 2,656.9 | 1.89× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 11,857.1 | 6,276.2 | 1.89× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 44,343.2 | 23,460.4 | 1.89× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 8,501.5 | 4,496.7 | 1.89× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 4,984.6 | 2,635.4 | 1.89× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 899,520.0 | 475,420.0 | 1.89× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 12,318.2 | 6,509.1 | 1.89× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 27,145.4 | 14,336.4 | 1.89× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 28,687.5 | 15,150.0 | 1.89× faster |
| Column-major output: logical and | 15 × 9, float64, transposed | 632.3 | 333.5 | 1.90× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 **Below 2.0×** | 4,097 elements | 5,933.3 | 3,129.2 | 1.90× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 | 36,625.0 | 19,287.5 | 1.90× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 5,812.5 | 3,058.3 | 1.90× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 822.0 | 432.5 | 1.90× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 27,236.4 | 14,318.2 | 1.90× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 490.0 | 257.5 | 1.90× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 13,899.0 | 7,303.0 | 1.90× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 14,162.5 | 7,437.5 | 1.90× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 11,110.5 | 5,831.0 | 1.91× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 550.7 | 289.0 | 1.91× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 4,916.9 | 2,580.0 | 1.91× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 29,612.5 | 15,537.5 | 1.91× faster |
| empty | 1,024 elements | 231.6 | 121.4 | 1.91× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 27,709.1 | 14,527.3 | 1.91× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 35,887.5 | 18,812.5 | 1.91× faster |
| normalize | 1,024 elements | 3,124.0 | 1,636.8 | 1.91× faster |
| sin out **Below 2.0×** | 8 elements | 420.0 | 220.0 | 1.91× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,280.0 | 670.0 | 1.91× faster |
| Output reuse: logical xor **Below 2.0×** | 128 × 256, float64, column-major input and output | 42,243.7 | 22,074.9 | 1.91× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 141,866.7 | 74,133.4 | 1.91× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 304,540.0 | 159,100.0 | 1.91× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 138,600.0 | 72,366.7 | 1.92× faster |
| Output reuse: logical xor **Below 2.0×** | 99 × 331, float64, column-major input and output | 42,144.1 | 21,999.0 | 1.92× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 15,604.4 | 8,144.2 | 1.92× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 | 36,300.0 | 18,937.5 | 1.92× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 **Below 2.0×** | 4,097 elements | 5,791.7 | 3,020.8 | 1.92× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,793.8 | 935.4 | 1.92× faster |
| arcsinh | 3 elements | 519.8 | 271.0 | 1.92× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 428,978.0 | 223,520.0 | 1.92× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 27,654.5 | 14,409.1 | 1.92× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 136,733.3 | 71,233.4 | 1.92× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 **Below 2.0×** | 4,097 elements | 5,879.2 | 3,062.5 | 1.92× faster |
| Output reuse: dot **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 1,113.8 | 580.0 | 1.92× faster |
| 3D vector component-wise multiplication | pre-existing rows | 458.0 | 238.3 | 1.92× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: divide **Below 2.0×** | 99 × 331, float64, column-major input and output | 15,589.2 | 8,105.8 | 1.92× faster |
| size | 3 elements | 233.7 | 121.5 | 1.92× faster |
| Arguments: empty like shape | 8 × 3, float64 | 417.5 | 217.0 | 1.92× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 14,262.5 | 7,412.5 | 1.92× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,250.0 | 4,285.5 | 1.93× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 306,320.0 | 158,820.0 | 1.93× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 590.8 | 306.0 | 1.93× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 518,707.8 | 268,545.3 | 1.93× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 3,110.0 | 1,610.0 | 1.93× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 99,543.5 | 51,510.0 | 1.93× faster |
| nvarray | 1,024 elements | 327.5 | 169.4 | 1.93× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 307,900.0 | 159,200.0 | 1.93× faster |
| Column-major output: less | 16 × 8, float64, transposed | 545.0 | 281.8 | 1.93× faster |
| integer remainder | 1,024 elements, int64 | 8,311.5 | 4,296.6 | 1.93× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 13,858.0 | 7,161.5 | 1.94× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 4,089.5 | 2,111.0 | 1.94× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 1,550.0 | 800.0 | 1.94× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 309,400.0 | 159,580.0 | 1.94× faster |
| Output reuse: subtract **Below 2.0×** | 99 × 331, float64, column-major input and output | 12,809.9 | 6,606.9 | 1.94× faster |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 184,134.8 | 94,960.2 | 1.94× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 35,962.5 | 18,537.5 | 1.94× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 4,305.3 | 2,214.0 | 1.94× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 10,551.1 | 5,426.0 | 1.94× faster |
| size | 1,024 elements | 236.5 | 121.5 | 1.95× faster |
| Array method: min | 1,024 elements | 915.0 | 470.1 | 1.95× faster |
| 2D vector component-wise multiplication | pre-existing rows | 456.8 | 234.7 | 1.95× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 6,887.5 | 3,537.5 | 1.95× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 436,956.3 | 224,349.2 | 1.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 2,000.0 | 1.95× faster |
| Column-major output: divide | 99 × 331, float64, transposed | 15,746.2 | 8,074.6 | 1.95× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,563.6 | 3,363.6 | 1.95× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 188,967.2 | 96,810.5 | 1.95× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 589.1 | 301.6 | 1.95× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 83,985.0 | 42,981.5 | 1.95× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 421,789.7 | 215,607.0 | 1.96× faster |
| subtract | 1,024 elements | 782.8 | 400.0 | 1.96× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 6,729.2 | 3,437.5 | 1.96× faster |
| Column-major output: logical xor | 99 × 331, float64, transposed | 45,308.3 | 23,128.2 | 1.96× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 29,412.5 | 15,000.0 | 1.96× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 15,799.5 | 8,055.6 | 1.96× faster |
| Output reuse: floor divide **Below 2.0×** | 8 × 3, float64 | 960.3 | 489.5 | 1.96× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,372.7 | 1,719.1 | 1.96× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 12,400.0 | 6,319.0 | 1.96× faster |
| 3D vector subtraction | pre-existing rows | 465.8 | 237.3 | 1.96× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 141,900.0 | 72,266.7 | 1.96× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,487.5 | 1,266.7 | 1.96× faster |
| 2D vector subtraction | pre-existing rows | 460.0 | 234.2 | 1.96× faster |
| zeros | 1,024 elements | 421.4 | 214.5 | 1.96× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 | 37,037.5 | 18,850.0 | 1.96× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 561.3 | 285.2 | 1.97× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 11,882.5 | 6,031.5 | 1.97× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 420,961.3 | 213,664.0 | 1.97× faster |
| Column-major output: logical not | 15 × 9, float64, transposed | 569.5 | 288.5 | 1.97× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 12,214.3 | 6,176.2 | 1.98× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 3,318.0 | 1,677.5 | 1.98× faster |
| Column-major output: greater | 15 × 9, float64, transposed | 513.3 | 259.0 | 1.98× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 530,132.0 | 267,463.0 | 1.98× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 459.8 | 231.5 | 1.99× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,845.5 | 3,445.4 | 1.99× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 913,020.0 | 459,020.0 | 1.99× faster |
| 2D reflected remainder | 48 × 64 int64, contiguous, scalar 17 | 24,400.1 | 12,250.0 | 1.99× faster |
| frombuffer.writable | 3 elements | 268.0 | 134.5 | 1.99× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 947,200.0 | 474,580.0 | 2.00× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 7,287.5 | 3,650.0 | 2.00× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 23,327.3 | 11,681.8 | 2.00× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 12,638.1 | 6,323.8 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 800.0 | 2.00× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 800.0 | 2.00× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,420.0 | 710.0 | 2.00× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 544.3 | 272.0 | 2.00× faster |
| Output reuse: isfinite | 512 × 3, float64 | 652.5 | 325.7 | 2.00× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 396,120.7 | 197,365.7 | 2.01× faster |
| Column-major output: greater equal | 15 × 9, float64, transposed | 537.0 | 267.5 | 2.01× faster |
| arctan | 3 elements | 400.5 | 199.5 | 2.01× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,401.6 | 1,693.7 | 2.01× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 566.0 | 281.8 | 2.01× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 10,375.0 | 5,161.0 | 2.01× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,581.0 | 1,283.5 | 2.01× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 13,730.5 | 6,827.0 | 2.01× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,182.0 | 11,517.5 | 2.01× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 27,544.5 | 13,683.5 | 2.01× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,973.7 | 3,464.0 | 2.01× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 7,263.8 | 3,608.0 | 2.01× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,475.4 | 1,725.8 | 2.01× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 31,159.0 | 15,471.0 | 2.01× faster |
| arctan2 | 3 elements | 452.9 | 224.8 | 2.01× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 23,418.2 | 11,618.2 | 2.02× faster |
| isscalar | 1,024 elements | 703.0 | 348.7 | 2.02× faster |
| remainder | 1,024 elements | 14,541.5 | 7,211.3 | 2.02× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 394,421.5 | 195,556.5 | 2.02× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 912.0 | 451.5 | 2.02× faster |
| Column-major output: equal | 15 × 9, float64, transposed | 550.0 | 272.3 | 2.02× faster |
| Column-major output: less equal | 15 × 9, float64, transposed | 504.2 | 249.5 | 2.02× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 13,698.5 | 6,770.5 | 2.02× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 31,364.0 | 15,480.0 | 2.03× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 21,474.0 | 10,589.5 | 2.03× faster |
| log1p | 3 elements | 423.0 | 208.5 | 2.03× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 22,426.0 | 11,051.0 | 2.03× faster |
| mod | 1,024 elements | 14,621.0 | 7,201.0 | 2.03× faster |
| pow | 1,024 elements | 17,518.5 | 8,619.9 | 2.03× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 37,700.0 | 18,550.0 | 2.03× faster |
| Column-major output: logical or | 15 × 9, float64, transposed | 623.5 | 306.8 | 2.03× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 20,293.5 | 9,982.8 | 2.03× faster |
| Column-major output: not equal | 15 × 9, float64, transposed | 553.0 | 272.0 | 2.03× faster |
| frombuffer.writable | 1,024 elements | 273.0 | 134.3 | 2.03× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 550.3 | 270.5 | 2.03× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 546.8 | 268.5 | 2.04× faster |
| sinh | 3 elements | 434.2 | 213.0 | 2.04× faster |
| signbit | 1,024 elements | 723.5 | 354.8 | 2.04× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 2,574.0 | 1,261.8 | 2.04× faster |
| Arguments: transpose axes | 512 × 3, float64 | 510.0 | 250.0 | 2.04× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 544.0 | 266.5 | 2.04× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 7,383.3 | 3,616.7 | 2.04× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 8,180.5 | 4,004.7 | 2.04× faster |
| integer maximum | 1,024 elements, int64 | 787.8 | 385.6 | 2.04× faster |
| Column-major output: multiply | 15 × 9, float64, transposed | 602.2 | 294.5 | 2.04× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,654.2 | 808.3 | 2.05× faster |
| Output reuse: logical or | 15 × 9, float64, column-major input and output | 605.0 | 295.5 | 2.05× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 374.2 | 182.7 | 2.05× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 840.0 | 410.0 | 2.05× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 945,640.0 | 461,320.0 | 2.05× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 2,050.0 | 1,000.0 | 2.05× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 6,375.0 | 3,108.8 | 2.05× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 23,045.5 | 11,236.4 | 2.05× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 917,540.0 | 446,920.0 | 2.05× faster |
| isscalar | 3 elements | 707.5 | 344.5 | 2.05× faster |
| expm1 | 3 elements | 456.0 | 222.0 | 2.05× faster |
| log2 | 3 elements | 434.5 | 211.5 | 2.05× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,465.6 | 1,686.7 | 2.05× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 438,710.0 | 213,424.7 | 2.06× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 499.3 | 242.7 | 2.06× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 72,436.0 | 35,208.5 | 2.06× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 660.2 | 320.7 | 2.06× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 35,937 × 3 | 192,240.0 | 93,320.0 | 2.06× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 606.2 | 294.2 | 2.06× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 23,054.6 | 11,181.8 | 2.06× faster |
| exp | 3 elements | 456.7 | 221.5 | 2.06× faster |
| Output reuse: logical and | 15 × 9, float64, column-major input and output | 644.0 | 312.0 | 2.06× faster |
| Column-major output: add | 15 × 9, float64, transposed | 655.5 | 317.5 | 2.06× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 4,135.1 | 2,001.8 | 2.07× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 35,937 × 3 | 206,800.0 | 100,100.0 | 2.07× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 3,076.9 | 1,489.2 | 2.07× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 13,154.6 | 6,363.6 | 2.07× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 13,100.0 | 6,327.3 | 2.07× faster |
| Column-major output: less | 15 × 9, float64, transposed | 514.5 | 248.5 | 2.07× faster |
| Column-major output: sqrt | 15 × 9, float64, transposed | 732.8 | 353.8 | 2.07× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 5,991.7 | 2,891.7 | 2.07× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,967,520.0 | 949,500.0 | 2.07× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 21,827.3 | 10,527.3 | 2.07× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 72,460.5 | 34,940.0 | 2.07× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 5,962.5 | 2,875.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,877.3 | 1,868.0 | 2.08× faster |
| log | 3 elements | 439.8 | 211.7 | 2.08× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 3,986,780.0 | 1,919,700.0 | 2.08× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 3,382.0 | 1,627.7 | 2.08× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,560.0 | 750.0 | 2.08× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 3,982,480.0 | 1,914,140.0 | 2.08× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 12,900.0 | 6,200.0 | 2.08× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 120,504.0 | 57,876.2 | 2.08× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 22,945.5 | 11,018.2 | 2.08× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 6,008.3 | 2,883.3 | 2.08× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,606.2 | 770.8 | 2.08× faster |
| Column-major output: logical xor | 15 × 9, float64, transposed | 740.5 | 355.0 | 2.09× faster |
| power | 1,024 elements | 17,885.0 | 8,567.4 | 2.09× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 22,418.2 | 10,727.3 | 2.09× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 21,754.6 | 10,409.1 | 2.09× faster |
| arctan2 | 1,024 elements | 13,513.0 | 6,465.1 | 2.09× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 1,100.0 | 2.09× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 4,308.8 | 2,059.6 | 2.09× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 6,062.5 | 2,895.8 | 2.09× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,833.5 | 3,738.7 | 2.10× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 7,581.8 | 3,618.2 | 2.10× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 22,118.2 | 10,554.6 | 2.10× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 13,245.4 | 6,309.1 | 2.10× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 5,452.3 | 2,596.9 | 2.10× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,441.4 | 1,637.5 | 2.10× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 4,314.0 | 2,052.6 | 2.10× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,430.0 | 680.0 | 2.10× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 21,690.9 | 10,309.1 | 2.10× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 126,306.5 | 60,027.5 | 2.10× faster |
| Output reuse: logical xor | 15 × 9, float64, column-major input and output | 714.5 | 339.5 | 2.10× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 593.5 | 282.0 | 2.10× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,450.8 | 2,114.5 | 2.10× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 14,300.0 | 6,787.5 | 2.11× faster |
| arcsin | 3 elements | 474.8 | 225.0 | 2.11× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 2,857,940.0 | 1,352,040.0 | 2.11× faster |
| integer floor divide | 3 elements, int64 | 441.0 | 208.5 | 2.11× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 594.7 | 281.0 | 2.12× faster |
| Output reuse: Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 25,114.5 | 11,854.0 | 2.12× faster |
| matmul | 1,024 elements | 1,005.5 | 474.4 | 2.12× faster |
| Column-major output: add | 16 × 8, float64, transposed | 594.5 | 280.5 | 2.12× faster |
| Output reuse: isinf | 512 × 3, float64 | 678.2 | 320.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,527.7 | 719.9 | 2.12× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 2,916.9 | 1,373.8 | 2.12× faster |
| log10 | 3 elements | 447.5 | 210.7 | 2.12× faster |
| Arguments: repeat counts | 8 × 3, float64 | 1,092.5 | 514.5 | 2.12× faster |
| multiply | 1,024 elements | 764.1 | 359.7 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 2,400.0 | 2.13× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,708.8 | 1,743.0 | 2.13× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 5,450.8 | 2,556.9 | 2.13× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,527.7 | 714.8 | 2.14× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 7,320.8 | 3,425.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 2,900.0 | 2.14× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 25,807.5 | 12,070.0 | 2.14× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 4,096.5 | 1,915.8 | 2.14× faster |
| Output reuse: sin | 8 × 3, float64 | 456.0 | 213.3 | 2.14× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 7,525.0 | 3,512.5 | 2.14× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| integer remainder | 3 elements, int64 | 438.9 | 204.7 | 2.14× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 3,330.0 | 1,553.0 | 2.14× faster |
| integer mod | 3 elements, int64 | 444.9 | 207.5 | 2.14× faster |
| Output reuse: Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 42,263.0 | 19,704.0 | 2.14× faster |
| Arguments: transpose axes | 8 × 3, float64 | 503.7 | 234.8 | 2.15× faster |
| Output reuse: not equal | 15 × 9, float64, column-major input and output | 549.7 | 256.0 | 2.15× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 7,184.8 | 3,345.0 | 2.15× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,160.2 | 1,936.7 | 2.15× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 7,179.2 | 3,341.7 | 2.15× faster |
| Output reuse: bitwise and | 15 × 9, int64, column-major input and output | 562.0 | 261.5 | 2.15× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 4,403.5 | 2,047.4 | 2.15× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 3,747.8 | 1,742.0 | 2.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,280.8 | 2,453.5 | 2.15× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 7,809.1 | 3,627.3 | 2.15× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 5,633.5 | 2,612.0 | 2.16× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 6,341.7 | 2,937.5 | 2.16× faster |
| Output reuse: add | 15 × 9, int64, column-major input and output | 580.2 | 268.8 | 2.16× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 5,617.5 | 2,600.5 | 2.16× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,471.1 | 1,605.5 | 2.16× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 3,691.5 | 1,705.3 | 2.16× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 505.3 | 233.3 | 2.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 2,400.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 2,400.0 | 2.17× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 3,804.0 | 1,755.2 | 2.17× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 694.0 | 320.0 | 2.17× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 2,381,860.0 | 1,098,260.0 | 2.17× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 23,505.0 | 10,835.0 | 2.17× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 686.0 | 316.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,199.9 | 2,850.0 | 2.18× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 2,850.0 | 2.18× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 7,316.0 | 3,358.5 | 2.18× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,100.0 | 2,800.0 | 2.18× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 4,097 elements | 6,445.8 | 2,958.3 | 2.18× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 4,187.7 | 1,921.1 | 2.18× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 7,687.5 | 3,525.0 | 2.18× faster |
| Arguments: empty like shape | 512 × 3, float64 | 480.0 | 220.0 | 2.18× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,400.0 | 1,100.0 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,297.7 | 2,427.3 | 2.18× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,020,000.0 | 925,140.0 | 2.18× faster |
| Output reuse: invert | 15 × 9, int64, column-major input and output | 533.5 | 244.0 | 2.19× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 572.7 | 261.7 | 2.19× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 5,524.6 | 2,524.6 | 2.19× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 691,862.0 | 316,006.8 | 2.19× faster |
| frombuffer | 3 elements | 294.5 | 134.5 | 2.19× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 4,496.5 | 2,052.6 | 2.19× faster |
| Output reuse: bitwise xor | 15 × 9, int64, column-major input and output | 527.2 | 240.5 | 2.19× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 2,941.5 | 1,341.5 | 2.19× faster |
| sqrt out | 8 elements | 395.0 | 180.0 | 2.19× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,016,520.0 | 918,540.0 | 2.20× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,435.2 | 1,564.5 | 2.20× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 38,964.0 | 17,727.0 | 2.20× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,811.3 | 1,733.6 | 2.20× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 4,097 elements | 6,525.0 | 2,966.7 | 2.20× faster |
| in-place floor divide | 3 elements | 1,099.9 | 500.0 | 2.20× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 39,001.0 | 17,729.5 | 2.20× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 440.0 | 200.0 | 2.20× faster |
| Column-major output: subtract | 15 × 9, float64, transposed | 601.7 | 273.5 | 2.20× faster |
| Output reuse: bitwise or | 15 × 9, int64, column-major input and output | 577.8 | 262.5 | 2.20× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 565.7 | 257.0 | 2.20× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 2,904.6 | 1,318.5 | 2.20× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 2,853,720.0 | 1,294,580.0 | 2.20× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,873.8 | 3,571.7 | 2.20× faster |
| integer minimum | 1,024 elements, int64 | 809.6 | 366.8 | 2.21× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 730.3 | 330.8 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,300.0 | 2,400.0 | 2.21× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 6,704.2 | 3,033.3 | 2.21× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,885.5 | 1,757.4 | 2.21× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 11,271.7 | 5,097.0 | 2.21× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 8,682.5 | 3,924.6 | 2.21× faster |
| frombuffer | 1,024 elements | 283.8 | 128.2 | 2.21× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 13,887.5 | 6,275.0 | 2.21× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,428.9 | 1,546.9 | 2.22× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 573.5 | 258.5 | 2.22× faster |
| cos | 3 elements | 385.5 | 173.7 | 2.22× faster |
| Output reuse: greater equal | 15 × 9, float64, column-major input and output | 571.0 | 257.2 | 2.22× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 5,771.4 | 2,600.0 | 2.22× faster |
| cumprod | 1,024 elements | 5,916.5 | 2,664.7 | 2.22× faster |
| Arguments: isclose atol | 512 × 3, float64 | 21,405.0 | 9,635.0 | 2.22× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 14,000.0 | 6,300.0 | 2.22× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 4,975.4 | 2,238.6 | 2.22× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,574.2 | 2.22× faster |
| Output reuse: add | 1,024 elements, packed float64 | 710.0 | 319.3 | 2.22× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 4,097 × 3 | 12,937.5 | 5,812.5 | 2.23× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 2,967,280.0 | 1,332,240.0 | 2.23× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 712.2 | 319.7 | 2.23× faster |
| Output reuse: equal | 15 × 9, float64, column-major input and output | 570.2 | 256.0 | 2.23× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 531.5 | 238.5 | 2.23× faster |
| Output reuse: degrees | 8 × 3, float64 | 383.5 | 172.0 | 2.23× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 212,362,683.3 | 95,230,250.0 | 2.23× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 3,542.5 | 1,588.5 | 2.23× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 62,466.0 | 28,003.0 | 2.23× faster |
| Column-major output: divide | 15 × 9, float64, transposed | 623.0 | 279.3 | 2.23× faster |
| Output reuse: less equal | 15 × 9, float64, column-major input and output | 571.0 | 255.7 | 2.23× faster |
| square | 3 elements | 435.3 | 194.7 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,877.7 | 1,731.6 | 2.24× faster |
| Output reuse: greater | 15 × 9, float64, column-major input and output | 564.5 | 252.0 | 2.24× faster |
| count nonzero | 16,384 values, packed bool | 836.5 | 373.2 | 2.24× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,480.0 | 660.0 | 2.24× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,887.9 | 1,733.6 | 2.24× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 566.5 | 252.2 | 2.25× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 3,133.8 | 1,395.4 | 2.25× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 62,778.0 | 27,951.0 | 2.25× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 3,235.4 | 1,440.0 | 2.25× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 8,707.0 | 3,871.9 | 2.25× faster |
| where(condition): 1d | 8 elements | 405.0 | 180.0 | 2.25× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,900.0 | 4,399.9 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,005.5 | 1,780.1 | 2.25× faster |
| greater | 1,024 elements | 694.5 | 308.6 | 2.25× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 530.2 | 235.5 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,544.1 | 1,573.4 | 2.25× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,510.0 | 670.0 | 2.25× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 10,653.0 | 4,726.0 | 2.25× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,540.0 | 683.1 | 2.25× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 7,687.7 | 3,408.8 | 2.26× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 7,828.1 | 3,466.7 | 2.26× faster |
| dot | 1,024 elements | 823.4 | 364.1 | 2.26× faster |
| ndim | 3 elements | 196.3 | 86.8 | 2.26× faster |
| floor | 3 elements | 389.1 | 171.9 | 2.26× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,366.0 | 603.1 | 2.26× faster |
| integer operator.power | 3 elements, int64 | 460.8 | 203.4 | 2.27× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 2,946,700.0 | 1,299,380.0 | 2.27× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 11,890.8 | 5,241.8 | 2.27× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 7,856.1 | 3,463.2 | 2.27× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,426,820.0 | 1,509,560.0 | 2.27× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 7,794.7 | 3,433.3 | 2.27× faster |
| empty like | 3 elements | 314.0 | 138.2 | 2.27× faster |
| rint | 1,024 elements | 826.8 | 364.0 | 2.27× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 518.5 | 228.2 | 2.27× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 678.7 | 298.7 | 2.27× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 11,413.2 | 5,022.7 | 2.27× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 10,830.0 | 4,764.0 | 2.27× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,443.0 | 634.8 | 2.27× faster |
| tan | 3 elements | 390.2 | 171.6 | 2.27× faster |
| arccos | 3 elements | 407.9 | 179.3 | 2.27× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,580.9 | 1,573.0 | 2.28× faster |
| Output reuse: less | 15 × 9, float64, column-major input and output | 528.7 | 232.3 | 2.28× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 5,195.2 | 2,281.2 | 2.28× faster |
| integer negative | 1,024 elements, int64 | 687.0 | 301.6 | 2.28× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,250.0 | 4,500.0 | 2.28× faster |
| Output reuse: greater equal | 512 × 3, float64 | 854.8 | 375.2 | 2.28× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,015.7 | 445.7 | 2.28× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 12,056.0 | 5,290.5 | 2.28× faster |
| ndim | 1,024 elements | 197.2 | 86.5 | 2.28× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,735.4 | 760.4 | 2.28× faster |
| Arguments: allclose atol | 512 × 3, float64 | 23,580.0 | 10,320.0 | 2.28× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 700.0 | 2.29× faster |
| where(condition): 2d | 512 × 2 | 6,240.0 | 2,730.0 | 2.29× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,199.9 | 8,399.9 | 2.29× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 10,875.5 | 4,754.0 | 2.29× faster |
| Column-major output: negative | 15 × 9, float64, transposed | 623.5 | 272.5 | 2.29× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 2,428,580.0 | 1,061,140.0 | 2.29× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 1,571.0 | 686.0 | 2.29× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 5,115.8 | 2,233.3 | 2.29× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,837.7 | 3,420.2 | 2.29× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 21,210.0 | 9,255.0 | 2.29× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,603.5 | 1,572.3 | 2.29× faster |
| integer operator.power | 1,024 elements, int64 | 2,233.3 | 974.0 | 2.29× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 14,762.5 | 6,437.5 | 2.29× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 12,401.8 | 5,406.5 | 2.29× faster |
| greater equal | 1,024 elements | 691.8 | 301.5 | 2.29× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 7,868.4 | 3,428.1 | 2.30× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 3,118.5 | 1,358.5 | 2.30× faster |
| sin | 3 elements | 396.5 | 172.7 | 2.30× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 522.5 | 227.5 | 2.30× faster |
| signbit | 3 elements | 416.0 | 181.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 2,000.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,600.0 | 2,000.0 | 2.30× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,526.5 | 1,098.2 | 2.30× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 541.5 | 235.3 | 2.30× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,092.2 | 1,777.7 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,000.0 | 8,250.0 | 2.30× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64, strided output | 12,103.5 | 5,252.2 | 2.30× faster |
| Arguments: sort axis | 8 × 3, float64 | 1,283.0 | 556.3 | 2.31× faster |
| argmax | 1,024 elements | 1,280.0 | 554.7 | 2.31× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,683.3 | 729.2 | 2.31× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 636.8 | 275.8 | 2.31× faster |
| reshape | 1,024 elements | 666.0 | 288.0 | 2.31× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,421,060.0 | 1,479,240.0 | 2.31× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64, strided output | 12,308.5 | 5,316.0 | 2.32× faster |
| Column-major output: floor | 15 × 9, float64, transposed | 625.8 | 270.3 | 2.32× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 625.0 | 269.7 | 2.32× faster |
| Column-major output: absolute | 15 × 9, float64, transposed | 664.5 | 286.5 | 2.32× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 10,780.0 | 4,646.5 | 2.32× faster |
| equal | 1,024 elements | 688.4 | 296.7 | 2.32× faster |
| Column-major output: square | 15 × 9, float64, transposed | 624.3 | 269.0 | 2.32× faster |
| Output reuse: trunc | 8 × 3, float64 | 370.2 | 159.5 | 2.32× faster |
| isinf | 1,024 elements | 777.3 | 334.7 | 2.32× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 595.7 | 256.3 | 2.32× faster |
| 3D vector component-wise division | pre-existing rows | 451.8 | 194.3 | 2.33× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,438,720.0 | 1,477,680.0 | 2.33× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 12,301.5 | 5,285.8 | 2.33× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 7,252.3 | 3,115.7 | 2.33× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,314.8 | 3,142.5 | 2.33× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,446.4 | 620.6 | 2.33× faster |
| Arguments: unravel index order | 8 coordinates, F order | 1,340.5 | 574.8 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,499.9 | 1,500.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,500.0 | 2.33× faster |
| not equal | 1,024 elements | 694.6 | 297.7 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,810.5 | 1,632.8 | 2.33× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,400,240.0 | 1,456,380.0 | 2.33× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,822.5 | 778.5 | 2.34× faster |
| Array method: flatten | 3 elements | 278.7 | 119.0 | 2.34× faster |
| Output reuse: amax | 512 × 3, float64 | 15,910.8 | 6,792.0 | 2.34× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 9,252.0 | 3,943.0 | 2.35× faster |
| Arguments: astype dtype | 8 × 3, float64 | 392.0 | 167.0 | 2.35× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 6,246.1 | 2,658.9 | 2.35× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 6,033.3 | 2,566.7 | 2.35× faster |
| Array method: copy | 3 elements | 278.7 | 118.5 | 2.35× faster |
| Output reuse: square | 8 × 3, float64 | 369.2 | 157.0 | 2.35× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 610.5 | 259.4 | 2.35× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 4,097 × 9 | 38,866.7 | 16,500.0 | 2.36× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 617.7 | 262.3 | 2.36× faster |
| Output reuse: greater | 512 × 3, float64 | 885.3 | 375.8 | 2.36× faster |
| less | 1,024 elements | 694.4 | 294.0 | 2.36× faster |
| logical and | 3 elements | 427.6 | 181.0 | 2.36× faster |
| ceil | 3 elements | 392.6 | 166.2 | 2.36× faster |
| rad2deg | 3 elements | 379.7 | 160.7 | 2.36× faster |
| Output reuse: isnan | 512 × 3, float64 | 624.2 | 264.0 | 2.36× faster |
| floor divide | 1,024 elements | 14,671.0 | 6,204.0 | 2.36× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,550.0 | 1,500.0 | 2.37× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 10,764.2 | 4,543.7 | 2.37× faster |
| Column-major output: square | 16 × 8, float64, transposed | 607.5 | 256.2 | 2.37× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,691.0 | 713.3 | 2.37× faster |
| isnan | 3 elements | 399.0 | 168.3 | 2.37× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,500.0 | 7,799.9 | 2.37× faster |
| less equal | 1,024 elements | 703.4 | 296.5 | 2.37× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 949.9 | 400.0 | 2.37× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 1,218.5 | 512.8 | 2.38× faster |
| isfinite | 3 elements | 440.3 | 185.2 | 2.38× faster |
| Arguments: bincount weights | 512 elements | 1,165.0 | 490.0 | 2.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,459.8 | 1,455.1 | 2.38× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 8,243.9 | 3,466.7 | 2.38× faster |
| where(condition): 2d | 8 × 2 | 690.0 | 290.0 | 2.38× faster |
| integer power | 1,024 elements, int64 | 2,145.8 | 900.5 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,350.0 | 7,699.9 | 2.38× faster |
| Arguments: full like array fill | 8 × 3, float64 | 1,100.8 | 461.8 | 2.38× faster |
| Array method: astype | 1,024 elements | 1,188.7 | 498.6 | 2.38× faster |
| degrees | 3 elements | 380.1 | 159.4 | 2.38× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 9,347.5 | 3,918.0 | 2.39× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,299.9 | 1,800.0 | 2.39× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,715.6 | 718.0 | 2.39× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 12,409.7 | 5,193.2 | 2.39× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 16,762.5 | 7,014.5 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,800.0 | 4,100.0 | 2.39× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 33,983.0 | 14,207.5 | 2.39× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 33,865.5 | 14,157.0 | 2.39× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 8,830.0 | 3,690.0 | 2.39× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 10,788.3 | 4,507.5 | 2.39× faster |
| 2D vector component-wise division | pre-existing rows | 453.5 | 189.5 | 2.39× faster |
| operator.matmul | 1,024 elements | 947.5 | 395.8 | 2.39× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 7,800.0 | 3,254.2 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,158.6 | 1,732.4 | 2.40× faster |
| squared length | 128 values, packed bool | 260.8 | 108.5 | 2.40× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 7,360.0 | 3,062.3 | 2.40× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 7,655.0 | 3,183.9 | 2.40× faster |
| Output reuse: radians | 8 × 3, float64 | 389.5 | 162.0 | 2.40× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,708.5 | 2,373.3 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,300.0 | 7,599.9 | 2.41× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,756.2 | 1,558.6 | 2.41× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,179.5 | 903.0 | 2.41× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 14,000.0 | 5,800.0 | 2.41× faster |
| integer pow | 1,024 elements, int64 | 2,136.8 | 884.7 | 2.42× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,600.0 | 7,699.9 | 2.42× faster |
| hypot | 3 elements | 424.6 | 175.7 | 2.42× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 7,800.0 | 3,225.0 | 2.42× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,384.4 | 572.3 | 2.42× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,119.5 | 1,702.7 | 2.42× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 256,680.0 | 106,040.0 | 2.42× faster |
| Output reuse: amin | 512 × 3, float64 | 15,940.5 | 6,585.0 | 2.42× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 419.9 | 173.3 | 2.42× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 173,427.5 | 71,540.7 | 2.42× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 32,127.7 | 13,251.5 | 2.42× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 3,215.4 | 1,326.2 | 2.42× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 494.7 | 204.0 | 2.43× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,804.7 | 1,568.8 | 2.43× faster |
| Arguments: interp period | 512 elements | 22,610.0 | 9,320.0 | 2.43× faster |
| Arguments: interp boundaries | 512 elements | 3,640.0 | 1,500.0 | 2.43× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 510.0 | 210.0 | 2.43× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,689,920.0 | 1,107,320.0 | 2.43× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 3,015,260.0 | 1,240,880.0 | 2.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 916.0 | 376.8 | 2.43× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,808.6 | 1,977.3 | 2.43× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 11,961.2 | 4,918.2 | 2.43× faster |
| Arguments: argsort axis | 8 × 3, float64 | 1,463.8 | 601.8 | 2.43× faster |
| Output reuse: sign | 512 × 3, float64 | 1,493.0 | 613.8 | 2.43× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 484.2 | 198.8 | 2.44× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,337.9 | 1,780.1 | 2.44× faster |
| Array method: astype | 3 elements | 403.2 | 165.4 | 2.44× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 24,249.8 | 9,946.8 | 2.44× faster |
| deg2rad | 3 elements | 385.8 | 158.2 | 2.44× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,000.0 | 4,100.0 | 2.44× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 646.5 | 264.8 | 2.44× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 11,045.5 | 4,518.2 | 2.44× faster |
| clip | 64 × 64, int64, broadcast array bounds | 12,601.0 | 5,153.2 | 2.45× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 716,494.2 | 292,866.7 | 2.45× faster |
| radians | 3 elements | 379.2 | 155.0 | 2.45× faster |
| isinf | 3 elements | 444.2 | 181.5 | 2.45× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 8,241.7 | 3,366.7 | 2.45× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 3,681.0 | 1,503.3 | 2.45× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,654.0 | 675.2 | 2.45× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 12,286.0 | 5,014.3 | 2.45× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 4,097 × 9 | 35,700.0 | 14,566.7 | 2.45× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 14,100.0 | 5,750.0 | 2.45× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 5,177.2 | 2,110.5 | 2.45× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 8,225.0 | 3,350.0 | 2.46× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,473.4 | 600.0 | 2.46× faster |
| squeeze | 1 × 16 × 64 | 342.2 | 139.2 | 2.46× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 3,050,800.0 | 1,241,200.0 | 2.46× faster |
| Arguments: bincount minlength | 8 elements | 570.2 | 232.0 | 2.46× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 42,752.5 | 17,388.0 | 2.46× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,864.0 | 1,571.5 | 2.46× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,332.8 | 1,761.7 | 2.46× faster |
| flip | 1,024 elements | 440.5 | 179.0 | 2.46× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,897.3 | 1,582.8 | 2.46× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 6,762.5 | 2,745.8 | 2.46× faster |
| Array protocol: unpickle | 3 int64 elements | 3,735.3 | 1,516.5 | 2.46× faster |
| bitwise invert | 3 elements | 381.6 | 154.9 | 2.46× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 11,736.8 | 4,763.0 | 2.46× faster |
| invert | 3 elements | 383.6 | 155.6 | 2.47× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 11,272.7 | 4,572.7 | 2.47× faster |
| Array protocol: pickle | 3 int64 elements | 5,747.2 | 2,330.4 | 2.47× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| logical not | 1,024 elements | 1,177.6 | 476.9 | 2.47× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,700.0 | 2.47× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 6,820.8 | 2,758.3 | 2.47× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 5,275.4 | 2,131.6 | 2.47× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,384.8 | 559.4 | 2.48× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,750.8 | 1,514.8 | 2.48× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,604,600.0 | 2,261,700.0 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,600.0 | 7,099.9 | 2.48× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,540,560.0 | 2,234,900.0 | 2.48× faster |
| around.decimals | 3 elements | 2,843.8 | 1,146.0 | 2.48× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 4,097 elements | 4,470.8 | 1,800.0 | 2.48× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 10,082.5 | 4,058.3 | 2.48× faster |
| logical and: int64 / float scalar | 576 elements | 2,125.8 | 855.5 | 2.48× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 7,838.6 | 3,154.0 | 2.49× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 | 13,237.5 | 5,325.0 | 2.49× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 6,845.8 | 2,750.0 | 2.49× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 10,690.9 | 4,290.9 | 2.49× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 3,423.1 | 1,373.8 | 2.49× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,470.3 | 1,392.2 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,700.0 | 7,099.9 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 956.5 | 383.5 | 2.49× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 498.3 | 199.8 | 2.49× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,456.2 | 1,786.3 | 2.49× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,938.3 | 1,578.5 | 2.49× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,464.5 | 586.7 | 2.50× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,468.7 | 2,591.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,871.1 | 1,549.6 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,376.6 | 550.8 | 2.50× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 1,750.0 | 700.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,500.0 | 600.0 | 2.50× faster |
| in-place multiply | 1,024 elements | 1,500.0 | 600.0 | 2.50× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,578.5 | 630.8 | 2.50× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 7,702.2 | 3,077.8 | 2.50× faster |
| logical or | 1,024 elements | 1,517.8 | 605.4 | 2.51× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 14,300.0 | 5,700.0 | 2.51× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 426,660.0 | 170,000.0 | 2.51× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 6,770.8 | 2,695.8 | 2.51× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,889.5 | 1,546.1 | 2.52× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 2,119.5 | 842.5 | 2.52× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 50,701.5 | 20,148.5 | 2.52× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,434.0 | 569.5 | 2.52× faster |
| column stack | 1,024 elements | 3,277.7 | 1,301.5 | 2.52× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 10,854.5 | 4,309.1 | 2.52× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,153.1 | 1,647.7 | 2.52× faster |
| bitwise not | 3 elements | 385.9 | 153.1 | 2.52× faster |
| Output reuse: add | 512 × 3, float64 | 1,043.3 | 413.7 | 2.52× faster |
| logical and: int64 / float scalar first | 576 elements | 2,117.7 | 839.5 | 2.52× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,246.1 | 1,682.4 | 2.52× faster |
| Output reuse: less equal | 512 × 3, float64 | 846.8 | 335.2 | 2.53× faster |
| unravel index | 3 elements | 960.0 | 380.0 | 2.53× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,635.5 | 1,438.7 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,800.0 | 10,200.0 | 2.53× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 14,687.5 | 5,800.0 | 2.53× faster |
| reshape | 3 elements | 684.5 | 270.3 | 2.53× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,759.0 | 1,482.8 | 2.54× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,481.6 | 584.4 | 2.54× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,033.0 | 407.2 | 2.54× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,000.1 | 10,250.0 | 2.54× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 5,179.2 | 2,041.7 | 2.54× faster |
| integer negative | 3 elements, int64 | 400.0 | 157.6 | 2.54× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 694,279.5 | 273,382.2 | 2.54× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 59,360,933.3 | 23,345,433.3 | 2.54× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,255.5 | 493.8 | 2.54× faster |
| add | 1,024 elements | 773.9 | 304.2 | 2.54× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,030.5 | 798.0 | 2.54× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 9,443.3 | 3,710.4 | 2.55× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 710.5 | 279.0 | 2.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,331.3 | 1,700.0 | 2.55× faster |
| integer less equal | 1,024 elements, int64 | 787.1 | 308.7 | 2.55× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,564.5 | 1,789.8 | 2.55× faster |
| Output reuse: not equal | 512 × 3, float64 | 856.5 | 335.7 | 2.55× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 51,022.0 | 19,998.5 | 2.55× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,679.3 | 1,833.6 | 2.55× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 7,969.6 | 3,122.8 | 2.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,488.7 | 1,366.8 | 2.55× faster |
| interp.unordered | 1,024 elements | 40,738.0 | 15,948.3 | 2.55× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 165,043.8 | 64,606.5 | 2.55× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,343.2 | 2,483.0 | 2.55× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 12,085.3 | 4,729.2 | 2.56× faster |
| Arguments: array dtype | 8 × 3, int64 | 2,507.8 | 981.0 | 2.56× faster |
| Column-major output: bitwise and | 15 × 9, int64, transposed | 674.3 | 263.7 | 2.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,414.5 | 553.1 | 2.56× faster |
| Output reuse: equal | 512 × 3, float64 | 856.0 | 334.5 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,600.0 | 10,000.1 | 2.56× faster |
| integer greater | 1,024 elements, int64 | 790.7 | 308.8 | 2.56× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,019.8 | 398.0 | 2.56× faster |
| Arguments: tobytes order | 8 × 3, float64 | 393.5 | 153.5 | 2.56× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,558.5 | 607.7 | 2.56× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 2,182.5 | 851.0 | 2.56× faster |
| squared length | 1,024 elements | 895.2 | 348.9 | 2.57× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,391.8 | 542.3 | 2.57× faster |
| Arguments: searchsorted right | 512 elements | 1,130.0 | 440.0 | 2.57× faster |
| integer greater equal | 1,024 elements, int64 | 797.5 | 310.3 | 2.57× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 682.8 | 265.6 | 2.57× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 8,038.1 | 3,126.4 | 2.57× faster |
| Arguments: fromiter count | 8 Python integers | 810.5 | 315.0 | 2.57× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 619.0 | 240.5 | 2.57× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 4,408.3 | 1,712.5 | 2.57× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 468,315.5 | 181,848.0 | 2.58× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 6,906.0 | 2,681.3 | 2.58× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,428.9 | 554.7 | 2.58× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 592.5 | 230.0 | 2.58× faster |
| Output reuse: floor | 99 × 331, float64, column-major input and output | 9,463.0 | 3,671.7 | 2.58× faster |
| where(condition): 1d | 512 elements | 1,910.0 | 740.0 | 2.58× faster |
| arange: float stop | 576 elements | 707.2 | 274.0 | 2.58× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,658.2 | 1,803.9 | 2.58× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 43,484.0 | 16,838.3 | 2.58× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,421.9 | 1,712.1 | 2.58× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,612.1 | 1,785.2 | 2.58× faster |
| operator.floordiv | 3 elements | 527.4 | 204.1 | 2.58× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,836,240.0 | 1,096,500.0 | 2.59× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,273.4 | 492.2 | 2.59× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,600.1 | 2,550.0 | 2.59× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 165,798.7 | 64,039.0 | 2.59× faster |
| Output reuse: square | 512 × 3, float64 | 779.8 | 301.0 | 2.59× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 4,097 elements | 4,625.0 | 1,783.3 | 2.59× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 8,076.0 | 3,109.1 | 2.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,274.2 | 1,259.8 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,000.0 | 10,000.1 | 2.60× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,999.9 | 2.60× faster |
| minimum | 3 elements | 433.8 | 166.8 | 2.60× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,962.5 | 1,523.4 | 2.60× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,257.4 | 1,636.7 | 2.60× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,514.1 | 582.0 | 2.60× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 7,145.0 | 2,745.5 | 2.60× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,285.0 | 2,798.0 | 2.60× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,275.4 | 489.8 | 2.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 693.8 | 266.4 | 2.60× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 7,417.0 | 2,847.5 | 2.60× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 12,493.0 | 4,795.5 | 2.61× faster |
| integer less | 1,024 elements, int64 | 787.6 | 302.2 | 2.61× faster |
| Output reuse: logical not | 8 × 3, float64 | 370.0 | 141.8 | 2.61× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,888.5 | 4,551.5 | 2.61× faster |
| integer divmod | 3 elements, int64 | 1,089.4 | 416.9 | 2.61× faster |
| Column-major output: bitwise or | 15 × 9, int64, transposed | 636.2 | 243.5 | 2.61× faster |
| concatenate | 1,024 elements | 1,238.7 | 474.0 | 2.61× faster |
| Output reuse: less | 512 × 3, float64 | 869.7 | 332.7 | 2.61× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,147.5 | 2,351.7 | 2.61× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,100.0 | 9,600.1 | 2.61× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 501,320.0 | 191,740.0 | 2.61× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 3,615,700.0 | 1,382,840.0 | 2.61× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 489.0 | 187.0 | 2.61× faster |
| integer operator.negative | 1,024 elements, int64 | 716.5 | 274.0 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 926.5 | 354.3 | 2.62× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,065.8 | 2,318.8 | 2.62× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 567,556.5 | 216,880.8 | 2.62× faster |
| rint | 3 elements | 440.5 | 168.2 | 2.62× faster |
| round.decimals | 3 elements | 2,926.0 | 1,116.8 | 2.62× faster |
| maximum | 3 elements | 436.5 | 166.5 | 2.62× faster |
| result type | 3 elements | 215.3 | 82.1 | 2.62× faster |
| fromiter | 3 elements | 717.0 | 273.3 | 2.62× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,509.8 | 574.6 | 2.63× faster |
| count nonzero | 3 elements | 283.2 | 107.8 | 2.63× faster |
| empty like | 1,024 elements | 377.5 | 143.5 | 2.63× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,487.9 | 1,325.4 | 2.63× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 696.5 | 264.5 | 2.63× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 49,886.0 | 18,941.0 | 2.63× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,023.8 | 1,525.8 | 2.64× faster |
| Column-major output: bitwise xor | 15 × 9, int64, transposed | 643.0 | 243.8 | 2.64× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 3,620,640.0 | 1,371,620.0 | 2.64× faster |
| bincount | 3 elements | 415.8 | 157.5 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 2,500.0 | 2.64× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 3,066.5 | 1,161.2 | 2.64× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 5,083.3 | 1,925.0 | 2.64× faster |
| Column-major output: add | 15 × 9, int64, transposed | 636.5 | 241.0 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,100.0 | 9,500.1 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,100.0 | 9,500.0 | 2.64× faster |
| copysign | 3 elements | 495.2 | 187.3 | 2.64× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 8,274.7 | 3,128.2 | 2.65× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,177.7 | 1,579.3 | 2.65× faster |
| result type | 1,024 elements | 216.9 | 82.0 | 2.65× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 4,487.5 | 1,695.8 | 2.65× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 568,365.7 | 214,664.0 | 2.65× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 7,566.5 | 2,856.7 | 2.65× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 2,993.0 | 1,130.0 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,200.0 | 9,500.1 | 2.65× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 8,211.7 | 3,095.4 | 2.65× faster |
| atleast 2d | 1,024 elements | 518.0 | 195.3 | 2.65× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,156.3 | 435.5 | 2.65× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,036.7 | 1,897.3 | 2.65× faster |
| Output reuse: equal | 99 × 331, float64, column-major input and output | 8,276.7 | 3,117.5 | 2.65× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 7,210.5 | 2,715.0 | 2.66× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,200.0 | 7,600.1 | 2.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 21,509.0 | 8,083.6 | 2.66× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 7,558.5 | 2,838.5 | 2.66× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 13,823.0 | 5,189.7 | 2.66× faster |
| atleast 2d | 3 elements | 521.5 | 195.8 | 2.66× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,847,700.0 | 692,920.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,999.9 | 1,500.0 | 2.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,191.4 | 1,571.5 | 2.67× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 21,548.4 | 8,078.1 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,493.4 | 559.8 | 2.67× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 692,430.3 | 259,384.3 | 2.67× faster |
| Output reuse: floor | 8 × 3, float64 | 370.5 | 138.8 | 2.67× faster |
| inner | 1,024 elements | 1,177.0 | 440.7 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.8 | 561.7 | 2.67× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 5,137.5 | 1,920.8 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,922.3 | 1,465.6 | 2.68× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 2,786.0 | 1,041.0 | 2.68× faster |
| integer abs | 3 elements, int64 | 385.3 | 143.8 | 2.68× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 3,500.0 | 1,306.2 | 2.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,809.7 | 675.0 | 2.68× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 1,990.0 | 741.5 | 2.68× faster |
| integer operator.remainder | 3 elements, int64 | 478.3 | 178.2 | 2.68× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 2,641.0 | 984.0 | 2.68× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 7,433.7 | 2,769.5 | 2.68× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,099.9 | 1,900.0 | 2.68× faster |
| operator.divmod | 3 elements | 1,291.6 | 480.9 | 2.69× faster |
| atleast 1d | 3 elements | 285.5 | 106.3 | 2.69× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 2,645.0 | 984.0 | 2.69× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,089.5 | 1,519.1 | 2.69× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,139.5 | 423.0 | 2.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,496.5 | 555.5 | 2.69× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,662.9 | 1,730.5 | 2.69× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 1,167,980.0 | 433,380.0 | 2.70× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 7,444.0 | 2,761.5 | 2.70× faster |
| Column-major output: less | 99 × 331, float64, transposed | 8,393.2 | 3,113.5 | 2.70× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,531.6 | 568.0 | 2.70× faster |
| squared distance | 1,024 elements | 1,833.0 | 679.7 | 2.70× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 712.0 | 264.0 | 2.70× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,135.9 | 1,162.5 | 2.70× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 3,672.5 | 1,360.5 | 2.70× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,450.0 | 3,500.0 | 2.70× faster |
| Array method: copy | 1,024 elements | 527.0 | 195.1 | 2.70× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 1,214,300.0 | 449,420.0 | 2.70× faster |
| Output reuse: less equal | 99 × 331, float64, column-major input and output | 8,463.8 | 3,132.3 | 2.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 951.2 | 351.5 | 2.71× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 10,450.0 | 3,860.0 | 2.71× faster |
| Column-major output: add | 16 × 8, int64, transposed | 699.5 | 258.3 | 2.71× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 27,876.5 | 10,291.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,451.2 | 535.5 | 2.71× faster |
| atleast 1d | 1,024 elements | 286.0 | 105.5 | 2.71× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 10,855.5 | 4,003.7 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,317.6 | 485.9 | 2.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,528.1 | 1,300.0 | 2.71× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 6,753.0 | 2,487.0 | 2.72× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 160,208.5 | 58,974.7 | 2.72× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 15,252.3 | 5,613.5 | 2.72× faster |
| shape | 3 elements | 223.0 | 82.0 | 2.72× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,319.5 | 485.2 | 2.72× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 32,436.3 | 11,924.7 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,483.6 | 545.3 | 2.72× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 364,256.0 | 133,844.3 | 2.72× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,069.1 | 760.2 | 2.72× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 159,924.0 | 58,751.7 | 2.72× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 6,759.5 | 2,483.0 | 2.72× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 16,211.5 | 5,955.0 | 2.72× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,499.6 | 550.8 | 2.72× faster |
| integer absolute | 3 elements, int64 | 389.6 | 143.1 | 2.72× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,984.0 | 1,462.9 | 2.72× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 2,839.0 | 1,042.0 | 2.72× faster |
| Column-major output: floor | 99 × 331, float64, transposed | 10,457.3 | 3,835.5 | 2.73× faster |
| Array method: flatten | 1,024 elements | 521.8 | 191.3 | 2.73× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 371,998.0 | 136,291.5 | 2.73× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 467.5 | 171.3 | 2.73× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,497.7 | 548.4 | 2.73× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 1,193,620.0 | 436,880.0 | 2.73× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 634.0 | 232.0 | 2.73× faster |
| concatenate | 3 elements | 756.7 | 276.8 | 2.73× faster |
| Output reuse: greater equal | 99 × 331, float64, column-major input and output | 8,526.3 | 3,116.5 | 2.74× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 21,648.8 | 7,910.2 | 2.74× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 346,672.3 | 126,667.8 | 2.74× faster |
| shape | 1,024 elements | 224.5 | 82.0 | 2.74× faster |
| Output reuse: not equal | 99 × 331, float64, column-major input and output | 8,474.9 | 3,093.9 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 906.8 | 331.0 | 2.74× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,499.2 | 1,642.2 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 870.2 | 317.5 | 2.74× faster |
| diagonal | 1 × 3 | 649.0 | 236.8 | 2.74× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,903.5 | 694.0 | 2.74× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,737.1 | 1,362.5 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 973.0 | 354.5 | 2.74× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,450.0 | 7,450.0 | 2.74× faster |
| isclose | 128 × 128, strided float64, broadcast column | 75,258.5 | 27,415.0 | 2.75× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 5,108.3 | 1,858.3 | 2.75× faster |
| sign | 3 elements | 401.6 | 146.1 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 910.0 | 330.7 | 2.75× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,090.0 | 1,850.0 | 2.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,432.4 | 1,247.3 | 2.75× faster |
| Column-major output: equal | 99 × 331, float64, transposed | 8,479.7 | 3,080.3 | 2.75× faster |
| trunc | 3 elements | 395.3 | 143.5 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,205.9 | 1,527.0 | 2.75× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 450.0 | 163.3 | 2.76× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,850.0 | 2.76× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,479.7 | 536.7 | 2.76× faster |
| diagonal | 32 × 32 | 649.5 | 235.5 | 2.76× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,148.4 | 416.4 | 2.76× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 410,688.5 | 148,867.7 | 2.76× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 944,175.0 | 342,201.5 | 2.76× faster |
| Arguments: eye dtype | 512 × 3, int64 | 1,490.0 | 540.0 | 2.76× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,873.4 | 1,765.6 | 2.76× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,751.2 | 1,358.6 | 2.76× faster |
| Output reuse: sqrt | 8 × 3, float64 | 388.0 | 140.5 | 2.76× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 393,559.0 | 142,411.7 | 2.76× faster |
| Output reuse: greater | 99 × 331, float64, column-major input and output | 8,555.1 | 3,094.5 | 2.76× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 1,700.0 | 2.76× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 5,235.1 | 1,893.0 | 2.77× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,263.5 | 2,625.5 | 2.77× faster |
| isnan | 1,024 elements | 677.5 | 244.8 | 2.77× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 3,575.3 | 1,290.5 | 2.77× faster |
| Column-major output: invert | 15 × 9, int64, transposed | 662.2 | 239.0 | 2.77× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 8,851.7 | 3,194.2 | 2.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,464.1 | 1,250.0 | 2.77× faster |
| Arguments: full dtype | 8 × 3, int64 | 1,119.8 | 404.0 | 2.77× faster |
| allclose | 128 × 128, strided float64, broadcast column | 77,401.2 | 27,923.2 | 2.77× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,206.6 | 435.2 | 2.77× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 7,676.5 | 2,768.3 | 2.77× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 8,905.7 | 3,211.3 | 2.77× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 766.3 | 276.3 | 2.77× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,403.1 | 505.5 | 2.78× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,688.7 | 1,689.1 | 2.78× faster |
| 3D vector absolute value | pre-existing rows | 384.6 | 138.5 | 2.78× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 801,880.0 | 288,640.0 | 2.78× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,403.1 | 504.7 | 2.78× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,448.4 | 1,600.0 | 2.78× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 368,567.5 | 132,353.0 | 2.78× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,374.6 | 1,569.9 | 2.79× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 28,274.5 | 10,141.0 | 2.79× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 412,244.3 | 147,732.8 | 2.79× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,319.1 | 472.7 | 2.79× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 1,397.7 | 500.8 | 2.79× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,484.8 | 1,606.2 | 2.79× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,843.0 | 1,734.4 | 2.79× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 1,076.2 | 385.2 | 2.79× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 10,462.6 | 3,742.1 | 2.80× faster |
| sqrt | 3 elements | 383.3 | 137.0 | 2.80× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 971.5 | 347.3 | 2.80× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 656.5 | 234.5 | 2.80× faster |
| logical xor | 1,024 elements | 2,070.8 | 739.5 | 2.80× faster |
| Output reuse: less | 99 × 331, float64, column-major input and output | 8,744.9 | 3,119.1 | 2.80× faster |
| absolute | 3 elements | 396.3 | 141.3 | 2.80× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 3,426.6 | 1,221.9 | 2.80× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,050.0 | 1,800.0 | 2.81× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,050.0 | 1,800.0 | 2.81× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 4,849.1 | 1,728.1 | 2.81× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 38,900.0 | 13,862.5 | 2.81× faster |
| Output reuse: rint | 8 × 3, float64 | 370.5 | 132.0 | 2.81× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 177,735.8 | 63,306.8 | 2.81× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 1,202,880.0 | 428,340.0 | 2.81× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 3,865.8 | 1,376.5 | 2.81× faster |
| Output reuse: sign | 8 × 3, float64 | 377.7 | 134.5 | 2.81× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 38,837.5 | 13,825.0 | 2.81× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 11,800.0 | 4,200.0 | 2.81× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,491.5 | 530.0 | 2.81× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,792.2 | 1,702.7 | 2.81× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,346.4 | 478.4 | 2.81× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 4,800.0 | 1,705.3 | 2.81× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,195.3 | 424.6 | 2.82× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 967.3 | 343.5 | 2.82× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 13,210.0 | 4,690.0 | 2.82× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 3,240.0 | 1,149.8 | 2.82× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 35,825.0 | 12,712.5 | 2.82× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 39,287.5 | 13,937.5 | 2.82× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,230.5 | 436.3 | 2.82× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 7,297.7 | 2,586.2 | 2.82× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 1,096.1 | 388.3 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,427.3 | 1,212.9 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,457.4 | 515.6 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,338.3 | 473.4 | 2.83× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 4,845.6 | 1,714.0 | 2.83× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,392.5 | 846.3 | 2.83× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 8,909.0 | 3,151.2 | 2.83× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,607.5 | 568.3 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,423.4 | 1,210.2 | 2.83× faster |
| true divide | 3 elements | 410.8 | 145.2 | 2.83× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 763,055.5 | 269,499.2 | 2.83× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 2,426.7 | 856.7 | 2.83× faster |
| transpose | 1 × 3 | 409.7 | 144.5 | 2.84× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,705.1 | 600.8 | 2.84× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,519.1 | 535.2 | 2.84× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 39,387.5 | 13,875.0 | 2.84× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 761,272.8 | 268,167.2 | 2.84× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 34,500.0 | 12,150.0 | 2.84× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 4,912.3 | 1,729.8 | 2.84× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,399.9 | 1,900.0 | 2.84× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 8,960.4 | 3,152.3 | 2.84× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 177,078.7 | 62,280.3 | 2.84× faster |
| divide | 3 elements | 407.0 | 143.1 | 2.84× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 969.5 | 340.7 | 2.85× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 1,426.2 | 501.2 | 2.85× faster |
| logical xor | 3 elements | 420.7 | 147.8 | 2.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,650.0 | 6,900.1 | 2.85× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,988,900.0 | 1,399,640.0 | 2.85× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 171,767.5 | 60,249.3 | 2.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,400.0 | 6,800.1 | 2.85× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 718.0 | 251.6 | 2.85× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 7,684.8 | 2,689.5 | 2.86× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,186.5 | 415.2 | 2.86× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 956.0 | 334.5 | 2.86× faster |
| Output reuse: negative | 8 × 3, float64 | 393.0 | 137.5 | 2.86× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 7,542.0 | 2,637.5 | 2.86× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,750.0 | 9,000.0 | 2.86× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,127.7 | 394.1 | 2.86× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 3,536.0 | 1,235.2 | 2.86× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 23,844.0 | 8,317.0 | 2.87× faster |
| Column-major output: less | 128 × 256, float64, transposed | 8,992.1 | 3,136.0 | 2.87× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,455.1 | 507.0 | 2.87× faster |
| abs | 3 elements | 395.9 | 137.9 | 2.87× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 8,993.2 | 3,131.4 | 2.87× faster |
| negative | 3 elements | 398.8 | 138.8 | 2.87× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,768.3 | 3,399.0 | 2.87× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 800.0 | 2.88× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 734.8 | 255.5 | 2.88× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 9,000.1 | 3,127.6 | 2.88× faster |
| array | 3 elements | 388.5 | 135.0 | 2.88× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,393.8 | 484.1 | 2.88× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 5,366.7 | 1,863.2 | 2.88× faster |
| 2D vector absolute value | pre-existing rows | 390.0 | 135.3 | 2.88× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,454.6 | 504.1 | 2.89× faster |
| positive | 3 elements | 385.3 | 133.4 | 2.89× faster |
| integer equal | 1,024 elements, int64 | 729.2 | 252.2 | 2.89× faster |
| fabs | 3 elements | 432.3 | 149.5 | 2.89× faster |
| fmin | 3 elements | 512.7 | 177.3 | 2.89× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 5,354.4 | 1,850.9 | 2.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,713.3 | 591.4 | 2.90× faster |
| Output reuse: abs | 8 × 3, float64 | 398.8 | 137.5 | 2.90× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 27,544.0 | 9,496.5 | 2.90× faster |
| integer positive | 3 elements, int64 | 393.0 | 135.4 | 2.90× faster |
| fmax | 3 elements | 510.7 | 176.0 | 2.90× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 166,628.0 | 57,401.0 | 2.90× faster |
| isclose | 128 × 128, strided int64, broadcast column | 75,123.0 | 25,871.0 | 2.90× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,091.8 | 2,097.5 | 2.90× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,100.0 | 2,100.0 | 2.90× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,150.0 | 9,000.0 | 2.91× faster |
| logical not | 3 elements | 387.0 | 133.1 | 2.91× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 4,429.8 | 1,522.8 | 2.91× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 985.5 | 338.7 | 2.91× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,493.0 | 512.9 | 2.91× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,050.0 | 6,200.0 | 2.91× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 952.0 | 327.0 | 2.91× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 1,078.1 | 370.3 | 2.91× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 496,300.0 | 170,460.0 | 2.91× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,643,060.0 | 907,380.0 | 2.91× faster |
| in-place true divide | 1,024 elements | 1,750.0 | 600.0 | 2.92× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 5,512.3 | 1,889.5 | 2.92× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,160.2 | 397.7 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,700.0 | 8,800.0 | 2.92× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,400.0 | 6,300.0 | 2.92× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 4,099.3 | 1,402.7 | 2.92× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 345,603.5 | 118,246.0 | 2.92× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 42,082.3 | 14,386.5 | 2.93× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,082.0 | 1,735.9 | 2.93× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,349.6 | 1,144.1 | 2.93× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,727.3 | 589.8 | 2.93× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 4,470.2 | 1,526.3 | 2.93× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,728.5 | 589.8 | 2.93× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,430.5 | 1,170.3 | 2.93× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,269.0 | 2,138.5 | 2.93× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,024.8 | 349.2 | 2.93× faster |
| squared length | 16,384 values, packed bool | 842.3 | 287.0 | 2.93× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,734.8 | 591.0 | 2.94× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 7,824.5 | 2,665.5 | 2.94× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 3,393.5 | 1,155.5 | 2.94× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,994.5 | 1,699.6 | 2.94× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,769.0 | 2,643.5 | 2.94× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,366.8 | 1,144.5 | 2.94× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,300.0 | 8,599.9 | 2.94× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,630,200.0 | 893,740.0 | 2.94× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,900.1 | 8,800.1 | 2.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,127.3 | 382.8 | 2.94× faster |
| integer operator.greater equal | 1,024 elements, int64 | 843.7 | 286.5 | 2.95× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 347,168.3 | 117,858.2 | 2.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.4 | 1,832.4 | 2.95× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 11,800.0 | 4,000.0 | 2.95× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 1,050,840.0 | 356,160.0 | 2.95× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,166.8 | 395.3 | 2.95× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,538.7 | 521.1 | 2.95× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 14,182.5 | 4,799.5 | 2.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,281.3 | 1,787.1 | 2.96× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.9 | 375.8 | 2.96× faster |
| Column-major output: greater equal | 99 × 331, float64, transposed | 9,143.0 | 3,092.2 | 2.96× faster |
| integer minimum | 3 elements, int64 | 430.3 | 145.5 | 2.96× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,999.5 | 1,352.2 | 2.96× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 895,987.5 | 302,774.2 | 2.96× faster |
| square | 1,024 elements | 786.8 | 265.7 | 2.96× faster |
| Output reuse: positive | 8 × 3, float64 | 385.8 | 130.2 | 2.96× faster |
| Arguments: diag offset | 8 × 3, float64 | 1,074.5 | 362.5 | 2.96× faster |
| Column-major output: greater | 99 × 331, float64, transposed | 9,237.3 | 3,114.1 | 2.97× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,824.8 | 3,310.0 | 2.97× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 1,174,520.0 | 395,460.0 | 2.97× faster |
| Arguments: diag offset | 512 × 3, float64 | 1,100.0 | 370.0 | 2.97× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,246.1 | 418.7 | 2.98× faster |
| transpose | 16 × 64 | 436.0 | 146.5 | 2.98× faster |
| Output reuse: signbit | 8 × 3, float64 | 377.2 | 126.8 | 2.98× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,080.0 | 8,750.0 | 2.98× faster |
| integer operator.less | 1,024 elements, int64 | 842.0 | 282.3 | 2.98× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,444.1 | 1,154.3 | 2.98× faster |
| random.rand | 1,024 elements | 7,452.2 | 2,497.2 | 2.98× faster |
| integer not equal | 1,024 elements, int64 | 780.8 | 261.6 | 2.98× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,225.0 | 410.2 | 2.99× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,057.0 | 353.9 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 751.6 | 251.6 | 2.99× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,725.0 | 577.3 | 2.99× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 1,060,260.0 | 354,720.0 | 2.99× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,528.1 | 1,514.5 | 2.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,142.5 | 716.5 | 2.99× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,086,780.0 | 363,320.0 | 2.99× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,505.9 | 1,505.9 | 2.99× faster |
| nonzero | 3 elements | 616.5 | 206.0 | 2.99× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,121.1 | 374.2 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,135.2 | 378.9 | 3.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 373.0 | 124.5 | 3.00× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 651,925.3 | 217,591.2 | 3.00× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 38,262.5 | 12,762.5 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,500.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 400.0 | 3.00× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 37,675.0 | 12,550.0 | 3.00× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 37,275.0 | 12,400.0 | 3.01× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 36,462.5 | 12,125.0 | 3.01× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 3,888.8 | 1,292.7 | 3.01× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,142.2 | 379.7 | 3.01× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 1,220.8 | 405.7 | 3.01× faster |
| Column-major output: not equal | 99 × 331, float64, transposed | 9,305.7 | 3,092.0 | 3.01× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 28,252.5 | 9,386.0 | 3.01× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,770.0 | 920.0 | 3.01× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,412.9 | 1,797.7 | 3.01× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,135.2 | 376.6 | 3.01× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,100.0 | 364.8 | 3.01× faster |
| logical or | 3 elements | 434.2 | 144.0 | 3.02× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,478.9 | 489.8 | 3.02× faster |
| Output reuse: isnan | 8 × 3, float64 | 378.0 | 125.0 | 3.02× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 3,899.8 | 1,289.2 | 3.02× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 7,522.0 | 2,486.0 | 3.03× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 662,254.2 | 218,853.3 | 3.03× faster |
| frombuffer.offset | 1,024 elements | 597.7 | 197.5 | 3.03× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,825,820.0 | 933,240.0 | 3.03× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 12,376.2 | 4,086.7 | 3.03× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,846,020.0 | 939,560.0 | 3.03× faster |
| arange | 3 elements | 477.8 | 157.7 | 3.03× faster |
| where | 1,024 elements | 2,287.3 | 754.8 | 3.03× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 20,104.2 | 6,633.9 | 3.03× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 1,116.8 | 368.0 | 3.03× faster |
| Arguments: eye dtype | 8 × 3, int64 | 1,232.3 | 406.0 | 3.04× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,517.6 | 500.0 | 3.04× faster |
| integer maximum | 3 elements, int64 | 436.5 | 143.8 | 3.04× faster |
| Arguments: bincount weights | 8 elements | 625.5 | 206.0 | 3.04× faster |
| Arguments: tile reps | 512 × 3, float64 | 12,760.0 | 4,200.0 | 3.04× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,534.0 | 504.7 | 3.04× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,880.1 | 1,605.5 | 3.04× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,125.0 | 370.0 | 3.04× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 3,220.0 | 1,059.0 | 3.04× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,024,920.0 | 336,900.0 | 3.04× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 21,468.4 | 7,054.7 | 3.04× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,417.2 | 465.6 | 3.04× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 3,053.0 | 1,003.0 | 3.04× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 924,740.0 | 303,740.0 | 3.04× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,485.9 | 487.9 | 3.05× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 875,760.0 | 287,460.0 | 3.05× faster |
| frombuffer.offset | 3 elements | 596.7 | 195.8 | 3.05× faster |
| Output reuse: negative | 99 × 331, float64, column-major input and output | 9,365.3 | 3,071.3 | 3.05× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 427,152.8 | 140,069.5 | 3.05× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,887,160.0 | 946,520.0 | 3.05× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 1,159.8 | 380.1 | 3.05× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,482.8 | 485.9 | 3.05× faster |
| flip | 3 elements | 439.5 | 144.0 | 3.05× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.2 | 363.7 | 3.05× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 3,065.0 | 1,004.0 | 3.05× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 21,539.8 | 7,055.1 | 3.05× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 37,937.5 | 12,425.0 | 3.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,187.5 | 1,698.8 | 3.05× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,350.0 | 8,300.1 | 3.05× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,407.8 | 460.9 | 3.05× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 1,650.0 | 540.0 | 3.06× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,341.4 | 1,748.0 | 3.06× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,170.3 | 382.8 | 3.06× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,484.4 | 485.2 | 3.06× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 7,686.5 | 2,511.0 | 3.06× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 4,225.0 | 1,380.0 | 3.06× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 1,008,700.0 | 329,320.0 | 3.06× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,067.7 | 1,980.5 | 3.06× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 1,117.0 | 364.5 | 3.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,077.3 | 1,655.9 | 3.07× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,150.0 | 8,200.0 | 3.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,255.1 | 1,713.3 | 3.07× faster |
| Column-major output: add | 128 × 256, float64, transposed | 12,443.7 | 4,054.0 | 3.07× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 3,254.0 | 1,060.0 | 3.07× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,122.7 | 365.6 | 3.07× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,529.3 | 1,475.0 | 3.07× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 4,039.0 | 1,314.5 | 3.07× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,827,040.0 | 920,000.0 | 3.07× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,200.0 | 8,199.9 | 3.07× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,422.3 | 462.5 | 3.08× faster |
| bitwise and | 3 elements | 414.2 | 134.7 | 3.08× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,432.0 | 465.6 | 3.08× faster |
| Arguments: interp boundaries | 8 elements | 1,764.8 | 573.5 | 3.08× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,700.0 | 5,750.0 | 3.08× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 4,348.2 | 1,411.7 | 3.08× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,470.3 | 477.3 | 3.08× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 12,343.0 | 4,006.5 | 3.08× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 6,308.3 | 2,045.8 | 3.08× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,108.2 | 359.4 | 3.08× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 9,345.7 | 3,029.2 | 3.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,398.8 | 1,100.8 | 3.09× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,530.0 | 3,085.0 | 3.09× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,146.9 | 371.1 | 3.09× faster |
| integer operator.less equal | 1,024 elements, int64 | 887.4 | 287.1 | 3.09× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,650.0 | 5,700.0 | 3.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,736.3 | 1,852.3 | 3.10× faster |
| integer operator.greater | 1,024 elements, int64 | 885.7 | 285.9 | 3.10× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,124.2 | 362.5 | 3.10× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 10,351.5 | 3,336.8 | 3.10× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,634.4 | 1,171.5 | 3.10× faster |
| Output reuse: invert | 8 × 3, int64 | 369.2 | 119.0 | 3.10× faster |
| Column-major output: less equal | 99 × 331, float64, transposed | 9,646.9 | 3,107.6 | 3.10× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,057.0 | 340.2 | 3.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,444.5 | 464.8 | 3.11× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,445.0 | 1,430.0 | 3.11× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,097.7 | 353.1 | 3.11× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 1,285.2 | 413.0 | 3.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,214.5 | 711.3 | 3.11× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,480.5 | 475.4 | 3.11× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,887.0 | 2,850.5 | 3.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,465.2 | 469.9 | 3.12× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,338.8 | 2,352.7 | 3.12× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,764.5 | 1,847.7 | 3.12× faster |
| Output reuse: isfinite | 8 × 3, float64 | 369.0 | 118.3 | 3.12× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,030.0 | 650.0 | 3.12× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 1,174.2 | 375.8 | 3.12× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 7,788.5 | 2,492.5 | 3.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,447.7 | 463.3 | 3.12× faster |
| Output reuse: concatenate | 8 × 3, float64 | 932.7 | 298.5 | 3.12× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 800.0 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 800.0 | 3.12× faster |
| equal | 3 elements | 430.6 | 137.6 | 3.13× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 11,060.0 | 3,533.0 | 3.13× faster |
| integer not equal | 3 elements, int64 | 421.3 | 134.6 | 3.13× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,321.1 | 421.1 | 3.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,338.7 | 426.6 | 3.14× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,360.0 | 8,390.0 | 3.14× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 7,631.0 | 2,425.5 | 3.15× faster |
| not equal | 3 elements | 436.4 | 138.7 | 3.15× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 35,937 × 2 × 3 | 795,400.0 | 252,780.0 | 3.15× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,465.6 | 465.6 | 3.15× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,932.2 | 2,836.5 | 3.15× faster |
| integer power | 3 elements, int64 | 416.0 | 132.1 | 3.15× faster |
| integer subtract | 3 elements, int64 | 418.9 | 132.9 | 3.15× faster |
| integer greater | 3 elements, int64 | 421.4 | 133.7 | 3.15× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 422,525.5 | 133,912.2 | 3.16× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,742,880.0 | 1,819,640.0 | 3.16× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,050.0 | 1,600.0 | 3.16× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,127.0 | 357.0 | 3.16× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,051.3 | 333.0 | 3.16× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 21,748.4 | 6,888.7 | 3.16× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,693.0 | 1,169.5 | 3.16× faster |
| vecdot | 1,024 elements | 1,000.3 | 316.8 | 3.16× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,462.1 | 462.5 | 3.16× faster |
| Arguments: bincount minlength | 512 elements | 1,170.0 | 370.0 | 3.16× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,872.5 | 2,172.0 | 3.16× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,799.9 | 1,200.0 | 3.17× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 457,980.0 | 144,620.0 | 3.17× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 1,685.8 | 532.2 | 3.17× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 383,510.2 | 120,961.2 | 3.17× faster |
| bitwise xor | 3 elements | 413.2 | 130.2 | 3.17× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 454,400.0 | 143,200.0 | 3.17× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,236.5 | 704.7 | 3.17× faster |
| greater | 3 elements | 434.5 | 136.9 | 3.17× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,801.6 | 1,827.3 | 3.17× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 37,900.0 | 11,937.5 | 3.17× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 6,429.2 | 2,025.0 | 3.17× faster |
| integer pow | 3 elements, int64 | 419.0 | 131.9 | 3.18× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 363,263.5 | 114,329.3 | 3.18× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,132.4 | 356.2 | 3.18× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 4,489.1 | 1,411.7 | 3.18× faster |
| integer operator.invert | 3 elements, int64 | 414.3 | 130.3 | 3.18× faster |
| Output reuse: isinf | 8 × 3, float64 | 379.5 | 119.3 | 3.18× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,280.5 | 402.3 | 3.18× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,375.0 | 432.0 | 3.18× faster |
| greater equal | 3 elements | 432.5 | 135.8 | 3.18× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,850.0 | 2,150.0 | 3.19× faster |
| Output reuse: fabs | 8 × 3, float64 | 400.8 | 125.8 | 3.19× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,899.6 | 1,223.4 | 3.19× faster |
| fliplr | 3 elements | 381.7 | 119.8 | 3.19× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 6,708.3 | 2,104.2 | 3.19× faster |
| integer less equal | 3 elements, int64 | 421.5 | 132.2 | 3.19× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 728.7 | 228.5 | 3.19× faster |
| column stack | 3 elements | 2,115.5 | 663.3 | 3.19× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,296.5 | 406.3 | 3.19× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,055.5 | 330.5 | 3.19× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,278.9 | 400.0 | 3.20× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 10,803.7 | 3,374.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,625.4 | 1,756.6 | 3.20× faster |
| integer less | 3 elements, int64 | 422.9 | 132.0 | 3.20× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,751,060.0 | 1,793,180.0 | 3.21× faster |
| integer operator.negative | 3 elements, int64 | 425.2 | 132.6 | 3.21× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,371.5 | 427.3 | 3.21× faster |
| around.decimals | 1,024 elements | 4,260.0 | 1,326.0 | 3.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,430.1 | 1,067.2 | 3.21× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 1,400.0 | 3.21× faster |
| Arguments: array dtype | 512 × 3, int64 | 128,255.0 | 39,880.0 | 3.22× faster |
| round.decimals | 1,024 elements | 4,223.7 | 1,312.8 | 3.22× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 730.8 | 227.0 | 3.22× faster |
| integer divmod | 1,024 elements, int64 | 9,025.2 | 2,802.1 | 3.22× faster |
| integer multiply | 1,024 elements, int64 | 1,060.0 | 329.0 | 3.22× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 1,118.5 | 347.0 | 3.22× faster |
| bitwise or | 3 elements | 427.8 | 132.7 | 3.22× faster |
| less equal | 3 elements | 430.2 | 133.5 | 3.22× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,113.7 | 345.3 | 3.23× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,285.2 | 398.4 | 3.23× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 6,290.0 | 1,950.0 | 3.23× faster |
| integer add | 3 elements, int64 | 426.8 | 132.3 | 3.23× faster |
| left shift | 3 elements | 416.8 | 129.2 | 3.23× faster |
| integer equal | 3 elements, int64 | 423.0 | 131.0 | 3.23× faster |
| integer greater equal | 3 elements, int64 | 428.5 | 132.7 | 3.23× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,284.8 | 397.7 | 3.23× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,545.7 | 2,334.5 | 3.23× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,275.8 | 394.5 | 3.23× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,152.3 | 356.2 | 3.23× faster |
| integer multiply | 3 elements, int64 | 426.9 | 131.9 | 3.24× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 4,252.2 | 1,312.8 | 3.24× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,180.0 | 8,380.0 | 3.24× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 3,648.3 | 1,124.5 | 3.24× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,250.0 | 4,700.0 | 3.24× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,383.6 | 426.2 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,053.9 | 324.6 | 3.25× faster |
| less | 3 elements | 430.4 | 132.5 | 3.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,600.0 | 3.25× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 1,208,380.0 | 371,700.0 | 3.25× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 6,600.3 | 2,029.8 | 3.25× faster |
| right shift | 3 elements | 419.2 | 128.8 | 3.26× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 494,060.0 | 151,620.0 | 3.26× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.2 | 340.6 | 3.26× faster |
| divmod | 1,024 elements | 14,158.0 | 4,337.6 | 3.26× faster |
| eye | 2 × 2 | 1,078.0 | 330.2 | 3.26× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,142.6 | 350.0 | 3.26× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,899.9 | 1,500.0 | 3.27× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,291.8 | 395.3 | 3.27× faster |
| squeeze | 1 × 3 | 337.0 | 103.0 | 3.27× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,800.0 | 550.0 | 3.27× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,404.0 | 429.0 | 3.27× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 13,050.7 | 3,983.9 | 3.28× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,277.3 | 389.8 | 3.28× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,155.9 | 352.7 | 3.28× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 4,925.0 | 1,499.2 | 3.29× faster |
| Array method: prod | 1,024 elements | 1,997.5 | 607.2 | 3.29× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,299.2 | 394.9 | 3.29× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 7,045.8 | 2,141.7 | 3.29× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,916.1 | 3,621.0 | 3.29× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,950.0 | 1,200.0 | 3.29× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 30,053.3 | 9,123.5 | 3.29× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 4,347.7 | 1,318.0 | 3.30× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,085.2 | 328.9 | 3.30× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,239.8 | 375.8 | 3.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,676.6 | 1,112.9 | 3.30× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,068,080.0 | 323,260.0 | 3.30× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 71,679.7 | 21,680.5 | 3.31× faster |
| bool | scalar 3 | 301.7 | 91.3 | 3.31× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,117.6 | 337.9 | 3.31× faster |
| fliplr | 1,024 elements | 384.5 | 116.3 | 3.31× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 31,951.0 | 9,659.2 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,600.0 | 3.31× faster |
| diag | 3 elements | 1,095.3 | 330.5 | 3.31× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,299.6 | 391.8 | 3.32× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,650.0 | 1,100.0 | 3.32× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,079.7 | 325.0 | 3.32× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 16,450.3 | 4,950.5 | 3.32× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,593,785.8 | 479,553.5 | 3.32× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,223.0 | 367.6 | 3.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,984.8 | 1,495.7 | 3.33× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,500.0 | 1,350.0 | 3.33× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 16,665.3 | 4,991.3 | 3.34× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,420.3 | 1,022.7 | 3.34× faster |
| bool | scalar 1,024 | 302.7 | 90.5 | 3.35× faster |
| integer add | 1,024 elements, int64 | 1,062.8 | 317.5 | 3.35× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,801.5 | 1,134.7 | 3.35× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 1,439,624.3 | 428,700.3 | 3.36× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,642.2 | 1,084.5 | 3.36× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 934.8 | 278.3 | 3.36× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,165.6 | 346.9 | 3.36× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,034.4 | 1,498.0 | 3.36× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 1,342.5 | 399.0 | 3.36× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,503.9 | 446.9 | 3.37× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,756.0 | 1,115.2 | 3.37× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,897.3 | 563.3 | 3.37× faster |
| logical and: int64 / int scalar | 10,000 elements | 16,995.0 | 5,041.5 | 3.37× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 9,365.5 | 2,778.0 | 3.37× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 1,430,133.0 | 424,124.5 | 3.37× faster |
| Output reuse: square | 99 × 331, float64, column-major input and output | 9,481.7 | 2,811.2 | 3.37× faster |
| Output reuse: sqrt | 99 × 331, float64, column-major input and output | 21,970.4 | 6,512.1 | 3.37× faster |
| Output reuse: absolute | 99 × 331, float64, column-major input and output | 9,401.5 | 2,782.8 | 3.38× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 8,857.2 | 2,620.8 | 3.38× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 9,545.7 | 2,822.2 | 3.38× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,247.3 | 368.8 | 3.38× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 362,772.3 | 107,248.8 | 3.38× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 156,565.8 | 46,279.5 | 3.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,404.7 | 1,006.2 | 3.38× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 442,540.0 | 130,720.0 | 3.39× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,095.3 | 323.4 | 3.39× faster |
| random.uniform | 1,024 elements | 9,593.0 | 2,831.8 | 3.39× faster |
| count nonzero | 1,024 elements | 959.8 | 283.3 | 3.39× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 21,992.0 | 6,490.2 | 3.39× faster |
| fmin.different | 3 elements | 477.5 | 140.8 | 3.39× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 42,093.0 | 12,406.0 | 3.39× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 1,440,727.8 | 424,349.5 | 3.40× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 16,582.4 | 4,883.7 | 3.40× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 3,416.0 | 1,005.2 | 3.40× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 1,067,200.0 | 313,920.0 | 3.40× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,394.5 | 410.2 | 3.40× faster |
| Column-major output: square | 128 × 256, float64, transposed | 10,401.7 | 3,057.5 | 3.40× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 154,170.3 | 45,305.5 | 3.40× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,695.7 | 1,673.4 | 3.40× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 1,367.3 | 401.2 | 3.41× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,545.0 | 1,040.0 | 3.41× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 2,477.0 | 726.0 | 3.41× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 522.7 | 153.1 | 3.41× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 1,200.0 | 3.42× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 4,300.0 | 1,258.0 | 3.42× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,396.5 | 408.5 | 3.42× faster |
| nanmin | 1,024 elements, finite/NaN | 3,702.0 | 1,082.8 | 3.42× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,162.1 | 339.8 | 3.42× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,539.1 | 450.0 | 3.42× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 1,179.0 | 344.5 | 3.42× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,329.7 | 388.3 | 3.42× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 2,452.0 | 716.0 | 3.42× faster |
| isneginf | 1,024 elements | 2,362.0 | 689.5 | 3.43× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 12,166.5 | 3,551.5 | 3.43× faster |
| Array method: min | 3 elements | 674.1 | 196.7 | 3.43× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 21,120.2 | 6,163.5 | 3.43× faster |
| integer operator.not equal | 1,024 elements, int64 | 819.8 | 239.2 | 3.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,130.5 | 329.7 | 3.43× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,074.3 | 894.8 | 3.44× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,942.5 | 2,311.0 | 3.44× faster |
| integer subtract | 1,024 elements, int64 | 1,126.8 | 327.8 | 3.44× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,160.9 | 337.5 | 3.44× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,634.2 | 2,217.0 | 3.44× faster |
| logical and: int64 / int scalar first | 10,000 elements | 16,859.0 | 4,894.3 | 3.44× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 1,434,015.5 | 416,247.0 | 3.45× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,015.0 | 2,616.3 | 3.45× faster |
| mod | 3 elements | 457.0 | 132.5 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,900.1 | 2,000.0 | 3.45× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,931.5 | 2,587.7 | 3.45× faster |
| sort | 3 elements, non-monotonic | 1,022.0 | 296.0 | 3.45× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,071,260.0 | 310,220.0 | 3.45× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 5,094.8 | 1,474.8 | 3.45× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 3,403.5 | 984.2 | 3.46× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 7,658.8 | 2,214.5 | 3.46× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,441.8 | 416.8 | 3.46× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,555,120.0 | 449,540.0 | 3.46× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 467,114.0 | 134,979.7 | 3.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,499.9 | 1,300.0 | 3.46× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 10,083.7 | 2,910.8 | 3.46× faster |
| integer operator.absolute | 3 elements, int64 | 414.3 | 119.6 | 3.46× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 527,780.0 | 152,120.0 | 3.47× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,743.0 | 2,227.5 | 3.48× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,300.0 | 2,100.0 | 3.48× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 467,227.2 | 134,373.5 | 3.48× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 510.9 | 146.9 | 3.48× faster |
| bitwise invert | 1,024 elements | 1,021.9 | 293.7 | 3.48× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,415.8 | 406.7 | 3.48× faster |
| bitwise not | 1,024 elements | 1,024.0 | 293.9 | 3.48× faster |
| eye | 32 × 32 | 1,606.3 | 461.0 | 3.48× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 1,148,504.0 | 329,557.5 | 3.48× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 8,967.8 | 2,571.8 | 3.49× faster |
| Output reuse: fmax | 8 × 3, float64 | 647.7 | 185.7 | 3.49× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 56,008.0 | 16,042.8 | 3.49× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,556.6 | 1,018.8 | 3.49× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,370.3 | 392.2 | 3.49× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 524.2 | 150.0 | 3.49× faster |
| Column-major output: sqrt | 99 × 331, float64, transposed | 22,709.7 | 6,489.1 | 3.50× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 2,100.0 | 600.0 | 3.50× faster |
| bincount | 1,024 elements | 1,460.0 | 416.5 | 3.51× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 4,940.4 | 1,408.8 | 3.51× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,279.8 | 1,790.0 | 3.51× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 1,151.6 | 328.1 | 3.51× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 167,490.0 | 47,716.3 | 3.51× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,382.8 | 393.8 | 3.51× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,520.3 | 432.8 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,300.0 | 3,500.0 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,300.1 | 3,500.0 | 3.51× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,099.2 | 1,166.4 | 3.51× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,560.5 | 444.0 | 3.51× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 3,385.0 | 963.0 | 3.52× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,098.4 | 1,165.6 | 3.52× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,317.7 | 374.8 | 3.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,058.8 | 1,438.5 | 3.52× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,289.1 | 366.4 | 3.52× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,228.9 | 349.2 | 3.52× faster |
| diag | 32 elements | 1,540.5 | 437.2 | 3.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 1,050.0 | 3.52× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,387.5 | 393.7 | 3.52× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 491,400.0 | 139,400.0 | 3.53× faster |
| 2D tile | 48 × 64, reps (2, 3) | 9,117.7 | 2,586.5 | 3.53× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,688.3 | 1,046.1 | 3.53× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,344.5 | 381.2 | 3.53× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,339.8 | 379.7 | 3.53× faster |
| invert | 1,024 elements | 1,031.6 | 292.1 | 3.53× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 5,038.6 | 1,426.3 | 3.53× faster |
| diff | 3 elements | 1,901.7 | 538.3 | 3.53× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 22,980.4 | 6,503.3 | 3.53× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,391.4 | 393.8 | 3.53× faster |
| nanmax | 1,024 elements, finite/NaN | 3,687.7 | 1,043.5 | 3.53× faster |
| remainder | 3 elements | 467.8 | 132.4 | 3.53× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,605.9 | 454.3 | 3.53× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,347.3 | 380.9 | 3.54× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,385.2 | 1,239.1 | 3.54× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 18,228.2 | 5,149.6 | 3.54× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 6,156.5 | 1,739.2 | 3.54× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,513.7 | 427.3 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,050.0 | 3,399.9 | 3.54× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,050.0 | 860.0 | 3.55× faster |
| bitwise and | 1,024 elements | 1,017.0 | 286.7 | 3.55× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 930.5 | 262.2 | 3.55× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,423.4 | 401.2 | 3.55× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 10,276.1 | 2,895.7 | 3.55× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 5,875.2 | 1,655.5 | 3.55× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,259.0 | 354.7 | 3.55× faster |
| argmin | 1,024 elements | 1,318.2 | 371.3 | 3.55× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,546.5 | 1,280.1 | 3.55× faster |
| 2D vector addition | indexed row, tuple as left operand | 970.9 | 273.3 | 3.55× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 3,456.0 | 972.0 | 3.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,535.2 | 431.3 | 3.56× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,051.5 | 2,823.5 | 3.56× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 405.0 | 113.7 | 3.56× faster |
| sign | 1,024 elements | 1,515.3 | 425.5 | 3.56× faster |
| arange | 1,024 elements | 825.8 | 231.8 | 3.56× faster |
| integer floor divide | 1,024 elements, int64 | 8,165.7 | 2,292.0 | 3.56× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,237.1 | 346.9 | 3.57× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,861.7 | 2,203.7 | 3.57× faster |
| variable-count repeat | 512 elements, int64, reversed | 18,200.0 | 5,099.9 | 3.57× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,035.0 | 570.0 | 3.57× faster |
| cumsum | 1,024 elements | 3,932.8 | 1,101.5 | 3.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,367.2 | 382.8 | 3.57× faster |
| Array method: all | 1,024 elements | 2,628.3 | 735.1 | 3.58× faster |
| integer operator.positive | 3 elements, int64 | 416.3 | 116.4 | 3.58× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,531.6 | 428.1 | 3.58× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,600.0 | 3,800.0 | 3.58× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,178.1 | 328.9 | 3.58× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,150.0 | 600.0 | 3.58× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,414.1 | 394.5 | 3.58× faster |
| 3D vector unary plus | pre-existing rows | 406.2 | 113.2 | 3.59× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,412.5 | 393.8 | 3.59× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 172,751.5 | 48,098.5 | 3.59× faster |
| 2D vector addition | indexed row, tuple as right operand | 977.4 | 272.1 | 3.59× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,418.0 | 394.1 | 3.60× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 7,664.9 | 2,129.8 | 3.60× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 167,405.5 | 46,506.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,477.7 | 410.2 | 3.60× faster |
| operator.floordiv | 1,024 elements | 9,160.5 | 2,542.3 | 3.60× faster |
| Output reuse: fmin | 8 × 3, float64 | 693.8 | 192.3 | 3.61× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,743.3 | 2,145.8 | 3.61× faster |
| count nonzero | 128 values, packed bool | 268.3 | 74.2 | 3.61× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 169,015.0 | 46,766.0 | 3.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 1,300.0 | 3.62× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 6,370.5 | 1,760.0 | 3.62× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 10,339.4 | 2,856.3 | 3.62× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,399.2 | 386.3 | 3.62× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 964.1 | 266.1 | 3.62× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 1,147.8 | 316.8 | 3.62× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| Array method: max | 3 elements | 704.7 | 194.3 | 3.63× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,182.0 | 325.8 | 3.63× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 172,552.7 | 47,527.8 | 3.63× faster |
| Array method: prod | 3 elements | 807.3 | 222.2 | 3.63× faster |
| Output reuse: sum | 512 × 3, float64 | 7,676.8 | 2,113.5 | 3.63× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,350.0 | 3,400.0 | 3.63× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,274.6 | 350.8 | 3.63× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 976.9 | 268.6 | 3.64× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 565,945.5 | 155,559.2 | 3.64× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 7,729.8 | 2,124.6 | 3.64× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 565,801.3 | 155,498.3 | 3.64× faster |
| variable-count repeat | 512 elements, float64, reversed | 18,200.0 | 5,000.0 | 3.64× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,605.0 | 990.0 | 3.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,400.0 | 3.64× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 5,127.5 | 1,407.2 | 3.64× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 10,014.0 | 2,747.2 | 3.65× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,355,320.0 | 646,040.0 | 3.65× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 1,321.7 | 362.5 | 3.65× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 977.0 | 267.9 | 3.65× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,419.8 | 389.2 | 3.65× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,500.0 | 3,700.0 | 3.65× faster |
| 2D vector unary plus | pre-existing rows | 411.6 | 112.6 | 3.66× faster |
| Array method: sum | 1,024 elements | 967.5 | 264.5 | 3.66× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 7,959.6 | 2,175.4 | 3.66× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 3,273.0 | 894.0 | 3.66× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,002.7 | 273.8 | 3.66× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 3,470.2 | 947.4 | 3.66× faster |
| Arguments: full dtype | 512 × 3, int64 | 1,540.0 | 420.0 | 3.67× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 565,182.7 | 154,138.8 | 3.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,900.0 | 2,699.9 | 3.67× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 566,459.5 | 154,461.8 | 3.67× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 518,620.0 | 141,260.0 | 3.67× faster |
| integer operator.equal | 1,024 elements, int64 | 846.7 | 230.5 | 3.67× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,671.9 | 1,271.9 | 3.67× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 526,295.7 | 143,178.8 | 3.68× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 971.8 | 264.1 | 3.68× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,852.8 | 2,132.2 | 3.68× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,326.3 | 3,073.7 | 3.68× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,835.9 | 1,312.1 | 3.69× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 8,012.3 | 2,173.7 | 3.69× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 1,389.0 | 376.7 | 3.69× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 3,294.0 | 893.0 | 3.69× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,650.0 | 3,700.0 | 3.69× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,289.8 | 349.2 | 3.69× faster |
| Column-major output: multiply | 99 × 331, float64, transposed | 12,376.1 | 3,343.0 | 3.70× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,700.0 | 3,700.0 | 3.70× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,057.5 | 285.5 | 3.70× faster |
| ix | 1,024 elements | 2,209.5 | 596.3 | 3.71× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 1,700.0 | 3.71× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,300.0 | 1,700.0 | 3.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,295.7 | 349.6 | 3.71× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 972.4 | 262.4 | 3.71× faster |
| broadcast arrays | 1,024 elements | 1,205.0 | 325.0 | 3.71× faster |
| sort | 64 × 64, bool, strided axis 0 | 25,221.3 | 6,800.0 | 3.71× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,299.5 | 1,698.0 | 3.71× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,619.5 | 2,323.2 | 3.71× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,393,160.0 | 645,020.0 | 3.71× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 19,328.2 | 5,208.3 | 3.71× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,178.0 | 2,202.3 | 3.71× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 11,972.3 | 3,224.0 | 3.71× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,400.0 | 3.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,121.9 | 301.6 | 3.72× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 53,200.0 | 14,300.0 | 3.72× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 12,275.0 | 3,299.4 | 3.72× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 3,123.0 | 839.0 | 3.72× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,835.9 | 1,297.7 | 3.73× faster |
| Column-major output: square | 99 × 331, float64, transposed | 10,579.2 | 2,838.2 | 3.73× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,259,080.0 | 873,260.0 | 3.73× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,022.3 | 273.8 | 3.73× faster |
| distance | 1,024 elements | 2,747.4 | 735.6 | 3.73× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 3,130.0 | 838.0 | 3.74× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 157,110.5 | 42,016.0 | 3.74× faster |
| ptp | 1,024 elements | 2,945.3 | 786.5 | 3.74× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 3,132.0 | 836.0 | 3.75× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 998.0 | 266.3 | 3.75× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 4,224.6 | 1,126.3 | 3.75× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,721.0 | 2,058.5 | 3.75× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 1,060,625.5 | 281,784.0 | 3.76× faster |
| operator.divmod | 1,024 elements | 10,362.0 | 2,752.7 | 3.76× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,399.9 | 1,700.0 | 3.76× faster |
| random.rand | 3 elements | 738.3 | 196.0 | 3.77× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 3,153.0 | 837.0 | 3.77× faster |
| ix | 3 elements | 2,186.3 | 579.0 | 3.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,526.6 | 403.9 | 3.78× faster |
| bitwise xor | 1,024 elements | 1,086.7 | 287.5 | 3.78× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,207.8 | 319.5 | 3.78× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 8,740.2 | 2,312.3 | 3.78× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,000.6 | 264.7 | 3.78× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 26,084.0 | 6,896.0 | 3.78× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,397.5 | 369.2 | 3.78× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 4,017.5 | 1,061.4 | 3.79× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,117.8 | 2,672.0 | 3.79× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,297.3 | 1,662.1 | 3.79× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 5,075.4 | 1,338.5 | 3.79× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,541.0 | 406.3 | 3.79× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 4,926.2 | 1,296.9 | 3.80× faster |
| 3D vector negation | pre-existing rows | 425.4 | 112.0 | 3.80× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| in-place right shift | 1,024 elements | 1,900.0 | 500.0 | 3.80× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,019.7 | 268.2 | 3.80× faster |
| amax | 1,024 elements | 1,570.8 | 412.9 | 3.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,939.5 | 509.0 | 3.81× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 991.7 | 259.6 | 3.82× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 636,691.5 | 166,664.2 | 3.82× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 3,424.2 | 896.1 | 3.82× faster |
| Output reuse: add | 99 × 331, float64, column-major input and output | 12,699.8 | 3,320.7 | 3.82× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,550.0 | 3,800.0 | 3.83× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 973.1 | 254.0 | 3.83× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 8,505.3 | 2,219.3 | 3.83× faster |
| Output reuse: divide | 8 × 3, float64 | 591.3 | 154.3 | 3.83× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,168.7 | 1,087.5 | 3.83× faster |
| broadcast arrays | 3 elements | 1,229.0 | 320.5 | 3.83× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,298.5 | 2,945.5 | 3.84× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 8,656.0 | 2,254.8 | 3.84× faster |
| rollaxis | 1 × 3 | 673.0 | 175.3 | 3.84× faster |
| intp | scalar 3 | 342.7 | 89.3 | 3.84× faster |
| Column-major output: absolute | 99 × 331, float64, transposed | 11,004.6 | 2,864.2 | 3.84× faster |
| int64 | scalar 1,024 | 343.0 | 89.2 | 3.84× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,334.0 | 2,946.7 | 3.85× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 3,270.0 | 850.0 | 3.85× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 5,932.0 | 1,541.5 | 3.85× faster |
| Output reuse: add | 8 × 3, float64 | 660.0 | 171.5 | 3.85× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,195.0 | 830.0 | 3.85× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 257,840.0 | 66,860.0 | 3.86× faster |
| array equal | 3 elements | 1,475.8 | 382.5 | 3.86× faster |
| intp | scalar 1,024 | 344.5 | 89.3 | 3.86× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 52,580.0 | 13,620.0 | 3.86× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 61,030.5 | 15,801.0 | 3.86× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,146,168.7 | 296,471.2 | 3.87× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,317.5 | 340.8 | 3.87× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,625.0 | 420.0 | 3.87× faster |
| Output reuse: add | 32,768 elements, packed float64 | 12,491.3 | 3,227.7 | 3.87× faster |
| int64 | scalar 3 | 343.5 | 88.8 | 3.87× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 3,426.0 | 885.0 | 3.87× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,596.8 | 2,736.0 | 3.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,200.0 | 1,600.0 | 3.88× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 8,547.4 | 2,205.3 | 3.88× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 10,682.6 | 2,755.7 | 3.88× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,568.5 | 2,209.7 | 3.88× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,216.2 | 313.5 | 3.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,700.0 | 2,500.0 | 3.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,550.0 | 3,750.0 | 3.88× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,254.3 | 838.3 | 3.88× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 3,281.0 | 845.0 | 3.88× faster |
| Output reuse: multiply | 99 × 331, float64, column-major input and output | 12,934.9 | 3,330.5 | 3.88× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 3,498.5 | 900.0 | 3.89× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,111.8 | 286.0 | 3.89× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 3,293.7 | 847.3 | 3.89× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 3,500.0 | 900.0 | 3.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,500.0 | 900.0 | 3.89× faster |
| Output reuse: subtract | 8 × 3, float64 | 632.0 | 162.5 | 3.89× faster |
| Column-major output: add | 99 × 331, float64, transposed | 12,878.4 | 3,309.6 | 3.89× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,234.0 | 830.5 | 3.89× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 9,770.5 | 2,509.0 | 3.89× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 154,847.3 | 39,761.0 | 3.89× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,454.8 | 373.5 | 3.89× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,105,540.0 | 1,310,680.0 | 3.90× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,171.5 | 2,865.5 | 3.90× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,950.0 | 500.0 | 3.90× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 4,256.1 | 1,091.2 | 3.90× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 3,261.7 | 835.9 | 3.90× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 1,143.8 | 293.0 | 3.90× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 3,421.0 | 876.0 | 3.91× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,442.2 | 880.9 | 3.91× faster |
| bitwise or | 1,024 elements | 1,123.4 | 287.4 | 3.91× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 568.0 | 145.3 | 3.91× faster |
| Output reuse: invert | 512 × 3, int64 | 1,192.8 | 304.8 | 3.91× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 85,033.0 | 21,707.5 | 3.92× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 3,299.0 | 842.0 | 3.92× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 870.5 | 222.2 | 3.92× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,847.0 | 2,768.3 | 3.92× faster |
| rollaxis | 16 × 64 | 672.0 | 171.5 | 3.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,599.7 | 1,428.2 | 3.92× faster |
| array equal | 1,024 elements | 2,135.0 | 544.3 | 3.92× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 660,028.2 | 168,219.5 | 3.92× faster |
| Column-major output: negative | 99 × 331, float64, transposed | 10,461.4 | 2,665.6 | 3.92× faster |
| array equiv | 1,024 elements | 2,539.8 | 647.0 | 3.93× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 7,924.6 | 2,017.5 | 3.93× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,105.5 | 281.2 | 3.93× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,451.5 | 878.0 | 3.93× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 3,491.0 | 888.0 | 3.93× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 4,693.0 | 1,193.0 | 3.93× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 3,262.0 | 829.0 | 3.93× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,200.0 | 3,099.9 | 3.94× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 584.4 | 148.4 | 3.94× faster |
| Array protocol: reversed | 1,024 int64 elements | 33,266.0 | 8,449.2 | 3.94× faster |
| variable-count repeat | 512 elements, float64, contiguous | 16,150.0 | 4,100.0 | 3.94× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,974.3 | 2,786.0 | 3.94× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,132,640.0 | 1,302,860.0 | 3.94× faster |
| integer operator.add | 1,024 elements, int64 | 1,154.0 | 292.9 | 3.94× faster |
| vstack | 1,024 elements | 2,896.0 | 734.5 | 3.94× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,209.0 | 1,067.2 | 3.94× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,099.9 | 1,800.0 | 3.94× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 3,550.0 | 900.0 | 3.94× faster |
| 2D vector negation | pre-existing rows | 439.2 | 111.2 | 3.95× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,059,929.5 | 268,395.8 | 3.95× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 989,048.2 | 250,341.5 | 3.95× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 7,864.9 | 1,989.5 | 3.95× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 9,569.8 | 2,420.0 | 3.95× faster |
| Output reuse: positive | 512 × 3, float64 | 963.5 | 243.5 | 3.96× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 7,824.6 | 1,977.2 | 3.96× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 522.5 | 132.0 | 3.96× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,495.0 | 630.0 | 3.96× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,324.7 | 839.5 | 3.96× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,150.0 | 1,300.0 | 3.96× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,406.0 | 1,868.0 | 3.96× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 1,339.3 | 337.2 | 3.97× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 8,396.5 | 2,114.0 | 3.97× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 801,943.0 | 201,849.0 | 3.97× faster |
| searchsorted | 1,024 elements | 14,691.2 | 3,693.7 | 3.98× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 1,146.9 | 288.3 | 3.98× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 5,263.5 | 1,323.0 | 3.98× faster |
| Arguments: take clip | 8 × 3, float64 | 1,215.7 | 305.5 | 3.98× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,350.0 | 3,100.0 | 3.98× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 8,331.6 | 2,091.2 | 3.98× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 7,894.7 | 1,980.7 | 3.99× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,530.0 | 3,390.0 | 3.99× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,076.2 | 1,770.7 | 4.00× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 3,518.0 | 880.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 1,599.9 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,799.9 | 700.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,200.1 | 1,800.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 750.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,400.0 | 600.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,200.0 | 300.0 | 4.00× faster |
| stack | 1,024 elements | 3,850.0 | 962.3 | 4.00× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 4,066.7 | 1,015.8 | 4.00× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,131.0 | 782.0 | 4.00× faster |
| Output reuse: multiply | 8 × 3, float64 | 634.8 | 158.5 | 4.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 572.7 | 143.0 | 4.01× faster |
| amin | 1,024 elements | 1,578.0 | 393.9 | 4.01× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 4,752.6 | 1,186.0 | 4.01× faster |
| integer operator.invert | 1,024 elements, int64 | 1,060.8 | 264.6 | 4.01× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,290.2 | 571.1 | 4.01× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 3,491.5 | 870.0 | 4.01× faster |
| flatnonzero | 3 elements | 1,104.0 | 274.7 | 4.02× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,115.6 | 277.3 | 4.02× faster |
| isposinf | 1,024 elements | 2,911.0 | 723.5 | 4.02× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,500.0 | 3,600.0 | 4.03× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,370.0 | 340.0 | 4.03× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,450.0 | 1,600.0 | 4.03× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,100.0 | 3,000.0 | 4.03× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 10,597.0 | 2,627.0 | 4.03× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 1,232.5 | 304.5 | 4.05× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 61,849.5 | 15,273.0 | 4.05× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,050.0 | 1,000.0 | 4.05× faster |
| squared length | 128 values, stepped bool | 329.2 | 81.3 | 4.05× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 895,910.5 | 221,069.2 | 4.05× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,600.0 | 3,600.0 | 4.06× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 181,740.0 | 44,800.0 | 4.06× faster |
| positive | 1,024 elements | 836.3 | 206.1 | 4.06× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,172.5 | 2,753.0 | 4.06× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 527,066.7 | 129,767.8 | 4.06× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,227.6 | 302.2 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,500.0 | 1,600.0 | 4.06× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,500.0 | 1,600.0 | 4.06× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,200.0 | 3,000.0 | 4.07× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 62,826.0 | 15,445.8 | 4.07× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,609.3 | 2,114.3 | 4.07× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,915.0 | 470.0 | 4.07× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,407.8 | 345.3 | 4.08× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,899.9 | 1,200.0 | 4.08× faster |
| Arguments: full array fill | 512 × 3, float64 | 3,350.0 | 820.0 | 4.09× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,226.4 | 300.0 | 4.09× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,408.6 | 344.5 | 4.09× faster |
| Output reuse: maximum | 8 × 3, float64 | 631.7 | 154.5 | 4.09× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 1,243.7 | 304.0 | 4.09× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,369.5 | 1,067.6 | 4.09× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,113.7 | 271.9 | 4.10× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,334.7 | 2,034.5 | 4.10× faster |
| arange: float dtype | 576 elements | 714.0 | 174.3 | 4.10× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 323.4 | 78.9 | 4.10× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 88,160.5 | 21,489.0 | 4.10× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,493.0 | 2,800.5 | 4.10× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 616,772.7 | 150,133.0 | 4.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,399.9 | 1,800.0 | 4.11× faster |
| 2D vector addition | existing row, tuple as right operand | 756.9 | 184.0 | 4.11× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 490,220.0 | 118,920.0 | 4.12× faster |
| all | 1,024 elements | 3,012.3 | 730.4 | 4.12× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,600.0 | 1,600.0 | 4.12× faster |
| Output reuse: not equal | 8 × 3, float64 | 645.5 | 156.3 | 4.13× faster |
| Output reuse: round | 512 × 3, float64 | 1,687.3 | 408.2 | 4.13× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 810,948.5 | 196,208.0 | 4.13× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,650.0 | 3,300.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,899.9 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 9,735.7 | 2,349.2 | 4.14× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,602.3 | 1,110.5 | 4.14× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,629.2 | 634.3 | 4.15× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 580,765.5 | 140,047.5 | 4.15× faster |
| clip | 16 × 16, int64, broadcast array bounds | 3,726.5 | 898.5 | 4.15× faster |
| integer operator.bitwise and | 3 elements, int64 | 472.1 | 113.7 | 4.15× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,050.0 | 2,900.0 | 4.16× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,807.4 | 1,396.9 | 4.16× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,354.3 | 566.0 | 4.16× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,061.7 | 1,455.9 | 4.16× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,291.4 | 1,270.7 | 4.16× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 615,601.5 | 147,806.8 | 4.16× faster |
| divmod | 3 elements | 1,158.2 | 278.0 | 4.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,500.0 | 1,800.0 | 4.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| integer divide | 3 elements, int64 | 988.0 | 237.0 | 4.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,286.7 | 308.6 | 4.17× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,295.0 | 550.0 | 4.17× faster |
| determinant | 32 × 32 | 10,917.0 | 2,616.2 | 4.17× faster |
| integer operator.bitwise or | 3 elements, int64 | 476.5 | 114.2 | 4.17× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 43,704.0 | 10,464.5 | 4.18× faster |
| integer operator.equal | 3 elements, int64 | 473.8 | 113.4 | 4.18× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,880.1 | 928.1 | 4.18× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,780.5 | 5,209.4 | 4.18× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,800.0 | 3,300.0 | 4.18× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,395.0 | 2,724.5 | 4.18× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,134.4 | 271.1 | 4.18× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,300.1 | 2,700.0 | 4.19× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,480.0 | 1,070.0 | 4.19× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,700.1 | 1,600.0 | 4.19× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,700.1 | 1,600.0 | 4.19× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 21,527.7 | 5,140.2 | 4.19× faster |
| Arguments: searchsorted right | 8 elements | 1,111.0 | 265.2 | 4.19× faster |
| operator.left shift | 3 elements | 507.6 | 121.2 | 4.19× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 10,816.0 | 2,581.5 | 4.19× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,271.1 | 303.1 | 4.19× faster |
| integer true divide | 3 elements, int64 | 977.6 | 232.8 | 4.20× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,208.7 | 2,668.5 | 4.20× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 760.4 | 180.9 | 4.20× faster |
| integer operator.add | 3 elements, int64 | 468.3 | 111.2 | 4.21× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,900.1 | 3,300.0 | 4.21× faster |
| diff | 1,024 elements | 2,712.3 | 643.0 | 4.22× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 3,643.0 | 863.0 | 4.22× faster |
| Arguments: unravel index order | 512 coordinates, F order | 13,640.0 | 3,230.0 | 4.22× faster |
| Output reuse: greater | 8 × 3, float64 | 639.0 | 151.2 | 4.22× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,775.0 | 420.0 | 4.23× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 926.7 | 219.2 | 4.23× faster |
| integer operator.less | 3 elements, int64 | 467.2 | 110.5 | 4.23× faster |
| Array protocol: contains | 1,024 int64 elements | 2,289.8 | 541.3 | 4.23× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 337.5 | 79.7 | 4.24× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,610.7 | 2,267.0 | 4.24× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,556.5 | 1,781.7 | 4.24× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,300.0 | 2,900.0 | 4.24× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 553,494.3 | 130,356.3 | 4.25× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,799.9 | 1,600.0 | 4.25× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 474,832.0 | 111,636.5 | 4.25× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,690.8 | 397.5 | 4.25× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,839.5 | 5,133.2 | 4.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 339.1 | 79.7 | 4.25× faster |
| 3D vector addition | existing row, tuple as right operand | 795.9 | 187.0 | 4.26× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 346,810.0 | 81,494.3 | 4.26× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,800.0 | 2,300.0 | 4.26× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 907,680.0 | 212,960.0 | 4.26× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,367.5 | 320.7 | 4.26× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,650.0 | 3,200.0 | 4.27× faster |
| Output reuse: minimum | 8 × 3, float64 | 667.8 | 156.5 | 4.27× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 798,052.8 | 186,814.7 | 4.27× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,720.5 | 2,041.2 | 4.27× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| copy | 1,024 elements | 857.3 | 200.5 | 4.28× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,296.1 | 303.1 | 4.28× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,693.4 | 1,097.7 | 4.28× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,941.4 | 5,130.5 | 4.28× faster |
| Output reuse: equal | 8 × 3, float64 | 652.2 | 152.5 | 4.28× faster |
| integer operator.subtract | 3 elements, int64 | 472.0 | 110.4 | 4.28× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,359.4 | 5,226.2 | 4.28× faster |
| identity | 32 × 32 | 2,101.0 | 490.8 | 4.28× faster |
| operator.xor | 3 elements | 490.3 | 114.5 | 4.28× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 11,866.7 | 2,771.4 | 4.28× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 474,883.2 | 110,882.3 | 4.28× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| linalg.det | 32 × 32 | 11,172.0 | 2,605.7 | 4.29× faster |
| array equiv | 3 elements | 1,966.0 | 458.5 | 4.29× faster |
| copy | 3 elements | 551.0 | 128.5 | 4.29× faster |
| Array protocol: iter | 3 int64 elements | 626.9 | 146.1 | 4.29× faster |
| Output reuse: copysign | 8 × 3, float64 | 687.5 | 160.3 | 4.29× faster |
| 2D vector subtraction | existing row, tuple as right operand | 785.5 | 183.0 | 4.29× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 495,786.8 | 115,483.2 | 4.29× faster |
| Output reuse: greater equal | 8 × 3, float64 | 647.5 | 150.7 | 4.30× faster |
| Output reuse: less equal | 8 × 3, float64 | 653.0 | 152.0 | 4.30× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,221.5 | 1,913.5 | 4.30× faster |
| Output reuse: less | 8 × 3, float64 | 651.0 | 151.5 | 4.30× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,300.0 | 1,000.0 | 4.30× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,642.2 | 2,474.7 | 4.30× faster |
| integer operator.greater equal | 3 elements, int64 | 477.0 | 110.9 | 4.30× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 22,118.4 | 5,142.6 | 4.30× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,081.8 | 1,644.3 | 4.31× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 649.9 | 4.31× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 554,389.0 | 128,665.0 | 4.31× faster |
| interp.unordered | 3 elements | 1,038.5 | 241.0 | 4.31× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 3,721.0 | 863.5 | 4.31× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,320.5 | 306.3 | 4.31× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 758.7 | 175.8 | 4.32× faster |
| Array method: any | 3 elements | 1,584.2 | 367.0 | 4.32× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,138.3 | 263.7 | 4.32× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 494,252.5 | 114,476.8 | 4.32× faster |
| integer operator.greater | 3 elements, int64 | 474.0 | 109.7 | 4.32× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,815.0 | 420.0 | 4.32× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,630.0 | 840.0 | 4.32× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 554,471.8 | 128,294.2 | 4.32× faster |
| trace | 32 × 32 | 1,261.2 | 291.7 | 4.32× faster |
| integer positive | 1,024 elements, int64 | 897.2 | 207.5 | 4.32× faster |
| clip | 1,024 elements | 2,766.7 | 639.1 | 4.33× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 347,602.8 | 80,240.5 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,311.7 | 302.7 | 4.33× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,820.0 | 420.0 | 4.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 300.0 | 4.33× faster |
| integer operator.multiply | 3 elements, int64 | 475.2 | 109.5 | 4.34× faster |
| identity | 2 × 2 | 1,625.2 | 374.5 | 4.34× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,775.0 | 1,330.0 | 4.34× faster |
| allclose | 1,024 elements | 20,926.7 | 4,817.8 | 4.34× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,284.8 | 295.7 | 4.34× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,746.7 | 402.0 | 4.35× faster |
| Arguments: full like array fill | 512 × 3, float64 | 3,520.0 | 810.0 | 4.35× faster |
| integer operator.less equal | 3 elements, int64 | 474.4 | 109.1 | 4.35× faster |
| 2D vector addition | existing row, tuple as left operand | 761.2 | 175.1 | 4.35× faster |
| Array protocol: iter | 1,024 int64 elements | 35,781.5 | 8,222.1 | 4.35× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 407,366.8 | 93,564.5 | 4.35× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 754.2 | 173.2 | 4.36× faster |
| operator.xor | 1,024 elements | 1,244.2 | 285.6 | 4.36× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,050.0 | 699.9 | 4.36× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 349,872.0 | 80,251.2 | 4.36× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,076.2 | 2,539.8 | 4.36× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 906.2 | 207.7 | 4.36× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,136.7 | 260.2 | 4.37× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 349,964.8 | 80,075.7 | 4.37× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,307.8 | 299.2 | 4.37× faster |
| vstack | 3 elements | 2,266.0 | 518.0 | 4.37× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 4,117.5 | 940.4 | 4.38× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 10,546.8 | 2,405.5 | 4.38× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,700.0 | 3,350.0 | 4.39× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,610.0 | 1,050.0 | 4.39× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,291.0 | 1,205.1 | 4.39× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,428.2 | 325.3 | 4.39× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,560.0 | 810.0 | 4.40× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,400.0 | 1,000.0 | 4.40× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,170.7 | 947.7 | 4.40× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 815,538.5 | 185,241.8 | 4.40× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,503.5 | 341.5 | 4.40× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 323.4 | 73.4 | 4.40× faster |
| integer operator.not equal | 3 elements, int64 | 477.3 | 108.4 | 4.40× faster |
| interp | 3 elements | 1,085.7 | 246.3 | 4.41× faster |
| cross | 1,024 × 3 | 26,769.0 | 6,070.6 | 4.41× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,440.0 | 780.0 | 4.41× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 404,938.5 | 91,776.8 | 4.41× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 334.4 | 75.8 | 4.41× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 324.2 | 73.4 | 4.41× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,566.5 | 1,940.2 | 4.42× faster |
| ravel multi index | 3 elements | 1,227.5 | 278.0 | 4.42× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,171.3 | 265.2 | 4.42× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 638,724.0 | 144,472.0 | 4.42× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,607.3 | 2,172.7 | 4.42× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 3,987.7 | 901.8 | 4.42× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,116.4 | 252.3 | 4.42× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 12,138.1 | 2,742.9 | 4.43× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,321.5 | 298.4 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,200.0 | 1,400.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 10,006.2 | 2,254.0 | 4.44× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,000.0 | 900.0 | 4.44× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,161.3 | 260.9 | 4.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,327.0 | 297.7 | 4.46× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,445.2 | 324.0 | 4.46× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,050.0 | 2,700.0 | 4.46× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 800.5 | 179.3 | 4.46× faster |
| 3D vector subtraction | existing row, tuple as left operand | 803.7 | 180.0 | 4.47× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,700.0 | 1,500.0 | 4.47× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,492.8 | 334.0 | 4.47× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 509,318.3 | 113,899.0 | 4.47× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 645,030.3 | 144,220.3 | 4.47× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 1,230.0 | 274.7 | 4.48× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,850.0 | 2,200.0 | 4.48× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,635.0 | 1,035.0 | 4.48× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,437.5 | 2,107.3 | 4.48× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,100.0 | 2,700.0 | 4.48× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 795.7 | 177.5 | 4.48× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,800.0 | 3,300.0 | 4.48× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 836.3 | 186.4 | 4.49× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 9,268.0 | 2,066.0 | 4.49× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,348.0 | 300.4 | 4.49× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,203.9 | 4,724.2 | 4.49× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,162.9 | 259.0 | 4.49× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,533.8 | 563.5 | 4.50× faster |
| 3D vector addition | existing row, tuple as left operand | 796.9 | 177.2 | 4.50× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,616.0 | 1,248.4 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,050.0 | 900.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 504,820.0 | 111,960.0 | 4.51× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,331.6 | 295.3 | 4.51× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,502.8 | 1,663.3 | 4.51× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,194.1 | 264.7 | 4.51× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,166.8 | 258.4 | 4.52× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 602,959.0 | 133,215.8 | 4.53× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,600.0 | 1,900.0 | 4.53× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,146.5 | 253.1 | 4.53× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 66,396.5 | 14,652.0 | 4.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,799.9 | 1,500.0 | 4.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,800.1 | 1,500.0 | 4.53× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,346.1 | 296.9 | 4.53× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,467.8 | 1,867.2 | 4.53× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,151.6 | 253.9 | 4.54× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 66,570.0 | 14,662.0 | 4.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,310.5 | 288.3 | 4.55× faster |
| operator.right shift | 3 elements | 554.1 | 121.9 | 4.55× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,578.1 | 1,226.6 | 4.55× faster |
| 2D vector subtraction | existing row, tuple as left operand | 801.5 | 176.1 | 4.55× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 24,583.5 | 5,401.5 | 4.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,400.0 | 4,700.0 | 4.55× faster |
| Column-major output: bitwise and | 99 × 331, int64, transposed | 18,224.7 | 4,002.6 | 4.55× faster |
| 3D vector subtraction | existing row, tuple as right operand | 842.7 | 185.0 | 4.55× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 512,277.8 | 112,391.0 | 4.56× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,400.0 | 1,400.0 | 4.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 1,049.9 | 4.57× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 437,451.3 | 95,651.0 | 4.57× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,868.8 | 408.0 | 4.58× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| vecdot | 3 elements | 903.2 | 197.0 | 4.59× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,165.6 | 253.9 | 4.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,050.0 | 1,100.0 | 4.59× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,407.8 | 524.2 | 4.59× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,774.2 | 4,735.5 | 4.60× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,750.0 | 598.0 | 4.60× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 6,101.5 | 1,323.5 | 4.61× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,720.0 | 590.0 | 4.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,150.0 | 900.0 | 4.61× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 3,348.0 | 726.0 | 4.61× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,215.2 | 263.3 | 4.62× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 437,665.0 | 94,707.0 | 4.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,800.0 | 3,200.0 | 4.62× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,309.0 | 282.8 | 4.63× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 6,247.0 | 1,349.5 | 4.63× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,466.5 | 316.8 | 4.63× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,313.3 | 283.6 | 4.63× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,183.6 | 255.5 | 4.63× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,180.1 | 254.7 | 4.63× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,510.0 | 1,620.0 | 4.64× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,174.2 | 253.1 | 4.64× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,195.3 | 1,334.5 | 4.64× faster |
| prod | 1,024 elements | 2,457.3 | 529.2 | 4.64× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,245.5 | 268.2 | 4.64× faster |
| rad2deg | 1,024 elements | 2,016.0 | 433.9 | 4.65× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,252.5 | 2,421.2 | 4.65× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,148.2 | 1,752.8 | 4.65× faster |
| copysign | 1,024 elements | 3,109.3 | 668.8 | 4.65× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,267.3 | 1,992.5 | 4.65× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,692.2 | 1,222.7 | 4.66× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,900.0 | 3,200.0 | 4.66× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,259.8 | 913.3 | 4.66× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,864.5 | 1,255.9 | 4.67× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,040.0 | 2,150.0 | 4.67× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,950.1 | 4,699.9 | 4.67× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 9,160.5 | 1,960.0 | 4.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,499.9 | 4,600.0 | 4.67× faster |
| round | 1,024 elements | 1,595.7 | 341.2 | 4.68× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,000.0 | 4,700.0 | 4.68× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 11,396.0 | 2,432.5 | 4.68× faster |
| Column-major output: bitwise xor | 99 × 331, int64, transposed | 19,096.4 | 4,074.7 | 4.69× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 305,660.0 | 65,200.0 | 4.69× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,552.0 | 1,396.9 | 4.69× faster |
| matmul | 3 elements | 896.0 | 190.9 | 4.69× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,550.1 | 4,800.0 | 4.70× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 52,789.5 | 11,229.5 | 4.70× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,100.1 | 4,700.0 | 4.70× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,100.1 | 4,700.0 | 4.70× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,570.7 | 1,396.9 | 4.70× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 8,418.0 | 1,789.5 | 4.70× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,162.1 | 246.9 | 4.71× faster |
| degrees | 1,024 elements | 2,042.4 | 433.9 | 4.71× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 12,440.5 | 2,642.5 | 4.71× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,557.3 | 330.5 | 4.71× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 37,812.5 | 8,025.0 | 4.71× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 145,835.5 | 30,949.5 | 4.71× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,495.5 | 2,439.5 | 4.71× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 795.5 | 168.7 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,215.6 | 257.8 | 4.72× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,860.0 | 1,030.0 | 4.72× faster |
| Output reuse: bitwise and | 99 × 331, int64, column-major input and output | 17,453.2 | 3,698.0 | 4.72× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 143,444.0 | 30,373.5 | 4.72× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,199.9 | 4,699.9 | 4.72× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,290.0 | 1,755.0 | 4.72× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 307,340.0 | 65,020.0 | 4.73× faster |
| trace | 1 × 3 | 1,273.2 | 269.3 | 4.73× faster |
| full like | 1,024 elements | 1,432.0 | 302.8 | 4.73× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 3,401.0 | 717.0 | 4.74× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,258.3 | 1,319.2 | 4.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,300.1 | 4,700.0 | 4.74× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 921,878.8 | 194,184.3 | 4.75× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,500.0 | 2,000.0 | 4.75× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,304.0 | 1,748.0 | 4.75× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,947.5 | 2,304.2 | 4.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,113.3 | 234.0 | 4.76× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 9,775.3 | 2,052.5 | 4.76× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 501,144.5 | 105,223.7 | 4.76× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 8,455.3 | 1,774.8 | 4.76× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 832.0 | 174.5 | 4.77× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 74,196.5 | 15,563.0 | 4.77× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 3,374.5 | 707.0 | 4.77× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 5,291.8 | 1,108.6 | 4.77× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,450.0 | 4,700.0 | 4.78× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,300.0 | 900.0 | 4.78× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 8,582.8 | 1,794.3 | 4.78× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 3,277.0 | 685.0 | 4.78× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,813.3 | 587.5 | 4.79× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.1 | 1,900.0 | 4.79× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,857.0 | 1,848.8 | 4.79× faster |
| fromiter | 1,024 elements | 18,600.0 | 3,875.0 | 4.80× faster |
| Arguments: full like dtype | 8 × 3, int64 | 1,454.5 | 303.0 | 4.80× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 63,640.5 | 13,250.8 | 4.80× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 26,113.9 | 5,432.7 | 4.81× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,599.9 | 4,700.0 | 4.81× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 155,193.7 | 32,264.0 | 4.81× faster |
| around | 1,024 elements | 1,825.0 | 379.2 | 4.81× faster |
| coplanar: integer points | 10,000 elements | 114,517.5 | 23,794.5 | 4.81× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 27,987.5 | 5,812.5 | 4.82× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 53,358.5 | 11,077.0 | 4.82× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 3,190.0 | 662.0 | 4.82× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 8,935.5 | 1,854.0 | 4.82× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,142.2 | 2,103.3 | 4.82× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 35,928.0 | 7,446.5 | 4.82× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 3,257.0 | 675.0 | 4.83× faster |
| full like | 3 elements | 1,138.7 | 235.8 | 4.83× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 35,939.0 | 7,436.5 | 4.83× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 736,480.0 | 152,380.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| meshgrid | two 32-element vectors | 14,086.7 | 2,913.3 | 4.84× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,278.5 | 677.5 | 4.84× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 9,372.7 | 1,935.3 | 4.84× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,102.0 | 4,560.5 | 4.85× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,894.1 | 803.5 | 4.85× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,454.3 | 505.7 | 4.85× faster |
| Arguments: fromiter count | 512 Python integers | 9,150.0 | 1,885.0 | 4.85× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,460.0 | 1,330.0 | 4.86× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 28,900.0 | 5,950.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,057.5 | 2,276.5 | 4.86× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 3,547.0 | 730.0 | 4.86× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 154,341.5 | 31,730.5 | 4.86× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 68,959.5 | 14,164.8 | 4.87× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 3,329.0 | 683.0 | 4.87× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 562,555.5 | 115,412.5 | 4.87× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 3,393.0 | 696.0 | 4.87× faster |
| unique: return index | 512 elements | 15,720.0 | 3,220.0 | 4.88× faster |
| moveaxis | 16 × 64 | 2,244.5 | 459.8 | 4.88× faster |
| full | 3 elements | 855.2 | 175.0 | 4.89× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 10,409.5 | 2,129.8 | 4.89× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 155,077.0 | 31,708.5 | 4.89× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,947.3 | 806.6 | 4.89× faster |
| Arguments: ones dtype | 8 × 3, int64 | 1,072.0 | 219.0 | 4.89× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 3,332.0 | 680.0 | 4.90× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 78,733.4 | 16,066.7 | 4.90× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 39,700.0 | 8,100.0 | 4.90× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 24,984.1 | 5,094.7 | 4.90× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,898.2 | 590.8 | 4.91× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,850.0 | 1,600.0 | 4.91× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 561,091.5 | 114,223.7 | 4.91× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,100.1 | 4,700.0 | 4.91× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 3,416.0 | 695.0 | 4.92× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,400.0 | 1,300.0 | 4.92× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 38,500.0 | 7,812.5 | 4.93× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,450.0 | 700.0 | 4.93× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,200.1 | 4,500.0 | 4.93× faster |
| isclose | 1,024 elements | 18,968.0 | 3,840.7 | 4.94× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 3,581.0 | 725.0 | 4.94× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 152,646.0 | 30,898.0 | 4.94× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 79,100.0 | 16,000.0 | 4.94× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 30,274.0 | 6,122.0 | 4.95× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 10,890.0 | 2,201.7 | 4.95× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 3,062.0 | 619.0 | 4.95× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,155.9 | 233.6 | 4.95× faster |
| logical and: int64 / int scalar first | 576 elements | 2,234.3 | 451.2 | 4.95× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,782.5 | 561.7 | 4.95× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,740.0 | 1,965.0 | 4.96× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 35,937 elements | 160,880.0 | 32,440.0 | 4.96× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 700.5 | 141.0 | 4.97× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 724.3 | 145.7 | 4.97× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,925.7 | 387.5 | 4.97× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 3,644.0 | 732.0 | 4.98× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 7,695.0 | 1,544.7 | 4.98× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,133.6 | 227.3 | 4.99× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 3,671.0 | 736.0 | 4.99× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 3,477.0 | 697.0 | 4.99× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 3,408.0 | 682.0 | 5.00× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,278.9 | 4,457.4 | 5.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,999.9 | 4,400.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| in-place add | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place subtract | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place subtract | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place multiply | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place mod | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 15,283.7 | 3,049.0 | 5.01× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 9,173.5 | 1,829.5 | 5.01× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,600.0 | 4,300.0 | 5.02× faster |
| broadcast to | 1,024 elements | 2,199.0 | 437.7 | 5.02× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 391,236.8 | 77,786.0 | 5.03× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,576.8 | 1,705.0 | 5.03× faster |
| hstack | 1,024 elements | 2,346.5 | 466.1 | 5.03× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,650.0 | 4,300.0 | 5.03× faster |
| nonzero | 1,024 elements | 4,279.7 | 849.5 | 5.04× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,687.1 | 532.8 | 5.04× faster |
| flatnonzero | 1,024 elements | 4,740.0 | 938.5 | 5.05× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 145,004.2 | 28,706.5 | 5.05× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,099.9 | 1,600.0 | 5.06× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 598,633.3 | 118,097.0 | 5.07× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,550.0 | 700.0 | 5.07× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 29,057.5 | 5,728.5 | 5.07× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,586.8 | 1,494.5 | 5.08× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 236,437.0 | 46,543.7 | 5.08× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 41,487.5 | 8,162.5 | 5.08× faster |
| Column-major output: add | 99 × 331, int64, transposed | 20,327.9 | 3,996.2 | 5.09× faster |
| moveaxis | 1 × 3 | 2,240.2 | 440.2 | 5.09× faster |
| Output reuse: hypot | 8 × 3, float64 | 739.8 | 145.3 | 5.09× faster |
| Output reuse: add | 99 × 331, int64, column-major input and output | 19,314.2 | 3,791.1 | 5.09× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 3,389.0 | 665.0 | 5.10× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 604,376.7 | 118,519.0 | 5.10× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 29,180.5 | 5,721.5 | 5.10× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 654,284.8 | 128,268.7 | 5.10× faster |
| integer operator.positive | 1,024 elements, int64 | 957.4 | 187.6 | 5.10× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 720,709.5 | 141,230.0 | 5.10× faster |
| Arguments: ones dtype | 512 × 3, int64 | 1,585.0 | 310.0 | 5.11× faster |
| broadcast to | 3 elements | 2,161.0 | 422.5 | 5.11× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 717.5 | 140.2 | 5.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,872.5 | 1,144.8 | 5.13× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 605,458.8 | 117,954.5 | 5.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,822.0 | 1,134.0 | 5.13× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 9,784,340.0 | 1,904,160.0 | 5.14× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 93,224.8 | 18,134.2 | 5.14× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 17,522.4 | 3,405.8 | 5.14× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,174.2 | 228.1 | 5.15× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 2,967.0 | 576.0 | 5.15× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,854.0 | 1,718.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,700.1 | 1,300.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.1 | 1,300.0 | 5.15× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,050.0 | 1,950.0 | 5.15× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 556,037.5 | 107,882.7 | 5.15× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 157,710.0 | 30,589.5 | 5.16× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,405.3 | 1,630.0 | 5.16× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,809.0 | 1,512.2 | 5.16× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,416.0 | 1,048.8 | 5.16× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 599.9 | 5.17× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 93,879.5 | 18,157.8 | 5.17× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 3,021.0 | 584.0 | 5.17× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 594,676.0 | 114,934.3 | 5.17× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 4,944,120.0 | 954,620.0 | 5.18× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 3,419.5 | 660.0 | 5.18× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,405.5 | 1,621.5 | 5.18× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 2,318.0 | 447.0 | 5.19× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 5,830.5 | 1,124.3 | 5.19× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 78,025.0 | 15,033.3 | 5.19× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 509,450.0 | 98,152.2 | 5.19× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 21,075.0 | 4,060.0 | 5.19× faster |
| full | 1,024 elements | 1,168.7 | 225.0 | 5.19× faster |
| Output reuse: divmod | 512 × 3, float64 | 22,027.0 | 4,236.8 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 55,304.0 | 10,607.7 | 5.21× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 7,487.0 | 1,436.0 | 5.21× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 1,169.3 | 224.2 | 5.21× faster |
| logical and: int64 / int scalar | 576 elements | 2,217.0 | 424.5 | 5.22× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,907.5 | 1,513.7 | 5.22× faster |
| broadcast shapes | 3 elements | 1,261.7 | 241.5 | 5.22× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,455.7 | 1,617.8 | 5.23× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,799.9 | 1,300.0 | 5.23× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 650.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,800.1 | 1,300.0 | 5.23× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 659,004.5 | 125,978.5 | 5.23× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 230,960.0 | 44,140.0 | 5.23× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 3,514.0 | 671.0 | 5.24× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,577.8 | 3,736.7 | 5.24× faster |
| in-place right shift | 3 elements | 1,049.9 | 200.0 | 5.25× faster |
| broadcast shapes | 1,024 elements | 1,262.8 | 240.5 | 5.25× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 8,873.0 | 1,689.3 | 5.25× faster |
| Output reuse: bitwise xor | 99 × 331, int64, column-major input and output | 18,486.5 | 3,512.7 | 5.26× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,850.0 | 1,300.0 | 5.27× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 513,533.2 | 97,361.5 | 5.27× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,716.8 | 1,083.2 | 5.28× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 3,073.0 | 582.0 | 5.28× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,696.1 | 321.1 | 5.28× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 2,342.0 | 442.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,650.0 | 500.0 | 5.30× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 2,850.2 | 537.5 | 5.30× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,970.0 | 560.0 | 5.30× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,839.8 | 1,666.5 | 5.30× faster |
| 2D vector cross product | pre-existing rows | 466.8 | 88.0 | 5.31× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.1 | 1,300.0 | 5.31× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.1 | 1,300.0 | 5.31× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 183,117.5 | 34,482.7 | 5.31× faster |
| Arguments: unique equal nan | 512 elements | 13,820.0 | 2,600.0 | 5.32× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 82,067.5 | 15,433.5 | 5.32× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,883.2 | 1,481.5 | 5.32× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 26,320.0 | 4,945.0 | 5.32× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,632.8 | 3,687.8 | 5.32× faster |
| in-place bitwise and | 1,024 elements | 1,599.9 | 300.0 | 5.33× faster |
| in-place bitwise xor | 1,024 elements | 1,599.9 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,515.3 | 1,595.2 | 5.34× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 12,980.0 | 2,420.0 | 5.36× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,473.0 | 1,575.8 | 5.38× faster |
| fabs | 1,024 elements | 2,573.5 | 478.5 | 5.38× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,433.2 | 1,567.8 | 5.38× faster |
| Array protocol: repr | 1,024 int64 elements | 32,948.0 | 6,124.7 | 5.38× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 1,300.0 | 5.38× faster |
| integer operator.matmul | 3 elements, int64 | 914.4 | 169.8 | 5.39× faster |
| indices | 32 × 32 | 4,153.0 | 771.0 | 5.39× faster |
| Array method: mean | 1,024 elements | 2,824.7 | 524.2 | 5.39× faster |
| where | 3 elements | 1,025.0 | 190.1 | 5.39× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,913.7 | 1,096.5 | 5.39× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 23,882.0 | 4,419.2 | 5.40× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 2,930.0 | 542.0 | 5.41× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,900.0 | 2,200.0 | 5.41× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,250.0 | 600.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 1,200.0 | 5.42× faster |
| integer operator.true divide | 3 elements, int64 | 1,039.8 | 191.8 | 5.42× faster |
| Arguments: index range | 8 × 3, float64 | 2,397.3 | 442.0 | 5.42× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 2,886.0 | 532.0 | 5.42× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 14,482.0 | 2,669.0 | 5.43× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,350.0 | 800.0 | 5.44× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 18,355.7 | 3,374.7 | 5.44× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,207,180.0 | 956,020.0 | 5.45× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,633.2 | 1,583.5 | 5.45× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 7,994.7 | 1,466.3 | 5.45× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,000.0 | 2,200.0 | 5.45× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 19,374.3 | 3,549.8 | 5.46× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,517,640.0 | 1,925,620.0 | 5.46× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 11,041.0 | 2,018.0 | 5.47× faster |
| Output reuse: left shift | 8 × 3, int64 | 739.5 | 135.0 | 5.48× faster |
| hypot | 1,024 elements | 5,312.8 | 969.8 | 5.48× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,110.3 | 2,027.8 | 5.48× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 6,348.5 | 1,158.0 | 5.48× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,127.0 | 1,117.6 | 5.48× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,162.0 | 1,123.0 | 5.49× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 149,687.0 | 27,242.5 | 5.49× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| in-place add | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place true divide | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,300.1 | 2,600.0 | 5.50× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 2,967.0 | 539.0 | 5.50× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,030.0 | 550.0 | 5.51× faster |
| Output reuse: mean | 512 × 3, float64 | 10,484.8 | 1,902.0 | 5.51× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 17,864.0 | 3,238.0 | 5.52× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 6,384.0 | 1,157.0 | 5.52× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 6,408.0 | 1,161.0 | 5.52× faster |
| Output reuse: bitwise or | 99 × 331, int64, column-major input and output | 18,968.1 | 3,435.6 | 5.52× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,400.0 | 1,700.0 | 5.53× faster |
| outer | 1,024 elements | 16,737.0 | 3,026.8 | 5.53× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,550.0 | 1,000.0 | 5.55× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,606.5 | 1,369.7 | 5.55× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,079.5 | 1,094.8 | 5.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,829.7 | 689.5 | 5.55× faster |
| Output reuse: right shift | 8 × 3, int64 | 768.0 | 138.3 | 5.56× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,216.0 | 2,016.7 | 5.56× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,035.0 | 1,085.0 | 5.56× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 2,541.5 | 455.5 | 5.58× faster |
| right shift | 1,024 elements | 1,901.4 | 340.6 | 5.58× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,699.9 | 1,200.0 | 5.58× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,700.0 | 1,200.0 | 5.58× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.1 | 1,200.0 | 5.58× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,700.1 | 1,200.0 | 5.58× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,443.0 | 4,009.4 | 5.60× faster |
| Column-major output: add | 128 × 256, int64, transposed | 19,337.8 | 3,453.4 | 5.60× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,599.9 | 1,000.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| linspace: dtype=int64 | 512 samples | 7,625.0 | 1,360.0 | 5.61× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 18,946.1 | 3,376.1 | 5.61× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,639.0 | 1,538.0 | 5.62× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 724,177.5 | 128,899.8 | 5.62× faster |
| left shift | 1,024 elements | 1,572.9 | 279.9 | 5.62× faster |
| searchsorted | 3 elements | 1,016.2 | 180.7 | 5.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,750.0 | 1,200.0 | 5.62× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 78,049.0 | 13,854.0 | 5.63× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 2,569.0 | 455.5 | 5.64× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,782.0 | 493.0 | 5.64× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 2,965.0 | 525.0 | 5.65× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,124.2 | 1,083.6 | 5.65× faster |
| Column-major output: bitwise or | 99 × 331, int64, transposed | 22,329.1 | 3,949.3 | 5.65× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,521.1 | 3,979.3 | 5.66× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 22,370.7 | 3,949.6 | 5.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,400.0 | 600.0 | 5.67× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 659.3 | 116.3 | 5.67× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,486.7 | 3,961.7 | 5.68× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,747.7 | 307.8 | 5.68× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 19,253.4 | 3,390.3 | 5.68× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,100.0 | 1,600.0 | 5.69× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 6,574.5 | 1,155.5 | 5.69× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,006.3 | 703.9 | 5.69× faster |
| random.randint | 1,024 elements | 12,541.3 | 2,202.0 | 5.70× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 22,462.1 | 3,943.0 | 5.70× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 802.8 | 140.7 | 5.70× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,850.0 | 1,200.0 | 5.71× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,630.1 | 3,963.7 | 5.71× faster |
| zeros like | 1,024 elements | 1,564.6 | 273.7 | 5.72× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,267.5 | 1,970.0 | 5.72× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 485,100.0 | 84,800.0 | 5.72× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,765.0 | 1,880.0 | 5.73× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,022.3 | 702.3 | 5.73× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,941.4 | 687.9 | 5.73× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,326.8 | 1,451.7 | 5.74× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,048.0 | 1,053.5 | 5.74× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,186.5 | 1,425.0 | 5.74× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,183.7 | 1,076.0 | 5.75× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 475,280.0 | 82,660.0 | 5.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,899.9 | 1,200.0 | 5.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,899.9 | 1,200.0 | 5.75× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 10,431.2 | 1,812.3 | 5.76× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 747.0 | 129.8 | 5.76× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 19,273.9 | 3,345.4 | 5.76× faster |
| repeat | 3 elements | 1,089.3 | 189.0 | 5.76× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 480,044.2 | 83,252.3 | 5.77× faster |
| Arguments: index range | 512 × 3, float64 | 30,115.0 | 5,220.0 | 5.77× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 450.0 | 5.78× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 450.0 | 5.78× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,319.3 | 1,439.5 | 5.78× faster |
| sort | 1,024 elements, non-monotonic, repeated | 22,372.5 | 3,865.0 | 5.79× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 765.3 | 132.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,100.0 | 2,600.0 | 5.81× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 536,744.7 | 92,287.5 | 5.82× faster |
| interp | 1,024 elements | 8,429.0 | 1,443.2 | 5.84× faster |
| zeros like: dtype=bool | 8 elements | 1,170.0 | 200.0 | 5.85× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,093.8 | 1,041.2 | 5.85× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,631,640.0 | 449,240.0 | 5.86× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 4,266.8 | 728.0 | 5.86× faster |
| sum | 1,024 elements | 1,841.7 | 314.2 | 5.86× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,357.7 | 572.7 | 5.86× faster |
| Output reuse: invert | 99 × 331, int64, column-major input and output | 18,060.5 | 3,078.4 | 5.87× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,264.3 | 1,406.7 | 5.87× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,400.0 | 1,600.0 | 5.87× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,400.0 | 1,600.0 | 5.87× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 160,823.0 | 27,270.5 | 5.90× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 10,104.8 | 1,712.7 | 5.90× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,750.0 | 2,500.0 | 5.90× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 534,776.3 | 90,565.0 | 5.90× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,671,680.0 | 452,120.0 | 5.91× faster |
| Array method: sum | 3 elements | 644.5 | 108.8 | 5.92× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 15,400.0 | 2,600.0 | 5.92× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 1,303.5 | 220.0 | 5.93× faster |
| argsort | 3 elements, non-monotonic | 1,328.2 | 224.0 | 5.93× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,818.5 | 2,161.5 | 5.93× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 23,465.0 | 3,955.0 | 5.93× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 35,937 elements | 187,780.0 | 31,640.0 | 5.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,500.0 | 1,600.0 | 5.94× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 872,660.0 | 146,940.0 | 5.94× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,156.7 | 530.8 | 5.95× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,300.0 | 2,400.0 | 5.96× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 83,962.0 | 14,088.5 | 5.96× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,421.2 | 1,413.0 | 5.96× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,528.9 | 925.8 | 5.97× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 18,215.5 | 3,046.4 | 5.98× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,290.0 | 550.0 | 5.98× faster |
| take | 3 elements | 1,108.2 | 185.2 | 5.98× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 10,975.2 | 1,833.5 | 5.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,600.0 | 600.0 | 6.00× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,000.0 | 2,500.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,400.0 | 900.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 900.0 | 6.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 150.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 499.9 | 6.00× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 20,400.8 | 3,398.0 | 6.00× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,852.0 | 1,306.5 | 6.01× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 12,400.5 | 2,058.5 | 6.02× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,955.0 | 490.0 | 6.03× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 524,428.0 | 86,942.8 | 6.03× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,570.3 | 260.2 | 6.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,100.0 | 2,500.0 | 6.04× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 397,294.8 | 65,731.8 | 6.04× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,160.0 | 1,018.0 | 6.05× faster |
| zeros like: dtype=int | 8 elements | 1,150.0 | 190.0 | 6.05× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,954,180.0 | 322,760.0 | 6.05× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,099.2 | 1,005.5 | 6.07× faster |
| linspace: dtype=bool | 512 samples | 6,860.0 | 1,130.0 | 6.07× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 11,982.0 | 1,973.5 | 6.07× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,609.0 | 1,417.8 | 6.07× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,352,820.0 | 881,080.0 | 6.08× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,596.1 | 262.5 | 6.08× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,321.1 | 381.3 | 6.09× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,700.1 | 1,100.0 | 6.09× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,557.0 | 255.5 | 6.09× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 471,134.5 | 77,274.0 | 6.10× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,211.5 | 526.5 | 6.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,050.0 | 500.0 | 6.10× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,640.6 | 924.6 | 6.10× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 164,050.5 | 26,883.7 | 6.10× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 13,695.5 | 2,243.0 | 6.11× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 526,314.0 | 86,171.5 | 6.11× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,603.5 | 262.5 | 6.11× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,499.9 | 900.0 | 6.11× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,929.5 | 1,296.7 | 6.11× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,309.0 | 377.3 | 6.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,481.6 | 731.3 | 6.13× faster |
| stack | 3 elements | 2,452.0 | 400.0 | 6.13× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,756.8 | 1,428.0 | 6.13× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 8,703.5 | 1,419.3 | 6.13× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 492,628.8 | 80,322.0 | 6.13× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,200.0 | 1,500.0 | 6.13× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 7,975.3 | 1,298.7 | 6.14× faster |
| Output reuse: stack | 8 × 3, float64 | 2,680.5 | 436.5 | 6.14× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 410,940.7 | 66,845.5 | 6.15× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 15,999.9 | 2,600.0 | 6.15× faster |
| Output reuse: radians | 512 × 3, float64 | 2,695.3 | 437.2 | 6.16× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 11,698.5 | 1,896.2 | 6.17× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 12,254.0 | 1,983.0 | 6.18× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 481,427.5 | 77,840.7 | 6.18× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 8,404.8 | 1,358.2 | 6.19× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,164.5 | 1,319.0 | 6.19× faster |
| expand dims | 3 elements | 1,370.5 | 221.2 | 6.19× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 494,217.5 | 79,746.7 | 6.20× faster |
| argmax | 3 elements | 1,050.5 | 169.5 | 6.20× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,889,920.0 | 627,620.0 | 6.20× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 8,410.5 | 1,356.1 | 6.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,600.0 | 900.0 | 6.22× faster |
| argmin | 3 elements | 1,041.0 | 167.0 | 6.23× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,219.5 | 1,317.3 | 6.24× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 7,500.1 | 1,200.0 | 6.25× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 8,594.7 | 1,373.7 | 6.26× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,134.5 | 341.0 | 6.26× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,400.0 | 1,500.0 | 6.27× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,760.0 | 1,234.8 | 6.28× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,825.0 | 2,040.0 | 6.29× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 8,515.8 | 1,354.4 | 6.29× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,514.5 | 876.2 | 6.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,450.0 | 1,500.0 | 6.30× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,867.7 | 1,248.0 | 6.30× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 278,947.0 | 44,197.5 | 6.31× faster |
| zeros like: dtype=float | 8 elements | 1,200.0 | 190.0 | 6.32× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 900.0 | 6.33× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,306.2 | 1,305.3 | 6.36× faster |
| zeros like: dtype=int | 512 elements | 1,370.0 | 215.0 | 6.37× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 531,932.3 | 83,243.2 | 6.39× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,881.7 | 606.7 | 6.40× faster |
| array | 1,024 elements | 36,152.5 | 5,648.9 | 6.40× faster |
| zeros like: dtype=bool | 512 elements | 1,280.0 | 200.0 | 6.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,621.1 | 253.1 | 6.40× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,231,740.0 | 1,749,280.0 | 6.42× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 4,416.0 | 687.2 | 6.43× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 17,552.2 | 2,730.9 | 6.43× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,657,520.0 | 879,740.0 | 6.43× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,150.0 | 800.0 | 6.44× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,766,100.0 | 895,360.0 | 6.44× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,644.3 | 1,338.7 | 6.46× faster |
| operator.left shift | 1,024 elements | 1,865.3 | 288.7 | 6.46× faster |
| operator.matmul | 3 elements | 856.3 | 132.5 | 6.46× faster |
| expand dims | 1,024 elements | 1,404.0 | 217.3 | 6.46× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 9,636.4 | 1,490.9 | 6.46× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 579,650.5 | 89,643.5 | 6.47× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,499.9 | 2,700.0 | 6.48× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 614,387.3 | 94,725.3 | 6.49× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 617,151.5 | 95,054.2 | 6.49× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,899.9 | 600.0 | 6.50× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,950.0 | 300.0 | 6.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 800.0 | 6.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| argwhere | 1,024 elements | 7,230.2 | 1,111.3 | 6.51× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 12,907.0 | 1,982.5 | 6.51× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 71,865.0 | 11,030.0 | 6.52× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 532,120.0 | 81,641.2 | 6.52× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 633,310.8 | 97,165.0 | 6.52× faster |
| meshgrid | two 3-element vectors | 12,314.7 | 1,887.2 | 6.53× faster |
| around | 3 elements | 1,253.0 | 192.0 | 6.53× faster |
| Arguments: randint dtype | 512 Boolean elements | 6,800.0 | 1,040.0 | 6.54× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 12,946.5 | 1,978.5 | 6.54× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,777,820.0 | 881,480.0 | 6.55× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 9,127.3 | 1,390.9 | 6.56× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 9,850.0 | 1,500.0 | 6.57× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 13,805.8 | 2,101.0 | 6.57× faster |
| zeros like: dtype=float | 512 elements | 1,380.0 | 210.0 | 6.57× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,410.0 | 2,040.0 | 6.57× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 24,215.0 | 3,680.0 | 6.58× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 513,260.5 | 77,912.5 | 6.59× faster |
| ravel multi index | 1,024 elements | 6,471.8 | 980.5 | 6.60× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,598.8 | 241.5 | 6.62× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,300.0 | 800.0 | 6.62× faster |
| Arguments: take clip | 512 × 3, float64 | 6,230.0 | 940.0 | 6.63× faster |
| Output reuse: stack | 512 × 3, float64 | 7,635.8 | 1,151.7 | 6.63× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,735.0 | 2,825.0 | 6.63× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,994.0 | 1,205.2 | 6.63× faster |
| mean: empty rows | 10,000 elements | 14,559.0 | 2,190.2 | 6.65× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 72,685.0 | 10,915.0 | 6.66× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 6,930.0 | 1,040.0 | 6.66× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,537.0 | 1,130.5 | 6.67× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,121,499.8 | 167,932.0 | 6.68× faster |
| Column-major output: invert | 99 × 331, int64, transposed | 17,989.8 | 2,693.7 | 6.68× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 65,065.0 | 9,735.0 | 6.68× faster |
| Arguments: flip axis | 8 × 3, float64 | 1,480.5 | 221.5 | 6.68× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,050.0 | 2,550.0 | 6.69× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,297.0 | 1,240.8 | 6.69× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,978,640.0 | 1,786,100.0 | 6.71× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,175.0 | 920.0 | 6.71× faster |
| Arguments: flip axis | 512 × 3, float64 | 1,545.0 | 230.0 | 6.72× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,590.0 | 980.0 | 6.72× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,500.0 | 2,600.0 | 6.73× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 458,963.2 | 68,153.8 | 6.73× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,200.0 | 2,700.0 | 6.74× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 468,126.8 | 69,360.2 | 6.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 6,480.0 | 960.0 | 6.75× faster |
| ones | 1,024 elements | 1,262.3 | 185.7 | 6.80× faster |
| take | 1,024 elements | 4,662.7 | 686.0 | 6.80× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 907,261.0 | 133,070.7 | 6.82× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,100.0 | 600.0 | 6.83× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,495.0 | 950.0 | 6.84× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 19,150.0 | 2,800.0 | 6.84× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 724,046.7 | 105,655.5 | 6.85× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 1,418.8 | 206.5 | 6.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,533.2 | 805.1 | 6.87× faster |
| split | 1,024 elements | 7,138.3 | 1,037.5 | 6.88× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 900,219.5 | 130,543.0 | 6.90× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 350,785.3 | 50,816.2 | 6.90× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 905,084.0 | 130,834.8 | 6.92× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,000.0 | 3,900.0 | 6.92× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 8,233.8 | 1,188.3 | 6.93× faster |
| operator.right shift | 1,024 elements | 2,438.3 | 351.9 | 6.93× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,594.9 | 230.1 | 6.93× faster |
| inner | 3 elements | 1,009.0 | 145.5 | 6.93× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,049,113.3 | 151,238.2 | 6.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 6,912.1 | 992.2 | 6.97× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 13,093.2 | 1,878.2 | 6.97× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,590.6 | 228.1 | 6.97× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,797.8 | 688.0 | 6.97× faster |
| Array method: mean | 3 elements | 2,490.0 | 356.8 | 6.98× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 19,550.0 | 2,800.0 | 6.98× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,621.2 | 1,091.3 | 6.98× faster |
| Array method: any | 1,024 elements | 2,641.0 | 378.0 | 6.99× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,215.0 | 460.0 | 6.99× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 399.9 | 7.00× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 351,328.7 | 50,119.7 | 7.01× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 342,549.7 | 48,796.5 | 7.02× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 735.2 | 104.7 | 7.02× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,751.0 | 1,100.7 | 7.04× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 823,800.0 | 116,920.0 | 7.05× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 343,775.5 | 48,694.0 | 7.06× faster |
| Output reuse: prod | 512 × 3, float64 | 6,745.0 | 954.7 | 7.06× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,131,326.0 | 159,937.2 | 7.07× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,060,355.0 | 149,888.3 | 7.07× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,513.8 | 920.8 | 7.07× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,539.8 | 217.5 | 7.08× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 14,504.8 | 2,048.8 | 7.08× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,305.1 | 325.0 | 7.09× faster |
| radians | 1,024 elements | 2,018.1 | 284.0 | 7.10× faster |
| deg2rad | 1,024 elements | 2,021.5 | 283.9 | 7.12× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,893.5 | 1,107.5 | 7.13× faster |
| indices | 2 × 2 | 2,693.2 | 377.2 | 7.14× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 350.0 | 7.14× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 835,840.0 | 116,980.0 | 7.15× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,148.5 | 860.5 | 7.15× faster |
| cos | 1,024 elements | 4,210.1 | 587.7 | 7.16× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 750.0 | 104.7 | 7.16× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 441,513.0 | 61,624.5 | 7.16× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 904,496.7 | 126,037.0 | 7.18× faster |
| sin | 1,024 elements | 4,190.2 | 583.6 | 7.18× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 16,362.3 | 2,278.0 | 7.18× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 481,617.5 | 66,999.7 | 7.19× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 841,980.0 | 117,120.0 | 7.19× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 501,893.3 | 69,641.7 | 7.21× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,730.0 | 240.0 | 7.21× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 12,450.0 | 1,725.0 | 7.22× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 3,021.3 | 418.0 | 7.23× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 746.9 | 103.1 | 7.24× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 849,320.0 | 117,200.0 | 7.25× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 399.9 | 7.25× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,645.8 | 364.7 | 7.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 749.2 | 103.1 | 7.27× faster |
| array split | 1,024 elements | 6,424.5 | 884.0 | 7.27× faster |
| split | 3 elements | 6,294.8 | 865.7 | 7.27× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,710.0 | 510.0 | 7.27× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,321.0 | 1,141.5 | 7.29× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 13,083.7 | 1,793.0 | 7.30× faster |
| Arguments: split axis | 8 × 3, float64 | 7,303.0 | 999.3 | 7.31× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 765.6 | 104.7 | 7.31× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,969,760.0 | 679,240.0 | 7.32× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,982,080.0 | 680,360.0 | 7.32× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,760.0 | 650.0 | 7.32× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,238.5 | 1,124.7 | 7.32× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 16,042.5 | 2,187.7 | 7.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,400.0 | 600.0 | 7.33× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 66,675.0 | 9,090.0 | 7.33× faster |
| ones like | 1,024 elements | 1,615.8 | 220.0 | 7.34× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 8,222.5 | 1,117.2 | 7.36× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 14,407.0 | 1,954.5 | 7.37× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 11,887.5 | 1,612.5 | 7.37× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 17,699.9 | 2,400.0 | 7.37× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,510.7 | 882.0 | 7.38× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,561.0 | 888.8 | 7.38× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,000.0 | 2,300.0 | 7.39× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 495,099.5 | 66,804.3 | 7.41× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,520,620.0 | 338,480.0 | 7.45× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 350,949.2 | 47,043.5 | 7.46× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,529,660.0 | 337,340.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 30,380.0 | 4,040.0 | 7.52× faster |
| Output reuse: floor divide | 512 × 3, float64 | 23,623.3 | 3,136.5 | 7.53× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 349,459.0 | 46,311.5 | 7.55× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 494,094.8 | 65,387.5 | 7.56× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,073.0 | 274.0 | 7.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 6,946.1 | 918.0 | 7.57× faster |
| round | 3 elements | 1,114.9 | 147.2 | 7.57× faster |
| Arguments: split axis | 512 × 3, float64 | 7,385.0 | 975.0 | 7.57× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,276.5 | 828.5 | 7.58× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,587.1 | 1,000.0 | 7.59× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,000.0 | 3,950.0 | 7.59× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 14,958.0 | 1,960.8 | 7.63× faster |
| Arguments: interp period | 8 elements | 11,446.0 | 1,500.3 | 7.63× faster |
| Output reuse: amax | 8 × 3, float64 | 2,308.8 | 302.2 | 7.64× faster |
| Output reuse: std | 512 × 3, float64 | 29,734.7 | 3,892.2 | 7.64× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 821,458.2 | 107,315.7 | 7.65× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 824,017.0 | 107,285.7 | 7.68× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,655.1 | 992.2 | 7.72× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 760.9 | 98.4 | 7.73× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,669.5 | 991.8 | 7.73× faster |
| ones | 3 elements | 949.3 | 122.5 | 7.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| array split | 3 elements | 5,751.7 | 742.0 | 7.75× faster |
| Output reuse: amin | 8 × 3, float64 | 2,324.3 | 299.7 | 7.75× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 864,160.0 | 111,420.0 | 7.76× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 3,526.0 | 453.5 | 7.78× faster |
| ones like | 3 elements | 1,303.0 | 167.5 | 7.78× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 349,878.8 | 44,915.5 | 7.79× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 3,533.5 | 452.5 | 7.81× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 349,687.0 | 44,693.3 | 7.82× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,699.9 | 600.0 | 7.83× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 23,500.0 | 3,000.0 | 7.83× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 15,152.7 | 1,927.5 | 7.86× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 501,849.0 | 63,791.5 | 7.87× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,388.7 | 1,825.0 | 7.88× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 14,873.7 | 1,884.3 | 7.89× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 26,379.5 | 3,340.7 | 7.90× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,255.0 | 3,820.0 | 7.92× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 501,778.8 | 63,234.5 | 7.94× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 2,141.3 | 268.0 | 7.99× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 584,300.0 | 73,060.0 | 8.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 326,980.0 | 40,780.0 | 8.02× faster |
| prod | 3 elements | 1,329.2 | 165.3 | 8.04× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 585,180.0 | 72,560.0 | 8.06× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 24,200.0 | 3,000.0 | 8.07× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 489,214.0 | 60,438.5 | 8.09× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 24,300.0 | 3,000.0 | 8.10× faster |
| cumsum | 3 elements | 1,566.7 | 192.7 | 8.13× faster |
| Output reuse: round | 8 × 3, float64 | 1,079.8 | 132.7 | 8.13× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,630.0 | 200.0 | 8.15× faster |
| 3D vector dot product | pre-existing rows | 707.4 | 86.8 | 8.15× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,425.0 | 420.0 | 8.15× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,330.0 | 530.0 | 8.17× faster |
| 2D vector dot product | pre-existing rows | 708.1 | 86.3 | 8.20× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,925.0 | 600.0 | 8.21× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 2,168.2 | 263.7 | 8.22× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,460.0 | 420.0 | 8.24× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 593,000.0 | 71,960.0 | 8.24× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 489,164.3 | 59,335.3 | 8.24× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 459,013.7 | 55,655.8 | 8.25× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,599.9 | 800.0 | 8.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 460,218.5 | 55,766.0 | 8.25× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 16,672.3 | 2,016.8 | 8.27× faster |
| dot | 3 elements | 730.4 | 88.3 | 8.27× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 462,306.0 | 55,515.8 | 8.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 600.0 | 8.33× faster |
| linspace: endpoint=False | 512 samples | 5,000.0 | 600.0 | 8.33× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 5,126.0 | 615.0 | 8.33× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 465,946.7 | 55,727.3 | 8.36× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 28,549.2 | 3,411.3 | 8.37× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 17,068.0 | 2,039.3 | 8.37× faster |
| linspace | 1,024 elements | 6,073.0 | 725.2 | 8.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,700.1 | 800.0 | 8.38× faster |
| isneginf | 3 elements | 1,500.5 | 179.0 | 8.38× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 701,746.2 | 83,658.7 | 8.39× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 10,530.0 | 1,255.0 | 8.39× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,321.5 | 1,704.3 | 8.40× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,582,740.0 | 188,100.0 | 8.41× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,245.0 | 860.0 | 8.42× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 25,300.0 | 3,000.0 | 8.43× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 582,360.0 | 68,980.0 | 8.44× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 12,546.0 | 1,485.0 | 8.45× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,166.5 | 256.0 | 8.46× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,799.9 | 800.0 | 8.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,799.9 | 800.0 | 8.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 600.0 | 8.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 600.0 | 8.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 600.0 | 8.50× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 27,990.0 | 3,290.0 | 8.51× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 47,933.3 | 5,633.3 | 8.51× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,940.0 | 580.0 | 8.52× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,345.0 | 510.0 | 8.52× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,780.0 | 560.0 | 8.54× faster |
| Output reuse: var | 512 × 3, float64 | 28,904.5 | 3,386.2 | 8.54× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,823.7 | 916.5 | 8.54× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,084,680.0 | 360,700.0 | 8.55× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,250,986.0 | 146,277.5 | 8.55× faster |
| hstack | 3 elements | 1,652.2 | 192.7 | 8.57× faster |
| Arguments: std correction | 512 × 3, float64 | 30,190.0 | 3,520.0 | 8.58× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,213.0 | 258.0 | 8.58× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,200.7 | 952.7 | 8.61× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,892.3 | 219.5 | 8.62× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 8,127.0 | 940.0 | 8.65× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 162,120.0 | 18,700.0 | 8.67× faster |
| repeat | 1,024 elements | 6,454.2 | 741.7 | 8.70× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,727.5 | 198.5 | 8.70× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,598.5 | 872.3 | 8.71× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,235.0 | 3,460.0 | 8.74× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,250.0 | 600.0 | 8.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 400.0 | 8.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 400.0 | 8.75× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,495.0 | 3,370.0 | 8.75× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,228.8 | 253.7 | 8.78× faster |
| mean: empty rows | 576 elements | 8,651.0 | 983.0 | 8.80× faster |
| mean | 1,024 elements | 3,078.5 | 349.8 | 8.80× faster |
| clip | 3 elements | 2,144.5 | 243.2 | 8.82× faster |
| tile | 1,024 elements | 3,064.8 | 347.0 | 8.83× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 600.0 | 8.83× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 600.0 | 8.83× faster |
| diagflat | 32 elements | 4,570.5 | 517.0 | 8.84× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 872,479.0 | 98,444.8 | 8.86× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 777,663.5 | 87,704.2 | 8.87× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,345.0 | 490.0 | 8.87× faster |
| random.uniform | 3 elements | 2,207.2 | 248.8 | 8.87× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,003,421.5 | 113,067.8 | 8.87× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 778,053.8 | 87,422.7 | 8.90× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,004,019.5 | 112,811.0 | 8.90× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 46,500.0 | 5,200.0 | 8.94× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,480.0 | 500.0 | 8.96× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,199.9 | 800.0 | 9.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,500.0 | 500.0 | 9.00× faster |
| linspace: dtype=int64 | 8 samples | 6,030.0 | 670.0 | 9.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 700.0 | 9.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 100.0 | 9.00× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,315.0 | 590.0 | 9.01× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 12,547.5 | 1,386.5 | 9.05× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 11,438.5 | 1,263.8 | 9.05× faster |
| Arguments: var correction | 512 × 3, float64 | 29,080.0 | 3,210.0 | 9.06× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,143,485.5 | 126,212.8 | 9.06× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 497,014.3 | 54,788.8 | 9.07× faster |
| interp.periodic | 3 elements | 11,697.0 | 1,285.7 | 9.10× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,121,254.7 | 123,123.0 | 9.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 600.0 | 9.17× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 898,978.0 | 98,056.5 | 9.17× faster |
| linspace: retstep=True | 512 samples | 5,700.0 | 620.0 | 9.19× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 1,094,616.5 | 119,017.5 | 9.20× faster |
| unique: return index | 8 elements | 5,340.0 | 580.0 | 9.21× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,808.2 | 195.8 | 9.24× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 455,973.0 | 49,266.5 | 9.26× faster |
| Arguments: identity dtype | 512 × 512, int64 | 313,000.0 | 33,775.0 | 9.27× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| zeros like | 3 elements | 1,246.5 | 133.9 | 9.31× faster |
| Output reuse: sum | 8 × 3, float64 | 2,183.5 | 234.0 | 9.33× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 491,783.7 | 52,700.2 | 9.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 13,184.5 | 1,410.0 | 9.35× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 13,203.0 | 1,408.0 | 9.38× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,655.0 | 3,370.0 | 9.39× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 492,561.0 | 52,435.5 | 9.39× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,555.3 | 377.5 | 9.42× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 745.5 | 78.5 | 9.50× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 34,670.8 | 3,650.8 | 9.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,850.0 | 300.0 | 9.50× faster |
| Output reuse: prod | 8 × 3, float64 | 2,070.3 | 217.7 | 9.51× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,074.7 | 113.0 | 9.51× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,105.0 | 3,055.0 | 9.53× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 753.7 | 78.8 | 9.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 300.0 | 9.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| outer | 3 elements | 2,277.7 | 235.5 | 9.67× faster |
| linspace: dtype=float64 | 512 samples | 6,115.0 | 630.0 | 9.71× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 935,065.2 | 96,135.5 | 9.73× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 14,546.7 | 1,495.5 | 9.73× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 3,723.5 | 382.8 | 9.73× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 14,546.0 | 1,494.8 | 9.73× faster |
| diagflat | 3 elements | 4,078.8 | 419.0 | 9.73× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 918,494.2 | 94,175.7 | 9.75× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,800.0 | 184.5 | 9.76× faster |
| var | 1,024 elements | 12,187.5 | 1,234.8 | 9.87× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 2,302.0 | 232.5 | 9.90× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,839.0 | 185.5 | 9.91× faster |
| ptp | 3 elements | 2,391.7 | 241.3 | 9.91× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 3,700.7 | 371.7 | 9.95× faster |
| std | 1,024 elements | 12,831.0 | 1,287.0 | 9.97× faster |
| squared length | 16,384 values, stepped bool | 7,111.8 | 711.5 | 10.00× faster |
| cumprod | 3 elements | 1,684.5 | 168.5 | 10.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,999.9 | 300.0 | 10.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.1 | 700.0 | 10.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 300.0 | 10.00× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 342,825.0 | 34,100.0 | 10.05× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,947.3 | 293.0 | 10.06× faster |
| tan | 1,024 elements | 6,275.0 | 621.7 | 10.09× faster |
| any | 3 elements | 2,199.0 | 217.0 | 10.13× faster |
| Arguments: unique options | 512 elements | 33,875.0 | 3,340.0 | 10.14× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,100.1 | 700.0 | 10.14× faster |
| amin | 3 elements | 1,343.4 | 132.0 | 10.18× faster |
| amax | 3 elements | 1,321.9 | 129.5 | 10.21× faster |
| arccos | 1,024 elements | 6,524.5 | 635.0 | 10.27× faster |
| 3D vector squared length | pre-existing rows | 780.5 | 75.7 | 10.32× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 151,800.0 | 14,680.0 | 10.34× faster |
| 2D vector squared length | pre-existing rows | 782.8 | 75.4 | 10.38× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 6,240.0 | 600.0 | 10.40× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,080.0 | 200.0 | 10.40× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,520.0 | 530.0 | 10.42× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 2,644.5 | 253.7 | 10.42× faster |
| squared length | 3 elements | 802.5 | 77.0 | 10.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,299.9 | 700.0 | 10.43× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,300.1 | 2,400.0 | 10.54× faster |
| Output reuse: take | 512 × 3, float64 | 6,080.0 | 571.7 | 10.63× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 449,738.3 | 42,242.0 | 10.65× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,987.9 | 280.5 | 10.65× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,160.0 | 390.0 | 10.67× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,550.0 | 520.0 | 10.67× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 456,204.0 | 42,731.5 | 10.68× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,035,610.7 | 96,975.3 | 10.68× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 456,224.7 | 42,665.5 | 10.69× faster |
| sum | 3 elements | 1,462.8 | 136.6 | 10.71× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,075.0 | 380.0 | 10.72× faster |
| nansum | 1,024 elements, finite/NaN | 9,589.0 | 893.0 | 10.74× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 450,572.0 | 41,948.0 | 10.74× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 54,330.0 | 5,050.0 | 10.76× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 3,897.5 | 361.8 | 10.77× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,049,048.8 | 96,977.8 | 10.82× faster |
| isposinf | 3 elements | 1,942.2 | 179.2 | 10.84× faster |
| linspace: dtype=bool | 8 samples | 5,750.0 | 530.0 | 10.85× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 54,500.0 | 5,010.0 | 10.88× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 453,667.0 | 41,676.8 | 10.89× faster |
| Output reuse: clip | 8 × 3, float64 | 2,262.3 | 207.7 | 10.89× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 1,052,053.3 | 96,512.0 | 10.90× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 453,432.5 | 41,561.2 | 10.91× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,385.0 | 490.0 | 10.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 4,399.9 | 400.0 | 11.00× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,065,580.3 | 96,733.0 | 11.02× faster |
| unique: axis=0, return counts | 512 × 2 | 218,320.0 | 19,800.0 | 11.03× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,400.0 | 2,300.0 | 11.04× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,485.0 | 5,190.0 | 11.08× faster |
| Output reuse: all | 8 × 3, float64 | 2,265.8 | 204.3 | 11.09× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 3,912.8 | 351.8 | 11.12× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 55,505.0 | 4,950.0 | 11.21× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,400.0 | 2,699.9 | 11.26× faster |
| Arguments: tile reps | 8 × 3, float64 | 3,406.0 | 301.5 | 11.30× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,800.0 | 2,450.0 | 11.35× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,063.3 | 268.5 | 11.41× faster |
| Output reuse: all | 512 × 3, float64 | 9,964.7 | 873.2 | 11.41× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 56,710.0 | 4,930.0 | 11.50× faster |
| Output reuse: take | 8 × 3, float64 | 1,820.0 | 157.3 | 11.57× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 58,065.0 | 5,015.0 | 11.58× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 645,380.0 | 55,620.0 | 11.60× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 58,525.0 | 5,035.0 | 11.62× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 485,914.3 | 41,618.7 | 11.68× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,853.7 | 158.8 | 11.68× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 496,185.8 | 42,388.0 | 11.71× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 485,500.5 | 41,434.8 | 11.72× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 400.0 | 11.75× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,485.0 | 550.0 | 11.79× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 51,899.9 | 4,400.0 | 11.80× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 53,100.1 | 4,499.9 | 11.80× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,655.0 | 4,970.0 | 11.80× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 3,042.7 | 256.2 | 11.87× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 495,409.7 | 41,535.2 | 11.93× faster |
| unique: axis=0, return index | 512 × 2 | 236,730.0 | 19,840.0 | 11.93× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,570.0 | 215.0 | 11.95× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 152,445.5 | 12,727.5 | 11.98× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,200.0 | 1,100.0 | 12.00× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 485,362.5 | 40,433.7 | 12.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,300.0 | 1,100.0 | 12.09× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 485,329.0 | 40,033.2 | 12.12× faster |
| Output reuse: logical and | 512 × 3, float64 | 5,124.7 | 422.5 | 12.13× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,899.5 | 239.0 | 12.13× faster |
| linspace: retstep=True | 8 samples | 4,750.0 | 390.0 | 12.18× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,400.0 | 1,100.0 | 12.18× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,400.0 | 1,100.0 | 12.18× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 500.0 | 12.20× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,899.9 | 400.0 | 12.25× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 821,492.3 | 66,678.5 | 12.32× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,700.0 | 300.0 | 12.33× faster |
| Output reuse: any | 8 × 3, float64 | 2,449.8 | 198.3 | 12.36× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 79,638.5 | 6,433.5 | 12.38× faster |
| Array method: all | 3 elements | 1,322.6 | 106.8 | 12.38× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 175,040.0 | 14,080.0 | 12.43× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 818,583.5 | 65,792.7 | 12.44× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 676,275.2 | 54,324.8 | 12.45× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,536.8 | 123.3 | 12.47× faster |
| linspace: endpoint=False | 8 samples | 4,495.0 | 360.0 | 12.49× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,000.0 | 400.0 | 12.50× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,560.0 | 1,715.0 | 12.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,884.8 | 228.5 | 12.62× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,850.0 | 1,650.0 | 12.64× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 259,015.0 | 20,235.0 | 12.80× faster |
| Arguments: size axis | 8 × 3, float64 | 2,163.7 | 169.0 | 12.80× faster |
| Arguments: size axis | 512 × 3, float64 | 2,310.0 | 180.0 | 12.83× faster |
| linspace: subnormal scalar endpoints | 8 samples | 6,045.0 | 470.0 | 12.86× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,900.0 | 1,615.0 | 12.94× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,250.0 | 1,100.0 | 12.95× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,680.8 | 206.5 | 12.98× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,199.9 | 400.0 | 13.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,300.0 | 1,100.0 | 13.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,300.0 | 1,100.0 | 13.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,200.0 | 400.0 | 13.00× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 716,966.5 | 55,071.7 | 13.02× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,350.0 | 1,100.0 | 13.05× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,938.3 | 300.8 | 13.09× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,321.1 | 253.1 | 13.12× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 165,768.0 | 12,620.5 | 13.13× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 3,536.2 | 269.0 | 13.15× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,995.0 | 530.0 | 13.20× faster |
| unravel index | 1,024 elements | 15,939.0 | 1,207.2 | 13.20× faster |
| mean | 3 elements | 2,582.8 | 194.5 | 13.28× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 22,600.1 | 1,700.0 | 13.29× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 86,276.5 | 6,486.5 | 13.30× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,987.5 | 299.6 | 13.31× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,952.7 | 1,270.3 | 13.35× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 710,634.5 | 52,930.2 | 13.43× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,883.5 | 214.0 | 13.47× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,438.2 | 255.0 | 13.48× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 400.0 | 13.50× faster |
| 3D vector distance | pre-existing rows | 2,022.8 | 149.8 | 13.50× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 4,363.8 | 323.0 | 13.51× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,685.0 | 1,230.0 | 13.57× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 716,093.0 | 52,716.5 | 13.58× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 667,809.5 | 49,094.0 | 13.60× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 9,286.2 | 681.0 | 13.64× faster |
| 2D vector distance | pre-existing rows | 2,007.7 | 147.0 | 13.65× faster |
| linspace: dtype=float64 | 8 samples | 5,330.0 | 390.0 | 13.67× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,089.8 | 1,243.7 | 13.74× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 759,820.8 | 54,985.2 | 13.82× faster |
| sum | 128 values, packed bool | 2,520.5 | 182.0 | 13.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,161.3 | 876.6 | 13.87× faster |
| 3D vector length (norm) | pre-existing rows | 1,330.4 | 95.8 | 13.89× faster |
| random.seed | seed value | 1,490.2 | 107.3 | 13.90× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,391,760.0 | 386,480.0 | 13.95× faster |
| distance | 3 elements | 2,048.1 | 146.3 | 14.00× faster |
| Arguments: randint dtype | 8 Boolean elements | 6,029.7 | 428.8 | 14.06× faster |
| linalg.norm | 3 elements | 1,385.8 | 98.4 | 14.08× faster |
| 2D vector length (norm) | pre-existing rows | 1,330.2 | 94.2 | 14.12× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,311.5 | 163.0 | 14.18× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,887,480.0 | 766,820.0 | 14.20× faster |
| 3D vector squared distance | pre-existing rows | 1,312.2 | 92.4 | 14.20× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 9,086.7 | 639.7 | 14.20× faster |
| squared distance | 3 elements | 1,342.3 | 94.3 | 14.24× faster |
| tile | 3 elements | 2,632.0 | 184.0 | 14.30× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,565.2 | 249.0 | 14.32× faster |
| any | 1,024 elements | 3,238.2 | 225.5 | 14.36× faster |
| 2D vector squared distance | pre-existing rows | 1,314.0 | 90.4 | 14.53× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 32,130.0 | 2,190.0 | 14.67× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,800.0 | 190.0 | 14.74× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,819,240.0 | 393,440.0 | 14.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,242.2 | 823.8 | 14.86× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,857.2 | 259.0 | 14.89× faster |
| linspace: array endpoints, axis=1 | 512 samples | 25,170.0 | 1,680.0 | 14.98× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,999.9 | 400.0 | 15.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 400.0 | 15.00× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,000.0 | 1,600.0 | 15.00× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 58,425.0 | 3,885.0 | 15.04× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,664,200.0 | 771,280.0 | 15.12× faster |
| argwhere | 3 elements | 2,452.6 | 161.9 | 15.15× faster |
| mean method: out | 512 × 4 × 3, float64 | 58,370.0 | 3,850.0 | 15.16× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,878.5 | 123.3 | 15.24× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 400.0 | 15.50× faster |
| mean function: out | 512 × 4 × 3, float64 | 58,645.0 | 3,740.0 | 15.68× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 58,785.0 | 3,695.0 | 15.91× faster |
| random.randint | 3 elements | 5,057.0 | 315.3 | 16.04× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 472,001.0 | 29,341.2 | 16.09× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 451,799.7 | 27,995.2 | 16.14× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,730.2 | 231.0 | 16.15× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,395.0 | 210.0 | 16.17× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,268.5 | 1,931.7 | 16.19× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 473,247.8 | 28,971.0 | 16.34× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 438,138.5 | 26,752.5 | 16.38× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 205,018.2 | 12,439.5 | 16.48× faster |
| determinant | 3 × 3 | 2,989.2 | 181.3 | 16.49× faster |
| linalg.det | 3 × 3 | 3,012.6 | 182.2 | 16.53× faster |
| roll | 1,024 elements | 7,680.5 | 464.5 | 16.53× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 436,159.5 | 25,827.0 | 16.89× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 476,164.2 | 28,118.2 | 16.93× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 473,844.8 | 27,902.7 | 16.98× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,600.0 | 800.0 | 17.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,600.1 | 800.0 | 17.00× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 473,059.2 | 27,767.5 | 17.04× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,700.0 | 800.0 | 17.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,750.0 | 800.0 | 17.19× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,800.0 | 800.0 | 17.25× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 4,306.6 | 243.0 | 17.73× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 6,065.0 | 341.0 | 17.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,220.3 | 967.6 | 17.80× faster |
| in-place mod | 1,024 elements | 8,900.1 | 500.0 | 17.80× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 4,450.3 | 249.2 | 17.85× faster |
| normalize | 3 elements | 2,270.3 | 126.8 | 17.90× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,500.0 | 800.0 | 18.12× faster |
| roll | 3 elements | 6,814.8 | 375.2 | 18.16× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,550.1 | 800.0 | 18.19× faster |
| 3D vector normalization | pre-existing rows | 2,282.0 | 125.4 | 18.20× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,248.4 | 944.5 | 18.26× faster |
| 2D vector normalization | pre-existing rows | 2,266.3 | 121.0 | 18.73× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 6,472.3 | 342.7 | 18.88× faster |
| unique: return counts | 8 elements | 9,465.0 | 500.0 | 18.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,148.0 | 218.0 | 19.03× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 6,841.0 | 353.8 | 19.34× faster |
| Output reuse: mean | 8 × 3, float64 | 4,596.3 | 235.2 | 19.54× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,403.5 | 224.2 | 19.64× faster |
| unique | 1,024 elements | 15,477.0 | 787.6 | 19.65× faster |
| nanmin | 3 elements, finite/NaN | 3,268.0 | 165.0 | 19.81× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,900.0 | 600.0 | 19.83× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,487.5 | 225.8 | 19.88× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,950.0 | 600.0 | 19.92× faster |
| Output reuse: var | 8 × 3, float64 | 11,278.0 | 566.3 | 19.92× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,050.0 | 600.0 | 20.08× faster |
| nanmax | 3 elements, finite/NaN | 3,370.0 | 166.8 | 20.21× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 15,161.5 | 737.7 | 20.55× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,500.0 | 700.0 | 20.71× faster |
| linspace | 3 elements | 4,977.2 | 240.1 | 20.73× faster |
| Output reuse: any | 512 × 3, float64 | 9,437.0 | 454.0 | 20.79× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 71,745.0 | 3,435.0 | 20.89× faster |
| Output reuse: std | 8 × 3, float64 | 11,712.7 | 552.3 | 21.21× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,030.0 | 850.0 | 21.21× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,310.0 | 720.0 | 21.26× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 73,145.0 | 3,420.0 | 21.39× faster |
| sum method: out | 512 × 4 × 3, float64 | 53,920.0 | 2,510.0 | 21.48× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,594.0 | 517.5 | 22.40× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 54,515.0 | 2,430.0 | 22.43× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,750.0 | 700.0 | 22.50× faster |
| sum function: out | 512 × 4 × 3, float64 | 55,265.0 | 2,400.0 | 23.03× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 6,390.5 | 277.5 | 23.03× faster |
| all | 3 elements | 3,348.6 | 145.4 | 23.04× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 79,455.0 | 3,435.0 | 23.13× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 79,460.0 | 3,420.0 | 23.23× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 55,340.0 | 2,380.0 | 23.25× faster |
| allclose | 16 × 16, strided float64, broadcast column | 25,079.0 | 1,064.5 | 23.56× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 14,200.0 | 600.0 | 23.67× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,450.0 | 600.0 | 24.08× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,100.0 | 500.0 | 24.20× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,766.0 | 238.3 | 24.20× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 40,545.5 | 1,670.7 | 24.27× faster |
| Arguments: var correction | 8 × 3, float64 | 11,409.0 | 469.3 | 24.31× faster |
| Arguments: unique equal nan | 8 elements | 10,019.5 | 408.5 | 24.53× faster |
| Array protocol: contains | 3 int64 elements | 1,742.6 | 69.7 | 24.99× faster |
| Arguments: unique options | 8 elements | 18,837.8 | 731.5 | 25.75× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,550.0 | 600.0 | 25.92× faster |
| nansum | 3 elements, finite/NaN | 4,234.3 | 163.3 | 25.94× faster |
| coplanar: integer points | 576 elements | 37,167.3 | 1,405.7 | 26.44× faster |
| isclose | 16 × 16, strided float64, broadcast column | 22,993.5 | 843.3 | 27.27× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,640.3 | 167.2 | 27.74× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 16,030.3 | 577.3 | 27.77× faster |
| unique: return counts | 512 elements | 13,175.0 | 470.0 | 28.03× faster |
| Arguments: isclose atol | 8 × 3, float64 | 15,940.3 | 549.5 | 29.01× faster |
| Arguments: std correction | 8 × 3, float64 | 11,945.8 | 392.5 | 30.44× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,196.0 | 400.5 | 30.45× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,481.3 | 375.5 | 30.58× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,966.0 | 374.5 | 31.95× faster |
| unique | 3 elements | 8,900.1 | 277.6 | 32.06× faster |
| isclose | 16 × 16, strided int64, broadcast column | 23,775.3 | 722.0 | 32.93× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 17,928.3 | 492.0 | 36.44× faster |
| isclose | 3 elements | 14,427.0 | 384.5 | 37.52× faster |
| sum | 16,384 values, packed bool | 15,317.3 | 370.5 | 41.34× faster |
| Arguments: allclose atol | 8 × 3, float64 | 17,800.0 | 412.5 | 43.15× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 17,866.2 | 407.0 | 43.90× faster |
| std | 3 elements | 10,901.0 | 229.8 | 47.45× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 43,527.0 | 886.0 | 49.13× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 133,883.0 | 2,515.0 | 53.23× faster |
| unique: axis=0, return index | 8 × 2 | 32,420.0 | 600.0 | 54.03× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 48,645.0 | 850.0 | 57.23× faster |
| var | 3 elements | 10,366.7 | 178.3 | 58.16× faster |
| unique: axis=0, return counts | 8 × 2 | 37,985.0 | 610.0 | 62.27× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 20,107.0 | 322.8 | 62.30× faster |
| allclose | 3 elements | 16,298.0 | 250.0 | 65.19× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 36,663.3 | 300.2 | 122.11× faster |
| cross | 3 elements | 17,195.5 | 134.3 | 128.01× faster |
| 3D vector cross product | pre-existing rows | 17,350.0 | 131.8 | 131.66× faster |
| Array protocol: repr | 3 int64 elements | 21,996.0 | 106.4 | 206.73× faster |
| coplanar | 4 points | 23,958.0 | 74.2 | 322.67× faster |
| coplanar | 1,024 points | 1,494,377.5 | 2,219.0 | 673.45× faster |
| get vector math | Python setting | — | 67.6 | — |
| set vector math | Python setting | — | 68.1 | — |
| vector math | Python setting | — | 1,313.8 | — |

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

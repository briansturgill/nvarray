# nvarray full benchmark (amd64, windows)

**Run started** 2026-12-22 06:22 Mountain Standard Time on **bill**

Transcendental math: **scalar default**

**8637 benchmark measurements** · **4317 NumPy comparisons**

nvarray faster than NumPy: **3970/4317**
Output reuse at or above 2.0× NumPy: **827/1070**
Median nvarray vs NumPy: **3.01× faster** · Average nvarray vs NumPy: **4.59× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| stack: rank 3, bool, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 8,600.0 | 121,933.3 | 14.18× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 8,366.7 | 66,533.3 | 7.95× slower |
| stack: rank 3, bool, contiguous, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 8,900.0 | 66,700.0 | 7.49× slower |
| stack: rank 2, bool, column, axis=0 **NumPy wins** | 4,097 × 3 | 5,062.5 | 34,200.0 | 6.76× slower |
| stack: rank 3, bool, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 4,736.4 | 18,000.0 | 3.80× slower |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 4,500.0 | 14,400.0 | 3.20× slower |
| stack: rank 2, bool, contiguous, axis=0 **NumPy wins** | 4,097 × 3 | 4,962.5 | 14,475.0 | 2.92× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 4,190.9 | 10,763.6 | 2.57× slower |
| argmax: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 11,090.9 | 27,890.9 | 2.51× slower |
| argmin: axis=0, width 2, float64, packed, periodic **NumPy wins** | 4,097 × 2 | 8,600.0 | 21,616.7 | 2.51× slower |
| argmax: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 16,600.0 | 40,700.0 | 2.45× slower |
| argmax: axis=0, width 4, float64, packed, irregular **NumPy wins** | 4,097 × 4 | 16,650.0 | 40,750.0 | 2.45× slower |
| argmax: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 4,097 × 4 | 16,633.3 | 40,483.3 | 2.43× slower |
| argmax: axis=0, width 17, float64, packed, periodic **NumPy wins** | 512 × 17 | 11,327.3 | 27,527.3 | 2.43× slower |
| argmax: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 16,633.3 | 40,416.7 | 2.43× slower |
| argmax: axis=0, width 64, float64, packed, periodic **NumPy wins** | 512 × 64 | 56,400.0 | 136,533.3 | 2.42× slower |
| stack: rank 3, float64, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 40,533.3 | 98,100.0 | 2.42× slower |
| argmin: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 12,612.5 | 30,175.0 | 2.39× slower |
| argmax: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 12,325.0 | 29,475.0 | 2.39× slower |
| argmin: axis=0, width 2, float64, packed, irregular **NumPy wins** | 4,097 × 2 | 8,633.3 | 20,625.0 | 2.39× slower |
| argmax: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 12,462.5 | 29,612.5 | 2.38× slower |
| argmin: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 12,712.5 | 30,187.5 | 2.37× slower |
| argmin: axis=0, width 2, float64, reversed, periodic **NumPy wins** | 4,097 × 2 | 9,550.0 | 22,633.3 | 2.37× slower |
| argmax: axis=0, width 2, float64, packed, irregular **NumPy wins** | 4,097 × 2 | 8,716.7 | 20,658.3 | 2.37× slower |
| argmax: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 12,512.5 | 29,600.0 | 2.37× slower |
| stack: rank 3, int64, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 41,466.6 | 98,066.7 | 2.36× slower |
| argmin: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 12,812.5 | 30,250.0 | 2.36× slower |
| argmin: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 12,887.5 | 30,337.5 | 2.35× slower |
| argmax: axis=0, width 17, float64, packed, irregular **NumPy wins** | 512 × 17 | 11,681.8 | 27,490.9 | 2.35× slower |
| argmax: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 12,500.0 | 29,412.5 | 2.35× slower |
| argmax: axis=0, width 2, float64, reversed, irregular **NumPy wins** | 4,097 × 2 | 8,783.3 | 20,600.0 | 2.35× slower |
| argmax: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 10,954.6 | 25,618.2 | 2.34× slower |
| stack: rank 2, bool, column, axis=1 **NumPy wins** | 4,097 × 3 | 14,687.5 | 34,275.0 | 2.33× slower |
| stack: rank 2, bool, column, axis=2 **NumPy wins** | 4,097 × 3 | 14,712.5 | 34,287.5 | 2.33× slower |
| stack: rank 3, bool, contiguous, axis=0 **NumPy wins** | 576 × 3 × 5 | 4,663.6 | 10,854.6 | 2.33× slower |
| argmin: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 11,472.7 | 26,654.5 | 2.32× slower |
| argmax: axis=0, width 2, float64, reversed, periodic **NumPy wins** | 4,097 × 2 | 8,933.3 | 20,725.0 | 2.32× slower |
| argmax: axis=0, width 2, float64, packed, periodic **NumPy wins** | 4,097 × 2 | 8,933.3 | 20,675.0 | 2.31× slower |
| argmin: axis=0, width 2, float64, reversed, irregular **NumPy wins** | 4,097 × 2 | 9,416.7 | 21,766.7 | 2.31× slower |
| argmax: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 512 × 17 | 12,209.1 | 27,572.7 | 2.26× slower |
| argmax: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 11,490.9 | 25,936.4 | 2.26× slower |
| argmin: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 18,000.0 | 39,450.0 | 2.19× slower |
| argmin: axis=0, width 4, float64, packed, irregular **NumPy wins** | 4,097 × 4 | 18,283.3 | 39,833.3 | 2.18× slower |
| concatenate: rank 4, bool, stepped, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 7,085.0 | 15,397.0 | 2.17× slower |
| argmax: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 512 × 32 | 20,983.3 | 45,600.0 | 2.17× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 59,033.3 | 127,766.7 | 2.16× slower |
| argmax: axis=0, width 64, float64, reversed, irregular **NumPy wins** | 512 × 64 | 44,833.3 | 96,866.7 | 2.16× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 44,166.7 | 95,366.7 | 2.16× slower |
| argmin: axis=0, width 64, float64, packed, periodic **NumPy wins** | 512 × 64 | 42,633.3 | 91,700.0 | 2.15× slower |
| argmin: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 4,097 × 4 | 18,400.0 | 39,533.3 | 2.15× slower |
| argmax: axis=0, width 64, float64, reversed, periodic **NumPy wins** | 512 × 64 | 47,733.3 | 102,233.3 | 2.14× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 57,200.0 | 122,333.3 | 2.14× slower |
| argmin: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 18,616.7 | 39,783.3 | 2.14× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 44,833.3 | 95,433.3 | 2.13× slower |
| argmax: axis=0, width 2, float64, stepped, periodic **NumPy wins** | 4,097 × 2 | 9,850.0 | 20,958.3 | 2.13× slower |
| argmin: axis=0, width 17, float64, packed, periodic **NumPy wins** | 512 × 17 | 10,690.9 | 22,572.7 | 2.11× slower |
| argmax: axis=0, width 2, float64, stepped, irregular **NumPy wins** | 4,097 × 2 | 9,875.0 | 20,800.0 | 2.11× slower |
| concatenate: rank 4, bool, contiguous, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 7,267.0 | 15,290.5 | 2.10× slower |
| argmax: axis=0, width 32, float64, packed, irregular **NumPy wins** | 512 × 32 | 22,833.3 | 48,000.0 | 2.10× slower |
| argmin: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 512 × 17 | 10,663.6 | 22,390.9 | 2.10× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 44,333.3 | 91,966.7 | 2.07× slower |
| argmin: axis=0, width 2, float64, stepped, periodic **NumPy wins** | 4,097 × 2 | 10,458.3 | 21,583.3 | 2.06× slower |
| argmin: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 10,763.6 | 22,209.1 | 2.06× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 45,200.0 | 92,666.7 | 2.05× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 60,633.3 | 123,333.3 | 2.03× slower |
| argmax: axis=0, width 8, float64, packed, irregular **NumPy wins** | 4,097 × 8 | 44,600.0 | 90,366.7 | 2.03× slower |
| argmax: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 4,097 × 8 | 45,000.0 | 90,466.7 | 2.01× slower |
| argmax: axis=0, width 8, float64, packed, periodic **NumPy wins** | 4,097 × 8 | 44,866.7 | 90,166.7 | 2.01× slower |
| argmax: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 4,097 × 8 | 45,033.3 | 90,233.3 | 2.00× slower |
| argmin: axis=0, width 2, float64, stepped, irregular **NumPy wins** | 4,097 × 2 | 11,033.3 | 21,966.7 | 1.99× slower |
| argmin: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 13,209.1 | 26,009.1 | 1.97× slower |
| argmin: axis=0, width 17, float64, packed, irregular **NumPy wins** | 512 × 17 | 10,972.7 | 21,554.5 | 1.96× slower |
| argmax: axis=0, width 32, float64, stepped, periodic **NumPy wins** | 512 × 32 | 25,733.3 | 50,400.0 | 1.96× slower |
| argmax: axis=0, width 3, float64, stepped, irregular **NumPy wins** | 4,097 × 3 | 15,412.5 | 30,000.0 | 1.95× slower |
| argmin: axis=0, width 64, float64, packed, irregular **NumPy wins** | 512 × 64 | 43,833.3 | 84,733.4 | 1.93× slower |
| argmin: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 4,097 × 8 | 44,900.0 | 86,666.7 | 1.93× slower |
| argmax: axis=0, width 3, float64, stepped, periodic **NumPy wins** | 4,097 × 3 | 15,450.0 | 29,687.5 | 1.92× slower |
| argmax: axis=0, width 32, float64, stepped, irregular **NumPy wins** | 512 × 32 | 26,683.3 | 50,266.7 | 1.88× slower |
| argmin: axis=0, width 3, float64, stepped, periodic **NumPy wins** | 4,097 × 3 | 16,125.0 | 30,325.0 | 1.88× slower |
| argmax: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 4,097 × 9 | 53,266.7 | 100,100.0 | 1.88× slower |
| argmax: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 4,097 × 17 | 121,566.7 | 227,833.3 | 1.87× slower |
| argmax: axis=0, width 9, float64, packed, irregular **NumPy wins** | 4,097 × 9 | 53,533.3 | 99,800.0 | 1.86× slower |
| argmin: axis=0, width 64, float64, reversed, irregular **NumPy wins** | 512 × 64 | 44,700.0 | 83,200.0 | 1.86× slower |
| argmin: axis=0, width 3, float64, stepped, irregular **NumPy wins** | 4,097 × 3 | 16,462.5 | 30,562.5 | 1.86× slower |
| argmax: axis=0, width 9, float64, packed, periodic **NumPy wins** | 4,097 × 9 | 53,800.0 | 99,700.0 | 1.85× slower |
| argmin: axis=0, width 32, float64, reversed, periodic **NumPy wins** | 512 × 32 | 23,400.0 | 43,233.3 | 1.85× slower |
| argmax: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 4,097 × 9 | 54,166.7 | 99,866.7 | 1.84× slower |
| argmin: axis=0, width 32, float64, packed, periodic **NumPy wins** | 512 × 32 | 23,416.7 | 42,816.7 | 1.83× slower |
| argmin: axis=0, width 32, float64, stepped, periodic **NumPy wins** | 512 × 32 | 24,016.7 | 43,800.0 | 1.82× slower |
| argmin: axis=0, width 32, float64, packed, irregular **NumPy wins** | 512 × 32 | 23,166.7 | 42,216.7 | 1.82× slower |
| argmin: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 4,097 × 8 | 47,800.0 | 86,366.7 | 1.81× slower |
| stack: rank 3, float64, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 74,766.7 | 134,766.6 | 1.80× slower |
| stack: rank 3, float64, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 78,900.0 | 140,900.0 | 1.79× slower |
| argmax: axis=0, width 17, float64, packed, periodic **NumPy wins** | 4,097 × 17 | 124,633.3 | 221,166.7 | 1.77× slower |
| argmin: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 4,097 × 9 | 50,833.3 | 90,000.0 | 1.77× slower |
| argmin: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 512 × 32 | 23,400.0 | 40,866.7 | 1.75× slower |
| stack: rank 3, int64, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 82,566.7 | 143,633.3 | 1.74× slower |
| argmax: axis=0, width 9, float64, packed, irregular **NumPy wins** | 512 × 9 | 7,257.1 | 12,561.9 | 1.73× slower |
| argmax: axis=0, width 4, float64, stepped, irregular **NumPy wins** | 4,097 × 4 | 23,916.7 | 41,250.0 | 1.72× slower |
| argmax: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 512 × 8 | 6,679.2 | 11,462.5 | 1.72× slower |
| argmax: axis=0, width 4, float64, stepped, periodic **NumPy wins** | 4,097 × 4 | 23,916.7 | 41,016.7 | 1.71× slower |
| argmin: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 512 × 8 | 6,479.2 | 11,095.8 | 1.71× slower |
| stack: rank 3, int64, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 81,000.0 | 138,700.0 | 1.71× slower |
| argmax: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 4,097 × 17 | 122,466.7 | 209,666.7 | 1.71× slower |
| argmax: axis=0, width 128, float64, reversed, periodic **NumPy wins** | 512 × 128 | 131,133.3 | 224,066.7 | 1.71× slower |
| argmax: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 4,097 × 17 | 137,633.3 | 235,133.3 | 1.71× slower |
| argmax: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 512 × 9 | 7,390.5 | 12,619.0 | 1.71× slower |
| argmax: axis=0, width 17, float64, packed, irregular **NumPy wins** | 4,097 × 17 | 122,900.0 | 209,733.3 | 1.71× slower |
| argmax: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 512 × 9 | 7,252.4 | 12,376.2 | 1.71× slower |
| argmin: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 512 × 9 | 6,728.6 | 11,423.8 | 1.70× slower |
| argmin: axis=0, width 8, float64, packed, irregular **NumPy wins** | 512 × 8 | 6,775.0 | 11,495.8 | 1.70× slower |
| argmax: axis=0, width 128, float64, packed, periodic **NumPy wins** | 512 × 128 | 131,733.3 | 222,866.7 | 1.69× slower |
| argmax: axis=0, width 8, float64, packed, irregular **NumPy wins** | 512 × 8 | 6,675.0 | 11,291.7 | 1.69× slower |
| argmax: axis=0, width 128, float64, stepped, periodic **NumPy wins** | 512 × 128 | 134,500.0 | 227,333.3 | 1.69× slower |
| argmin: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 512 × 9 | 6,819.0 | 11,523.8 | 1.69× slower |
| argmax: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 512 × 64 | 66,800.0 | 112,833.3 | 1.69× slower |
| argmax: axis=0, width 128, float64, packed, irregular **NumPy wins** | 512 × 128 | 130,466.7 | 219,500.0 | 1.68× slower |
| argmin: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 4,097 × 9 | 53,100.0 | 89,300.0 | 1.68× slower |
| stack: rank 3, int64, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 84,466.7 | 141,933.3 | 1.68× slower |
| argmin: axis=0, width 8, float64, packed, periodic **NumPy wins** | 4,097 × 8 | 51,333.3 | 86,233.3 | 1.68× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 7,452.4 | 12,495.2 | 1.68× slower |
| argmin: axis=0, width 9, float64, packed, irregular **NumPy wins** | 512 × 9 | 6,866.7 | 11,481.0 | 1.67× slower |
| argmin: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 512 × 64 | 62,166.7 | 103,900.0 | 1.67× slower |
| argmax: axis=0, width 9, float64, packed, periodic **NumPy wins** | 512 × 9 | 7,400.0 | 12,352.4 | 1.67× slower |
| argmin: axis=0, width 9, float64, packed, periodic **NumPy wins** | 4,097 × 9 | 56,533.3 | 94,366.7 | 1.67× slower |
| argmin: axis=0, width 4, float64, stepped, irregular **NumPy wins** | 4,097 × 4 | 24,100.0 | 40,200.0 | 1.67× slower |
| argmax: axis=0, width 9, float64, stepped, irregular **NumPy wins** | 512 × 9 | 7,523.8 | 12,533.3 | 1.67× slower |
| argmax: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 512 × 8 | 6,766.7 | 11,266.7 | 1.67× slower |
| argmax: axis=0, width 64, float64, packed, irregular **NumPy wins** | 512 × 64 | 66,800.0 | 111,166.7 | 1.66× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 42,966.7 | 71,466.7 | 1.66× slower |
| argmax: axis=0, width 8, float64, packed, periodic **NumPy wins** | 512 × 8 | 6,758.3 | 11,208.3 | 1.66× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 43,433.3 | 72,000.0 | 1.66× slower |
| argmin: axis=0, width 128, float64, stepped, periodic **NumPy wins** | 512 × 128 | 128,933.3 | 213,066.7 | 1.65× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 43,233.3 | 71,433.3 | 1.65× slower |
| argmin: axis=0, width 128, float64, packed, periodic **NumPy wins** | 512 × 128 | 124,300.0 | 205,000.0 | 1.65× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 43,166.7 | 71,100.0 | 1.65× slower |
| argmax: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 512 × 128 | 133,766.7 | 220,166.7 | 1.65× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 7,338.1 | 12,071.4 | 1.65× slower |
| argmin: axis=0, width 8, float64, packed, periodic **NumPy wins** | 512 × 8 | 6,408.3 | 10,525.0 | 1.64× slower |
| argmin: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 512 × 8 | 6,433.3 | 10,554.2 | 1.64× slower |
| argmax: axis=0, width 128, float64, stepped, irregular **NumPy wins** | 512 × 128 | 137,933.3 | 225,966.7 | 1.64× slower |
| argmax: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 512 × 64 | 66,866.7 | 109,466.7 | 1.64× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 123,500.0 | 201,966.7 | 1.64× slower |
| argmin: axis=0, width 8, float64, packed, irregular **NumPy wins** | 4,097 × 8 | 52,566.6 | 85,833.3 | 1.63× slower |
| argmin: axis=0, width 128, float64, reversed, periodic **NumPy wins** | 512 × 128 | 123,366.7 | 201,333.3 | 1.63× slower |
| argmax: axis=0, width 9, float64, stepped, periodic **NumPy wins** | 512 × 9 | 7,614.3 | 12,376.2 | 1.63× slower |
| argmin: axis=0, width 9, float64, stepped, irregular **NumPy wins** | 512 × 9 | 7,219.0 | 11,719.0 | 1.62× slower |
| argmin: axis=0, width 9, float64, packed, irregular **NumPy wins** | 4,097 × 9 | 58,733.4 | 94,833.3 | 1.61× slower |
| argmin: axis=0, width 9, float64, packed, periodic **NumPy wins** | 512 × 9 | 7,114.3 | 11,414.3 | 1.60× slower |
| argmin: axis=0, width 4, float64, stepped, periodic **NumPy wins** | 4,097 × 4 | 25,200.0 | 40,083.3 | 1.59× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 121,266.7 | 191,600.0 | 1.58× slower |
| argmax: axis=0, width 8, float64, stepped, irregular **NumPy wins** | 512 × 8 | 7,225.0 | 11,404.2 | 1.58× slower |
| argmin: axis=0, width 9, float64, stepped, periodic **NumPy wins** | 512 × 9 | 7,252.4 | 11,438.1 | 1.58× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 132,266.7 | 208,233.3 | 1.57× slower |
| argmin: axis=0, width 128, float64, stepped, irregular **NumPy wins** | 512 × 128 | 130,600.0 | 205,200.0 | 1.57× slower |
| stack: rank 2, int64, column, axis=2 **NumPy wins** | 4,097 × 3 | 18,562.5 | 29,137.5 | 1.57× slower |
| argmin: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 4,097 × 17 | 116,900.0 | 183,200.0 | 1.57× slower |
| stack: rank 2, float64, column, axis=2 **NumPy wins** | 4,097 × 3 | 18,587.5 | 29,087.5 | 1.56× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 42,900.0 | 67,100.0 | 1.56× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 7,961.9 | 12,438.1 | 1.56× slower |
| argmax: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 4,097 × 17 | 136,100.0 | 212,400.0 | 1.56× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 43,366.7 | 67,633.3 | 1.56× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 48,633.3 | 75,633.3 | 1.56× slower |
| stack: rank 2, bool, column, axis=0 **NumPy wins** | 576 × 3 | 3,484.2 | 5,405.3 | 1.55× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 128,733.3 | 199,066.7 | 1.55× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 7,823.8 | 12,076.2 | 1.54× slower |
| argmin: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 512 × 64 | 63,633.3 | 98,166.6 | 1.54× slower |
| argmin: axis=0, width 8, float64, stepped, irregular **NumPy wins** | 512 × 8 | 6,925.0 | 10,666.7 | 1.54× slower |
| argmax: axis=0, width 8, float64, stepped, periodic **NumPy wins** | 512 × 8 | 7,295.8 | 11,229.2 | 1.54× slower |
| argmax: axis=0, width 64, float64, columns, irregular **NumPy wins** | 512 × 64 | 13,233.3 | 20,300.0 | 1.53× slower |
| argmin: axis=0, width 17, float64, packed, periodic **NumPy wins** | 4,097 × 17 | 122,966.7 | 187,966.7 | 1.53× slower |
| argmin: axis=0, width 8, float64, stepped, periodic **NumPy wins** | 512 × 8 | 7,270.8 | 11,112.5 | 1.53× slower |
| stack: rank 3, bool, contiguous, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 49,566.7 | 75,733.4 | 1.53× slower |
| argmin: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 512 × 128 | 129,100.0 | 196,900.0 | 1.53× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 576 × 3 × 5 | 11,863.6 | 18,045.5 | 1.52× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 576 × 3 × 5 | 11,890.9 | 18,054.5 | 1.52× slower |
| stack: rank 3, float64, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 99,333.3 | 150,633.4 | 1.52× slower |
| argmin: axis=0, width 128, float64, packed, irregular **NumPy wins** | 512 × 128 | 130,400.0 | 196,300.0 | 1.51× slower |
| argmax: axis=0, width 9, float64, stepped, periodic **NumPy wins** | 4,097 × 9 | 67,166.7 | 100,433.3 | 1.50× slower |
| argmax: axis=0, width 9, float64, stepped, irregular **NumPy wins** | 4,097 × 9 | 67,733.3 | 101,166.7 | 1.49× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 576 × 3 × 5 | 12,036.4 | 17,972.7 | 1.49× slower |
| argmin: axis=0, width 4, float64, packed, irregular **NumPy wins** | 512 × 4 | 3,531.3 | 5,264.6 | 1.49× slower |
| argmin: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 4,097 × 17 | 117,233.3 | 172,233.3 | 1.47× slower |
| argmin: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 512 × 4 | 3,687.5 | 5,404.2 | 1.47× slower |
| argmin: axis=0, width 64, float64, reversed, periodic **NumPy wins** | 512 × 64 | 62,233.3 | 91,033.3 | 1.46× slower |
| argmin: axis=0, width 4, float64, packed, periodic **NumPy wins** | 512 × 4 | 3,550.0 | 5,179.2 | 1.46× slower |
| argmin: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 512 × 4 | 3,566.7 | 5,187.5 | 1.45× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 6,704.8 | 9,704.8 | 1.45× slower |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 3,562.5 | 5,137.5 | 1.44× slower |
| argmax: axis=0, width 8, float64, stepped, irregular **NumPy wins** | 4,097 × 8 | 63,433.3 | 91,166.7 | 1.44× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 6,666.7 | 9,571.4 | 1.44× slower |
| argmax: axis=0, width 8, float64, stepped, periodic **NumPy wins** | 4,097 × 8 | 63,400.0 | 91,000.0 | 1.44× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 17,885.7 | 25,500.0 | 1.43× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 17,971.4 | 25,614.3 | 1.43× slower |
| argmax: axis=0, width 32, float64, reversed, periodic **NumPy wins** | 512 × 32 | 32,533.3 | 46,366.7 | 1.43× slower |
| argmax: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 512 × 4 | 3,818.7 | 5,408.3 | 1.42× slower |
| stack: rank 3, int64, column, axis=1 **NumPy wins** | 576 × 3 × 5 | 13,609.1 | 19,272.7 | 1.42× slower |
| argmax: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 512 × 4 | 3,781.2 | 5,352.1 | 1.42× slower |
| argmin: axis=0, width 17, float64, packed, irregular **NumPy wins** | 4,097 × 17 | 124,800.0 | 175,500.0 | 1.41× slower |
| argmin: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 4,097 × 17 | 135,666.7 | 190,600.0 | 1.40× slower |
| argmax: axis=0, width 4, float64, packed, periodic **NumPy wins** | 512 × 4 | 3,802.1 | 5,337.5 | 1.40× slower |
| stack: rank 1, bool, column, axis=0 **NumPy wins** | 4,097 elements | 3,695.8 | 5,183.3 | 1.40× slower |
| minimum **NumPy wins** | 35,937 × 1, float64 | 13,557.2 | 18,996.0 | 1.40× slower |
| stack: rank 1, bool, contiguous, axis=0 **NumPy wins** | 4,097 elements | 3,716.7 | 5,183.3 | 1.39× slower |
| Output reuse: stack: rank 1, bool, column, axis=0 **Below 2.0×** | 4,097 elements | 3,691.7 | 5,141.7 | 1.39× slower |
| argmax: axis=0, width 4, float64, packed, irregular **NumPy wins** | 512 × 4 | 3,925.0 | 5,443.8 | 1.39× slower |
| argmin: axis=0, width 8, float64, stepped, periodic **NumPy wins** | 4,097 × 8 | 62,366.7 | 86,400.0 | 1.39× slower |
| stack: rank 3, int64, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 9,227.3 | 12,772.7 | 1.38× slower |
| argmin: axis=0, width 8, float64, stepped, irregular **NumPy wins** | 4,097 × 8 | 63,233.3 | 87,333.3 | 1.38× slower |
| Arguments: norm keepdims **NumPy wins** | 512 × 3, float64 | 11,015.0 | 15,195.0 | 1.38× slower |
| argmin: axis=0, width 9, float64, stepped, irregular **NumPy wins** | 4,097 × 9 | 66,500.0 | 91,200.0 | 1.37× slower |
| stack: rank 3, int64, column, axis=2 **NumPy wins** | 576 × 3 × 5 | 13,909.1 | 18,945.5 | 1.36× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 19,400.0 | 26,414.3 | 1.36× slower |
| stack: rank 3, int64, column, axis=3 **NumPy wins** | 576 × 3 × 5 | 13,936.4 | 18,872.7 | 1.35× slower |
| argmin: axis=0, width 32, float64, stepped, irregular **NumPy wins** | 512 × 32 | 32,366.7 | 43,300.0 | 1.34× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 7,347.6 | 9,752.4 | 1.33× slower |
| stack: rank 3, float64, column, axis=2 **NumPy wins** | 576 × 3 × 5 | 14,245.4 | 18,836.4 | 1.32× slower |
| stack: rank 3, float64, column, axis=1 **NumPy wins** | 576 × 3 × 5 | 14,527.3 | 19,045.5 | 1.31× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 47,600.0 | 62,366.7 | 1.31× slower |
| stack: rank 3, float64, column, axis=3 **NumPy wins** | 576 × 3 × 5 | 14,381.8 | 18,745.4 | 1.30× slower |
| argmin: axis=0, width 4, float64, stepped, irregular **NumPy wins** | 512 × 4 | 4,058.3 | 5,287.5 | 1.30× slower |
| argmin: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 4,097 × 17 | 136,400.0 | 177,100.0 | 1.30× slower |
| concatenate: rank 4, bool, contiguous, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 690,920.0 | 891,620.0 | 1.29× slower |
| stack: rank 2, float64, column, axis=0 **NumPy wins** | 4,097 × 3 | 11,062.5 | 14,275.0 | 1.29× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 7,271.4 | 9,366.7 | 1.29× slower |
| argmin: axis=0, width 3, float64, packed, irregular **NumPy wins** | 512 × 3 | 3,141.5 | 4,030.8 | 1.28× slower |
| stack: rank 3, float64, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 10,209.1 | 12,990.9 | 1.27× slower |
| argmin: axis=0, width 3, float64, packed, periodic **NumPy wins** | 512 × 3 | 3,167.7 | 4,030.8 | 1.27× slower |
| argmax: axis=0, width 32, float64, packed, periodic **NumPy wins** | 512 × 32 | 43,016.7 | 54,683.3 | 1.27× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 132,066.7 | 166,866.7 | 1.26× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 7,714.3 | 9,733.3 | 1.26× slower |
| stack: rank 2, int64, column, axis=0 **NumPy wins** | 4,097 × 3 | 11,500.0 | 14,500.0 | 1.26× slower |
| argmin: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 512 × 3 | 3,380.0 | 4,258.5 | 1.26× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 9 | 42,033.3 | 52,700.0 | 1.25× slower |
| argmax: axis=0, width 4, float64, stepped, irregular **NumPy wins** | 512 × 4 | 4,335.4 | 5,435.4 | 1.25× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 127,400.0 | 159,233.3 | 1.25× slower |
| argmin: axis=0, width 4, float64, stepped, periodic **NumPy wins** | 512 × 4 | 4,166.7 | 5,200.0 | 1.25× slower |
| argmax: axis=0, width 64, float64, columns, irregular **NumPy wins** | 4,097 × 64 | 78,966.6 | 98,533.3 | 1.25× slower |
| argmin: axis=0, width 128, float64, columns, irregular **NumPy wins** | 4,097 × 128 | 230,133.3 | 286,833.3 | 1.25× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 55,166.7 | 68,666.6 | 1.24× slower |
| concatenate: rank 4, bool, stepped, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 735,820.0 | 915,520.0 | 1.24× slower |
| argmin: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 512 × 3 | 3,415.4 | 4,247.7 | 1.24× slower |
| argmax: axis=0, width 32, float64, columns, irregular **NumPy wins** | 4,097 × 32 | 43,766.7 | 54,366.7 | 1.24× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 132,133.3 | 163,500.0 | 1.24× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 42,300.0 | 52,333.3 | 1.24× slower |
| argmax: axis=0, width 4, float64, stepped, periodic **NumPy wins** | 512 × 4 | 4,358.3 | 5,358.3 | 1.23× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 56,033.3 | 68,866.6 | 1.23× slower |
| argmin: axis=0, width 9, float64, stepped, periodic **NumPy wins** | 4,097 × 9 | 107,200.0 | 131,600.0 | 1.23× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 9 | 42,766.7 | 52,366.7 | 1.22× slower |
| argmin: axis=0, width 3, float64, stepped, irregular **NumPy wins** | 512 × 3 | 3,473.8 | 4,244.6 | 1.22× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 7,600.0 | 9,285.7 | 1.22× slower |
| argmin: axis=0, width 32, float64, columns, irregular **NumPy wins** | 4,097 × 32 | 41,066.7 | 50,066.7 | 1.22× slower |
| argmax: axis=0, width 3, float64, packed, irregular **NumPy wins** | 512 × 3 | 3,296.9 | 3,983.1 | 1.21× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 128,766.6 | 155,233.3 | 1.21× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 42,066.7 | 50,700.0 | 1.21× slower |
| argmin: axis=0, width 3, float64, stepped, periodic **NumPy wins** | 512 × 3 | 3,521.5 | 4,243.1 | 1.20× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 45,400.0 | 54,533.3 | 1.20× slower |
| argmax: axis=0, width 3, float64, packed, periodic **NumPy wins** | 512 × 3 | 3,358.5 | 4,000.0 | 1.19× slower |
| argmax: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 512 × 3 | 3,356.9 | 3,987.7 | 1.19× slower |
| argmax: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 512 × 3 | 3,372.3 | 3,998.5 | 1.19× slower |
| hstack: rank 4, bool, reversed, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 1,238,740.0 | 1,466,620.0 | 1.18× slower |
| argmax: axis=0, width 128, float64, columns, irregular **NumPy wins** | 4,097 × 128 | 227,700.0 | 269,566.7 | 1.18× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,200.0 | 12,063.6 | 1.18× slower |
| argmax: axis=0, width 17, float64, columns, irregular **NumPy wins** | 4,097 × 17 | 24,200.0 | 28,300.0 | 1.17× slower |
| argmax: axis=0, width 3, float64, stepped, irregular **NumPy wins** | 512 × 3 | 3,464.6 | 3,993.8 | 1.15× slower |
| Array method: tobytes **NumPy wins** | 3 elements | 117.7 | 135.1 | 1.15× slower |
| argmax: axis=0, width 3, float64, stepped, periodic **NumPy wins** | 512 × 3 | 3,507.7 | 4,001.5 | 1.14× slower |
| argmax: axis=0, width 9, float64, columns, irregular **NumPy wins** | 4,097 × 9 | 13,400.0 | 15,233.3 | 1.14× slower |
| concatenate: rank 4, int64, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 17,094.0 | 19,394.5 | 1.13× slower |
| argmin: axis=0, width 17, float64, columns, irregular **NumPy wins** | 4,097 × 17 | 23,300.0 | 26,433.3 | 1.13× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 28,071.4 | 31,600.0 | 1.13× slower |
| stack: rank 3, bool, contiguous, axis=1 **NumPy wins** | 576 × 3 × 5 | 10,818.2 | 12,172.7 | 1.13× slower |
| argmin: axis=0, width 64, float64, columns, irregular **NumPy wins** | 4,097 × 64 | 110,800.0 | 122,633.3 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 119,000.0 | 131,633.3 | 1.11× slower |
| hstack: rank 4, bool, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 15,355.0 | 16,981.5 | 1.11× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,544.9 | 1,707.4 | 1.11× slower |
| stack: rank 3, bool, inner step, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 54,200.0 | 59,866.7 | 1.10× slower |
| concatenate: rank 4, float64, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 × 3 | 12,342.5 | 13,597.0 | 1.10× slower |
| stack: rank 2, bool, column, axis=1 **NumPy wins** | 576 × 3 | 4,922.8 | 5,414.0 | 1.10× slower |
| argmin: axis=0, width 9, float64, columns, irregular **NumPy wins** | 4,097 × 9 | 13,166.7 | 14,466.7 | 1.10× slower |
| argmin: axis=0, width 2, float64, packed, periodic **NumPy wins** | 512 × 2 | 2,666.0 | 2,919.6 | 1.10× slower |
| argmin: axis=0, width 2, float64, reversed, periodic **NumPy wins** | 512 × 2 | 2,670.1 | 2,912.4 | 1.09× slower |
| concatenate: rank 4, bool, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 14,257.0 | 15,524.0 | 1.09× slower |
| argmin: axis=0, width 8, float64, columns, irregular **NumPy wins** | 4,097 × 8 | 12,033.3 | 13,100.0 | 1.09× slower |
| concatenate: rank 3, float64, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 | 4,952.0 | 5,363.5 | 1.08× slower |
| argmax: axis=0, width 8, float64, columns, irregular **NumPy wins** | 4,097 × 8 | 11,866.7 | 12,833.4 | 1.08× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 118,866.7 | 128,400.0 | 1.08× slower |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 52,266.7 | 56,366.7 | 1.08× slower |
| concatenate: rank 3, int64, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 | 4,864.5 | 5,224.5 | 1.07× slower |
| stack: rank 2, bool, column, axis=2 **NumPy wins** | 576 × 3 | 4,966.7 | 5,324.6 | 1.07× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 55,500.0 | 59,433.3 | 1.07× slower |
| stack: rank 3, bool, reversed, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 55,766.7 | 59,466.7 | 1.07× slower |
| stack: rank 3, bool, contiguous, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 55,866.7 | 59,566.7 | 1.07× slower |
| argmin: axis=0, width 2, float64, packed, irregular **NumPy wins** | 512 × 2 | 2,653.6 | 2,828.9 | 1.07× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,553.9 | 1,652.3 | 1.06× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 93,086.3 | 98,706.2 | 1.06× slower |
| Temporary arrays: multiply **NumPy wins** | 35,937 elements, float64, vector/vector | 14,641.0 | 15,450.0 | 1.06× slower |
| argmin: axis=0, width 64, float64, columns, irregular **NumPy wins** | 512 × 64 | 13,733.3 | 14,466.7 | 1.05× slower |
| argmin: axis=0, width 4, float64, columns, irregular **NumPy wins** | 4,097 × 4 | 6,100.0 | 6,400.0 | 1.05× slower |
| argmax: axis=0, width 128, float64, columns, irregular **NumPy wins** | 512 × 128 | 28,700.0 | 30,100.0 | 1.05× slower |
| argmin: axis=0, width 2, float64, stepped, periodic **NumPy wins** | 512 × 2 | 2,785.6 | 2,911.3 | 1.05× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 189,133.3 | 197,633.4 | 1.04× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 186,800.0 | 194,900.0 | 1.04× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 54,400.0 | 56,633.3 | 1.04× slower |
| concatenate: rank 4, int64, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 × 3 | 12,573.5 | 13,080.0 | 1.04× slower |
| argmin: axis=0, width 128, float64, columns, periodic **NumPy wins** | 4,097 × 128 | 206,500.0 | 214,533.3 | 1.04× slower |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 13,937.5 | 14,437.5 | 1.04× slower |
| argmin: axis=0, width 64, float64, columns, periodic **NumPy wins** | 4,097 × 64 | 86,600.0 | 89,633.4 | 1.04× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 18,157.1 | 18,785.7 | 1.03× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 55.2 | 57.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 96.8 | 100.0 | 1.03× slower |
| argmax: axis=0, width 4, float64, columns, irregular **NumPy wins** | 4,097 × 4 | 6,100.0 | 6,300.0 | 1.03× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 54,833.3 | 56,566.7 | 1.03× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 17,771.4 | 18,314.3 | 1.03× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 60,166.7 | 61,966.7 | 1.03× slower |
| argmax: axis=0, width 128, float64, columns, periodic **NumPy wins** | 4,097 × 128 | 226,200.0 | 232,933.3 | 1.03× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 17,614.3 | 18,100.0 | 1.03× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 57,266.7 | 58,800.0 | 1.03× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 57,333.3 | 58,800.0 | 1.03× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first **NumPy wins** | 4,097 × 9 | 62,200.0 | 63,700.0 | 1.02× slower |
| argmax: axis=0, width 32, float64, columns, periodic **NumPy wins** | 4,097 × 32 | 42,100.0 | 43,100.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 97.3 | 99.5 | 1.02× slower |
| argmin: axis=0, width 2, float64, stepped, irregular **NumPy wins** | 512 × 2 | 2,764.9 | 2,828.9 | 1.02× slower |
| argmax: axis=0, width 2, float64, packed, periodic **NumPy wins** | 512 × 2 | 2,669.1 | 2,727.8 | 1.02× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 192,600.0 | 196,833.3 | 1.02× slower |
| argmax: axis=0, width 2, float64, reversed, periodic **NumPy wins** | 512 × 2 | 2,805.2 | 2,864.9 | 1.02× slower |
| argmax: axis=0, width 64, float64, columns, periodic **NumPy wins** | 4,097 × 64 | 80,833.3 | 82,533.3 | 1.02× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 184,733.3 | 188,533.3 | 1.02× slower |
| argmax: axis=0, width 2, float64, reversed, irregular **NumPy wins** | 512 × 2 | 2,807.2 | 2,853.6 | 1.02× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first **NumPy wins** | 4,097 × 9 | 62,733.3 | 63,666.6 | 1.01× slower |
| argmax: axis=0, width 2, float64, stepped, periodic **NumPy wins** | 512 × 2 | 2,836.1 | 2,875.3 | 1.01× slower |
| argmin: axis=0, width 128, float64, columns, irregular **NumPy wins** | 512 × 128 | 26,600.0 | 26,933.3 | 1.01× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 168,066.7 | 169,900.0 | 1.01× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 18,014.3 | 18,185.7 | 1.01× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 17,771.4 | 17,928.6 | 1.01× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 58,433.4 | 58,900.0 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 97.7 | 98.5 | 1.01× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 182,066.7 | 183,433.3 | 1.01× slower |
| argmax: axis=0, width 32, float64, columns, irregular **NumPy wins** | 512 × 32 | 6,983.3 | 7,033.3 | 1.01× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 57,400.0 | 57,766.6 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 55.4 | 55.7 | 1.01× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 191,933.4 | 192,700.0 | 1.00× slower |
| asarray **NumPy wins** | 3 elements | 97.5 | 97.8 | 1.00× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 23,807.8 | 23,846.5 | 1.00× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 57,733.3 | 57,800.0 | 1.00× slower |
| stack: rank 2, bool, inner step, axis=0 | 4,097 × 3 | 14,525.0 | 14,525.0 | same speed |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 194,333.3 | 194,333.3 | same speed |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 2,839.2 | 2,837.1 | 1.00× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 62,566.7 | 62,500.0 | 1.00× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 181,600.0 | 181,300.0 | 1.00× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 4,097 × 3 × 9 | 185,800.0 | 185,366.7 | 1.00× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 512 × 3 × 9 | 19,914.3 | 19,800.0 | 1.01× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 62,933.3 | 62,466.6 | 1.01× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 5,012.5 | 4,975.0 | 1.01× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 512 × 3 × 9 | 24,528.6 | 24,328.6 | 1.01× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 186,500.0 | 184,933.3 | 1.01× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 59,833.3 | 59,200.0 | 1.01× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 7,163.8 | 7,082.3 | 1.01× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 58,700.0 | 57,900.0 | 1.01× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 12,239.5 | 12,072.5 | 1.01× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 512 × 3 × 9 | 24,500.0 | 24,071.4 | 1.02× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 37,400.0 | 36,700.0 | 1.02× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 24,166.7 | 23,700.0 | 1.02× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 11,194.5 | 10,962.5 | 1.02× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 11,741.5 | 11,492.5 | 1.02× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 43,608.9 | 42,571.8 | 1.02× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 512 × 3 × 9 | 24,685.7 | 24,028.6 | 1.03× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 19,692.0 | 19,125.5 | 1.03× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 24,557.1 | 23,828.6 | 1.03× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 24,414.3 | 23,671.4 | 1.03× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 512 × 32 | 7,033.3 | 6,816.7 | 1.03× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 2,941.2 | 2,848.5 | 1.03× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 24,428.6 | 23,657.1 | 1.03× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 5,050.0 | 4,887.5 | 1.03× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 25,114.3 | 24,300.0 | 1.03× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 1,909.7 | 1,847.5 | 1.03× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 14,965.0 | 14,473.0 | 1.03× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 81,000.0 | 78,100.0 | 1.04× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 1,137,933.3 | 1,096,433.3 | 1.04× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 11,181.8 | 10,763.6 | 1.04× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 24,985.7 | 24,042.9 | 1.04× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 25,128.6 | 24,085.7 | 1.04× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 27,844.9 | 26,610.2 | 1.05× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 81,266.7 | 77,500.0 | 1.05× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 18,557.0 | 17,665.0 | 1.05× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 201,766.7 | 192,066.7 | 1.05× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 31,912.7 | 30,323.5 | 1.05× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 23,800.0 | 22,533.3 | 1.06× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 11,588.5 | 10,929.0 | 1.06× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 24,985.7 | 23,557.1 | 1.06× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 23,033.3 | 21,700.0 | 1.06× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 13,706.7 | 12,895.0 | 1.06× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 25,242.8 | 23,728.6 | 1.06× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 79,433.3 | 74,666.7 | 1.06× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 25,271.4 | 23,714.3 | 1.07× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 22,363.0 | 20,890.5 | 1.07× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 18,906.0 | 17,645.5 | 1.07× faster |
| stack: rank 3, bool, inner step, axis=0 | 576 × 3 × 5 | 11,672.7 | 10,872.7 | 1.07× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 3,060.8 | 2,845.4 | 1.08× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 15,442.5 | 14,316.7 | 1.08× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 8,722.0 | 8,080.3 | 1.08× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 9,298.0 | 8,610.8 | 1.08× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 13,300.0 | 12,300.0 | 1.08× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 12,250.5 | 11,277.0 | 1.09× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 832.5 | 766.3 | 1.09× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 32,430.8 | 29,837.5 | 1.09× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 38,000.0 | 34,766.7 | 1.09× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 3,666.7 | 3,350.0 | 1.09× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 1,226,533.3 | 1,113,800.0 | 1.10× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 11,247.0 | 10,209.5 | 1.10× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 11,766.7 | 10,633.3 | 1.11× faster |
| Array method: tobytes | 1,024 elements | 320.2 | 288.4 | 1.11× faster |
| log10 | 1,024 elements | 6,746.8 | 6,075.5 | 1.11× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,000.0 | 1,800.0 | 1.11× faster |
| Array method: tolist | 3 elements | 153.3 | 137.7 | 1.11× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 8,943.7 | 8,032.5 | 1.11× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 7,358.5 | 6,601.5 | 1.11× faster |
| arcsin | 1,024 elements | 7,776.0 | 6,962.8 | 1.12× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 4,097 × 9 | 56,166.7 | 50,233.3 | 1.12× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 512 × 17 | 4,318.2 | 3,854.5 | 1.12× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 309.5 | 276.0 | 1.12× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 9,057.1 | 8,071.4 | 1.12× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 9,433.3 | 8,400.0 | 1.12× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 8,933.3 | 7,952.4 | 1.12× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 38,533.3 | 34,266.7 | 1.12× faster |
| log1p | 1,024 elements | 8,861.2 | 7,879.3 | 1.12× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 13,233.4 | 11,766.7 | 1.12× faster |
| sinh | 1,024 elements | 10,133.3 | 8,984.3 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 90,675.7 | 80,300.0 | 1.13× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 9,571.4 | 8,466.7 | 1.13× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 13,950.0 | 12,337.5 | 1.13× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 9,138.1 | 8,076.2 | 1.13× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 10,829.8 | 9,551.2 | 1.13× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 14,000.0 | 12,337.5 | 1.13× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 6,637.0 | 5,840.5 | 1.14× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 2,386,766.6 | 2,098,333.3 | 1.14× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 91,800.0 | 80,666.7 | 1.14× faster |
| arcsinh | 1,024 elements | 22,007.0 | 19,334.7 | 1.14× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 40,000.0 | 35,133.3 | 1.14× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 341,380.0 | 299,140.0 | 1.14× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 340,360.0 | 297,980.0 | 1.14× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Array method: tolist | 1,024 elements | 19,120.0 | 16,725.5 | 1.14× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 3,850.0 | 3,366.7 | 1.14× faster |
| log | 1,024 elements | 6,291.5 | 5,497.7 | 1.14× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 6,848.0 | 5,982.5 | 1.14× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 11,478.8 | 9,987.5 | 1.15× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 12,000.0 | 10,433.3 | 1.15× faster |
| exp | 1,024 elements | 6,492.5 | 5,642.7 | 1.15× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 21,874.3 | 19,005.5 | 1.15× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 9,176.2 | 7,971.4 | 1.15× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 35,471.6 | 30,794.0 | 1.15× faster |
| log2 | 1,024 elements | 10,811.2 | 9,372.8 | 1.15× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 2,303,666.7 | 1,996,233.3 | 1.15× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 12,866.7 | 11,133.3 | 1.16× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 6,850.0 | 5,900.0 | 1.16× faster |
| sin out **Below 2.0×** | 512 elements | 3,160.0 | 2,720.0 | 1.16× faster |
| arange: integer step float dtype | 10,000 elements | 6,363.3 | 5,475.7 | 1.16× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 **Below 2.0×** | 576 × 3 | 3,298.2 | 2,829.8 | 1.17× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 14,550.0 | 12,475.0 | 1.17× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 39,400.0 | 33,700.0 | 1.17× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,644.0 | 60,402.5 | 1.17× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 14,650.0 | 12,487.5 | 1.17× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 78,274.8 | 66,560.5 | 1.18× faster |
| Array method: reshape | 1,024 elements | 244.6 | 207.5 | 1.18× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 25,533.3 | 21,633.3 | 1.18× faster |
| Array protocol: reversed | 3 int64 elements | 354.6 | 300.1 | 1.18× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 9,542.9 | 8,057.1 | 1.18× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 2,707.5 | 2,285.5 | 1.18× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 25,693.5 | 21,648.5 | 1.19× faster |
| sort | 16 × 64, bool, strided axis 0 | 14,086.7 | 11,864.7 | 1.19× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 14,837.5 | 12,462.5 | 1.19× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 **Below 2.0×** | 4,097 × 3 | 40,775.0 | 34,150.0 | 1.19× faster |
| arange: float stop | 10,000 elements | 6,098.7 | 5,103.2 | 1.20× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 **Below 2.0×** | 4,097 × 3 | 40,862.5 | 34,100.0 | 1.20× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,657.5 | 47,222.8 | 1.20× faster |
| Arguments: array copy | 512 × 3, float64 | 180.0 | 150.0 | 1.20× faster |
| Arguments: asarray copy | 512 × 3, float64 | 180.0 | 150.0 | 1.20× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 512 × 17 | 4,836.4 | 4,027.3 | 1.20× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 9,604.8 | 7,995.2 | 1.20× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 9,479.0 | 7,888.5 | 1.20× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 9,638.1 | 8,019.0 | 1.20× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 6,050.0 | 5,033.3 | 1.20× faster |
| arange: fractional step | 10,000 elements | 6,568.7 | 5,464.5 | 1.20× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 13,142.9 | 10,885.7 | 1.21× faster |
| arange: descending float | 10,000 elements | 6,521.5 | 5,380.7 | 1.21× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 9,561.9 | 7,881.0 | 1.21× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,990.5 | 2,464.5 | 1.21× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 2,345.2 | 1,926.0 | 1.22× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 2,346.0 | 1,926.2 | 1.22× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 2,345,700.0 | 1,919,666.7 | 1.22× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 2,260,400.0 | 1,849,633.3 | 1.22× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 1,290,300.0 | 1,055,666.7 | 1.22× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 2,377,166.6 | 1,944,566.7 | 1.22× faster |
| arange: float dtype | 10,000 elements | 6,037.0 | 4,938.3 | 1.22× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 9,704.8 | 7,938.1 | 1.22× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 6,283.3 | 5,133.3 | 1.22× faster |
| pow | 3 elements | 526.2 | 429.2 | 1.23× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 2,354.2 | 1,915.0 | 1.23× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 11,227.3 | 9,127.3 | 1.23× faster |
| negative | 1,024 elements | 767.9 | 623.5 | 1.23× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 9,723.8 | 7,890.5 | 1.23× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 17,912.5 | 14,525.0 | 1.23× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 2,258,500.0 | 1,829,366.7 | 1.23× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 15,237.5 | 12,325.0 | 1.24× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 2,330.5 | 1,881.8 | 1.24× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 3,831.5 | 3,092.0 | 1.24× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 11,318.2 | 9,127.3 | 1.24× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 91,100.0 | 73,266.7 | 1.24× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 5,454.0 | 4,383.3 | 1.24× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,681.3 | 11,765.5 | 1.25× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 2,345.3 | 1,876.5 | 1.25× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,145.3 | 11,316.3 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Array method: tolist.rows | 3 × 3 float64 | 235.3 | 188.0 | 1.25× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 4,203,533.3 | 3,356,033.3 | 1.25× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 **Below 2.0×** | 4,097 × 3 | 43,025.0 | 34,275.0 | 1.26× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,931.7 | 3,127.9 | 1.26× faster |
| Arguments: array copy | 8 × 3, float64 | 167.0 | 132.5 | 1.26× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 168,700.0 | 133,800.0 | 1.26× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 551.0 | 437.0 | 1.26× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 91,000.0 | 72,133.3 | 1.26× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 950.0 | 1.26× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 18,337.5 | 14,512.5 | 1.26× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 5,964.9 | 4,717.5 | 1.26× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 18,462.5 | 14,600.0 | 1.26× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 854.5 | 675.3 | 1.27× faster |
| Arguments: astype copy | 512 × 3, float64 | 190.0 | 150.0 | 1.27× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 18,525.0 | 14,625.0 | 1.27× faster |
| expm1 | 1,024 elements | 8,222.8 | 6,487.2 | 1.27× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 4,366,000.0 | 3,436,800.0 | 1.27× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 2,802.5 | 2,204.0 | 1.27× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,787.5 | 3,762.5 | 1.27× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 18,475.0 | 14,512.5 | 1.27× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 13,766.7 | 10,800.0 | 1.27× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 18,537.5 | 14,512.5 | 1.28× faster |
| power | 3 elements | 529.1 | 413.8 | 1.28× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 11,754.6 | 9,181.8 | 1.28× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 151,933.4 | 118,466.7 | 1.28× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 92,766.7 | 72,200.0 | 1.28× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 92,800.0 | 72,133.3 | 1.29× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 4,333,933.3 | 3,367,933.3 | 1.29× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 6,066.7 | 4,703.5 | 1.29× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 7,560.0 | 5,860.0 | 1.29× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 11,881.8 | 9,190.9 | 1.29× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 90,766.7 | 70,166.7 | 1.29× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 11,890.9 | 9,190.9 | 1.29× faster |
| argsort | 16 × 64, bool, strided axis 0 | 15,498.2 | 11,974.0 | 1.29× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 4,097 × 3 × 9 | 172,366.7 | 132,966.7 | 1.30× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 115,500.0 | 89,033.3 | 1.30× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 6,816.7 | 5,250.0 | 1.30× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 170,766.7 | 131,500.0 | 1.30× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 835.8 | 643.5 | 1.30× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 1,804.5 | 1,388.0 | 1.30× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 91,366.7 | 70,266.7 | 1.30× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 148,900.0 | 114,500.0 | 1.30× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 840,741.5 | 646,080.8 | 1.30× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 5,062.5 | 3,887.5 | 1.30× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 181,933.3 | 139,533.3 | 1.30× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 32,800.0 | 25,150.0 | 1.30× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,747.6 | 2,100.0 | 1.31× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 161,766.7 | 123,600.0 | 1.31× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 160,866.7 | 122,900.0 | 1.31× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 117,166.7 | 89,466.7 | 1.31× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 57,333.3 | 43,733.4 | 1.31× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 3,796.5 | 2,893.0 | 1.31× faster |
| Array method: transpose | 1,024 elements | 263.7 | 200.7 | 1.31× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 58,000.0 | 44,133.4 | 1.31× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 10,599.1 | 8,063.7 | 1.31× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 4,097 × 3 × 9 | 186,600.0 | 141,933.3 | 1.31× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 186,733.4 | 141,866.7 | 1.32× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 96,833.3 | 73,566.6 | 1.32× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 31,875.0 | 24,212.5 | 1.32× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 552,460.0 | 419,560.0 | 1.32× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 175,500.0 | 133,266.7 | 1.32× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 881.3 | 668.7 | 1.32× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 51,341.0 | 38,959.5 | 1.32× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 33,650.0 | 25,512.5 | 1.32× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 57,600.0 | 43,666.7 | 1.32× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 57,166.7 | 43,333.3 | 1.32× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 4,097 × 9 | 61,933.3 | 46,833.3 | 1.32× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 101,700.0 | 76,766.7 | 1.32× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 51,665.0 | 38,983.5 | 1.33× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 12,109.1 | 9,127.3 | 1.33× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 100,266.7 | 75,533.4 | 1.33× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 100,866.7 | 75,966.7 | 1.33× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 24,528.6 | 18,428.6 | 1.33× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 33,475.0 | 25,150.0 | 1.33× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 1,145,700.0 | 860,733.3 | 1.33× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 825,620.8 | 620,065.3 | 1.33× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 188,566.7 | 141,533.3 | 1.33× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 57,766.7 | 43,333.4 | 1.33× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 91,933.3 | 68,933.4 | 1.33× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 4,097 × 9 | 62,466.6 | 46,833.3 | 1.33× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 164,933.3 | 123,633.3 | 1.33× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 2,992.0 | 2,240.5 | 1.34× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 831,548.2 | 622,678.3 | 1.34× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 101,366.7 | 75,733.3 | 1.34× faster |
| arange: integer step | 10,000 elements | 4,632.8 | 3,457.0 | 1.34× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 32,375.0 | 24,150.0 | 1.34× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 1,087,000.0 | 810,733.3 | 1.34× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 89,833.3 | 67,000.0 | 1.34× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 163,766.7 | 122,033.3 | 1.34× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 851.8 | 634.2 | 1.34× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,904.4 | 2,161.8 | 1.34× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 **Below 2.0×** | 4,097 elements | 6,941.7 | 5,166.7 | 1.34× faster |
| Array method: transpose | 3 elements | 269.5 | 200.5 | 1.34× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 29,474.8 | 21,924.7 | 1.34× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 14,281.8 | 10,618.2 | 1.35× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 24,771.4 | 18,414.3 | 1.35× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,700.0 | 67,366.7 | 1.35× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 169,966.7 | 126,233.4 | 1.35× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 1,192.2 | 884.4 | 1.35× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 5,858.5 | 4,345.0 | 1.35× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 177.0 | 131.2 | 1.35× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 6,970.8 | 5,166.7 | 1.35× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 90,400.0 | 67,000.0 | 1.35× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 57,433.3 | 42,566.7 | 1.35× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 92,933.3 | 68,866.6 | 1.35× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 512 × 3 × 9 | 24,257.1 | 17,971.4 | 1.35× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 2,346,500.0 | 1,738,433.3 | 1.35× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 14,700.0 | 10,872.7 | 1.35× faster |
| Array method: reshape | 3 elements | 244.2 | 180.6 | 1.35× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 58,600.0 | 43,300.0 | 1.35× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 13,972.7 | 10,318.2 | 1.35× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 24,414.3 | 18,000.0 | 1.36× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 950.0 | 700.0 | 1.36× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 896.5 | 660.2 | 1.36× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 185,333.3 | 136,400.0 | 1.36× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 115,600.0 | 84,900.0 | 1.36× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 7,095.8 | 5,208.3 | 1.36× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 512 × 3 × 9 | 24,514.3 | 17,985.7 | 1.36× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 62,066.7 | 45,433.3 | 1.37× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 14,572.7 | 10,663.6 | 1.37× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,700.0 | 1,975.0 | 1.37× faster |
| in-place floor divide | 1,024 elements | 2,600.0 | 1,900.0 | 1.37× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 188,300.0 | 137,533.3 | 1.37× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,708.3 | 2,708.3 | 1.37× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,248,400.0 | 911,640.0 | 1.37× faster |
| Output reuse: nanmax along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 31,530.0 | 23,021.5 | 1.37× faster |
| Output reuse: clip **Below 2.0×** | 512 × 3, float64 | 3,269.5 | 2,383.2 | 1.37× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 34,212.5 | 24,925.0 | 1.37× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 26,636.4 | 19,400.0 | 1.37× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 7,158.3 | 5,212.5 | 1.37× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 310.0 | 225.5 | 1.37× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 24,371.4 | 17,700.0 | 1.38× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 24,728.6 | 17,957.1 | 1.38× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 24,257.1 | 17,600.0 | 1.38× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 4,097 × 3 × 9 | 184,600.0 | 133,900.0 | 1.38× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 123,478.5 | 89,524.5 | 1.38× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 31,925.0 | 23,137.5 | 1.38× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 12,919.1 | 9,361.9 | 1.38× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 92,433.3 | 66,966.7 | 1.38× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 185,266.7 | 134,033.3 | 1.38× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 119,933.3 | 86,666.7 | 1.38× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 96,666.7 | 69,833.4 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 649.9 | 1.38× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 601,933.3 | 434,600.0 | 1.39× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 123,294.2 | 89,005.8 | 1.39× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 33,687.5 | 24,312.5 | 1.39× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 57,600.0 | 41,566.7 | 1.39× faster |
| Arguments: empty dtype | 8 × 3, int64 | 321.5 | 232.0 | 1.39× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,741.7 | 2,691.7 | 1.39× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 62,100.0 | 44,666.7 | 1.39× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 13,352.4 | 9,600.0 | 1.39× faster |
| Output reuse: nanmin along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 31,966.3 | 22,960.2 | 1.39× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 67,066.6 | 48,166.7 | 1.39× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 16,374.7 | 11,741.5 | 1.39× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 192,266.7 | 137,733.3 | 1.40× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 95,566.7 | 68,400.0 | 1.40× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 13,433.3 | 9,614.3 | 1.40× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 4,172.7 | 2,981.8 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,800.0 | 2,000.0 | 1.40× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 100,133.3 | 71,466.7 | 1.40× faster |
| Output reuse: logical or **Below 2.0×** | 128 × 256, float64, column-major input and output | 30,571.4 | 21,794.5 | 1.40× faster |
| add | 3 elements | 451.5 | 321.9 | 1.40× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 187,333.4 | 133,500.0 | 1.40× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 15,041.0 | 10,716.5 | 1.40× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 33,300.0 | 23,725.0 | 1.40× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 4,097 × 3 × 9 | 173,866.7 | 123,800.0 | 1.40× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 15,459.5 | 10,987.0 | 1.41× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 193,600.0 | 137,433.3 | 1.41× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 24,685.7 | 17,514.3 | 1.41× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 33,537.5 | 23,775.0 | 1.41× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 25,336.4 | 17,954.5 | 1.41× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 24,342.9 | 17,214.3 | 1.41× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 24,585.7 | 17,385.7 | 1.41× faster |
| floor | 1,024 elements | 786.4 | 556.0 | 1.41× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 4,097 × 3 × 9 | 163,766.7 | 115,766.7 | 1.41× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 6,933.3 | 4,895.2 | 1.42× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 33,737.5 | 23,812.5 | 1.42× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 **Below 2.0×** | 576 × 3 × 5 | 25,372.7 | 17,900.0 | 1.42× faster |
| arange: integer step float dtype | 576 elements | 837.7 | 591.0 | 1.42× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 88,066.7 | 62,100.0 | 1.42× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 97,133.3 | 68,466.7 | 1.42× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 195,400.0 | 137,700.0 | 1.42× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 1,348,166.6 | 949,266.6 | 1.42× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 25,481.8 | 17,936.4 | 1.42× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 7,076.2 | 4,976.2 | 1.42× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 31,294.1 | 22,003.4 | 1.42× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 13,928.6 | 9,776.2 | 1.42× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 886,225.0 | 621,942.5 | 1.42× faster |
| float64 | scalar 3 | 135.5 | 95.0 | 1.43× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 2,569,733.3 | 1,800,900.0 | 1.43× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 1,172,233.3 | 820,800.0 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,720.8 | 1,904.2 | 1.43× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 512 × 3 × 9 | 23,271.4 | 16,285.7 | 1.43× faster |
| float64 | scalar 1,024 | 135.7 | 95.0 | 1.43× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 18,179.0 | 12,716.7 | 1.43× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 8,298.0 | 5,804.5 | 1.43× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 4,097 × 9 | 61,000.0 | 42,666.7 | 1.43× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 80,466.7 | 56,266.7 | 1.43× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 13,233.3 | 9,252.4 | 1.43× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 512 × 3 × 9 | 23,328.6 | 16,300.0 | 1.43× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 24,614.3 | 17,185.7 | 1.43× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 28,285.0 | 19,738.5 | 1.43× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 512 × 3 × 9 | 23,385.7 | 16,300.0 | 1.43× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 4,097 × 9 | 56,733.3 | 39,500.0 | 1.44× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 20,598.5 | 14,339.0 | 1.44× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 26,654.5 | 18,536.4 | 1.44× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,800.0 | 2,642.5 | 1.44× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 81,633.3 | 56,666.7 | 1.44× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 35,062.5 | 24,337.5 | 1.44× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 15,088.0 | 10,471.0 | 1.44× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 4,097 × 9 | 56,800.0 | 39,400.0 | 1.44× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 8,938.1 | 6,180.9 | 1.45× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 512 × 9 | 9,352.4 | 6,461.9 | 1.45× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 16,759.2 | 11,577.2 | 1.45× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 1,106,233.3 | 763,966.7 | 1.45× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 13,890.5 | 9,590.5 | 1.45× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 82,100.0 | 56,500.0 | 1.45× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 101,133.3 | 69,566.7 | 1.45× faster |
| argsort | 64 × 64, bool, strided axis 0 | 28,509.0 | 19,592.2 | 1.46× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 512 × 9 | 8,266.7 | 5,676.2 | 1.46× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 3,019.0 | 2,071.4 | 1.46× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 13,500.0 | 9,257.1 | 1.46× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 17,627.3 | 12,081.8 | 1.46× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 9,019.0 | 6,181.0 | 1.46× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 512 × 9 | 8,266.7 | 5,661.9 | 1.46× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 13,938.1 | 9,542.9 | 1.46× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 56,398.5 | 38,599.0 | 1.46× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 512 × 9 | 8,300.0 | 5,676.2 | 1.46× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 1,113,000.0 | 760,866.6 | 1.46× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 100,266.7 | 68,500.0 | 1.46× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 9,614.3 | 6,566.7 | 1.46× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 84,033.4 | 57,333.3 | 1.47× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 9,042.9 | 6,161.9 | 1.47× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 5,484.6 | 3,735.4 | 1.47× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 9,404.8 | 6,404.8 | 1.47× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 9 | 56,433.3 | 38,400.0 | 1.47× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 17,772.7 | 12,090.9 | 1.47× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 512 × 3 × 9 | 23,371.4 | 15,885.7 | 1.47× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 7,133.3 | 4,847.6 | 1.47× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 28,859.5 | 19,602.5 | 1.47× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 14,756.1 | 10,022.5 | 1.47× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 7,242.9 | 4,919.0 | 1.47× faster |
| Output reuse: logical not **Below 2.0×** | 128 × 256, float64, column-major input and output | 22,944.5 | 15,582.3 | 1.47× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 9 | 56,633.3 | 38,433.3 | 1.47× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 179,200.0 | 121,600.0 | 1.47× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 5,630.8 | 3,820.0 | 1.47× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,427.5 | 2,325.0 | 1.47× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 57,266.7 | 38,833.4 | 1.47× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 512 × 3 × 9 | 23,371.4 | 15,842.8 | 1.48× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 5,487.7 | 3,715.4 | 1.48× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 8,985.7 | 6,081.0 | 1.48× faster |
| logical and: int64 / float scalar first | 10,000 elements | 18,804.2 | 12,725.5 | 1.48× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 698.0 | 472.0 | 1.48× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 512 × 3 × 9 | 23,500.0 | 15,871.4 | 1.48× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 27,836.4 | 18,754.5 | 1.48× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 45,267.5 | 30,469.0 | 1.49× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 18,090.9 | 12,172.7 | 1.49× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 184,500.0 | 124,133.3 | 1.49× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 7,357.1 | 4,947.6 | 1.49× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 640.0 | 430.0 | 1.49× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 18,218.2 | 12,236.4 | 1.49× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 559,666.7 | 375,900.0 | 1.49× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 27,954.5 | 18,754.5 | 1.49× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 8,257.1 | 5,538.1 | 1.49× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 512 × 9 | 8,238.1 | 5,523.8 | 1.49× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 64,266.7 | 43,066.7 | 1.49× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 18,925.0 | 12,679.2 | 1.49× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 35,937 × 3 | 150,240.0 | 100,600.0 | 1.49× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 597,666.7 | 400,133.3 | 1.49× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 573,633.3 | 383,600.0 | 1.50× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 132,666.7 | 88,600.0 | 1.50× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 26,554.5 | 17,727.3 | 1.50× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 7,261.9 | 4,847.6 | 1.50× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 4,407,666.7 | 2,942,266.6 | 1.50× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 8,923.8 | 5,952.4 | 1.50× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 512 × 9 | 8,304.8 | 5,533.3 | 1.50× faster |
| Output reuse: logical and **Below 2.0×** | 128 × 256, float64, column-major input and output | 35,031.5 | 23,329.5 | 1.50× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 9,295.2 | 6,176.2 | 1.51× faster |
| sqrt | 1,024 elements | 1,374.3 | 911.7 | 1.51× faster |
| logical and: int64 / float scalar | 10,000 elements | 19,229.5 | 12,743.8 | 1.51× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 134,266.6 | 88,833.4 | 1.51× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 539,900.0 | 357,166.7 | 1.51× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 67,766.7 | 44,700.0 | 1.52× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 1,260,833.3 | 831,233.3 | 1.52× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,589.0 | 1,706.7 | 1.52× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 5,583.1 | 3,680.0 | 1.52× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 5,456.9 | 3,595.4 | 1.52× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 44,260.0 | 29,160.0 | 1.52× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 13,866.7 | 9,133.3 | 1.52× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 31,427.7 | 20,696.1 | 1.52× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 14,838.0 | 9,760.0 | 1.52× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 5,464.6 | 3,590.8 | 1.52× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 14,414.3 | 9,471.4 | 1.52× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 13,982.5 | 9,178.5 | 1.52× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 13,990.5 | 9,176.2 | 1.52× faster |
| arctan | 1,024 elements | 8,510.8 | 5,566.0 | 1.53× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 637.0 | 416.0 | 1.53× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 9,657.1 | 6,300.0 | 1.53× faster |
| multiply | 3 elements | 480.9 | 313.1 | 1.54× faster |
| sqrt out **Below 2.0×** | 512 elements | 830.0 | 540.0 | 1.54× faster |
| ceil | 1,024 elements | 752.0 | 489.0 | 1.54× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 705.5 | 458.5 | 1.54× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,840.5 | 2,493.2 | 1.54× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 4,097 × 3 | 15,837.5 | 10,275.0 | 1.54× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 16,203.0 | 10,504.0 | 1.54× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,100.0 | 1.55× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 82,066.7 | 53,100.0 | 1.55× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 1,103,000.0 | 713,333.3 | 1.55× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 607.2 | 392.5 | 1.55× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 9,204.8 | 5,928.6 | 1.55× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 9,323.8 | 6,004.8 | 1.55× faster |
| Arguments: asarray copy | 8 × 3, float64 | 203.5 | 131.0 | 1.55× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 29,472.7 | 18,963.6 | 1.55× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 81,000.0 | 52,066.6 | 1.56× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 7,666.7 | 4,919.0 | 1.56× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 7,661.9 | 4,914.3 | 1.56× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 447,840.0 | 287,220.0 | 1.56× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 24,351.3 | 15,614.8 | 1.56× faster |
| Output reuse: assign int to bool **Below 2.0×** | 576 elements | 572.7 | 367.0 | 1.56× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 29,536.4 | 18,909.1 | 1.56× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 5,996.9 | 3,838.5 | 1.56× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 10,963.0 | 6,992.0 | 1.57× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 10,373.5 | 6,615.5 | 1.57× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 20,506.5 | 13,053.0 | 1.57× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 10,725.0 | 6,825.0 | 1.57× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 63,633.3 | 40,466.7 | 1.57× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 10,487.5 | 6,663.5 | 1.57× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 21,660.5 | 13,758.5 | 1.57× faster |
| minimum | 512 × 1, float64 | 652.0 | 412.5 | 1.58× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 6,156.9 | 3,892.3 | 1.58× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 137,766.7 | 87,066.7 | 1.58× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 6,265.0 | 3,950.0 | 1.59× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,935.3 | 1,218.7 | 1.59× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 14,041.5 | 8,825.0 | 1.59× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 95,466.7 | 59,933.3 | 1.59× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 10,584.0 | 6,641.0 | 1.59× faster |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 203,254.7 | 127,504.5 | 1.59× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 633.5 | 397.3 | 1.59× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 141,266.7 | 88,533.3 | 1.60× faster |
| subtract | 3 elements | 485.1 | 303.9 | 1.60× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 141,866.7 | 88,733.3 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 732.5 | 457.7 | 1.60× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 92,333.3 | 57,700.0 | 1.60× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 82,900.0 | 51,733.3 | 1.60× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 5,963.1 | 3,718.5 | 1.60× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 1,419.5 | 885.0 | 1.60× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 20,900.0 | 13,025.0 | 1.60× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 31,987.0 | 19,926.0 | 1.61× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 136,200.0 | 84,800.0 | 1.61× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 3,252.3 | 2,023.1 | 1.61× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 92,633.3 | 57,600.0 | 1.61× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 590,466.7 | 366,533.3 | 1.61× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,716.8 | 1,064.5 | 1.61× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 19,436.4 | 12,045.5 | 1.61× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 18,863.6 | 11,663.6 | 1.62× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 92,566.7 | 57,166.7 | 1.62× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 46,200.0 | 28,500.0 | 1.62× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 9,168.5 | 5,655.5 | 1.62× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 6,442.9 | 3,971.4 | 1.62× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 **Below 2.0×** | 576 × 3 | 8,631.6 | 5,319.3 | 1.62× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 16,377.0 | 10,067.0 | 1.63× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 4,097 × 9 | 43,666.7 | 26,833.3 | 1.63× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 19,212.5 | 11,787.5 | 1.63× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 33,525.0 | 20,562.5 | 1.63× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 18,600.0 | 11,400.0 | 1.63× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 480,975.7 | 294,270.0 | 1.63× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 640.5 | 391.5 | 1.64× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 22,745.5 | 13,872.7 | 1.64× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 17,254.5 | 10,520.0 | 1.64× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 **Below 2.0×** | 576 × 3 | 8,771.9 | 5,347.4 | 1.64× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 25,810.0 | 15,729.0 | 1.64× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 42,332.5 | 25,777.0 | 1.64× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 13,485.7 | 8,200.0 | 1.64× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 33,000.0 | 20,062.5 | 1.64× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 5,360.0 | 3,258.5 | 1.64× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 14,380.0 | 8,741.5 | 1.65× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 33,325.0 | 20,250.0 | 1.65× faster |
| Arguments: astype copy | 8 × 3, float64 | 210.2 | 127.5 | 1.65× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,650.0 | 1,000.0 | 1.65× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 4,323.5 | 2,619.3 | 1.65× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 33,675.0 | 20,387.5 | 1.65× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 17,481.8 | 10,581.8 | 1.65× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 16,027.3 | 9,700.0 | 1.65× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 35,937 × 3 | 169,760.0 | 102,320.0 | 1.66× faster |
| integer absolute | 1,024 elements, int64 | 1,153.7 | 695.0 | 1.66× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 546.3 | 329.0 | 1.66× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,704.8 | 1,628.6 | 1.66× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 23,272.7 | 14,009.1 | 1.66× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 4,768.4 | 2,870.2 | 1.66× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,574.0 | 2,150.8 | 1.66× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 1,204,933.3 | 724,500.0 | 1.66× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 48,400.0 | 29,100.0 | 1.66× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 5,192.3 | 3,121.5 | 1.66× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 6,083.1 | 3,655.4 | 1.66× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 9,225.0 | 5,543.0 | 1.66× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 608,266.6 | 365,266.7 | 1.67× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,847.6 | 1,709.5 | 1.67× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 1,691.0 | 1,015.0 | 1.67× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 19,600.0 | 11,762.5 | 1.67× faster |
| Arguments: empty dtype | 512 × 3, int64 | 400.0 | 240.0 | 1.67× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 600.0 | 360.0 | 1.67× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 652,133.3 | 391,200.0 | 1.67× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 13,209.5 | 7,919.0 | 1.67× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 12,409.5 | 7,438.1 | 1.67× faster |
| integer true divide | 1,024 elements, int64 | 3,061.6 | 1,835.0 | 1.67× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 19,418.2 | 11,636.4 | 1.67× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 19,837.5 | 11,887.5 | 1.67× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 4,097 × 9 | 43,333.4 | 25,966.7 | 1.67× faster |
| iterable | 1,024 elements | 148.0 | 88.5 | 1.67× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 5,847.7 | 3,495.4 | 1.67× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 18,009.1 | 10,754.5 | 1.67× faster |
| arange: bool | 1 elements | 328.2 | 196.0 | 1.67× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 12,819.0 | 7,647.6 | 1.68× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 21,800.0 | 13,000.0 | 1.68× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 17,663.6 | 10,509.1 | 1.68× faster |
| iterable | 3 elements | 149.2 | 88.8 | 1.68× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 11,577.0 | 6,881.5 | 1.68× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 554.5 | 329.2 | 1.68× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 48,762.5 | 28,950.0 | 1.68× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 193,033.3 | 114,400.0 | 1.69× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 673.0 | 398.8 | 1.69× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 13,004.8 | 7,704.8 | 1.69× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 31,587.5 | 18,712.5 | 1.69× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 3,579.0 | 2,119.8 | 1.69× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 16,884.7 | 9,994.5 | 1.69× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 621.0 | 367.5 | 1.69× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 192,966.7 | 114,000.0 | 1.69× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 191,166.6 | 112,866.7 | 1.69× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 18,109.1 | 10,690.9 | 1.69× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 90,233.3 | 53,266.6 | 1.69× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 568.5 | 335.0 | 1.70× faster |
| Array method: ravel | 1,024 elements | 174.2 | 102.7 | 1.70× faster |
| fmax | 1,024 elements | 901.7 | 531.2 | 1.70× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 532,389.0 | 313,603.8 | 1.70× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 176,533.3 | 103,966.6 | 1.70× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 **Below 2.0×** | 576 × 3 | 9,101.8 | 5,359.6 | 1.70× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 13,500.0 | 7,947.6 | 1.70× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 32,300.0 | 19,012.5 | 1.70× faster |
| trunc | 1,024 elements | 1,110.5 | 653.5 | 1.70× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 6,466.7 | 3,804.8 | 1.70× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 10,675.0 | 6,275.0 | 1.70× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 4,687.7 | 2,754.4 | 1.70× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 19,790.9 | 11,627.3 | 1.70× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 17,050.0 | 10,012.5 | 1.70× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 12,690.5 | 7,442.9 | 1.71× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 21,500.0 | 12,600.0 | 1.71× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 92,266.7 | 54,066.7 | 1.71× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 5,241.5 | 3,066.2 | 1.71× faster |
| linalg.norm | 1,024 elements | 1,700.1 | 992.3 | 1.71× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 726.0 | 423.8 | 1.71× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 174,066.7 | 101,566.7 | 1.71× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 582.8 | 339.5 | 1.72× faster |
| arange: bool | 2 elements | 336.5 | 196.0 | 1.72× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 92,100.0 | 53,600.0 | 1.72× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 23,890.9 | 13,900.0 | 1.72× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 17,987.5 | 10,462.5 | 1.72× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 440.0 | 255.0 | 1.73× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 91,033.4 | 52,733.3 | 1.73× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 23,954.5 | 13,872.7 | 1.73× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 90,966.7 | 52,633.3 | 1.73× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 32,237.5 | 18,650.0 | 1.73× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 16,127.3 | 9,327.3 | 1.73× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 22,312.5 | 12,900.0 | 1.73× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 11,662.5 | 6,737.5 | 1.73× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 | 15,287.5 | 8,825.0 | 1.73× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 90,133.3 | 52,000.0 | 1.73× faster |
| Array method: max | 1,024 elements | 1,024.4 | 590.9 | 1.73× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 92,566.6 | 53,366.7 | 1.73× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 89,700.0 | 51,700.0 | 1.74× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 6,195.4 | 3,570.8 | 1.74× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 689,633.3 | 397,166.7 | 1.74× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,691.7 | 1,550.0 | 1.74× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 24,345.4 | 14,018.2 | 1.74× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 196,133.3 | 112,933.3 | 1.74× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 86,633.3 | 49,833.3 | 1.74× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 93,066.7 | 53,533.3 | 1.74× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 196,054.3 | 112,513.2 | 1.74× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 32,512.5 | 18,625.0 | 1.75× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 16,590.9 | 9,500.0 | 1.75× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 90,133.3 | 51,566.7 | 1.75× faster |
| Array method: ravel | 3 elements | 182.3 | 104.1 | 1.75× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 5,443.1 | 3,109.2 | 1.75× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,700.0 | 1,541.7 | 1.75× faster |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 4,059.0 | 2,317.3 | 1.75× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 86,600.0 | 49,433.3 | 1.75× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 14,636.4 | 8,354.5 | 1.75× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 11,287.5 | 6,437.5 | 1.75× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 24,563.6 | 14,000.0 | 1.75× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 684.7 | 390.3 | 1.75× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 3,086.2 | 1,758.5 | 1.76× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 4,992.3 | 2,843.1 | 1.76× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 5,324.6 | 3,029.2 | 1.76× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 594.2 | 338.0 | 1.76× faster |
| fmin | 1,024 elements | 945.7 | 537.8 | 1.76× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 5,743.1 | 3,264.6 | 1.76× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 49,714.7 | 28,225.8 | 1.76× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,980.4 | 1,691.6 | 1.76× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 6,288.6 | 3,564.7 | 1.76× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 849.9 | 1.76× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 14,871.5 | 8,424.5 | 1.77× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 12,790.5 | 7,238.1 | 1.77× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,966.7 | 51,400.0 | 1.77× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 773,660.0 | 437,120.0 | 1.77× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 552.7 | 312.3 | 1.77× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 342,340.0 | 193,380.0 | 1.77× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 420.5 | 237.5 | 1.77× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 32,275.0 | 18,212.5 | 1.77× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 91,333.3 | 51,533.3 | 1.77× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 32,325.0 | 18,212.5 | 1.77× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 483.3 | 272.2 | 1.78× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 5,209.2 | 2,929.2 | 1.78× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 685.0 | 385.0 | 1.78× faster |
| maximum | 1,024 elements | 922.1 | 518.2 | 1.78× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 91,000.0 | 51,133.3 | 1.78× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 456,976.5 | 256,738.0 | 1.78× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 32,512.5 | 18,262.5 | 1.78× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 342,760.0 | 192,500.0 | 1.78× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 13,209.1 | 7,418.2 | 1.78× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 5,230.8 | 2,936.9 | 1.78× faster |
| Output reuse: logical xor **Below 2.0×** | 128 × 256, float64, column-major input and output | 47,713.0 | 26,786.3 | 1.78× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 33,287.5 | 18,687.5 | 1.78× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 12,742.9 | 7,152.4 | 1.78× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 31,600.0 | 17,725.0 | 1.78× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 15,009.1 | 8,418.2 | 1.78× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 5,338.5 | 2,993.8 | 1.78× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 91,333.3 | 51,133.3 | 1.79× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 31,081.8 | 17,390.9 | 1.79× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 1,204.2 | 673.8 | 1.79× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 5,241.5 | 2,929.2 | 1.79× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 91,733.3 | 51,233.3 | 1.79× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 32,000.0 | 17,812.5 | 1.80× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 19,978.3 | 11,119.2 | 1.80× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 16,980.0 | 9,442.5 | 1.80× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 32,962.5 | 18,312.5 | 1.80× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 580.7 | 322.3 | 1.80× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 15,777.0 | 8,753.5 | 1.80× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 19,152.4 | 10,621.9 | 1.80× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 19,815.3 | 10,986.1 | 1.80× faster |
| divide | 1,024 elements | 1,233.9 | 683.3 | 1.81× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 355,104.0 | 196,636.5 | 1.81× faster |
| logical and | 1,024 elements | 1,767.5 | 978.4 | 1.81× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 184,200.0 | 101,933.3 | 1.81× faster |
| fmin.different | 1,024 elements | 906.5 | 501.5 | 1.81× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 13,228.6 | 7,309.5 | 1.81× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 16,890.9 | 9,318.2 | 1.81× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 12,780.9 | 7,047.6 | 1.81× faster |
| 3D vector addition | pre-existing rows | 474.2 | 261.4 | 1.81× faster |
| minimum | 1,024 elements | 956.4 | 527.1 | 1.81× faster |
| true divide | 1,024 elements | 1,205.1 | 663.4 | 1.82× faster |
| 2D vector addition | pre-existing rows | 473.8 | 260.6 | 1.82× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 667.7 | 367.0 | 1.82× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 356,704.8 | 196,006.5 | 1.82× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 32,163.6 | 17,663.6 | 1.82× faster |
| isfinite | 1,024 elements | 854.8 | 469.3 | 1.82× faster |
| integer abs | 1,024 elements, int64 | 1,264.6 | 693.6 | 1.82× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 12,833.3 | 7,038.1 | 1.82× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 627,466.7 | 344,066.7 | 1.82× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 15,427.3 | 8,454.5 | 1.82× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 33,762.5 | 18,500.0 | 1.83× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 188,533.3 | 103,233.3 | 1.83× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 13,400.0 | 7,327.3 | 1.83× faster |
| integer remainder | 1,024 elements, int64 | 9,334.8 | 5,103.0 | 1.83× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 18,275.0 | 9,987.5 | 1.83× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 325,800.0 | 177,920.0 | 1.83× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 18,812.5 | 10,262.5 | 1.83× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,850.0 | 2,100.0 | 1.83× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,906.2 | 1,039.6 | 1.83× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 15,072.7 | 8,218.2 | 1.83× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 343,520.0 | 187,280.0 | 1.83× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 33,259.5 | 18,110.0 | 1.84× faster |
| Array method: min | 1,024 elements | 1,031.9 | 561.6 | 1.84× faster |
| arange: integer step | 576 elements | 851.0 | 463.0 | 1.84× faster |
| abs | 1,024 elements | 766.1 | 416.7 | 1.84× faster |
| nvarray | 3 elements | 215.8 | 117.3 | 1.84× faster |
| integer mod | 1,024 elements, int64 | 8,988.8 | 4,883.1 | 1.84× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 32,081.8 | 17,427.3 | 1.84× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 13,822.0 | 7,505.0 | 1.84× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 528.7 | 286.8 | 1.84× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 15,307.5 | 8,284.0 | 1.85× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 13,627.3 | 7,372.7 | 1.85× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 32,263.6 | 17,445.4 | 1.85× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 13,528.6 | 7,314.3 | 1.85× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 5,053.8 | 2,732.3 | 1.85× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 605,166.7 | 326,866.7 | 1.85× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 159,600.0 | 86,166.7 | 1.85× faster |
| empty | 3 elements | 210.0 | 113.3 | 1.85× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 5,264.6 | 2,840.0 | 1.85× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 8,825.7 | 4,757.0 | 1.86× faster |
| floor divide | 3 elements | 517.3 | 278.8 | 1.86× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 644.0 | 347.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,400.0 | 1.86× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 12,558.5 | 6,756.5 | 1.86× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 82,901.5 | 44,596.0 | 1.86× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 160,033.3 | 86,000.0 | 1.86× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 16,675.0 | 8,950.0 | 1.86× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 13,561.9 | 7,276.2 | 1.86× faster |
| sin out **Below 2.0×** | 8 elements | 420.0 | 225.0 | 1.87× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 160,733.4 | 86,033.3 | 1.87× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,782.4 | 2,024.2 | 1.87× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 13,100.0 | 7,004.8 | 1.87× faster |
| absolute | 1,024 elements | 774.2 | 413.8 | 1.87× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 8,524.0 | 4,550.8 | 1.87× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 583.5 | 311.3 | 1.87× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 1,005,940.0 | 536,340.0 | 1.88× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 629.0 | 335.3 | 1.88× faster |
| size | 1,024 elements | 265.5 | 141.5 | 1.88× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 15,412.5 | 8,212.0 | 1.88× faster |
| integer divide | 1,024 elements, int64 | 3,264.2 | 1,737.8 | 1.88× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 180,333.3 | 96,000.0 | 1.88× faster |
| size | 3 elements | 265.0 | 141.0 | 1.88× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 5,738.5 | 3,050.8 | 1.88× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 422,459.0 | 224,304.0 | 1.88× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 517.5 | 274.5 | 1.89× faster |
| arange: descending float | 576 elements | 990.7 | 525.5 | 1.89× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 84,093.5 | 44,570.0 | 1.89× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 187,200.0 | 99,200.0 | 1.89× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 12,180.5 | 6,447.0 | 1.89× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 1,017.8 | 538.5 | 1.89× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 614,166.7 | 324,466.7 | 1.89× faster |
| zeros | 3 elements | 215.6 | 113.9 | 1.89× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 669,100.0 | 352,780.0 | 1.90× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 12,062.0 | 6,353.0 | 1.90× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 165,233.3 | 87,000.0 | 1.90× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 4,993.0 | 2,626.3 | 1.90× faster |
| arange: fractional step | 576 elements | 1,002.5 | 527.0 | 1.90× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 461,718.8 | 242,587.0 | 1.90× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 19,085.7 | 10,009.5 | 1.91× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 **Below 2.0×** | 4,097 elements | 6,991.7 | 3,662.5 | 1.91× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,259.5 | 659.2 | 1.91× faster |
| 3D vector component-wise multiplication | pre-existing rows | 486.7 | 254.2 | 1.91× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 613.5 | 320.3 | 1.92× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 8,309.1 | 4,336.4 | 1.92× faster |
| integer operator.remainder | 1,024 elements, int64 | 9,286.5 | 4,846.2 | 1.92× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 **Below 2.0×** | 4,097 elements | 7,054.2 | 3,679.2 | 1.92× faster |
| integer minimum | 1,024 elements, int64 | 987.6 | 515.0 | 1.92× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 11,365.7 | 5,926.7 | 1.92× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 4,878.9 | 2,543.9 | 1.92× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 7,025.0 | 3,662.5 | 1.92× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 | 40,837.5 | 21,275.0 | 1.92× faster |
| normalize | 1,024 elements | 3,576.0 | 1,861.2 | 1.92× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 429,204.5 | 223,350.5 | 1.92× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 3,324.5 | 1,730.0 | 1.92× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 16,575.0 | 8,625.0 | 1.92× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 13,890.9 | 7,227.3 | 1.92× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 659.5 | 343.0 | 1.92× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 583.2 | 303.2 | 1.92× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 71,954.0 | 37,383.0 | 1.92× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 426,857.0 | 221,421.2 | 1.93× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 83,575.0 | 43,313.5 | 1.93× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 17,187.5 | 8,900.0 | 1.93× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 10,274.5 | 5,319.7 | 1.93× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 15,837.5 | 8,187.5 | 1.93× faster |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 188,407.5 | 97,268.0 | 1.94× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 15,475.0 | 7,987.5 | 1.94× faster |
| Arguments: empty like shape | 8 × 3, float64 | 481.0 | 248.2 | 1.94× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 656.2 | 338.5 | 1.94× faster |
| arcsinh | 3 elements | 553.5 | 285.5 | 1.94× faster |
| Output reuse: dot **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 1,335.0 | 688.3 | 1.94× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,580.1 | 1,845.3 | 1.94× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 1,989.3 | 1,025.2 | 1.94× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 1,276.0 | 657.3 | 1.94× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 | 41,287.5 | 21,262.5 | 1.94× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 5,730.8 | 2,950.8 | 1.94× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 41,287.5 | 21,237.5 | 1.94× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 72,952.0 | 37,516.5 | 1.94× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 103,386.5 | 53,157.7 | 1.94× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 397,861.0 | 204,224.0 | 1.95× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 41,675.0 | 21,375.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 2,000.0 | 1.95× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 576 elements | 624.0 | 320.0 | 1.95× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 8,062.5 | 4,120.8 | 1.96× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 948,920.0 | 484,660.0 | 1.96× faster |
| nvarray | 1,024 elements | 383.4 | 195.6 | 1.96× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 8,095.8 | 4,129.2 | 1.96× faster |
| Output reuse: remainder **Below 2.0×** | 512 × 3, float64 | 25,342.3 | 12,924.8 | 1.96× faster |
| subtract | 1,024 elements | 925.4 | 471.9 | 1.96× faster |
| signbit | 1,024 elements | 816.5 | 416.2 | 1.96× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 5,654.5 | 2,881.8 | 1.96× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,570.0 | 800.0 | 1.96× faster |
| mod | 1,024 elements | 16,085.0 | 8,195.0 | 1.96× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 464,980.0 | 236,840.0 | 1.96× faster |
| interp.periodic | 1,024 elements | 51,562.7 | 26,249.3 | 1.96× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,541.4 | 1,802.3 | 1.96× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 8,200.0 | 4,163.6 | 1.97× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,699.6 | 1,877.3 | 1.97× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 2,824.0 | 1,431.7 | 1.97× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 804.5 | 407.0 | 1.98× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 412,256.7 | 208,539.0 | 1.98× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 751.0 | 379.7 | 1.98× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,828.0 | 1,430.0 | 1.98× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 | 42,125.0 | 21,275.0 | 1.98× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 631.3 | 318.4 | 1.98× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,810.0 | 1,920.0 | 1.98× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 901,580.0 | 454,080.0 | 1.99× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,715.0 | 1,869.5 | 1.99× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 4,223.5 | 2,124.6 | 1.99× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 5,801.5 | 2,913.8 | 1.99× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 33,571.5 | 16,859.0 | 1.99× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 2,000.0 | 1,002.1 | 2.00× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 16,138.0 | 8,076.0 | 2.00× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 44,359.5 | 22,193.0 | 2.00× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 781.3 | 390.8 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,600.0 | 1,300.0 | 2.00× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 42,750.0 | 21,375.0 | 2.00× faster |
| arcsin | 3 elements | 522.5 | 261.0 | 2.00× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 8,708.3 | 4,345.8 | 2.00× faster |
| Output reuse: isinf | 512 × 3, float64 | 777.5 | 388.0 | 2.00× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 467,001.5 | 232,838.0 | 2.01× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 7,400.0 | 3,687.5 | 2.01× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 430.5 | 214.5 | 2.01× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,192.0 | 593.5 | 2.01× faster |
| 2D vector component-wise multiplication | pre-existing rows | 500.8 | 249.3 | 2.01× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 16,600.0 | 8,250.0 | 2.01× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,861.5 | 924.6 | 2.01× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 6,278.4 | 3,117.9 | 2.01× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 8,700.0 | 4,316.7 | 2.02× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,329,500.0 | 659,640.0 | 2.02× faster |
| zeros | 1,024 elements | 413.4 | 205.0 | 2.02× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 44,513.0 | 22,037.0 | 2.02× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 27,354.5 | 13,536.4 | 2.02× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 23,129.3 | 11,434.3 | 2.02× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 27,736.4 | 13,709.1 | 2.02× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 450,338.2 | 222,361.5 | 2.03× faster |
| multiply | 1,024 elements | 913.9 | 451.1 | 2.03× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,649,840.0 | 813,700.0 | 2.03× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64, strided output | 403,830.0 | 199,161.0 | 2.03× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 36,330.0 | 17,894.0 | 2.03× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 38,473.0 | 18,947.0 | 2.03× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,778.8 | 3,830.0 | 2.03× faster |
| expm1 | 3 elements | 499.3 | 245.8 | 2.03× faster |
| remainder | 1,024 elements | 16,076.0 | 7,908.8 | 2.03× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,635.5 | 3,756.0 | 2.03× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 3,500.0 | 1,721.5 | 2.03× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 2,900.0 | 2.03× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 28,018.2 | 13,763.6 | 2.04× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,690.0 | 830.0 | 2.04× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,581.2 | 1,758.6 | 2.04× faster |
| Arguments: empty like shape | 512 × 3, float64 | 550.0 | 270.0 | 2.04× faster |
| arctan2 | 3 elements | 515.2 | 252.8 | 2.04× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,574.6 | 771.9 | 2.04× faster |
| arctan | 3 elements | 492.3 | 240.5 | 2.05× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,651.8 | 3,245.2 | 2.05× faster |
| isscalar | 1,024 elements | 668.3 | 326.0 | 2.05× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 16,182.5 | 7,893.5 | 2.05× faster |
| isscalar | 3 elements | 684.3 | 333.7 | 2.05× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 5,280.7 | 2,575.4 | 2.05× faster |
| frombuffer.writable | 1,024 elements | 269.3 | 131.3 | 2.05× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 5,301.8 | 2,584.2 | 2.05× faster |
| empty | 1,024 elements | 264.4 | 128.9 | 2.05× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 3,456.9 | 1,684.6 | 2.05× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 26,627.3 | 12,972.7 | 2.05× faster |
| Output reuse: tan | 8 × 3, float64 | 551.5 | 268.5 | 2.05× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 4,931,980.0 | 2,400,820.0 | 2.05× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 2,384,540.0 | 1,159,760.0 | 2.06× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,520.0 | 1,710.0 | 2.06× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 122,962.0 | 59,726.7 | 2.06× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 16,643.0 | 8,076.0 | 2.06× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 26,672.7 | 12,936.4 | 2.06× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 7,100.0 | 3,441.7 | 2.06× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 356,667.5 | 172,793.7 | 2.06× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 38,997.5 | 18,888.0 | 2.06× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,664,220.0 | 1,773,400.0 | 2.07× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 3,563.1 | 1,723.1 | 2.07× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 233,300.0 | 112,766.7 | 2.07× faster |
| Column-major output: less | 16 × 8, float64, transposed | 594.0 | 287.0 | 2.07× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 7,125.0 | 3,441.7 | 2.07× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 1,080,780.0 | 522,000.0 | 2.07× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 15,909.1 | 7,681.8 | 2.07× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 26,081.8 | 12,590.9 | 2.07× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 629.0 | 303.2 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,023.4 | 1,939.5 | 2.07× faster |
| log1p | 3 elements | 523.0 | 252.0 | 2.08× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 355,127.5 | 171,094.0 | 2.08× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 7,137.5 | 3,437.5 | 2.08× faster |
| frombuffer.writable | 3 elements | 285.5 | 137.5 | 2.08× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 28,372.7 | 13,663.6 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 2,600.0 | 2.08× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 15,468.0 | 7,447.5 | 2.08× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 26,154.5 | 12,590.9 | 2.08× faster |
| exp | 3 elements | 537.8 | 258.7 | 2.08× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 3,463.5 | 1,665.7 | 2.08× faster |
| log10 | 3 elements | 522.2 | 251.0 | 2.08× faster |
| Output reuse: Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 25,101.5 | 12,063.5 | 2.08× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,585.2 | 761.7 | 2.08× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 595.3 | 286.0 | 2.08× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 625.3 | 300.2 | 2.08× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 8,881.8 | 4,263.6 | 2.08× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 16,009.1 | 7,681.8 | 2.08× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 614.3 | 294.5 | 2.09× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 26,300.0 | 12,609.1 | 2.09× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 7,183.3 | 3,441.7 | 2.09× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 16,536.4 | 7,918.2 | 2.09× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 17,187.5 | 8,225.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,953.1 | 1,890.2 | 2.09× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 1,436.2 | 686.5 | 2.09× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.1 | 3,200.0 | 2.09× faster |
| sinh | 3 elements | 546.0 | 260.0 | 2.10× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,529.8 | 3,581.2 | 2.10× faster |
| arctan2 | 1,024 elements | 15,762.0 | 7,493.3 | 2.10× faster |
| 2D vector subtraction | pre-existing rows | 486.1 | 231.0 | 2.10× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 123,035.2 | 58,421.5 | 2.11× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 16,650.0 | 7,900.0 | 2.11× faster |
| Column-major output: add | 16 × 8, float64, transposed | 715.7 | 339.0 | 2.11× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 3,887.0 | 1,839.5 | 2.11× faster |
| log2 | 3 elements | 539.5 | 255.0 | 2.12× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 9,063.6 | 4,281.8 | 2.12× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 715.0 | 337.7 | 2.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,700.0 | 2.12× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 4,331.8 | 2,045.0 | 2.12× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 621.3 | 293.2 | 2.12× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 17,512.5 | 8,262.5 | 2.12× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 3,729.0 | 1,758.0 | 2.12× faster |
| Output reuse: add | 1,024 elements, packed float64 | 735.5 | 346.5 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.1 | 3,200.0 | 2.12× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 6,867,740.0 | 3,226,540.0 | 2.13× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,580.0 | 740.0 | 2.14× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 1,129,060.0 | 528,780.0 | 2.14× faster |
| matmul | 1,024 elements | 1,120.9 | 524.3 | 2.14× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,288.2 | 2,003.3 | 2.14× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,669.9 | 1,714.1 | 2.14× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 1,086,320.0 | 507,100.0 | 2.14× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 701.8 | 327.5 | 2.14× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 8,750.0 | 4,083.3 | 2.14× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 26,436.4 | 12,336.4 | 2.14× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 8,791.7 | 4,100.0 | 2.14× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,553.0 | 3,053.5 | 2.15× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 31,680.0 | 14,758.0 | 2.15× faster |
| 3D vector subtraction | pre-existing rows | 515.2 | 239.9 | 2.15× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,720.0 | 800.0 | 2.15× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,377.7 | 640.2 | 2.15× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 9,868.4 | 4,580.7 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,900.1 | 3,200.0 | 2.16× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 292,780.0 | 135,740.0 | 2.16× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 765.0 | 354.5 | 2.16× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,582.4 | 1,657.8 | 2.16× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 16,937.5 | 7,837.5 | 2.16× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,699.9 | 3,100.0 | 2.16× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,117.6 | 1,903.1 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,500.0 | 8,550.0 | 2.16× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 7,766.7 | 3,587.5 | 2.16× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| in-place floor divide | 3 elements | 1,300.0 | 600.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,730.9 | 1,721.5 | 2.17× faster |
| Output reuse: sin | 8 × 3, float64 | 510.5 | 235.5 | 2.17× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 12,263.0 | 5,654.5 | 2.17× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 9,120.8 | 4,204.2 | 2.17× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 9,212.5 | 4,241.7 | 2.17× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 9,980.7 | 4,593.0 | 2.17× faster |
| square | 3 elements | 507.3 | 233.3 | 2.17× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,979.3 | 1,827.0 | 2.18× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 8,173.0 | 3,749.5 | 2.18× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 4,097 elements | 7,804.2 | 3,579.2 | 2.18× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 3,138.3 | 1,439.0 | 2.18× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 2,200.0 | 2.18× faster |
| log | 3 elements | 509.8 | 233.5 | 2.18× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 26,340.0 | 12,060.0 | 2.18× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,646.5 | 1,667.6 | 2.19× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,840.0 | 840.0 | 2.19× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 11,357.5 | 5,184.2 | 2.19× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 7,925.0 | 3,604.2 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,350.0 | 9,250.1 | 2.20× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 2,095.8 | 952.1 | 2.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,405.1 | 1,544.5 | 2.20× faster |
| power | 1,024 elements | 22,284.0 | 10,105.0 | 2.21× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 3,853.0 | 1,747.0 | 2.21× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 8,791.2 | 3,984.2 | 2.21× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 12,198.0 | 5,527.5 | 2.21× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 12,235.5 | 5,542.5 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,400.0 | 2.21× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 4,817.8 | 2,181.5 | 2.21× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 4,097 elements | 7,962.5 | 3,604.2 | 2.21× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 738.7 | 334.2 | 2.21× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 8,668.4 | 3,921.1 | 2.21× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 11,914.0 | 5,389.0 | 2.21× faster |
| Output reuse: rint | 512 × 3, float64 | 893.2 | 404.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,900.0 | 9,000.0 | 2.21× faster |
| cumprod | 1,024 elements | 6,195.6 | 2,801.9 | 2.21× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 639.3 | 289.0 | 2.21× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 8,873.7 | 4,008.8 | 2.21× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 26,528.5 | 11,976.5 | 2.22× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,828.1 | 1,727.7 | 2.22× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 16,481.8 | 7,436.4 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,462.5 | 659.8 | 2.22× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,648.0 | 1,644.5 | 2.22× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 2,310,640.0 | 1,039,760.0 | 2.22× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 4,914.0 | 2,208.8 | 2.22× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 8,726.3 | 3,917.5 | 2.23× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 5,170.2 | 2,321.1 | 2.23× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,642,340.0 | 1,185,280.0 | 2.23× faster |
| Output reuse: cos | 8 × 3, float64 | 509.5 | 228.5 | 2.23× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 11,787.5 | 5,284.5 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,300.0 | 8,199.9 | 2.23× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 5,049.3 | 2,262.0 | 2.23× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 10,432.5 | 4,671.3 | 2.23× faster |
| pow | 1,024 elements | 22,041.0 | 9,865.0 | 2.23× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 811.8 | 363.0 | 2.24× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 4,940.4 | 2,208.8 | 2.24× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,993.4 | 1,782.8 | 2.24× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 7,483.5 | 3,340.3 | 2.24× faster |
| frombuffer | 3 elements | 282.5 | 126.0 | 2.24× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64, strided output | 11,932.8 | 5,315.8 | 2.24× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 5,203.5 | 2,317.5 | 2.25× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 641.2 | 285.5 | 2.25× faster |
| Arguments: isclose atol | 512 × 3, float64 | 23,550.0 | 10,485.0 | 2.25× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 1,196.0 | 532.2 | 2.25× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 2,004.2 | 891.7 | 2.25× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 208,850,566.7 | 92,868,100.0 | 2.25× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 3,983.0 | 1,770.8 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,600.0 | 2.25× faster |
| arccos | 3 elements | 424.5 | 188.5 | 2.25× faster |
| isinf | 1,024 elements | 859.8 | 381.5 | 2.25× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 8,871.9 | 3,931.6 | 2.26× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 676.0 | 299.2 | 2.26× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 794.3 | 351.5 | 2.26× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 520.0 | 230.0 | 2.26× faster |
| bool | scalar 3 | 369.2 | 163.3 | 2.26× faster |
| sqrt out | 8 elements | 430.0 | 190.0 | 2.26× faster |
| where(condition): 1d | 8 elements | 430.0 | 190.0 | 2.26× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,020.3 | 1,775.8 | 2.26× faster |
| Arguments: allclose atol | 512 × 3, float64 | 29,690.0 | 13,110.0 | 2.26× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 638.7 | 282.0 | 2.27× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 21,095.3 | 9,312.2 | 2.27× faster |
| signbit | 3 elements | 472.5 | 208.5 | 2.27× faster |
| integer maximum | 1,024 elements, int64 | 932.5 | 411.4 | 2.27× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,258.2 | 1,437.5 | 2.27× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 5,271.9 | 2,324.6 | 2.27× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 2,730,640.0 | 1,203,860.0 | 2.27× faster |
| dot | 1,024 elements | 954.6 | 420.8 | 2.27× faster |
| squared length | 16,384 values, packed bool | 832.0 | 366.5 | 2.27× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64, strided output | 11,883.5 | 5,231.7 | 2.27× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,830.1 | 1,685.9 | 2.27× faster |
| Arguments: transpose axes | 8 × 3, float64 | 583.5 | 256.5 | 2.27× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 12,358.0 | 5,425.5 | 2.28× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 754.7 | 331.2 | 2.28× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 671.3 | 294.2 | 2.28× faster |
| where(condition): 2d | 8 × 2 | 730.0 | 320.0 | 2.28× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 596.2 | 261.2 | 2.28× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,579.4 | 691.8 | 2.28× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 5,047.4 | 2,210.5 | 2.28× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,100.0 | 2.29× faster |
| sin | 3 elements | 432.7 | 189.1 | 2.29× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,567.2 | 1,559.0 | 2.29× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 595.0 | 260.0 | 2.29× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 22,208.3 | 9,699.0 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,978.5 | 1,737.1 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,900.0 | 8,250.0 | 2.29× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 2,747,440.0 | 1,197,700.0 | 2.29× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,899.9 | 1,700.0 | 2.29× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,758.2 | 3,379.8 | 2.30× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,200.0 | 2,700.0 | 2.30× faster |
| frombuffer | 1,024 elements | 284.7 | 124.0 | 2.30× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 2,117,220.0 | 921,960.0 | 2.30× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1,004.5 | 437.3 | 2.30× faster |
| Arguments: unravel index order | 8 coordinates, F order | 1,438.7 | 625.5 | 2.30× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 730.0 | 317.0 | 2.30× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 11,998.5 | 5,209.5 | 2.30× faster |
| cos | 3 elements | 404.3 | 175.4 | 2.30× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 679.7 | 294.7 | 2.31× faster |
| integer operator.power | 3 elements, int64 | 510.9 | 221.5 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,255.5 | 1,843.4 | 2.31× faster |
| Output reuse: Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 42,217.0 | 18,260.0 | 2.31× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,600.0 | 8,900.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,960.2 | 1,710.5 | 2.32× faster |
| tan | 3 elements | 416.7 | 179.8 | 2.32× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 676.5 | 291.7 | 2.32× faster |
| Output reuse: trunc | 8 × 3, float64 | 408.7 | 176.3 | 2.32× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 14,455.5 | 6,228.5 | 2.32× faster |
| isinf | 3 elements | 482.7 | 208.0 | 2.32× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 676.3 | 291.3 | 2.32× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,701.0 | 2,023.0 | 2.32× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 676.7 | 291.0 | 2.33× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,520.8 | 2,803.7 | 2.33× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 6,734.3 | 2,895.0 | 2.33× faster |
| Output reuse: concatenate | 512 × 3, float64 | 6,454.0 | 2,767.3 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 647.7 | 277.3 | 2.34× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 1,097,020.0 | 469,640.0 | 2.34× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 684.2 | 292.7 | 2.34× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 646.5 | 276.6 | 2.34× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,297.3 | 1,835.9 | 2.34× faster |
| Output reuse: square | 8 × 3, float64 | 430.3 | 183.7 | 2.34× faster |
| integer floor divide | 3 elements, int64 | 545.4 | 232.9 | 2.34× faster |
| Output reuse: add | 512 × 3, float64 | 1,153.5 | 492.5 | 2.34× faster |
| 3D vector component-wise division | pre-existing rows | 452.3 | 193.0 | 2.34× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,424.6 | 607.4 | 2.35× faster |
| ndim | 3 elements | 218.7 | 93.3 | 2.35× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 9,620.8 | 4,100.0 | 2.35× faster |
| not equal | 1,024 elements | 746.5 | 318.0 | 2.35× faster |
| ndim | 1,024 elements | 224.7 | 95.8 | 2.35× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,480.0 | 630.0 | 2.35× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 9,377.2 | 3,991.2 | 2.35× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 7,696.8 | 3,275.9 | 2.35× faster |
| integer remainder | 3 elements, int64 | 511.0 | 217.4 | 2.35× faster |
| integer add | 1,024 elements, int64 | 1,251.7 | 532.3 | 2.35× faster |
| Output reuse: degrees | 8 × 3, float64 | 431.0 | 183.3 | 2.35× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,000.0 | 1,700.0 | 2.35× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 710.0 | 301.5 | 2.35× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 3,511,760.0 | 1,490,900.0 | 2.36× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,648.8 | 1,546.9 | 2.36× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 428.8 | 181.8 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,350.0 | 8,200.1 | 2.36× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 9,987.0 | 4,231.0 | 2.36× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,100.0 | 4,700.0 | 2.36× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 4,063.1 | 1,720.0 | 2.36× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 6,137.3 | 2,597.5 | 2.36× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 5,993.0 | 2,533.3 | 2.37× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,604,120.0 | 1,099,960.0 | 2.37× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 3,664.6 | 1,547.7 | 2.37× faster |
| isfinite | 3 elements | 482.5 | 203.7 | 2.37× faster |
| Output reuse: greater | 512 × 3, float64 | 1,035.5 | 437.2 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,546.9 | 653.1 | 2.37× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,646.9 | 695.3 | 2.37× faster |
| greater | 1,024 elements | 796.9 | 336.3 | 2.37× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 11,424.9 | 4,820.7 | 2.37× faster |
| Arguments: transpose axes | 512 × 3, float64 | 640.0 | 270.0 | 2.37× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 5,987.7 | 2,524.6 | 2.37× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,951.2 | 1,665.2 | 2.37× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 9,478.5 | 3,994.5 | 2.37× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 170,734.3 | 71,915.0 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,799.9 | 1,600.0 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,509.8 | 635.2 | 2.38× faster |
| ceil | 3 elements | 399.1 | 167.9 | 2.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,059.8 | 2,125.8 | 2.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 6,130.3 | 2,572.8 | 2.38× faster |
| Array method: flatten | 3 elements | 316.4 | 132.7 | 2.38× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 12,355.3 | 5,181.0 | 2.38× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 9,998.8 | 4,192.5 | 2.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,084.4 | 872.7 | 2.39× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 5,887.7 | 2,464.9 | 2.39× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 10,678.0 | 4,469.5 | 2.39× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,760.9 | 1,574.2 | 2.39× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,420.7 | 594.5 | 2.39× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 16,462.5 | 6,887.5 | 2.39× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 689.1 | 288.3 | 2.39× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,716.8 | 718.0 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 11,000.0 | 4,600.0 | 2.39× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,335.2 | 1,812.5 | 2.39× faster |
| less | 1,024 elements | 803.4 | 335.7 | 2.39× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 9,270.8 | 3,870.8 | 2.40× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,249.5 | 938.8 | 2.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 6,152.2 | 2,567.0 | 2.40× faster |
| isnan | 3 elements | 498.8 | 208.0 | 2.40× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,844.6 | 769.2 | 2.40× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,800.0 | 4,500.0 | 2.40× faster |
| clip | 64 × 64, int64, broadcast array bounds | 11,991.0 | 4,995.5 | 2.40× faster |
| integer negative | 1,024 elements, int64 | 774.6 | 322.6 | 2.40× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 9,291.7 | 3,862.5 | 2.41× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 24,130.0 | 10,020.0 | 2.41× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 7,283.0 | 3,023.8 | 2.41× faster |
| integer mod | 3 elements, int64 | 523.3 | 217.2 | 2.41× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 10,708.0 | 4,445.0 | 2.41× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 16,412.5 | 6,812.5 | 2.41× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 7,847.0 | 3,256.5 | 2.41× faster |
| Output reuse: square | 512 × 3, float64 | 883.3 | 366.5 | 2.41× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,473.8 | 610.5 | 2.41× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 8,358.3 | 3,462.5 | 2.41× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,377.5 | 2,641.5 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,350.0 | 7,599.9 | 2.41× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 12,500.0 | 5,172.7 | 2.42× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,282.8 | 1,771.9 | 2.42× faster |
| empty like | 3 elements | 388.0 | 160.5 | 2.42× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 677.5 | 280.3 | 2.42× faster |
| greater equal | 1,024 elements | 797.6 | 329.8 | 2.42× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 5,954.4 | 2,461.4 | 2.42× faster |
| Column-major output: less | 128 × 256, float64, transposed | 10,753.9 | 4,445.4 | 2.42× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,846.2 | 763.1 | 2.42× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 7,601.0 | 3,141.5 | 2.42× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,600.0 | 1,900.0 | 2.42× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 9,725.0 | 4,016.7 | 2.42× faster |
| Array method: astype | 3 elements | 421.8 | 174.1 | 2.42× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 8,433.3 | 3,479.2 | 2.42× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 28,750.0 | 11,850.0 | 2.43× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 9,672.3 | 3,984.8 | 2.43× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,494.9 | 1,850.8 | 2.43× faster |
| integer greater equal | 1,024 elements, int64 | 864.7 | 355.9 | 2.43× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 11,897.5 | 4,896.5 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,350.0 | 7,550.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,478.5 | 607.8 | 2.43× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 24,530.7 | 10,082.5 | 2.43× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 731.8 | 300.5 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,700.0 | 10,950.0 | 2.44× faster |
| floor | 3 elements | 440.2 | 180.5 | 2.44× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 5,995.8 | 2,458.3 | 2.44× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 706.2 | 289.5 | 2.44× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 1,111,220.0 | 455,380.0 | 2.44× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,191.5 | 488.2 | 2.44× faster |
| maximum | 3 elements | 464.5 | 190.3 | 2.44× faster |
| bitwise invert | 3 elements | 391.8 | 160.5 | 2.44× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 18,630.5 | 7,606.5 | 2.45× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,331.3 | 1,768.4 | 2.45× faster |
| Array protocol: unpickle | 3 int64 elements | 4,006.5 | 1,635.5 | 2.45× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 416.3 | 169.9 | 2.45× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,982.0 | 808.0 | 2.45× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 11,725.0 | 4,773.8 | 2.46× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,491.0 | 607.0 | 2.46× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 8,433.3 | 3,433.3 | 2.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,212.5 | 1,307.4 | 2.46× faster |
| reshape | 3 elements | 790.2 | 321.5 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,063.7 | 1,653.1 | 2.46× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 691.8 | 281.2 | 2.46× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 1,021.9 | 414.8 | 2.46× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,660.8 | 673.2 | 2.47× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 12,990.9 | 5,263.6 | 2.47× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 8,439.0 | 3,419.0 | 2.47× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.8 | 1,661.3 | 2.47× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 4,618,480.0 | 1,870,420.0 | 2.47× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 6,393.5 | 2,588.0 | 2.47× faster |
| logical not | 1,024 elements | 1,321.6 | 534.7 | 2.47× faster |
| floor divide | 1,024 elements | 16,748.0 | 6,773.0 | 2.47× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 643.5 | 260.0 | 2.48× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,815.6 | 733.2 | 2.48× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 8,462.5 | 3,416.7 | 2.48× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,434.0 | 578.9 | 2.48× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,571.9 | 1,844.9 | 2.48× faster |
| radians | 3 elements | 431.2 | 173.8 | 2.48× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 472.0 | 190.3 | 2.48× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,208.6 | 1,694.5 | 2.48× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,468.4 | 1,796.9 | 2.49× faster |
| deg2rad | 3 elements | 391.7 | 157.5 | 2.49× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,207.5 | 485.3 | 2.49× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,150.0 | 10,900.0 | 2.49× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,089.8 | 437.5 | 2.49× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 30,500.7 | 12,239.0 | 2.49× faster |
| minimum | 3 elements | 475.2 | 190.6 | 2.49× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 8,075.5 | 3,234.0 | 2.50× faster |
| 2D vector component-wise division | pre-existing rows | 470.3 | 188.3 | 2.50× faster |
| rad2deg | 3 elements | 431.6 | 172.7 | 2.50× faster |
| Output reuse: amax | 512 × 3, float64 | 18,405.5 | 7,363.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 2,000.0 | 2.50× faster |
| equal | 1,024 elements | 838.7 | 335.3 | 2.50× faster |
| logical and | 3 elements | 487.9 | 195.1 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,519.1 | 1,805.9 | 2.50× faster |
| Array method: copy | 3 elements | 312.4 | 124.8 | 2.50× faster |
| Output reuse: isnan | 512 × 3, float64 | 722.2 | 288.5 | 2.50× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 35,937 × 2 × 3 | 968,320.0 | 386,700.0 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,300.0 | 10,900.1 | 2.50× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 9,915.2 | 3,957.8 | 2.51× faster |
| where(condition): 1d | 512 elements | 2,005.0 | 800.0 | 2.51× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 4,155.5 | 1,658.0 | 2.51× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 13,354.6 | 5,327.3 | 2.51× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,871.8 | 746.5 | 2.51× faster |
| Arguments: array dtype | 8 × 3, int64 | 2,773.5 | 1,106.0 | 2.51× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 18,739.0 | 7,470.0 | 2.51× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,612.5 | 1,439.8 | 2.51× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 16,116.5 | 6,423.5 | 2.51× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 2,025.0 | 806.5 | 2.51× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,650.8 | 1,453.1 | 2.51× faster |
| column stack | 1,024 elements | 3,865.0 | 1,538.0 | 2.51× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 56,448,600.0 | 22,458,516.6 | 2.51× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,110.2 | 1,634.8 | 2.51× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,391.4 | 1,348.4 | 2.52× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,998.0 | 1,589.5 | 2.52× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 4,149.2 | 1,649.2 | 2.52× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,331.6 | 1,721.5 | 2.52× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,300.0 | 10,450.0 | 2.52× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 3,976,500.0 | 1,579,120.0 | 2.52× faster |
| Arguments: fromiter count | 8 Python integers | 888.0 | 352.5 | 2.52× faster |
| Arguments: interp period | 512 elements | 23,880.0 | 9,470.0 | 2.52× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 977.5 | 387.5 | 2.52× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,735.5 | 1,875.8 | 2.52× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 688,911.7 | 272,656.0 | 2.53× faster |
| Output reuse: amin | 512 × 3, float64 | 17,690.0 | 7,000.3 | 2.53× faster |
| Array method: astype | 1,024 elements | 1,151.6 | 455.6 | 2.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,451.2 | 573.8 | 2.53× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 4,323.1 | 1,707.7 | 2.53× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 3,806.0 | 1,503.0 | 2.53× faster |
| integer operator.power | 1,024 elements, int64 | 2,614.1 | 1,032.2 | 2.53× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,100.0 | 10,300.0 | 2.53× faster |
| fromiter | 3 elements | 680.0 | 268.2 | 2.53× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,000.0 | 10,250.0 | 2.54× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 431.0 | 169.5 | 2.54× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 6,669.5 | 2,622.5 | 2.54× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 3,569,600.0 | 1,402,440.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,600.0 | 2,200.0 | 2.55× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 24,205.1 | 9,492.6 | 2.55× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,798.0 | 1,879.7 | 2.55× faster |
| round.decimals | 3 elements | 2,825.2 | 1,106.7 | 2.55× faster |
| integer power | 1,024 elements, int64 | 2,477.4 | 969.7 | 2.55× faster |
| Arguments: bincount weights | 512 elements | 1,380.0 | 540.0 | 2.56× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 52,168.2 | 20,394.7 | 2.56× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 13,127.3 | 5,127.3 | 2.56× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 9,954.8 | 3,885.3 | 2.56× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,382,340.0 | 2,099,800.0 | 2.56× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,990.0 | 4,673.8 | 2.57× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,512.7 | 2,538.5 | 2.57× faster |
| Arguments: astype dtype | 8 × 3, float64 | 477.5 | 186.0 | 2.57× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 477,949.5 | 186,170.0 | 2.57× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,391.8 | 1,710.2 | 2.57× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,200.0 | 10,200.0 | 2.57× faster |
| 2D tile | 48 × 64, reps (2, 3) | 10,404.0 | 4,047.5 | 2.57× faster |
| Column-major output: square | 16 × 8, float64, transposed | 674.7 | 262.5 | 2.57× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 4,097 elements | 5,516.7 | 2,145.8 | 2.57× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,775.0 | 1,857.0 | 2.57× faster |
| integer pow | 1,024 elements, int64 | 2,488.2 | 967.4 | 2.57× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 4,097 elements | 5,658.3 | 2,200.0 | 2.57× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 457.2 | 177.7 | 2.57× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 10,835.6 | 4,210.7 | 2.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 868.8 | 337.5 | 2.57× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 10,052.7 | 3,904.6 | 2.57× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,297.7 | 1,669.1 | 2.57× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 571.7 | 222.0 | 2.58× faster |
| squeeze | 1 × 16 × 64 | 411.5 | 159.8 | 2.58× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 1,000,420.0 | 388,320.0 | 2.58× faster |
| inner | 1,024 elements | 1,155.0 | 448.3 | 2.58× faster |
| hypot | 3 elements | 466.0 | 180.8 | 2.58× faster |
| Array protocol: pickle | 3 int64 elements | 6,915.1 | 2,680.8 | 2.58× faster |
| integer less equal | 1,024 elements, int64 | 912.0 | 353.5 | 2.58× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,457.7 | 4,437.8 | 2.58× faster |
| Output reuse: radians | 8 × 3, float64 | 430.8 | 166.8 | 2.58× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,352.0 | 1,684.4 | 2.58× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 5,462.5 | 2,112.5 | 2.59× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 5,537.5 | 2,137.5 | 2.59× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 696.3 | 268.8 | 2.59× faster |
| operator.matmul | 1,024 elements | 1,198.5 | 462.5 | 2.59× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,911.7 | 1,894.5 | 2.59× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,814.5 | 1,855.5 | 2.59× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,112.5 | 428.5 | 2.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,544.1 | 594.5 | 2.60× faster |
| less equal | 1,024 elements | 849.1 | 326.9 | 2.60× faster |
| Output reuse: equal | 512 × 3, float64 | 1,007.8 | 387.8 | 2.60× faster |
| squared length | 128 values, packed bool | 267.8 | 103.0 | 2.60× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,671.5 | 643.0 | 2.60× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,199.9 | 2,000.0 | 2.60× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 2,000.0 | 2.60× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 4,690.5 | 1,804.0 | 2.60× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 10,699.5 | 4,113.8 | 2.60× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 169,815.7 | 65,253.0 | 2.60× faster |
| rint | 1,024 elements | 822.0 | 315.7 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,007.8 | 387.0 | 2.60× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 3,915.4 | 1,503.1 | 2.60× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,920.7 | 1,505.1 | 2.60× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 169,695.5 | 65,060.5 | 2.61× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 4,007,780.0 | 1,535,120.0 | 2.61× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,559.4 | 596.9 | 2.61× faster |
| around.decimals | 3 elements | 2,765.5 | 1,057.5 | 2.62× faster |
| Output reuse: less equal | 512 × 3, float64 | 1,010.7 | 386.5 | 2.62× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,260.2 | 1,628.1 | 2.62× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 572,990.5 | 218,945.7 | 2.62× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,625.0 | 2,531.3 | 2.62× faster |
| where(condition): 2d | 512 × 2 | 6,705.0 | 2,560.0 | 2.62× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 22,400.1 | 8,550.0 | 2.62× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 10,729.0 | 4,094.7 | 2.62× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 25,634.0 | 9,764.1 | 2.63× faster |
| Output reuse: less | 512 × 3, float64 | 1,016.7 | 387.3 | 2.63× faster |
| Output reuse: not equal | 512 × 3, float64 | 1,011.3 | 385.0 | 2.63× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,641.2 | 624.7 | 2.63× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,971,580.0 | 1,510,420.0 | 2.63× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 38,684.5 | 14,710.0 | 2.63× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,283.6 | 2,008.2 | 2.63× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,146.9 | 815.6 | 2.63× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 4,849,900.0 | 1,842,320.0 | 2.63× faster |
| integer negative | 3 elements, int64 | 429.0 | 163.0 | 2.63× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,794.5 | 680.9 | 2.64× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,885.0 | 715.0 | 2.64× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,661.7 | 630.1 | 2.64× faster |
| argmax | 1,024 elements | 1,775.0 | 673.0 | 2.64× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,161.7 | 1,577.3 | 2.64× faster |
| shape | 3 elements | 244.3 | 92.5 | 2.64× faster |
| unravel index | 3 elements | 981.2 | 371.5 | 2.64× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 6,635.0 | 2,510.7 | 2.64× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 352,506.2 | 133,355.0 | 2.64× faster |
| copysign | 3 elements | 485.8 | 183.7 | 2.64× faster |
| reshape | 1,024 elements | 904.5 | 342.0 | 2.64× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 1,150.8 | 434.4 | 2.65× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,701.6 | 642.2 | 2.65× faster |
| bitwise not | 3 elements | 411.7 | 155.4 | 2.65× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 58,011.0 | 21,892.0 | 2.65× faster |
| integer operator.negative | 1,024 elements, int64 | 789.5 | 297.8 | 2.65× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,425.0 | 1,669.1 | 2.65× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,681.6 | 1,388.7 | 2.65× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 4,186,860.0 | 1,578,860.0 | 2.65× faster |
| rint | 3 elements | 439.0 | 165.5 | 2.65× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,316.0 | 1,626.6 | 2.65× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 541,732.5 | 203,712.3 | 2.66× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,366.4 | 513.3 | 2.66× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 689,442.8 | 258,940.0 | 2.66× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 4,915,840.0 | 1,845,080.0 | 2.66× faster |
| integer less | 1,024 elements, int64 | 911.6 | 341.9 | 2.67× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 14,541.8 | 5,451.2 | 2.67× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,485.9 | 1,681.3 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,672.3 | 1,375.8 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,407.8 | 527.3 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,814.5 | 679.3 | 2.67× faster |
| Arguments: eye dtype | 512 × 3, int64 | 1,670.0 | 625.0 | 2.67× faster |
| concatenate | 1,024 elements | 1,504.5 | 562.8 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,414.1 | 528.9 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,418.0 | 529.7 | 2.68× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 8,365.5 | 3,123.7 | 2.68× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 12,375.7 | 4,618.7 | 2.68× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 7,617.8 | 2,842.8 | 2.68× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,785.2 | 666.0 | 2.68× faster |
| shape | 1,024 elements | 248.0 | 92.5 | 2.68× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,761.7 | 657.0 | 2.68× faster |
| integer absolute | 3 elements, int64 | 417.8 | 155.7 | 2.68× faster |
| integer divmod | 3 elements, int64 | 1,174.9 | 437.8 | 2.68× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 11,232.1 | 4,184.8 | 2.68× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 793.2 | 295.5 | 2.68× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 766.5 | 285.5 | 2.68× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,250.0 | 2,700.0 | 2.69× faster |
| integer greater | 1,024 elements, int64 | 922.9 | 343.7 | 2.69× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 6,066.7 | 2,258.3 | 2.69× faster |
| Arguments: tobytes order | 8 × 3, float64 | 481.0 | 179.0 | 2.69× faster |
| transpose | 16 × 64 | 485.2 | 180.5 | 2.69× faster |
| operator.floordiv | 3 elements | 572.2 | 212.8 | 2.69× faster |
| Output reuse: sign | 512 × 3, float64 | 1,685.8 | 626.8 | 2.69× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 3,534,060.0 | 1,313,520.0 | 2.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,282.0 | 1,219.5 | 2.69× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 11,715.0 | 4,350.0 | 2.69× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 9,287,600.0 | 3,448,020.0 | 2.69× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 6,020.8 | 2,233.3 | 2.70× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,516.8 | 562.5 | 2.70× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 26,191.0 | 9,709.8 | 2.70× faster |
| atleast 1d | 3 elements | 334.5 | 124.0 | 2.70× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,660.9 | 615.6 | 2.70× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 10,969.7 | 4,065.2 | 2.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,787.7 | 662.3 | 2.70× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,422.8 | 897.3 | 2.70× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,594.9 | 590.6 | 2.70× faster |
| concatenate | 3 elements | 875.2 | 324.0 | 2.70× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 7,440.0 | 2,752.8 | 2.70× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,521.1 | 562.5 | 2.70× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 58,032.5 | 21,456.5 | 2.70× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 352,347.8 | 130,250.5 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,792.2 | 662.5 | 2.71× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 368,320.5 | 135,908.5 | 2.71× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 23,499.6 | 8,668.4 | 2.71× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,438.0 | 3,111.0 | 2.71× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 3,308.0 | 1,218.0 | 2.72× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 6,066.7 | 2,233.3 | 2.72× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 7,054.5 | 2,594.2 | 2.72× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 49,337.2 | 18,138.5 | 2.72× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,581.4 | 580.4 | 2.72× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 419,725.5 | 154,043.8 | 2.72× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 2,829.0 | 1,037.5 | 2.73× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,000.0 | 4,400.0 | 2.73× faster |
| atleast 1d | 1,024 elements | 335.5 | 123.0 | 2.73× faster |
| isclose | 128 × 128, strided int64, broadcast column | 69,591.5 | 25,465.8 | 2.73× faster |
| invert | 3 elements | 451.6 | 165.2 | 2.73× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,501.6 | 549.2 | 2.73× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 3,214.0 | 1,175.0 | 2.74× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 367,813.0 | 134,419.5 | 2.74× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 3,273.3 | 1,195.0 | 2.74× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 3,234.0 | 1,180.0 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 990.2 | 361.3 | 2.74× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,700.0 | 3,900.0 | 2.74× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,467.2 | 534.8 | 2.74× faster |
| add | 1,024 elements | 929.2 | 338.6 | 2.74× faster |
| Output reuse: logical not | 8 × 3, float64 | 440.5 | 160.5 | 2.74× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 2,543.8 | 926.8 | 2.74× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 3,319.0 | 1,209.0 | 2.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 778.1 | 283.2 | 2.75× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 7,532.8 | 2,741.5 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,419.1 | 516.4 | 2.75× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 7,407.3 | 2,695.3 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,184.8 | 1,522.7 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.8 | 1,636.3 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,184.8 | 1,520.7 | 2.75× faster |
| Output reuse: sign | 8 × 3, float64 | 432.7 | 157.3 | 2.75× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 9,379.4 | 3,405.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 941.7 | 341.5 | 2.76× faster |
| result type | 1,024 elements | 233.3 | 84.6 | 2.76× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,833.5 | 664.5 | 2.76× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,640.2 | 1,319.1 | 2.76× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,448.0 | 524.6 | 2.76× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 6,689.5 | 2,423.5 | 2.76× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 465.3 | 168.5 | 2.76× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,800.0 | 2,099.9 | 2.76× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,857.5 | 1,034.5 | 2.76× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,095.2 | 396.5 | 2.76× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,250.0 | 1,900.0 | 2.76× faster |
| Output reuse: sqrt | 8 × 3, float64 | 429.0 | 155.3 | 2.76× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 8,865.7 | 3,207.5 | 2.76× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,853.1 | 1,755.5 | 2.76× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 422,376.0 | 152,739.5 | 2.77× faster |
| operator.divmod | 3 elements | 1,283.2 | 463.9 | 2.77× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,852.2 | 669.5 | 2.77× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,740.0 | 990.0 | 2.77× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 1,553.9 | 561.3 | 2.77× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,527.3 | 551.6 | 2.77× faster |
| atleast 2d | 3 elements | 622.5 | 224.7 | 2.77× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,456.6 | 525.8 | 2.77× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 3,771.5 | 1,361.3 | 2.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,812.9 | 1,736.3 | 2.77× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 2,588.7 | 933.8 | 2.77× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 1,017,491.5 | 366,993.0 | 2.77× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,550.0 | 2.77× faster |
| Output reuse: floor | 8 × 3, float64 | 409.2 | 147.5 | 2.77× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,174.2 | 423.0 | 2.78× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 6,658.8 | 2,397.5 | 2.78× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 770.8 | 277.5 | 2.78× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 850,616.5 | 306,195.3 | 2.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,506.6 | 542.2 | 2.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,578.5 | 568.0 | 2.78× faster |
| count nonzero | 3 elements | 357.2 | 128.5 | 2.78× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,260.2 | 1,532.0 | 2.78× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,300.0 | 7,300.1 | 2.78× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,450.0 | 1,600.0 | 2.78× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,191.4 | 1,506.6 | 2.78× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 44,137.5 | 15,862.5 | 2.78× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,405.0 | 3,019.5 | 2.78× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 17,753.0 | 6,377.0 | 2.78× faster |
| isnan | 1,024 elements | 823.0 | 295.5 | 2.79× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,789.5 | 1,719.5 | 2.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,425.0 | 1,947.3 | 2.79× faster |
| logical and: int64 / float scalar | 576 elements | 2,508.5 | 900.0 | 2.79× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,276.2 | 3,326.5 | 2.79× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| atleast 2d | 1,024 elements | 627.0 | 224.7 | 2.79× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 1,556.3 | 557.8 | 2.79× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 10,849.5 | 3,884.0 | 2.79× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 164,172.8 | 58,731.2 | 2.80× faster |
| Column-major output: add | 16 × 8, int64, transposed | 781.5 | 279.5 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 1,140.6 | 407.8 | 2.80× faster |
| in-place power | 1,024 elements | 1,400.0 | 500.0 | 2.80× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 5,600.0 | 2,000.0 | 2.80× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 9,264,620.0 | 3,308,620.0 | 2.80× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,424.6 | 1,222.3 | 2.80× faster |
| nanmax | 1,024 elements, finite/NaN | 3,534.0 | 1,260.7 | 2.80× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 3,542.5 | 1,263.7 | 2.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 951.7 | 339.5 | 2.80× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 6,441,800.0 | 2,297,720.0 | 2.80× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,487.9 | 530.5 | 2.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,832.4 | 653.1 | 2.81× faster |
| logical and: int64 / float scalar first | 576 elements | 2,594.0 | 924.2 | 2.81× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,863.5 | 2,444.2 | 2.81× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 4,321.9 | 1,538.7 | 2.81× faster |
| trunc | 3 elements | 504.3 | 179.5 | 2.81× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 3,766.0 | 1,340.5 | 2.81× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,900.0 | 2,100.0 | 2.81× faster |
| arange: float stop | 576 elements | 933.5 | 332.3 | 2.81× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 6,418,040.0 | 2,284,160.0 | 2.81× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,132.0 | 402.7 | 2.81× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 10,861.3 | 3,863.6 | 2.81× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,700.0 | 6,650.0 | 2.81× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,100.1 | 4,300.0 | 2.81× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,550.0 | 7,299.9 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,001.6 | 1,775.8 | 2.82× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,235.9 | 438.3 | 2.82× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,595.7 | 2.82× faster |
| result type | 3 elements | 239.3 | 84.8 | 2.82× faster |
| bincount | 3 elements | 515.8 | 182.8 | 2.82× faster |
| squared length | 1,024 elements | 1,105.1 | 391.5 | 2.82× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,465.6 | 518.8 | 2.83× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 39,875.0 | 14,112.5 | 2.83× faster |
| Arguments: searchsorted right | 512 elements | 1,300.0 | 460.0 | 2.83× faster |
| logical xor | 1,024 elements | 2,286.8 | 808.9 | 2.83× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,110.5 | 1,807.4 | 2.83× faster |
| sqrt | 3 elements | 429.3 | 151.7 | 2.83× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 10,922.6 | 3,858.7 | 2.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,216.0 | 429.3 | 2.83× faster |
| integer operator.greater equal | 1,024 elements, int64 | 930.1 | 328.3 | 2.83× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 600.0 | 2.83× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 765,243.0 | 270,050.8 | 2.83× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,850.0 | 7,000.1 | 2.84× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 766,662.5 | 270,335.8 | 2.84× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,332.8 | 469.9 | 2.84× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 5,871.9 | 2,070.2 | 2.84× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 45,962.5 | 16,200.0 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 28,950.0 | 10,200.0 | 2.84× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 40,887.5 | 14,387.5 | 2.84× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,506.6 | 530.1 | 2.84× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,417.2 | 1,905.9 | 2.84× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 3,473.8 | 1,221.9 | 2.84× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,135.2 | 399.2 | 2.84× faster |
| count nonzero | 16,384 values, packed bool | 846.8 | 297.7 | 2.84× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 924.3 | 325.0 | 2.84× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,502.3 | 528.1 | 2.84× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 180,138.2 | 63,291.7 | 2.85× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 3,747.0 | 1,316.3 | 2.85× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 938,840.0 | 329,640.0 | 2.85× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 405,925.3 | 142,522.5 | 2.85× faster |
| integer abs | 3 elements, int64 | 444.9 | 156.2 | 2.85× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,699.9 | 2,000.0 | 2.85× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 28,800.0 | 10,100.0 | 2.85× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,344.5 | 471.1 | 2.85× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 5,856.1 | 2,050.9 | 2.86× faster |
| logical xor | 3 elements | 465.1 | 162.8 | 2.86× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 784.0 | 274.2 | 2.86× faster |
| logical or | 1,024 elements | 1,769.4 | 618.9 | 2.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,157.4 | 404.7 | 2.86× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 5,866.7 | 2,050.9 | 2.86× faster |
| array | 3 elements | 412.6 | 144.2 | 2.86× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 5,342,260.0 | 1,864,560.0 | 2.87× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 164,533.2 | 57,423.7 | 2.87× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,099.6 | 1,777.7 | 2.87× faster |
| count nonzero | 1,024 elements | 1,186.3 | 413.5 | 2.87× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 972.7 | 339.0 | 2.87× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,909.4 | 1,710.2 | 2.87× faster |
| isclose | 128 × 128, strided float64, broadcast column | 68,433.0 | 23,836.0 | 2.87× faster |
| fabs | 3 elements | 498.2 | 173.5 | 2.87× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,013.5 | 352.8 | 2.87× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 10,829.2 | 3,767.6 | 2.87× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,154.3 | 401.6 | 2.87× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 44,987.5 | 15,650.0 | 2.87× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 24,663.3 | 8,577.8 | 2.88× faster |
| transpose | 1 × 3 | 529.3 | 184.0 | 2.88× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 4,348,740.0 | 1,511,820.0 | 2.88× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 5,284.2 | 1,836.8 | 2.88× faster |
| integer operator.less | 1,024 elements, int64 | 983.0 | 341.6 | 2.88× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,452.3 | 504.7 | 2.88× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 27,945.8 | 9,710.7 | 2.88× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 1,264,820.0 | 439,180.0 | 2.88× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 31,444.5 | 10,910.0 | 2.88× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,245.3 | 432.0 | 2.88× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 180,998.2 | 62,770.5 | 2.88× faster |
| squared distance | 1,024 elements | 2,151.7 | 746.0 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,250.0 | 9,100.0 | 2.88× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 720.5 | 249.7 | 2.88× faster |
| Output reuse: abs | 8 × 3, float64 | 438.0 | 151.7 | 2.89× faster |
| Output reuse: negative | 8 × 3, float64 | 445.2 | 154.3 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,900.0 | 9,300.0 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,900.0 | 9,300.0 | 2.89× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 1,110.3 | 383.8 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,580.9 | 546.1 | 2.89× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,521.5 | 1,216.4 | 2.89× faster |
| Output reuse: rint | 8 × 3, float64 | 410.5 | 141.8 | 2.90× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 44,562.5 | 15,387.5 | 2.90× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,095.3 | 378.1 | 2.90× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,233.6 | 1,805.9 | 2.90× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,098.4 | 378.9 | 2.90× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 24,700.4 | 8,519.9 | 2.90× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,789.3 | 1,306.8 | 2.90× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,559.4 | 537.5 | 2.90× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 172,281.0 | 59,373.5 | 2.90× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 4,875.0 | 1,680.0 | 2.90× faster |
| interp.unordered | 1,024 elements | 39,251.2 | 13,519.0 | 2.90× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 3,780,640.0 | 1,302,080.0 | 2.90× faster |
| divide | 3 elements | 464.5 | 159.9 | 2.90× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 352,640.8 | 121,410.0 | 2.90× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 4,547.2 | 1,565.3 | 2.91× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,250.0 | 430.0 | 2.91× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,900.0 | 8,900.0 | 2.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,317.6 | 1,825.8 | 2.91× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 3,298,060.0 | 1,131,700.0 | 2.91× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 6,391.2 | 2,193.0 | 2.91× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,936.7 | 3,409.0 | 2.91× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,018.8 | 349.5 | 2.91× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,835.3 | 629.5 | 2.92× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 352,521.8 | 120,907.0 | 2.92× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,142.2 | 391.8 | 2.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,280.1 | 1,810.2 | 2.92× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 31,683.0 | 10,848.5 | 2.92× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 5,573.7 | 1,907.0 | 2.92× faster |
| diagonal | 32 × 32 | 872.0 | 298.2 | 2.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,419.9 | 1,169.5 | 2.92× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 5,539,120.0 | 1,892,440.0 | 2.93× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 1,075.0 | 367.2 | 2.93× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,274.2 | 435.2 | 2.93× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 610,134.3 | 208,285.7 | 2.93× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,233.6 | 421.1 | 2.93× faster |
| fmin | 3 elements | 503.3 | 171.7 | 2.93× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 50,391.7 | 17,196.5 | 2.93× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,208.2 | 1,776.2 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,100.0 | 8,900.1 | 2.93× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,439.1 | 490.6 | 2.93× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 1,201.2 | 409.4 | 2.93× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 7,600.0 | 2,590.0 | 2.93× faster |
| nonzero | 3 elements | 716.7 | 244.3 | 2.93× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,297.7 | 442.2 | 2.93× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,048.0 | 357.0 | 2.94× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,049.2 | 1,719.5 | 2.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,221.9 | 1,777.7 | 2.94× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,566.7 | 533.3 | 2.94× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,540.6 | 524.2 | 2.94× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 6,215.8 | 2,114.0 | 2.94× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,502.3 | 510.9 | 2.94× faster |
| integer operator.remainder | 3 elements, int64 | 547.1 | 186.0 | 2.94× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,794.1 | 1,969.5 | 2.94× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,319.9 | 448.4 | 2.94× faster |
| fmax | 3 elements | 500.5 | 170.0 | 2.94× faster |
| square | 1,024 elements | 948.7 | 322.3 | 2.94× faster |
| diagonal | 1 × 3 | 874.0 | 296.7 | 2.95× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,346.1 | 457.0 | 2.95× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,508.2 | 511.7 | 2.95× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,980.5 | 671.9 | 2.95× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 4,517,360.0 | 1,532,180.0 | 2.95× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,750.0 | 1,950.0 | 2.95× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,990.0 | 1,690.0 | 2.95× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 3,497.3 | 1,183.5 | 2.96× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 174,657.2 | 59,037.3 | 2.96× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 1,108.0 | 374.5 | 2.96× faster |
| allclose | 128 × 128, strided float64, broadcast column | 71,621.2 | 24,200.0 | 2.96× faster |
| Arguments: eye dtype | 8 × 3, int64 | 1,373.5 | 463.5 | 2.96× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,541.8 | 1,869.9 | 2.96× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 3,345,740.0 | 1,128,060.0 | 2.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,860.9 | 1,975.0 | 2.97× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,024.7 | 345.3 | 2.97× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 15,180.8 | 5,111.0 | 2.97× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,925.5 | 2,331.5 | 2.97× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 3,947.2 | 1,328.0 | 2.97× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,650.0 | 1,900.0 | 2.97× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,950.0 | 2,000.0 | 2.97× faster |
| sign | 3 elements | 465.0 | 156.3 | 2.98× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,652.3 | 1,227.3 | 2.98× faster |
| random.rand | 1,024 elements | 7,246.3 | 2,434.7 | 2.98× faster |
| integer operator.less equal | 1,024 elements, int64 | 1,028.1 | 345.1 | 2.98× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 6,379.0 | 2,141.0 | 2.98× faster |
| integer not equal | 1,024 elements, int64 | 884.4 | 296.7 | 2.98× faster |
| Output reuse: ceil | 8 × 3, float64 | 412.2 | 138.3 | 2.98× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 4,163.0 | 1,394.2 | 2.99× faster |
| Output reuse: positive | 8 × 3, float64 | 429.5 | 143.7 | 2.99× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,483.2 | 496.1 | 2.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,182.5 | 395.5 | 2.99× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,637.1 | 1,216.4 | 2.99× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 3,604.8 | 1,205.3 | 2.99× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,202.5 | 2,072.7 | 2.99× faster |
| Array method: flatten | 1,024 elements | 677.2 | 226.3 | 2.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 973.7 | 324.8 | 3.00× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 28,900.3 | 9,637.3 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,600.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,950.0 | 1,650.0 | 3.00× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 10,004.5 | 3,334.6 | 3.00× faster |
| true divide | 3 elements | 467.1 | 155.6 | 3.00× faster |
| arange | 3 elements | 510.8 | 170.2 | 3.00× faster |
| where | 1,024 elements | 2,450.0 | 816.1 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,300.0 | 8,750.0 | 3.01× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 786.7 | 261.7 | 3.01× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 975.8 | 324.5 | 3.01× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,673.4 | 1,220.7 | 3.01× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,472.3 | 489.1 | 3.01× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,200.0 | 398.4 | 3.01× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 895,164.3 | 297,062.3 | 3.01× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,580.5 | 1,519.9 | 3.01× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 43,475.0 | 14,425.0 | 3.01× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 1,196.9 | 396.9 | 3.02× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,348.4 | 446.9 | 3.02× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 23,660.5 | 7,840.6 | 3.02× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,218.0 | 403.5 | 3.02× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,674.6 | 1,217.2 | 3.02× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 1,068.2 | 353.8 | 3.02× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 604,304.5 | 200,027.5 | 3.02× faster |
| Array method: copy | 1,024 elements | 632.1 | 209.1 | 3.02× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,484.0 | 1,152.3 | 3.02× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 42,287.5 | 13,975.0 | 3.03× faster |
| 3D vector absolute value | pre-existing rows | 407.0 | 134.4 | 3.03× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 7,615.5 | 2,515.0 | 3.03× faster |
| Output reuse: signbit | 8 × 3, float64 | 431.7 | 142.5 | 3.03× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,623.4 | 1,525.8 | 3.03× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 424,675.8 | 140,031.2 | 3.03× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,800.0 | 2,900.2 | 3.03× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,143.4 | 376.6 | 3.04× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 2,701.7 | 889.7 | 3.04× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 43,512.5 | 14,325.0 | 3.04× faster |
| Output reuse: invert | 8 × 3, int64 | 442.7 | 145.7 | 3.04× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 6,491.2 | 2,135.1 | 3.04× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 6,507.0 | 2,138.6 | 3.04× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,571.5 | 1,502.3 | 3.04× faster |
| Output reuse: isnan | 8 × 3, float64 | 439.2 | 144.2 | 3.05× faster |
| integer equal | 1,024 elements, int64 | 909.4 | 298.5 | 3.05× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,521.1 | 499.2 | 3.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,479.3 | 1,141.4 | 3.05× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 44,762.5 | 14,662.5 | 3.05× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 28,040.0 | 9,180.0 | 3.05× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,360.0 | 8,955.0 | 3.06× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 1,968.0 | 644.0 | 3.06× faster |
| negative | 3 elements | 452.4 | 148.0 | 3.06× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 370,950.3 | 121,290.5 | 3.06× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,803.5 | 2,551.2 | 3.06× faster |
| absolute | 3 elements | 428.1 | 140.0 | 3.06× faster |
| integer maximum | 3 elements, int64 | 480.9 | 157.2 | 3.06× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,181.2 | 385.9 | 3.06× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 7,718.0 | 2,520.5 | 3.06× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,899.9 | 1,600.0 | 3.06× faster |
| integer positive | 3 elements, int64 | 420.4 | 137.2 | 3.06× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 20,411.8 | 6,663.2 | 3.06× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 45,225.0 | 14,762.5 | 3.06× faster |
| abs | 3 elements | 428.3 | 139.6 | 3.07× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 43,087.5 | 14,037.5 | 3.07× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,360.2 | 443.0 | 3.07× faster |
| positive | 3 elements | 444.6 | 144.7 | 3.07× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 1,395.8 | 454.2 | 3.07× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 3,817.0 | 1,242.0 | 3.07× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,219.5 | 396.5 | 3.08× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 3,825.0 | 1,243.0 | 3.08× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,120.3 | 364.1 | 3.08× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,190.6 | 386.7 | 3.08× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 12,929.3 | 4,196.2 | 3.08× faster |
| Output reuse: isfinite | 8 × 3, float64 | 440.7 | 143.0 | 3.08× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,689.5 | 1,843.7 | 3.09× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 15,267.5 | 4,945.0 | 3.09× faster |
| Arguments: bincount weights | 8 elements | 705.5 | 228.5 | 3.09× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,184.8 | 383.6 | 3.09× faster |
| integer minimum | 3 elements, int64 | 471.6 | 152.6 | 3.09× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,238.3 | 400.8 | 3.09× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,284.4 | 415.6 | 3.09× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,234.4 | 398.8 | 3.10× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,136.7 | 367.2 | 3.10× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,499.6 | 483.6 | 3.10× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,620.3 | 1,487.5 | 3.11× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,588.0 | 511.0 | 3.11× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 4,104.5 | 1,319.8 | 3.11× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 7,633.3 | 2,454.2 | 3.11× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,314.8 | 422.7 | 3.11× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,387.7 | 2,051.2 | 3.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,959.0 | 1,913.3 | 3.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,702.7 | 1,188.7 | 3.12× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 910,612.8 | 292,265.3 | 3.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,314.2 | 742.3 | 3.12× faster |
| 2D vector absolute value | pre-existing rows | 411.8 | 132.1 | 3.12× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 28,305.0 | 9,075.0 | 3.12× faster |
| integer operator.invert | 3 elements, int64 | 447.9 | 143.6 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,380.1 | 441.4 | 3.13× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,570.0 | 3,380.0 | 3.13× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,094.5 | 350.0 | 3.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,290.2 | 732.0 | 3.13× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 3,768.0 | 1,204.0 | 3.13× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,287.5 | 411.3 | 3.13× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 419,701.5 | 133,867.3 | 3.14× faster |
| bool | scalar 1,024 | 300.2 | 95.7 | 3.14× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 3,791.0 | 1,208.0 | 3.14× faster |
| in-place right shift | 1,024 elements | 2,200.0 | 700.0 | 3.14× faster |
| integer operator.greater | 1,024 elements, int64 | 1,030.0 | 327.5 | 3.15× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,361.7 | 432.8 | 3.15× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 1,151.3 | 365.5 | 3.15× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,650.0 | 3.15× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 10,129.0 | 3,213.3 | 3.15× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,115.6 | 353.9 | 3.15× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,050.0 | 1,600.0 | 3.16× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 4,178.3 | 1,323.7 | 3.16× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,140.0 | 361.0 | 3.16× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 7,500.0 | 2,375.0 | 3.16× faster |
| logical or | 3 elements | 479.6 | 151.8 | 3.16× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,377.3 | 435.9 | 3.16× faster |
| flip | 3 elements | 509.5 | 161.3 | 3.16× faster |
| logical not | 3 elements | 447.0 | 141.4 | 3.16× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 12,578.0 | 3,978.3 | 3.16× faster |
| copy | 3 elements | 757.5 | 239.5 | 3.16× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,000.0 | 5,999.9 | 3.17× faster |
| flip | 1,024 elements | 510.5 | 161.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,236.7 | 389.8 | 3.17× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 1,063.3 | 335.2 | 3.17× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 31,296.3 | 9,857.0 | 3.18× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,999.6 | 1,889.1 | 3.18× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,177.3 | 370.7 | 3.18× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,198.4 | 1,950.0 | 3.18× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 4,734.5 | 1,489.0 | 3.18× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 1,537,020.0 | 483,340.0 | 3.18× faster |
| frombuffer.offset | 1,024 elements | 590.7 | 185.8 | 3.18× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,625.5 | 2,711.0 | 3.18× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,585.9 | 498.4 | 3.18× faster |
| frombuffer.offset | 3 elements | 599.0 | 188.3 | 3.18× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 1,448.0 | 455.0 | 3.18× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 375,223.3 | 117,887.7 | 3.18× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 10,487.8 | 3,291.9 | 3.19× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,308.8 | 410.8 | 3.19× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 6,863.5 | 2,154.0 | 3.19× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,295.7 | 406.3 | 3.19× faster |
| integer equal | 3 elements, int64 | 495.5 | 155.3 | 3.19× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,067.2 | 334.4 | 3.19× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,232.0 | 385.9 | 3.19× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 805.0 | 252.0 | 3.19× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,155.9 | 361.7 | 3.20× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,324.7 | 1,976.7 | 3.20× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 8,162.5 | 2,550.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,309.4 | 408.6 | 3.20× faster |
| Output reuse: fabs | 8 × 3, float64 | 453.0 | 141.2 | 3.21× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,179.7 | 367.2 | 3.21× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,250.0 | 700.0 | 3.21× faster |
| left shift | 3 elements | 444.5 | 138.3 | 3.22× faster |
| equal | 3 elements | 465.7 | 144.7 | 3.22× faster |
| integer less equal | 3 elements, int64 | 459.8 | 142.7 | 3.22× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,319.1 | 409.4 | 3.22× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,135.9 | 352.3 | 3.22× faster |
| divmod | 1,024 elements | 16,032.0 | 4,971.3 | 3.22× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,179.3 | 365.6 | 3.23× faster |
| Output reuse: isinf | 8 × 3, float64 | 442.0 | 137.0 | 3.23× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,409.8 | 436.7 | 3.23× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,334.8 | 413.3 | 3.23× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 822.0 | 254.5 | 3.23× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,543.4 | 477.7 | 3.23× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,189.1 | 368.0 | 3.23× faster |
| round.decimals | 1,024 elements | 4,231.5 | 1,309.3 | 3.23× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,615.8 | 1,118.0 | 3.23× faster |
| around.decimals | 1,024 elements | 4,146.0 | 1,280.7 | 3.24× faster |
| bitwise and | 3 elements | 471.8 | 145.7 | 3.24× faster |
| vecdot | 1,024 elements | 993.0 | 306.5 | 3.24× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,154.3 | 356.2 | 3.24× faster |
| integer add | 3 elements, int64 | 468.7 | 144.5 | 3.24× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 86,776.5 | 26,748.8 | 3.24× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,154.5 | 355.0 | 3.25× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 3,884.0 | 1,194.0 | 3.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,920.3 | 589.8 | 3.26× faster |
| integer divmod | 1,024 elements, int64 | 11,141.0 | 3,420.0 | 3.26× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,214.8 | 372.7 | 3.26× faster |
| Array method: prod | 1,024 elements | 1,895.0 | 581.3 | 3.26× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 8,262.5 | 2,533.3 | 3.26× faster |
| bitwise xor | 3 elements | 463.1 | 141.9 | 3.26× faster |
| squeeze | 1 × 3 | 410.0 | 125.5 | 3.27× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,333.6 | 408.2 | 3.27× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,992.3 | 1,221.7 | 3.27× faster |
| less | 3 elements | 476.1 | 145.6 | 3.27× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,632,076.5 | 499,154.7 | 3.27× faster |
| column stack | 3 elements | 2,461.2 | 751.5 | 3.28× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 10,187.5 | 3,110.5 | 3.28× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,631.6 | 498.0 | 3.28× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,984.0 | 1,215.6 | 3.28× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,540.0 | 1,080.0 | 3.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,533.2 | 1,077.3 | 3.28× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 1,446,700.0 | 440,980.0 | 3.28× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 16,501.2 | 5,028.8 | 3.28× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 1,634,560.0 | 498,060.0 | 3.28× faster |
| integer multiply | 3 elements, int64 | 475.4 | 144.8 | 3.28× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,200.4 | 365.6 | 3.28× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,933.7 | 3,631.9 | 3.29× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 2,011,400.0 | 612,060.0 | 3.29× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,577.3 | 479.7 | 3.29× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 1,654,580.0 | 503,060.0 | 3.29× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,345.3 | 409.0 | 3.29× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,250.4 | 380.1 | 3.29× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 1,460,810.5 | 443,909.0 | 3.29× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,253.5 | 380.9 | 3.29× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 3,679.5 | 1,117.3 | 3.29× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 885.2 | 268.8 | 3.29× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 372.2 | 113.0 | 3.29× faster |
| empty like | 1,024 elements | 523.0 | 158.5 | 3.30× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 33,042.5 | 10,013.0 | 3.30× faster |
| integer less | 3 elements, int64 | 480.7 | 145.6 | 3.30× faster |
| Arguments: reshape copy | 512 × 3, float64 | 2,080.0 | 630.0 | 3.30× faster |
| Arguments: array dtype | 512 × 3, int64 | 142,595.0 | 43,180.0 | 3.30× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,794.5 | 1,149.0 | 3.30× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 1,645,900.0 | 498,280.0 | 3.30× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 47,056.5 | 14,242.5 | 3.30× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 10,862.5 | 3,279.2 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,524.2 | 459.8 | 3.32× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 4,860.9 | 1,464.1 | 3.32× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,118.7 | 1,239.8 | 3.32× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,336.7 | 402.3 | 3.32× faster |
| integer greater equal | 3 elements, int64 | 481.8 | 144.8 | 3.33× faster |
| Column-major output: square | 128 × 256, float64, transposed | 12,343.0 | 3,707.3 | 3.33× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,000.0 | 3,900.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| greater equal | 3 elements | 490.8 | 147.2 | 3.33× faster |
| fliplr | 3 elements | 435.3 | 130.5 | 3.34× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,225.0 | 367.2 | 3.34× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,984.0 | 594.5 | 3.34× faster |
| integer operator.negative | 3 elements, int64 | 474.4 | 142.0 | 3.34× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,930.5 | 1,774.6 | 3.34× faster |
| fliplr | 1,024 elements | 437.3 | 130.7 | 3.34× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 12,627.7 | 3,769.8 | 3.35× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,699.9 | 2,000.0 | 3.35× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,565.6 | 467.2 | 3.35× faster |
| 2D vector addition | indexed row, tuple as left operand | 918.7 | 273.7 | 3.36× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 16,490.5 | 4,911.3 | 3.36× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,183.2 | 352.3 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,450.0 | 4,000.0 | 3.36× faster |
| operator.divmod | 1,024 elements | 10,655.0 | 3,168.7 | 3.36× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,243.0 | 369.5 | 3.36× faster |
| integer greater | 3 elements, int64 | 480.2 | 142.6 | 3.37× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.8 | 1,512.9 | 3.37× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,755.0 | 1,112.5 | 3.38× faster |
| less equal | 3 elements | 496.7 | 147.0 | 3.38× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 15,589.5 | 4,608.2 | 3.38× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,332.4 | 393.7 | 3.38× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 368,272.3 | 108,741.5 | 3.39× faster |
| not equal | 3 elements | 502.9 | 148.5 | 3.39× faster |
| right shift | 3 elements | 457.6 | 135.0 | 3.39× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,784.4 | 1,115.6 | 3.39× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,680.0 | 2,558.0 | 3.39× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 4,347.7 | 1,281.0 | 3.39× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 43,002.3 | 12,665.8 | 3.40× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,147.7 | 1,515.2 | 3.40× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 25,312.0 | 7,450.0 | 3.40× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,099.9 | 1,500.0 | 3.40× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,799.9 | 2,000.0 | 3.40× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 7,495.0 | 2,204.3 | 3.40× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,246.9 | 366.4 | 3.40× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 15,228.8 | 4,475.1 | 3.40× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,353.9 | 1,865.2 | 3.41× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,523.5 | 2,204.7 | 3.41× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,860.9 | 545.3 | 3.41× faster |
| bitwise or | 3 elements | 487.7 | 142.7 | 3.42× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,455.0 | 1,010.0 | 3.42× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 845.0 | 247.0 | 3.42× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,310.2 | 382.8 | 3.42× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 163,087.0 | 47,555.3 | 3.43× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,578.8 | 2,501.3 | 3.43× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 8,748.5 | 2,549.0 | 3.43× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,534.4 | 446.9 | 3.43× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,581.2 | 2,205.3 | 3.44× faster |
| integer not equal | 3 elements, int64 | 485.8 | 141.3 | 3.44× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 1,133.5 | 329.5 | 3.44× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,975.7 | 2,318.3 | 3.44× faster |
| nanmin | 1,024 elements, finite/NaN | 3,517.0 | 1,021.7 | 3.44× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 1,414,889.0 | 410,885.8 | 3.44× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,650.0 | 4,250.0 | 3.45× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,414.5 | 410.2 | 3.45× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,453.9 | 421.5 | 3.45× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,795.2 | 2,258.8 | 3.45× faster |
| integer power | 3 elements, int64 | 494.1 | 143.1 | 3.45× faster |
| argmin | 1,024 elements | 1,817.0 | 526.0 | 3.45× faster |
| isneginf | 1,024 elements | 2,609.0 | 755.3 | 3.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,699.9 | 5,700.0 | 3.46× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,545.3 | 446.5 | 3.46× faster |
| greater | 3 elements | 492.6 | 142.2 | 3.46× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 468,994.3 | 135,310.0 | 3.47× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,500.0 | 3.47× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 8,935.1 | 2,577.2 | 3.47× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,444.1 | 416.4 | 3.47× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 866.1 | 249.7 | 3.47× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 4,268,180.0 | 1,230,220.0 | 3.47× faster |
| fmin.different | 3 elements | 471.3 | 135.7 | 3.47× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,500.0 | 3,600.0 | 3.47× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,410.9 | 405.9 | 3.48× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 9,561.0 | 2,749.5 | 3.48× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,566.0 | 450.0 | 3.48× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,970.0 | 2,290.0 | 3.48× faster |
| random.uniform | 1,024 elements | 9,300.2 | 2,672.0 | 3.48× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,429.7 | 410.2 | 3.49× faster |
| integer subtract | 1,024 elements, int64 | 1,329.0 | 381.2 | 3.49× faster |
| diff | 3 elements | 2,354.5 | 675.2 | 3.49× faster |
| ptp | 1,024 elements | 3,220.3 | 923.5 | 3.49× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,300.0 | 4,100.0 | 3.49× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,514.8 | 1,294.1 | 3.49× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 5,035.1 | 1,442.1 | 3.49× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,446.1 | 414.1 | 3.49× faster |
| integer operator.not equal | 1,024 elements, int64 | 952.4 | 272.6 | 3.49× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 468,425.7 | 134,058.2 | 3.49× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 5,912.3 | 1,691.2 | 3.50× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 8,682.5 | 2,482.5 | 3.50× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 6,075.4 | 1,736.8 | 3.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,400.0 | 400.0 | 3.50× faster |
| Arguments: full dtype | 512 × 3, int64 | 1,715.0 | 490.0 | 3.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,700.0 | 4,200.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,400.0 | 400.0 | 3.50× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 4,338.6 | 1,238.6 | 3.50× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 159,074.8 | 45,364.0 | 3.51× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 182,031.0 | 51,909.0 | 3.51× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,646.7 | 469.3 | 3.51× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 564.8 | 160.9 | 3.51× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 11,815.3 | 3,366.1 | 3.51× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,456.6 | 414.8 | 3.51× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 1,450.0 | 3.52× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,164.3 | 331.0 | 3.52× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,451.6 | 1,264.8 | 3.52× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 179,001.5 | 50,820.5 | 3.52× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 553.1 | 157.0 | 3.52× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,050.0 | 2,000.0 | 3.52× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,497.5 | 2,125.5 | 3.53× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 1,418,389.3 | 401,876.0 | 3.53× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,459.4 | 412.9 | 3.53× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 5,173.0 | 1,461.3 | 3.54× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 2,815.0 | 795.0 | 3.54× faster |
| 2D vector addition | indexed row, tuple as right operand | 921.9 | 260.4 | 3.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,179.7 | 1,462.5 | 3.54× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 7,856.5 | 2,218.3 | 3.54× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 921.3 | 260.0 | 3.54× faster |
| operator.floordiv | 1,024 elements | 9,563.3 | 2,698.5 | 3.54× faster |
| Array method: sum | 1,024 elements | 1,086.2 | 306.4 | 3.54× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,614.1 | 1,865.6 | 3.55× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 18,457.5 | 5,201.9 | 3.55× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 8,737.5 | 2,462.5 | 3.55× faster |
| Arguments: clip aliases | 512 × 3, float64 | 4,045.0 | 1,140.0 | 3.55× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 565.6 | 159.4 | 3.55× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,399.9 | 1,800.0 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,800.0 | 3,600.0 | 3.56× faster |
| Output reuse: fmax | 8 × 3, float64 | 729.0 | 205.0 | 3.56× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 2,984.5 | 838.0 | 3.56× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 65,704.0 | 18,441.3 | 3.56× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,366.0 | 383.2 | 3.56× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 9,733.7 | 2,730.0 | 3.57× faster |
| amax | 1,024 elements | 1,817.5 | 509.5 | 3.57× faster |
| Array method: prod | 3 elements | 741.2 | 207.8 | 3.57× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,923.0 | 1,378.8 | 3.57× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,658.0 | 2,144.0 | 3.57× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 8,888.0 | 2,488.0 | 3.57× faster |
| ix | 1,024 elements | 2,333.4 | 653.0 | 3.57× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,738,760.0 | 486,560.0 | 3.57× faster |
| bitwise not | 1,024 elements | 1,052.2 | 294.3 | 3.57× faster |
| integer multiply | 1,024 elements, int64 | 1,314.4 | 367.6 | 3.58× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,360.0 | 660.0 | 3.58× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,176.6 | 328.9 | 3.58× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,478.9 | 413.3 | 3.58× faster |
| integer operator.absolute | 3 elements, int64 | 468.0 | 130.7 | 3.58× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 1,436,397.3 | 400,777.0 | 3.58× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 171,370.0 | 47,769.7 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,200.0 | 3,400.0 | 3.59× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,000.0 | 3,900.0 | 3.59× faster |
| bitwise invert | 1,024 elements | 1,101.0 | 306.3 | 3.59× faster |
| bincount | 1,024 elements | 1,794.7 | 499.2 | 3.59× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,954.3 | 1,378.1 | 3.59× faster |
| integer floor divide | 1,024 elements, int64 | 10,016.0 | 2,785.4 | 3.60× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 917.9 | 255.2 | 3.60× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 9,400.0 | 2,610.5 | 3.60× faster |
| Output reuse: fmin | 8 × 3, float64 | 743.5 | 206.2 | 3.60× faster |
| remainder | 3 elements | 500.1 | 138.7 | 3.61× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,770.8 | 490.8 | 3.61× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 1,800.0 | 3.61× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 1,189,163.3 | 329,279.8 | 3.61× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 172,232.5 | 47,687.3 | 3.61× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 8,643.5 | 2,392.0 | 3.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,699.9 | 1,300.0 | 3.62× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,368.0 | 378.1 | 3.62× faster |
| degrees | 3 elements | 633.0 | 175.0 | 3.62× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 920.9 | 254.3 | 3.62× faster |
| 2D vector unary plus | pre-existing rows | 428.8 | 118.3 | 3.62× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 6,028.5 | 1,663.2 | 3.62× faster |
| integer pow | 3 elements, int64 | 493.5 | 136.2 | 3.62× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,184.5 | 326.7 | 3.63× faster |
| integer operator.equal | 1,024 elements, int64 | 985.4 | 271.6 | 3.63× faster |
| 3D vector addition | indexed row, tuple as right operand | 959.7 | 264.4 | 3.63× faster |
| Array method: min | 3 elements | 771.1 | 212.2 | 3.63× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,922.5 | 2,179.8 | 3.63× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 3,905.0 | 1,074.0 | 3.64× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,999.9 | 1,100.0 | 3.64× faster |
| cumsum | 1,024 elements | 4,829.0 | 1,326.3 | 3.64× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 4,254.4 | 1,168.4 | 3.64× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,261.3 | 346.1 | 3.64× faster |
| integer subtract | 3 elements, int64 | 520.8 | 142.9 | 3.65× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,200.0 | 1,700.0 | 3.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,279.3 | 1,446.2 | 3.65× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 5,264.9 | 1,442.1 | 3.65× faster |
| sign | 1,024 elements | 1,765.0 | 483.1 | 3.65× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 9,433.3 | 2,580.7 | 3.66× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 27,617.5 | 7,553.0 | 3.66× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 1,750.0 | 3.66× faster |
| sort | 64 × 64, bool, strided axis 0 | 25,739.0 | 7,028.5 | 3.66× faster |
| Output reuse: sum | 512 × 3, float64 | 8,419.5 | 2,298.8 | 3.66× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 4,045.0 | 1,104.0 | 3.66× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 171,550.5 | 46,811.0 | 3.66× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 4,791.2 | 1,307.0 | 3.67× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,858.5 | 2,143.5 | 3.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,500.0 | 1,500.0 | 3.67× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 1,396,260.0 | 380,200.0 | 3.67× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 13,535.3 | 3,685.5 | 3.67× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,500.0 | 3,400.0 | 3.68× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 3,505.1 | 953.1 | 3.68× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,522.2 | 2,044.3 | 3.68× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 945.1 | 256.8 | 3.68× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,910.0 | 2,964.2 | 3.68× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,297.3 | 352.3 | 3.68× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 19,763.2 | 5,364.2 | 3.68× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,091.8 | 1,109.8 | 3.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,021.1 | 547.7 | 3.69× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,517.5 | 411.0 | 3.69× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,600.0 | 2,600.0 | 3.69× faster |
| count nonzero | 128 values, packed bool | 265.0 | 71.7 | 3.69× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,650.0 | 1,800.0 | 3.69× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,049,941.7 | 284,175.7 | 3.69× faster |
| mod | 3 elements | 512.4 | 138.7 | 3.70× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 512,696.0 | 138,733.0 | 3.70× faster |
| bitwise and | 1,024 elements | 1,186.0 | 320.9 | 3.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,469.1 | 1,209.0 | 3.70× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,900.0 | 4,300.0 | 3.70× faster |
| ix | 3 elements | 2,411.3 | 651.9 | 3.70× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,550.0 | 1,500.0 | 3.70× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D vector addition | existing row, tuple as right operand | 703.4 | 190.1 | 3.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,587.5 | 1,239.5 | 3.70× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 751,520.0 | 203,000.0 | 3.70× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,185.0 | 590.0 | 3.70× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 1,386,500.0 | 374,020.0 | 3.71× faster |
| distance | 1,024 elements | 3,136.4 | 845.9 | 3.71× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 14,323.0 | 3,862.5 | 3.71× faster |
| vstack | 1,024 elements | 3,429.5 | 924.5 | 3.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,405.9 | 378.9 | 3.71× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 56,620.0 | 15,260.0 | 3.71× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,591.7 | 428.8 | 3.71× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,400.0 | 3.71× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 931.6 | 250.6 | 3.72× faster |
| invert | 1,024 elements | 1,168.5 | 314.1 | 3.72× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 159,452.2 | 42,853.3 | 3.72× faster |
| Output reuse: add | 8 × 3, float64 | 691.8 | 185.7 | 3.72× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 5,695.5 | 1,529.0 | 3.72× faster |
| Array protocol: reversed | 1,024 int64 elements | 34,055.0 | 9,137.7 | 3.73× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,482.0 | 397.7 | 3.73× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 3,816,840.0 | 1,023,660.0 | 3.73× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,576.6 | 422.7 | 3.73× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 9,928.1 | 2,661.4 | 3.73× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 1,787,260.0 | 479,080.0 | 3.73× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 1,055,109.5 | 282,774.0 | 3.73× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 1,128.5 | 302.3 | 3.73× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 6,157.2 | 1,649.5 | 3.73× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 1,118.8 | 299.6 | 3.73× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 5,619.3 | 1,503.5 | 3.74× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 5,752.6 | 1,536.8 | 3.74× faster |
| Array method: max | 3 elements | 781.4 | 208.7 | 3.74× faster |
| Output reuse: divide | 8 × 3, float64 | 721.2 | 192.5 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,999.9 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,000.0 | 3,999.9 | 3.75× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,500.0 | 399.9 | 3.75× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 941.3 | 250.7 | 3.75× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,543.3 | 411.0 | 3.75× faster |
| integer operator.positive | 3 elements, int64 | 480.6 | 127.8 | 3.76× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 3,882,660.0 | 1,032,640.0 | 3.76× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,813.0 | 482.0 | 3.76× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,800.0 | 4,200.0 | 3.76× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 736,320.0 | 195,700.0 | 3.76× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 936.9 | 249.0 | 3.76× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,319.5 | 2,210.2 | 3.76× faster |
| vstack | 3 elements | 2,627.5 | 698.0 | 3.76× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 3,789.0 | 1,006.0 | 3.77× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 932.6 | 247.3 | 3.77× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 989.1 | 262.1 | 3.77× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,350.4 | 357.8 | 3.77× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 720.7 | 190.5 | 3.78× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,472.7 | 389.1 | 3.79× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 988.5 | 260.9 | 3.79× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,391.0 | 1,158.6 | 3.79× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 9,235.1 | 2,435.1 | 3.79× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 10,014.0 | 2,640.4 | 3.79× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 1,742,980.0 | 459,400.0 | 3.79× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,800.0 | 3,900.0 | 3.79× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 3,818.0 | 1,006.0 | 3.80× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 1,237.5 | 326.0 | 3.80× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,300.1 | 3,500.0 | 3.80× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 55,120.0 | 14,500.0 | 3.80× faster |
| 3D vector negation | pre-existing rows | 447.7 | 117.8 | 3.80× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 10,496.0 | 2,761.1 | 3.80× faster |
| intp | scalar 1,024 | 332.8 | 87.5 | 3.80× faster |
| Column-major output: add | 128 × 256, float64, transposed | 16,462.8 | 4,327.8 | 3.80× faster |
| copysign | 1,024 elements | 2,872.5 | 754.3 | 3.81× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,044.5 | 274.2 | 3.81× faster |
| Output reuse: invert | 512 × 3, int64 | 1,386.7 | 364.0 | 3.81× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 4,900.0 | 1,286.0 | 3.81× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 9,140.4 | 2,396.5 | 3.81× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,578.9 | 1,199.2 | 3.82× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 550,960.0 | 144,260.0 | 3.82× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 3,836.0 | 1,004.0 | 3.82× faster |
| Array protocol: iter | 1,024 int64 elements | 34,456.0 | 9,017.0 | 3.82× faster |
| random.rand | 3 elements | 722.2 | 189.0 | 3.82× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,700.1 | 2,799.9 | 3.82× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 3,835.0 | 1,003.0 | 3.82× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,999.7 | 783.8 | 3.83× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,632.5 | 426.5 | 3.83× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 8,461.3 | 2,210.5 | 3.83× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 982.8 | 256.6 | 3.83× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,787.0 | 2,030.3 | 3.84× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,900.0 | 3,100.0 | 3.84× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,100.0 | 3,150.0 | 3.84× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 9,154.4 | 2,382.5 | 3.84× faster |
| outer | 1,024 elements | 19,302.3 | 5,022.5 | 3.84× faster |
| Output reuse: multiply | 8 × 3, float64 | 723.5 | 188.2 | 3.84× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 1,202.0 | 312.8 | 3.84× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,063.3 | 276.6 | 3.84× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 6,030.8 | 1,568.5 | 3.84× faster |
| 2D vector negation | pre-existing rows | 448.4 | 116.6 | 3.85× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,112.5 | 289.1 | 3.85× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,470,500.0 | 382,020.0 | 3.85× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 814,902.5 | 211,527.0 | 3.85× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,100.0 | 3,400.0 | 3.85× faster |
| 3D vector subtraction | existing row, tuple as right operand | 755.9 | 196.1 | 3.85× faster |
| 3D vector addition | existing row, tuple as right operand | 762.0 | 197.7 | 3.86× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 4,788,120.0 | 1,241,980.0 | 3.86× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 4,010.0 | 1,040.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 9,408.8 | 2,435.1 | 3.86× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 158,108.5 | 40,916.0 | 3.86× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,497.5 | 904.5 | 3.87× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 4,026.0 | 1,041.0 | 3.87× faster |
| rollaxis | 1 × 3 | 843.0 | 217.7 | 3.87× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 4,100.0 | 1,059.0 | 3.87× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 779,260.0 | 201,180.0 | 3.87× faster |
| 2D vector subtraction | existing row, tuple as right operand | 743.2 | 191.8 | 3.87× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,496.3 | 386.3 | 3.87× faster |
| Arguments: take clip | 8 × 3, float64 | 1,316.0 | 339.5 | 3.88× faster |
| 3D vector addition | indexed row, tuple as left operand | 970.1 | 250.1 | 3.88× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,157.2 | 2,875.8 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.1 | 1,700.0 | 3.88× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 2,013,340.0 | 518,420.0 | 3.88× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 1,773.2 | 456.0 | 3.89× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 72,805.5 | 18,721.5 | 3.89× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 7,000.1 | 1,800.0 | 3.89× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 7,000.1 | 1,800.0 | 3.89× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,993.0 | 1,541.0 | 3.89× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 27,736.3 | 7,128.4 | 3.89× faster |
| bitwise or | 1,024 elements | 1,251.7 | 321.7 | 3.89× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,900.0 | 2,800.0 | 3.89× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 8,486.0 | 2,179.8 | 3.89× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 27,247.6 | 6,992.7 | 3.90× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 3,749.0 | 962.0 | 3.90× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 3,968.0 | 1,018.0 | 3.90× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 59,657.0 | 15,300.7 | 3.90× faster |
| Arguments: full like dtype | 512 × 3, int64 | 2,145.0 | 550.0 | 3.90× faster |
| Output reuse: subtract | 8 × 3, float64 | 695.2 | 178.3 | 3.90× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,597.7 | 921.9 | 3.90× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,414,840.0 | 362,400.0 | 3.90× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 3,770.7 | 965.6 | 3.90× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 4,037.0 | 1,033.0 | 3.91× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 689,080.0 | 176,220.0 | 3.91× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,300.0 | 3,400.0 | 3.91× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 71,866.0 | 18,364.5 | 3.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,577.3 | 1,424.6 | 3.91× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,873.5 | 2,774.8 | 3.92× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 3,682.8 | 939.5 | 3.92× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,494,720.0 | 380,580.0 | 3.93× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,750.0 | 700.0 | 3.93× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 28,006.0 | 7,123.5 | 3.93× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 69,390.0 | 17,649.2 | 3.93× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,956.0 | 2,023.2 | 3.93× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 10,707.3 | 2,721.3 | 3.93× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,264.1 | 321.1 | 3.94× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 9,698.2 | 2,463.2 | 3.94× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 1,600.0 | 3.94× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,565.0 | 397.0 | 3.94× faster |
| int64 | scalar 3 | 341.0 | 86.5 | 3.94× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 3,545.0 | 899.0 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,500.0 | 1,900.0 | 3.95× faster |
| rollaxis | 16 × 64 | 862.5 | 218.5 | 3.95× faster |
| int64 | scalar 1,024 | 341.5 | 86.5 | 3.95× faster |
| array equal | 1,024 elements | 2,570.3 | 651.0 | 3.95× faster |
| arange | 1,024 elements | 986.8 | 249.6 | 3.95× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,404.7 | 354.7 | 3.96× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 9,964.9 | 2,515.8 | 3.96× faster |
| diag | 32 elements | 2,027.8 | 511.7 | 3.96× faster |
| eye | 2 × 2 | 1,595.0 | 402.5 | 3.96× faster |
| Array method: all | 1,024 elements | 2,789.4 | 703.7 | 3.96× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 59,822.5 | 15,091.0 | 3.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 11,100.0 | 2,800.0 | 3.96× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 3,614.5 | 911.5 | 3.97× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 5,098.5 | 1,284.6 | 3.97× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,500.0 | 3,400.0 | 3.97× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 3,995.0 | 1,006.0 | 3.97× faster |
| bitwise xor | 1,024 elements | 1,270.0 | 319.6 | 3.97× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 943,612.8 | 237,417.8 | 3.97× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,884.5 | 1,480.0 | 3.98× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 1,366.2 | 343.5 | 3.98× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,302.7 | 1,584.0 | 3.98× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 4,198.0 | 1,055.0 | 3.98× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 770.5 | 193.5 | 3.98× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 970.7 | 243.8 | 3.98× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,431.3 | 359.4 | 3.98× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,431.6 | 359.4 | 3.98× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 628.9 | 157.8 | 3.99× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 179,460.0 | 44,980.0 | 3.99× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 629.7 | 157.8 | 3.99× faster |
| eye | 32 × 32 | 2,126.0 | 532.2 | 3.99× faster |
| Output reuse: add | 32,768 elements, packed float64 | 12,070.2 | 3,021.7 | 3.99× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,282.8 | 321.1 | 4.00× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,559.2 | 1,890.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,199.9 | 800.0 | 4.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,200.0 | 3,300.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,200.1 | 1,800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,600.0 | 2,900.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 699.9 | 4.00× faster |
| integer operator.add | 1,024 elements, int64 | 1,352.6 | 338.1 | 4.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 449.9 | 4.00× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,304.3 | 2,073.5 | 4.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 617.2 | 153.9 | 4.01× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 544.5 | 135.8 | 4.01× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 164,468.0 | 40,925.5 | 4.02× faster |
| integer operator.add | 3 elements, int64 | 496.9 | 123.6 | 4.02× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 698,400.0 | 173,720.0 | 4.02× faster |
| Arguments: full dtype | 8 × 3, int64 | 1,266.5 | 315.0 | 4.02× faster |
| Array protocol: contains | 1,024 int64 elements | 2,432.7 | 605.0 | 4.02× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,729.3 | 927.3 | 4.02× faster |
| variable-count repeat | 512 elements, float64, reversed | 18,100.0 | 4,500.0 | 4.02× faster |
| variable-count repeat | 512 elements, int64, reversed | 18,100.0 | 4,500.0 | 4.02× faster |
| prod | 1,024 elements | 3,028.0 | 752.5 | 4.02× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 10,744.0 | 2,668.2 | 4.03× faster |
| array equal | 3 elements | 1,792.2 | 445.0 | 4.03× faster |
| isposinf | 1,024 elements | 3,263.3 | 809.8 | 4.03× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,509.4 | 622.7 | 4.03× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,500.0 | 3,100.0 | 4.03× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 86,117.5 | 21,311.7 | 4.04× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,982.5 | 490.3 | 4.04× faster |
| Output reuse: positive | 512 × 3, float64 | 1,079.0 | 266.8 | 4.04× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 9,815.0 | 2,425.8 | 4.05× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 892.3 | 220.5 | 4.05× faster |
| clip | 16 × 16, int64, broadcast array bounds | 3,578.5 | 884.3 | 4.05× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,580.0 | 390.0 | 4.05× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 4,288.0 | 1,058.0 | 4.05× faster |
| allclose | 1,024 elements | 26,329.7 | 6,493.7 | 4.05× faster |
| integer operator.invert | 1,024 elements, int64 | 1,213.8 | 299.2 | 4.06× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 733.1 | 180.7 | 4.06× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 4,814,880.0 | 1,186,740.0 | 4.06× faster |
| integer operator.greater | 3 elements, int64 | 506.5 | 124.8 | 4.06× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,900.1 | 1,700.0 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.1 | 1,700.0 | 4.06× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 15,710.0 | 3,870.0 | 4.06× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 913,109.2 | 224,922.8 | 4.06× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 35,937 elements | 137,080.0 | 33,740.0 | 4.06× faster |
| squared length | 128 values, stepped bool | 335.2 | 82.5 | 4.06× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 5,597.8 | 1,377.5 | 4.06× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,500.0 | 4.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,713.3 | 1,158.2 | 4.07× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,138.7 | 279.7 | 4.07× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,322.7 | 324.6 | 4.07× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,369.1 | 335.9 | 4.08× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 5,553.8 | 1,361.5 | 4.08× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,406.6 | 589.1 | 4.09× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,444.3 | 2,801.0 | 4.09× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 291,240.0 | 71,280.0 | 4.09× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,330.5 | 325.0 | 4.09× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 39,973.0 | 9,752.0 | 4.10× faster |
| diag | 3 elements | 1,672.7 | 408.0 | 4.10× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 792,210.7 | 193,172.8 | 4.10× faster |
| flatnonzero | 3 elements | 1,342.3 | 327.2 | 4.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,900.0 | 2,900.0 | 4.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,900.1 | 2,900.0 | 4.10× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 512,988.5 | 124,900.0 | 4.11× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,200.0 | 3,700.0 | 4.11× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,400.1 | 1,800.0 | 4.11× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 39,349.0 | 9,569.0 | 4.11× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,447.2 | 2,052.7 | 4.12× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 5,661.0 | 1,375.5 | 4.12× faster |
| amin | 1,024 elements | 1,804.7 | 438.2 | 4.12× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,530.0 | 1,100.0 | 4.12× faster |
| variable-count repeat | 512 elements, int64, contiguous | 17,300.0 | 4,200.0 | 4.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,591.4 | 1,356.2 | 4.12× faster |
| operator.left shift | 3 elements | 529.3 | 128.4 | 4.12× faster |
| operator.xor | 3 elements | 530.4 | 128.6 | 4.13× faster |
| Array protocol: iter | 3 int64 elements | 646.0 | 156.5 | 4.13× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 689,980.0 | 167,120.0 | 4.13× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 629,607.0 | 152,445.7 | 4.13× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,617,680.0 | 391,680.0 | 4.13× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 878.7 | 212.8 | 4.13× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 18,882.5 | 4,570.5 | 4.13× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,243.4 | 300.8 | 4.13× faster |
| intp | scalar 3 | 361.7 | 87.5 | 4.13× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 17,906.8 | 4,328.2 | 4.14× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,417.4 | 342.5 | 4.14× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 864.7 | 209.0 | 4.14× faster |
| Output reuse: maximum | 8 × 3, float64 | 751.3 | 181.5 | 4.14× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,317.2 | 318.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,039.5 | 2,662.2 | 4.15× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,946.2 | 2,880.5 | 4.15× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,102.0 | 265.6 | 4.15× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,394.1 | 335.9 | 4.15× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 696.3 | 167.5 | 4.16× faster |
| Arguments: searchsorted right | 8 elements | 1,229.8 | 295.7 | 4.16× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,828.5 | 920.7 | 4.16× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 14,149.0 | 3,400.0 | 4.16× faster |
| Arguments: unravel index order | 512 coordinates, F order | 15,490.0 | 3,720.0 | 4.16× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,291.8 | 310.2 | 4.16× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,857.7 | 2,123.0 | 4.17× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 371.9 | 89.1 | 4.18× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 636,197.0 | 152,248.5 | 4.18× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,290.6 | 308.6 | 4.18× faster |
| positive | 1,024 elements | 952.2 | 227.5 | 4.18× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,600.0 | 5,399.9 | 4.19× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,660.3 | 1,590.7 | 4.19× faster |
| operator.right shift | 3 elements | 527.9 | 126.1 | 4.19× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,350.0 | 800.0 | 4.19× faster |
| trace | 32 × 32 | 1,500.3 | 358.3 | 4.19× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 542,417.0 | 129,481.8 | 4.19× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 35,937 elements | 140,260.0 | 33,480.0 | 4.19× faster |
| divmod | 3 elements | 1,343.0 | 320.5 | 4.19× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 89,307.7 | 21,309.0 | 4.19× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 9,595.8 | 2,289.2 | 4.19× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 1,768.3 | 421.8 | 4.19× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,690.0 | 880.0 | 4.19× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 189,700.0 | 45,200.0 | 4.20× faster |
| Array method: any | 3 elements | 1,510.5 | 359.8 | 4.20× faster |
| Arguments: full like shape | 512 × 3, float64 | 2,100.0 | 500.0 | 4.20× faster |
| sort | 3 elements, non-monotonic | 1,294.7 | 308.0 | 4.20× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 742.5 | 176.5 | 4.21× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 538,389.0 | 127,887.0 | 4.21× faster |
| 3D vector unary plus | pre-existing rows | 434.3 | 103.1 | 4.21× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 617,448.7 | 146,453.3 | 4.22× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,976,540.0 | 1,416,100.0 | 4.22× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,600.1 | 1,800.0 | 4.22× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 2,070.0 | 490.0 | 4.22× faster |
| Arguments: identity dtype | 8 × 8, int64 | 2,025.3 | 479.0 | 4.23× faster |
| degrees | 1,024 elements | 2,339.2 | 553.2 | 4.23× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 1,300.0 | 4.23× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,500.0 | 1,300.0 | 4.23× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,400.0 | 3,400.0 | 4.24× faster |
| Output reuse: equal | 8 × 3, float64 | 737.0 | 174.0 | 4.24× faster |
| array equiv | 1,024 elements | 3,344.7 | 788.5 | 4.24× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,434.2 | 1,987.5 | 4.24× faster |
| logical and: int64 / int scalar | 10,000 elements | 18,429.0 | 4,338.0 | 4.25× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,972.2 | 699.5 | 4.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,099.9 | 1,200.0 | 4.25× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,450.0 | 3,400.0 | 4.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| in-place bitwise xor | 1,024 elements | 1,700.0 | 400.0 | 4.25× faster |
| in-place left shift | 1,024 elements | 1,700.0 | 400.0 | 4.25× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,305.8 | 1,953.3 | 4.25× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,700.0 | 870.0 | 4.25× faster |
| rad2deg | 1,024 elements | 2,350.4 | 552.2 | 4.26× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,197.3 | 281.3 | 4.26× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,519.1 | 1,296.5 | 4.26× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,112.9 | 261.3 | 4.26× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 4,778.9 | 1,121.1 | 4.26× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 379.7 | 89.1 | 4.26× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,100.0 | 1,900.0 | 4.26× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 24,300.1 | 5,699.9 | 4.26× faster |
| cross | 1,024 × 3 | 30,705.0 | 7,201.1 | 4.26× faster |
| Output reuse: minimum | 8 × 3, float64 | 773.3 | 181.0 | 4.27× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,915.0 | 1,618.2 | 4.27× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 605,720.0 | 141,680.0 | 4.28× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,700.1 | 1,800.0 | 4.28× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 477,389.8 | 111,566.5 | 4.28× faster |
| Arguments: ones like shape | 512 × 3, float64 | 2,055.0 | 480.0 | 4.28× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 338,967.5 | 79,109.0 | 4.28× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| integer operator.multiply | 3 elements, int64 | 531.0 | 123.9 | 4.29× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 467,292.7 | 108,857.3 | 4.29× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 86,379.5 | 20,112.0 | 4.29× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 476,776.0 | 110,983.7 | 4.30× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 382.8 | 89.1 | 4.30× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 785,371.7 | 182,701.3 | 4.30× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,300.0 | 1,000.0 | 4.30× faster |
| Output reuse: copysign | 8 × 3, float64 | 779.5 | 181.2 | 4.30× faster |
| clip | 1,024 elements | 3,086.3 | 717.4 | 4.30× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,512.3 | 351.5 | 4.30× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,702.0 | 1,557.8 | 4.30× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,400.0 | 5,200.0 | 4.31× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,203.5 | 279.3 | 4.31× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,070.0 | 480.0 | 4.31× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,900.1 | 1,600.0 | 4.31× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,220.5 | 2,136.5 | 4.32× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,568.0 | 1,289.5 | 4.32× faster |
| integer operator.less | 3 elements, int64 | 533.9 | 123.6 | 4.32× faster |
| integer operator.bitwise and | 3 elements, int64 | 532.3 | 123.2 | 4.32× faster |
| integer operator.not equal | 3 elements, int64 | 541.6 | 125.3 | 4.32× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 615,697.7 | 142,382.5 | 4.32× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,902,520.0 | 1,363,340.0 | 4.33× faster |
| diff | 1,024 elements | 3,450.8 | 797.0 | 4.33× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 3,914.0 | 903.5 | 4.33× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 24,700.0 | 5,699.9 | 4.33× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,345.3 | 1,002.3 | 4.34× faster |
| ravel multi index | 3 elements | 1,222.0 | 281.7 | 4.34× faster |
| logical and: int64 / int scalar first | 10,000 elements | 19,220.7 | 4,431.2 | 4.34× faster |
| integer operator.bitwise or | 3 elements, int64 | 555.1 | 127.9 | 4.34× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,311.7 | 301.9 | 4.34× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 1,150.0 | 4.35× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 451,251.3 | 103,652.5 | 4.35× faster |
| Arguments: fromiter count | 512 Python integers | 10,035.0 | 2,305.0 | 4.35× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 813,305.3 | 186,775.3 | 4.35× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 33,203.0 | 7,623.5 | 4.36× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,900.0 | 1,125.0 | 4.36× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| Output reuse: not equal | 8 × 3, float64 | 759.2 | 174.2 | 4.36× faster |
| integer divide | 3 elements, int64 | 1,142.0 | 262.1 | 4.36× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,310.0 | 530.0 | 4.36× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,225.5 | 1,887.3 | 4.36× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,431.6 | 557.8 | 4.36× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 4,527.0 | 1,038.0 | 4.36× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,400.0 | 3,300.0 | 4.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,199.9 | 1,650.0 | 4.36× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 507,800.0 | 116,360.0 | 4.36× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,696.2 | 388.5 | 4.37× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 386,942.3 | 88,621.2 | 4.37× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,112.1 | 254.7 | 4.37× faster |
| arange: float dtype | 576 elements | 905.0 | 207.2 | 4.37× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,878,780.0 | 658,400.0 | 4.37× faster |
| Arguments: index tuple | 8 × 3, float64 | 2,038.3 | 466.0 | 4.37× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,698.2 | 388.3 | 4.37× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,450.1 | 3,300.0 | 4.38× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 4,394.5 | 1,003.0 | 4.38× faster |
| integer true divide | 3 elements, int64 | 1,153.4 | 263.2 | 4.38× faster |
| interp | 3 elements | 1,094.0 | 249.5 | 4.38× faster |
| Output reuse: less equal | 8 × 3, float64 | 746.8 | 170.2 | 4.39× faster |
| integer operator.greater equal | 3 elements, int64 | 537.0 | 122.4 | 4.39× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 6,410.0 | 1,460.0 | 4.39× faster |
| Output reuse: greater | 8 × 3, float64 | 742.0 | 169.0 | 4.39× faster |
| Output reuse: less | 8 × 3, float64 | 747.5 | 170.2 | 4.39× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 6,040.2 | 1,373.8 | 4.40× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 652,139.5 | 148,300.5 | 4.40× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 771.2 | 175.3 | 4.40× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,913.2 | 889.8 | 4.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,400.0 | 1,000.0 | 4.40× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 378.1 | 85.9 | 4.40× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,900.0 | 5,200.0 | 4.40× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 737,160.5 | 167,364.5 | 4.40× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,698.0 | 385.5 | 4.40× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 29,930.0 | 6,795.0 | 4.40× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 384,776.2 | 87,310.0 | 4.41× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 653,245.2 | 148,166.2 | 4.41× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,584.0 | 359.3 | 4.41× faster |
| copy | 1,024 elements | 1,026.5 | 232.8 | 4.41× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,266.0 | 739.5 | 4.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 1,200.0 | 4.42× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,860.0 | 1,100.0 | 4.42× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,905,060.0 | 657,080.0 | 4.42× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 10,206.7 | 2,308.5 | 4.42× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,165.8 | 2,523.5 | 4.42× faster |
| integer operator.less equal | 3 elements, int64 | 548.5 | 123.9 | 4.43× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,200.0 | 271.1 | 4.43× faster |
| interp.unordered | 3 elements | 1,031.5 | 233.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,790.0 | 630.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 59,938.0 | 13,523.0 | 4.43× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,352.7 | 5,268.0 | 4.43× faster |
| integer positive | 1,024 elements, int64 | 1,007.6 | 227.3 | 4.43× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 367.2 | 82.8 | 4.43× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 311,876.5 | 70,279.8 | 4.44× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,100.1 | 5,199.9 | 4.44× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 375.0 | 84.4 | 4.44× faster |
| integer operator.equal | 3 elements, int64 | 552.0 | 124.2 | 4.45× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,414.0 | 1,892.0 | 4.45× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,391.8 | 312.9 | 4.45× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,210.9 | 271.9 | 4.45× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,301.6 | 292.2 | 4.45× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 1,219.5 | 273.5 | 4.46× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 650.0 | 4.46× faster |
| Output reuse: greater equal | 8 × 3, float64 | 755.2 | 169.3 | 4.46× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,930.0 | 880.0 | 4.47× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 12,259.5 | 2,743.7 | 4.47× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,250.0 | 5,200.0 | 4.47× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,320.5 | 295.2 | 4.47× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 5,030.5 | 1,124.6 | 4.47× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,875.0 | 1,984.0 | 4.47× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 4,768.4 | 1,064.9 | 4.48× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 11,020.2 | 2,461.0 | 4.48× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,315.6 | 293.8 | 4.48× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,300.1 | 5,200.0 | 4.48× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,678.8 | 374.2 | 4.49× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 180,335.0 | 40,157.5 | 4.49× faster |
| Arguments: reshape copy | 8 × 3, float64 | 2,010.0 | 447.5 | 4.49× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 497,369.2 | 110,565.2 | 4.50× faster |
| in-place bitwise and | 1,024 elements | 1,799.9 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,950.0 | 1,100.0 | 4.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,750.0 | 1,500.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,700.0 | 600.0 | 4.50× faster |
| in-place bitwise or | 1,024 elements | 1,800.0 | 400.0 | 4.50× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,770.0 | 1,060.0 | 4.50× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 316,092.2 | 70,233.0 | 4.50× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,860.3 | 1,524.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,880.5 | 639.8 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,231.3 | 273.4 | 4.50× faster |
| broadcast arrays | 3 elements | 1,859.7 | 413.0 | 4.50× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 14,046.5 | 3,118.3 | 4.50× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 484,060.0 | 107,380.0 | 4.51× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,819.7 | 625.5 | 4.51× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 825.7 | 183.0 | 4.51× faster |
| integer operator.subtract | 3 elements, int64 | 554.6 | 122.7 | 4.52× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 6,071.9 | 1,343.0 | 4.52× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 775.8 | 171.5 | 4.52× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 311,035.5 | 68,668.8 | 4.53× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.1 | 1,500.0 | 4.53× faster |
| array equiv | 3 elements | 2,623.2 | 578.5 | 4.53× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,455.0 | 320.4 | 4.54× faster |
| Arguments: full like dtype | 8 × 3, int64 | 1,671.8 | 368.0 | 4.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 10,000.1 | 2,200.0 | 4.55× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 12,347.3 | 2,714.5 | 4.55× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 705,262.2 | 154,700.5 | 4.56× faster |
| 2D vector addition | existing row, tuple as left operand | 770.2 | 168.6 | 4.57× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 497,764.3 | 108,984.3 | 4.57× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,241.8 | 271.9 | 4.57× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,101.5 | 1,992.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,255.5 | 2,024.2 | 4.57× faster |
| linalg.det | 32 × 32 | 13,178.5 | 2,880.8 | 4.57× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,222.7 | 267.2 | 4.58× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 14,111.8 | 3,083.0 | 4.58× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,223.4 | 267.2 | 4.58× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 7,018.7 | 1,532.8 | 4.58× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,957.0 | 645.7 | 4.58× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 397,992.0 | 86,875.7 | 4.58× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 892,739.0 | 194,584.7 | 4.59× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,500.1 | 4,900.0 | 4.59× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 59,705.5 | 12,997.5 | 4.59× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 766,340.0 | 166,800.0 | 4.59× faster |
| determinant | 32 × 32 | 13,561.0 | 2,947.5 | 4.60× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,285.3 | 1,800.5 | 4.60× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,219.5 | 264.8 | 4.60× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,690.3 | 367.0 | 4.61× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,500.0 | 5,100.0 | 4.61× faster |
| trace | 1 × 3 | 1,505.2 | 326.0 | 4.62× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,227.3 | 265.6 | 4.62× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,399.9 | 1,600.0 | 4.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,699.9 | 4,900.0 | 4.63× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 4,715.0 | 1,017.0 | 4.64× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 14,157.5 | 3,052.7 | 4.64× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,264.8 | 272.7 | 4.64× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 10,059.5 | 2,167.5 | 4.64× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 399,812.7 | 86,122.8 | 4.64× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,989.0 | 1,720.2 | 4.64× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 5,544.0 | 1,193.5 | 4.65× faster |
| isclose | 1,024 elements | 23,564.0 | 5,070.0 | 4.65× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,344,516.0 | 288,893.8 | 4.65× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 24,954.7 | 5,361.3 | 4.65× faster |
| 3D vector subtraction | existing row, tuple as left operand | 814.3 | 174.9 | 4.66× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 7,024.6 | 1,506.6 | 4.66× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,850.0 | 4,900.0 | 4.66× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,400.1 | 1,800.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 23,319.1 | 4,993.0 | 4.67× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,189.0 | 2,394.5 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,234.4 | 264.1 | 4.67× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,875.0 | 615.0 | 4.67× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 872,240.0 | 186,440.0 | 4.68× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 22,672.7 | 4,842.2 | 4.68× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,656.5 | 567.0 | 4.69× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,500.1 | 1,600.0 | 4.69× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 14,102.2 | 3,006.8 | 4.69× faster |
| nonzero | 1,024 elements | 5,211.0 | 1,110.5 | 4.69× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 495,154.0 | 105,383.0 | 4.70× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,910.0 | 1,470.0 | 4.70× faster |
| Arguments: index memoryview | 512 × 3, float64 | 9,120.0 | 1,940.0 | 4.70× faster |
| broadcast arrays | 1,024 elements | 1,883.0 | 400.5 | 4.70× faster |
| all | 1,024 elements | 3,672.5 | 781.1 | 4.70× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,451.5 | 1,797.0 | 4.70× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 24,357.0 | 5,176.3 | 4.71× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 685,960.0 | 145,760.0 | 4.71× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 8,113.5 | 1,722.7 | 4.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,303.1 | 276.6 | 4.71× faster |
| full like | 3 elements | 1,351.5 | 286.7 | 4.71× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 31,386.0 | 6,657.5 | 4.71× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,532.7 | 1,172.8 | 4.72× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 10,130.5 | 2,145.0 | 4.72× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,181.5 | 2,367.5 | 4.72× faster |
| Output reuse: round | 512 × 3, float64 | 1,936.8 | 410.0 | 4.72× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 6,666.0 | 1,411.0 | 4.72× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,308.6 | 276.6 | 4.73× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,655.5 | 4,787.5 | 4.73× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,911.8 | 2,305.8 | 4.73× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 94,796.0 | 20,030.5 | 4.73× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,351.7 | 707.7 | 4.74× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,900.0 | 2,299.9 | 4.74× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,174.8 | 2,356.5 | 4.74× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 32,162.5 | 6,773.5 | 4.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,699.9 | 1,200.0 | 4.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,850.0 | 600.0 | 4.75× faster |
| operator.xor | 1,024 elements | 1,440.5 | 303.3 | 4.75× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 11,645.0 | 2,450.0 | 4.75× faster |
| 3D vector addition | existing row, tuple as left operand | 817.9 | 171.9 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,200.0 | 1,300.0 | 4.77× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 524,283.7 | 109,922.7 | 4.77× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,230.1 | 885.9 | 4.77× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 3,973.0 | 831.0 | 4.78× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 8,912.0 | 1,864.0 | 4.78× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,700.0 | 1,400.0 | 4.79× faster |
| coplanar: integer points | 10,000 elements | 132,518.3 | 27,668.2 | 4.79× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,405.9 | 1,128.1 | 4.79× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 8,614.0 | 1,795.5 | 4.80× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,799.9 | 1,000.0 | 4.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,000.0 | 4.80× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,200.1 | 1,500.0 | 4.80× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 800,657.5 | 166,716.5 | 4.80× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 26,699.6 | 5,553.5 | 4.81× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,298.3 | 1,725.5 | 4.81× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 24,154.7 | 5,019.9 | 4.81× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 10,976.5 | 2,280.3 | 4.81× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 21,885.9 | 4,545.7 | 4.81× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,752,800.0 | 1,192,200.0 | 4.83× faster |
| vecdot | 3 elements | 899.0 | 186.2 | 4.83× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 3,936.0 | 815.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,799.9 | 1,200.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 17,971.5 | 3,715.2 | 4.84× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 806,041.8 | 166,612.3 | 4.84× faster |
| Arguments: ones dtype | 512 × 3, int64 | 1,790.0 | 370.0 | 4.84× faster |
| 2D vector subtraction | existing row, tuple as left operand | 828.7 | 171.1 | 4.84× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,299.9 | 4,600.0 | 4.85× faster |
| identity | 32 × 32 | 2,778.3 | 572.7 | 4.85× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 16,544.5 | 3,410.0 | 4.85× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 8,246.2 | 1,698.0 | 4.86× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,773.0 | 1,806.3 | 4.86× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,799.9 | 1,400.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,800.1 | 1,400.0 | 4.86× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 23,874.6 | 4,914.1 | 4.86× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,350.1 | 4,600.0 | 4.86× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 809,523.5 | 166,533.0 | 4.86× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 6,368.5 | 1,309.5 | 4.86× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 26,343.3 | 5,416.6 | 4.86× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 3,871.0 | 795.0 | 4.87× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 170,175.5 | 34,936.0 | 4.87× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 3,490.0 | 716.2 | 4.87× faster |
| where | 3 elements | 1,032.1 | 211.8 | 4.87× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 149,432.0 | 30,650.2 | 4.88× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,112.9 | 843.4 | 4.88× faster |
| matmul | 3 elements | 980.8 | 200.7 | 4.89× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 3,859.0 | 789.0 | 4.89× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 70,748.3 | 14,463.8 | 4.89× faster |
| identity | 2 × 2 | 2,181.5 | 445.8 | 4.89× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,649.2 | 1,153.1 | 4.90× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 25,000.1 | 5,100.0 | 4.90× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,050.0 | 4,700.0 | 4.90× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 332,820.0 | 67,780.0 | 4.91× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 157,563.2 | 32,081.5 | 4.91× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 19,726.0 | 4,014.0 | 4.91× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,960.3 | 1,616.8 | 4.92× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,494.9 | 1,318.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.1 | 1,400.0 | 4.93× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 524,522.3 | 106,310.8 | 4.93× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,110.0 | 630.0 | 4.94× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 3,917.0 | 792.0 | 4.95× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,358.3 | 1,690.0 | 4.95× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 24,289.5 | 4,905.9 | 4.95× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 11,690.5 | 2,361.0 | 4.95× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,400.0 | 2,100.0 | 4.95× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 157,873.3 | 31,874.0 | 4.95× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 342,200.0 | 69,080.0 | 4.95× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 14,145.3 | 2,854.5 | 4.96× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,823.4 | 569.5 | 4.96× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,897.5 | 584.0 | 4.96× faster |
| fromiter | 1,024 elements | 18,196.3 | 3,667.0 | 4.96× faster |
| integer operator.positive | 1,024 elements, int64 | 1,070.4 | 215.7 | 4.96× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 2,153,500.0 | 433,880.0 | 4.96× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 12,408.0 | 2,499.2 | 4.96× faster |
| stack | 1,024 elements | 3,684.0 | 741.7 | 4.97× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 3,914.0 | 788.0 | 4.97× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 3,929.0 | 789.0 | 4.98× faster |
| Output reuse: mean | 512 × 3, float64 | 11,550.0 | 2,319.0 | 4.98× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 7,252.5 | 1,456.0 | 4.98× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 158,665.8 | 31,845.8 | 4.98× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 4,188.0 | 840.0 | 4.99× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 8,780.2 | 1,758.0 | 4.99× faster |
| full like | 1,024 elements | 1,723.5 | 345.0 | 5.00× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 648,360.0 | 129,780.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 2,000.0 | 400.0 | 5.00× faster |
| unique: return index | 512 elements | 17,430.0 | 3,485.0 | 5.00× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 156,901.0 | 31,341.0 | 5.01× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 4,011.0 | 801.0 | 5.01× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 4,222.0 | 843.0 | 5.01× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 89,232.0 | 17,798.0 | 5.01× faster |
| moveaxis | 16 × 64 | 2,793.3 | 556.7 | 5.02× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 45,125.0 | 8,987.5 | 5.02× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 4,248.0 | 846.0 | 5.02× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 3,781.0 | 752.5 | 5.02× faster |
| Output reuse: hypot | 8 × 3, float64 | 858.3 | 170.7 | 5.03× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 149,455.3 | 29,707.2 | 5.03× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 1,120,820.0 | 222,700.0 | 5.03× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,825.0 | 1,945.0 | 5.05× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 554,087.0 | 109,611.7 | 5.05× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 5,903.0 | 1,166.3 | 5.06× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 47,137.5 | 9,287.5 | 5.08× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 45,237.5 | 8,912.5 | 5.08× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.1 | 1,300.0 | 5.08× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 616,493.8 | 121,268.5 | 5.08× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 1,107.0 | 217.8 | 5.08× faster |
| around | 1,024 elements | 1,761.8 | 346.5 | 5.08× faster |
| moveaxis | 1 × 3 | 2,814.7 | 553.2 | 5.09× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 550.0 | 5.09× faster |
| meshgrid | two 32-element vectors | 14,144.0 | 2,774.2 | 5.10× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,550.0 | 500.0 | 5.10× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 8,377.5 | 1,642.5 | 5.10× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 24,919.1 | 4,883.2 | 5.10× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 89,992.2 | 17,633.0 | 5.10× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 4,283.0 | 839.0 | 5.10× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 701,543.3 | 137,413.8 | 5.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,599.9 | 900.0 | 5.11× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 4,094.0 | 800.0 | 5.12× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,073.3 | 1,577.3 | 5.12× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 4,066.0 | 794.0 | 5.12× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 405,720.2 | 79,209.5 | 5.12× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 43,862.5 | 8,562.5 | 5.12× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 800.0 | 5.12× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 4,098.0 | 799.0 | 5.13× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,327.5 | 1,622.2 | 5.13× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 553,254.7 | 107,689.0 | 5.14× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,691.0 | 1,690.5 | 5.14× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 7,279.0 | 1,415.5 | 5.14× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 3,336.0 | 648.0 | 5.15× faster |
| hstack | 1,024 elements | 2,724.2 | 529.2 | 5.15× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 3,911.0 | 759.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,700.1 | 1,300.0 | 5.15× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 614,538.0 | 119,163.7 | 5.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,018.8 | 391.0 | 5.16× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,189.7 | 1,197.0 | 5.17× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 11,275.0 | 2,180.0 | 5.17× faster |
| round | 1,024 elements | 1,745.1 | 337.3 | 5.17× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,191.8 | 1,582.5 | 5.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,700.0 | 1,100.0 | 5.18× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 883.7 | 170.5 | 5.18× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,444.7 | 1,628.5 | 5.19× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 829,382.8 | 159,802.7 | 5.19× faster |
| searchsorted | 3 elements | 1,168.2 | 225.0 | 5.19× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,217.6 | 234.4 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 75,381.0 | 14,494.0 | 5.20× faster |
| repeat | 3 elements | 1,136.7 | 218.5 | 5.20× faster |
| full | 1,024 elements | 1,341.3 | 257.5 | 5.21× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 7,111.0 | 1,363.5 | 5.22× faster |
| Output reuse: right shift | 8 × 3, int64 | 872.2 | 167.0 | 5.22× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 24,883.6 | 4,763.7 | 5.22× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,500.0 | 2,200.0 | 5.23× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 12,995,880.0 | 2,485,280.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,800.1 | 1,300.0 | 5.23× faster |
| Array protocol: repr | 1,024 int64 elements | 36,484.5 | 6,968.8 | 5.24× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 24,416.0 | 4,662.1 | 5.24× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 857.7 | 163.8 | 5.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,262.0 | 1,195.3 | 5.24× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 7,563.0 | 1,443.5 | 5.24× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 3,569.0 | 681.0 | 5.24× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 69,476.0 | 13,249.5 | 5.24× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 22,576.4 | 4,302.1 | 5.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,150.0 | 600.0 | 5.25× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 496,671.3 | 94,414.0 | 5.26× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 24,600.8 | 4,673.0 | 5.26× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 3,596.0 | 683.0 | 5.27× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,850.0 | 1,300.0 | 5.27× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,764.8 | 1,662.3 | 5.27× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 892.0 | 169.0 | 5.28× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 4,114.0 | 779.0 | 5.28× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 3,293.0 | 623.5 | 5.28× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 14,125.0 | 2,670.0 | 5.29× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,119.0 | 1,534.3 | 5.29× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,952.8 | 1,502.7 | 5.29× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 12,814.3 | 2,419.0 | 5.30× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 14,312.8 | 2,700.8 | 5.30× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,650.0 | 500.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,650.0 | 500.0 | 5.30× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 499,666.2 | 94,264.7 | 5.30× faster |
| right shift | 1,024 elements | 2,158.1 | 406.9 | 5.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,899.9 | 1,300.0 | 5.31× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 12,548.0 | 2,360.7 | 5.32× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 24,732.0 | 4,652.7 | 5.32× faster |
| searchsorted | 1,024 elements | 17,602.5 | 3,308.8 | 5.32× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 3,645.0 | 685.0 | 5.32× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 183,774.0 | 34,527.5 | 5.32× faster |
| hypot | 1,024 elements | 5,729.7 | 1,074.9 | 5.33× faster |
| fabs | 1,024 elements | 3,025.5 | 567.5 | 5.33× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 23,195.0 | 4,350.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,294.2 | 1,554.5 | 5.34× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 91,950.7 | 17,220.3 | 5.34× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 28,036.7 | 5,247.3 | 5.34× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 7,893.5 | 1,476.5 | 5.35× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,633.5 | 1,612.0 | 5.36× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,900.0 | 1,100.0 | 5.36× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 24,118.8 | 4,490.7 | 5.37× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 6,441,740.0 | 1,197,840.0 | 5.38× faster |
| integer operator.matmul | 3 elements, int64 | 1,021.1 | 189.8 | 5.38× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,740.0 | 2,180.0 | 5.39× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 96,569.0 | 17,890.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| Arguments: index range | 8 × 3, float64 | 2,743.5 | 508.0 | 5.40× faster |
| Arguments: ones dtype | 8 × 3, int64 | 1,295.5 | 239.5 | 5.41× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,612.5 | 1,220.7 | 5.42× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 22,248.4 | 4,105.7 | 5.42× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,583.2 | 1,214.5 | 5.42× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 7,931.0 | 1,462.0 | 5.42× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,206.5 | 1,144.0 | 5.43× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,784.8 | 328.9 | 5.43× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 2,205.5 | 405.5 | 5.44× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 3,423.0 | 629.0 | 5.44× faster |
| Output reuse: nanmin | 512 × 3, float64 | 22,836.2 | 4,192.7 | 5.45× faster |
| Arguments: unique equal nan | 512 elements | 16,565.0 | 3,040.0 | 5.45× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,750.5 | 1,604.5 | 5.45× faster |
| flatnonzero | 1,024 elements | 6,529.3 | 1,197.0 | 5.45× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 3,672.0 | 673.0 | 5.46× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 65,474.5 | 11,949.7 | 5.48× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,793.8 | 327.3 | 5.48× faster |
| Output reuse: left shift | 8 × 3, int64 | 866.5 | 157.8 | 5.49× faster |
| Output reuse: nanmax | 512 × 3, float64 | 22,358.5 | 4,066.0 | 5.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,299.9 | 600.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,385.5 | 1,523.8 | 5.50× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,879.8 | 1,613.5 | 5.50× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 3,636.0 | 660.0 | 5.51× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 13,990.5 | 2,538.1 | 5.51× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,500.0 | 1,900.0 | 5.53× faster |
| broadcast to | 3 elements | 2,562.5 | 463.2 | 5.53× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,265.0 | 590.0 | 5.53× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,518.5 | 1,177.2 | 5.54× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 767,940.0 | 138,480.0 | 5.55× faster |
| Array method: mean | 1,024 elements | 2,825.7 | 509.5 | 5.55× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 26,436.3 | 4,762.9 | 5.55× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,664.5 | 1,199.6 | 5.56× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,243.8 | 763.3 | 5.56× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 13,900.0 | 2,500.0 | 5.56× faster |
| full | 3 elements | 1,165.5 | 209.2 | 5.57× faster |
| broadcast to | 1,024 elements | 2,602.5 | 466.5 | 5.58× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,950.0 | 1,600.0 | 5.59× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,432.7 | 612.3 | 5.61× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 14,229.0 | 2,537.5 | 5.61× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,100.1 | 1,800.0 | 5.61× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,600.0 | 2,600.0 | 5.62× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 6,328.5 | 1,126.6 | 5.62× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 23,650.0 | 4,210.0 | 5.62× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 3,272,520.0 | 581,680.0 | 5.63× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 92,133.3 | 16,333.3 | 5.64× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 3,442.0 | 610.0 | 5.64× faster |
| random.randint | 1,024 elements | 12,158.7 | 2,154.3 | 5.64× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,266.8 | 755.9 | 5.64× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,096.3 | 1,963.7 | 5.65× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 14,317.0 | 2,533.5 | 5.65× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,441.5 | 1,493.7 | 5.65× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,179.8 | 1,977.5 | 5.65× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 705,818.0 | 124,820.2 | 5.65× faster |
| indices | 32 × 32 | 4,261.7 | 752.2 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,200.1 | 1,800.0 | 5.67× faster |
| Arguments: index range | 512 × 3, float64 | 34,245.0 | 6,040.0 | 5.67× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 15,216,740.0 | 2,683,140.0 | 5.67× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 1,366.3 | 240.8 | 5.67× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,013.8 | 1,410.5 | 5.68× faster |
| take | 3 elements | 1,030.0 | 181.2 | 5.68× faster |
| operator.right shift | 1,024 elements | 2,467.9 | 434.2 | 5.68× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,767.3 | 1,362.0 | 5.70× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 90,566.7 | 15,866.7 | 5.71× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 11,136.3 | 1,950.8 | 5.71× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 700.0 | 5.71× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,438.5 | 601.5 | 5.72× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 248,282.2 | 43,388.8 | 5.72× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 14,592.0 | 2,547.0 | 5.73× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,362.5 | 1,981.7 | 5.73× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,171.9 | 726.6 | 5.74× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 3,098.5 | 539.5 | 5.74× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,362.1 | 759.4 | 5.74× faster |
| in-place left shift | 3 elements | 1,150.0 | 200.0 | 5.75× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.1 | 1,200.0 | 5.75× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 6,010,960.0 | 1,044,240.0 | 5.76× faster |
| linspace: dtype=int64 | 512 samples | 8,520.0 | 1,475.0 | 5.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,400.0 | 1,800.0 | 5.78× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 900.0 | 5.78× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 13,300.0 | 2,300.0 | 5.78× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,940.2 | 1,372.2 | 5.79× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 484,293.5 | 83,624.0 | 5.79× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,899.9 | 500.0 | 5.80× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,238.8 | 1,420.5 | 5.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,800.0 | 1,000.0 | 5.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 499,231.2 | 85,954.0 | 5.81× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 864.5 | 148.7 | 5.81× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 32,550.0 | 5,600.0 | 5.81× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 865.5 | 148.7 | 5.82× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13,400.0 | 2,300.0 | 5.83× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,800.0 | 4,600.0 | 5.83× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,750.0 | 1,500.0 | 5.83× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 12,641,060.0 | 2,163,740.0 | 5.84× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 11,429.5 | 1,955.8 | 5.84× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 3,337,100.0 | 570,900.0 | 5.85× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 33,862.5 | 5,787.5 | 5.85× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 837,090.2 | 142,958.0 | 5.86× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,150.0 | 1,049.9 | 5.86× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,206.3 | 1,401.0 | 5.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,950.0 | 500.0 | 5.90× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,950.0 | 500.0 | 5.90× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 19,936.3 | 3,375.5 | 5.91× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 9,694.7 | 1,640.4 | 5.91× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 2,899.0 | 489.5 | 5.92× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 6,428,600.0 | 1,085,400.0 | 5.92× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 10,229.8 | 1,726.3 | 5.93× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,500.0 | 1,600.0 | 5.94× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 10,219.3 | 1,721.1 | 5.94× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,350.0 | 900.0 | 5.94× faster |
| Output reuse: nansum | 512 × 3, float64 | 14,914.0 | 2,508.0 | 5.95× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 186,675.8 | 31,384.0 | 5.95× faster |
| Output reuse: divmod | 512 × 3, float64 | 25,392.0 | 4,265.7 | 5.95× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 9,401.8 | 1,578.9 | 5.95× faster |
| zeros like: dtype=bool | 8 elements | 1,310.0 | 220.0 | 5.95× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 14,900.0 | 2,500.0 | 5.96× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,251.8 | 1,383.5 | 5.96× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 4,160.2 | 697.3 | 5.97× faster |
| Arguments: randint dtype | 512 Boolean elements | 7,400.0 | 1,240.0 | 5.97× faster |
| Output reuse: stack | 8 × 3, float64 | 3,142.3 | 526.5 | 5.97× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 503,454.2 | 84,253.0 | 5.98× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,930.0 | 490.0 | 5.98× faster |
| left shift | 1,024 elements | 1,780.1 | 297.7 | 5.98× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 817.8 | 136.5 | 5.99× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,384.0 | 397.7 | 6.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,593.4 | 265.6 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,200.1 | 1,700.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,000.0 | 1,000.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| in-place mod | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place bitwise or | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place right shift | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 20,555.0 | 3,415.0 | 6.02× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 21,176.3 | 3,512.8 | 6.03× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,515.6 | 417.2 | 6.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,700.0 | 2,600.0 | 6.04× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 402,067.2 | 66,580.5 | 6.04× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 525,154.7 | 86,823.5 | 6.05× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,438.7 | 733.6 | 6.05× faster |
| broadcast shapes | 3 elements | 1,837.3 | 303.2 | 6.06× faster |
| around | 3 elements | 1,134.0 | 187.0 | 6.06× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,390.3 | 1,053.5 | 6.07× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 7,905.2 | 1,302.0 | 6.07× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,585.0 | 590.0 | 6.08× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 8,306.5 | 1,365.7 | 6.08× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 162,765.3 | 26,759.5 | 6.08× faster |
| integer operator.true divide | 3 elements, int64 | 1,248.1 | 204.9 | 6.09× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 522,610.0 | 85,726.5 | 6.10× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 26,905.0 | 4,410.0 | 6.10× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 410,150.2 | 67,214.7 | 6.10× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,800.0 | 949.9 | 6.11× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,349.2 | 383.5 | 6.13× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 464,253.0 | 75,743.0 | 6.13× faster |
| stack | 3 elements | 2,763.1 | 450.3 | 6.14× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 476,101.8 | 77,497.2 | 6.14× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 464,676.3 | 75,469.3 | 6.16× faster |
| interp | 1,024 elements | 8,222.3 | 1,333.0 | 6.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,641.0 | 265.6 | 6.18× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 7,110.0 | 1,150.0 | 6.18× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 280,881.0 | 45,418.5 | 6.18× faster |
| 2D vector cross product | pre-existing rows | 483.9 | 78.2 | 6.19× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,572.7 | 1,061.5 | 6.19× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 2,600.0 | 6.19× faster |
| Arguments: std correction | 512 × 3, float64 | 35,360.0 | 5,710.0 | 6.19× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,549.8 | 1,380.5 | 6.19× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,979.7 | 1,287.5 | 6.20× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 10,711.0 | 1,728.0 | 6.20× faster |
| zeros like: dtype=float | 8 elements | 1,240.0 | 200.0 | 6.20× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| logical and: int64 / int scalar first | 576 elements | 2,694.5 | 434.5 | 6.20× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,837.3 | 618.8 | 6.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,663.7 | 268.0 | 6.21× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 476,640.8 | 76,769.0 | 6.21× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 4,021.0 | 647.2 | 6.21× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,599.9 | 900.0 | 6.22× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 762,428.0 | 122,458.0 | 6.23× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,349.0 | 1,340.5 | 6.23× faster |
| linspace: dtype=bool | 512 samples | 7,775.0 | 1,245.0 | 6.24× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,911.2 | 1,266.3 | 6.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,500.0 | 400.0 | 6.25× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 2,693.3 | 430.8 | 6.25× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 2,190.0 | 350.0 | 6.26× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 7,052.2 | 1,126.8 | 6.26× faster |
| zeros like: dtype=bool | 512 elements | 1,380.0 | 220.0 | 6.27× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,775.0 | 1,080.0 | 6.27× faster |
| ravel multi index | 1,024 elements | 6,604.2 | 1,052.0 | 6.28× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 17,600.0 | 2,800.0 | 6.29× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 2,799.8 | 445.2 | 6.29× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,682.8 | 267.6 | 6.29× faster |
| expand dims | 1,024 elements | 1,641.3 | 260.8 | 6.29× faster |
| broadcast shapes | 1,024 elements | 1,867.7 | 296.5 | 6.30× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,012.7 | 1,272.0 | 6.30× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,683.6 | 267.2 | 6.30× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 26,339.8 | 4,178.3 | 6.30× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 5,741,000.0 | 910,640.0 | 6.30× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 12,039.7 | 1,909.7 | 6.30× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,983.5 | 1,265.0 | 6.31× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 547,525.8 | 86,566.0 | 6.32× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 13,694,440.0 | 2,162,580.0 | 6.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,857.8 | 925.0 | 6.33× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,799.9 | 600.0 | 6.33× faster |
| Arguments: argsort descending | 512 × 3, float64 | 15,580.0 | 2,460.0 | 6.33× faster |
| Output reuse: hypot | 512 × 3, float64 | 8,464.5 | 1,335.2 | 6.34× faster |
| Output reuse: stack | 512 × 3, float64 | 8,699.5 | 1,371.5 | 6.34× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,150.0 | 1,600.0 | 6.34× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,300.1 | 1,150.0 | 6.35× faster |
| zeros like: dtype=int | 8 elements | 1,270.0 | 200.0 | 6.35× faster |
| Output reuse: radians | 512 × 3, float64 | 2,972.0 | 466.8 | 6.37× faster |
| array | 1,024 elements | 39,362.5 | 6,168.1 | 6.38× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,199.9 | 500.0 | 6.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| logical and: int64 / int scalar | 576 elements | 2,735.5 | 426.2 | 6.42× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 13,113.2 | 2,043.2 | 6.42× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,607.8 | 1,185.3 | 6.42× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,286.3 | 1,290.7 | 6.42× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 1,534.3 | 238.8 | 6.43× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,154.8 | 957.3 | 6.43× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,600.0 | 4,600.0 | 6.43× faster |
| zeros like: dtype=int | 512 elements | 1,480.0 | 230.0 | 6.43× faster |
| sum | 1,024 elements | 1,972.4 | 305.6 | 6.45× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,160.3 | 1,261.0 | 6.47× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,200.0 | 2,500.0 | 6.48× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 616,040.2 | 94,880.5 | 6.49× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,850.0 | 900.0 | 6.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 832,091.2 | 127,881.7 | 6.51× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 519,021.0 | 79,735.5 | 6.51× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,962.0 | 1,221.2 | 6.52× faster |
| zeros like: dtype=float | 512 elements | 1,500.0 | 230.0 | 6.52× faster |
| mean: empty rows | 10,000 elements | 18,102.3 | 2,774.0 | 6.53× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 620,020.2 | 95,012.2 | 6.53× faster |
| ones | 1,024 elements | 1,369.3 | 209.2 | 6.55× faster |
| operator.left shift | 1,024 elements | 1,965.4 | 300.2 | 6.55× faster |
| argwhere | 1,024 elements | 8,260.9 | 1,261.2 | 6.55× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 11,500.0 | 1,754.5 | 6.55× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 631,470.0 | 96,297.0 | 6.56× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 478,689.3 | 72,937.7 | 6.56× faster |
| Array method: sum | 3 elements | 746.7 | 113.6 | 6.57× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 76,010.0 | 11,555.0 | 6.58× faster |
| Column-major output: add | 128 × 256, int64, transposed | 25,659.1 | 3,899.9 | 6.58× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 468,183.8 | 71,046.2 | 6.59× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 25,890.5 | 3,927.2 | 6.59× faster |
| Arguments: sort descending | 512 × 3, float64 | 15,760.0 | 2,390.0 | 6.59× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,164.2 | 1,234.7 | 6.61× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 11,100.0 | 1,672.7 | 6.64× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 636,716.3 | 95,716.3 | 6.65× faster |
| Output reuse: floor divide | 512 × 3, float64 | 26,395.3 | 3,966.2 | 6.65× faster |
| argmax | 3 elements | 1,349.8 | 202.7 | 6.66× faster |
| take | 1,024 elements | 4,514.3 | 677.3 | 6.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,830.5 | 874.2 | 6.67× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 25,479.8 | 3,812.4 | 6.68× faster |
| expand dims | 3 elements | 1,867.7 | 278.8 | 6.70× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 32,845.0 | 4,895.0 | 6.71× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 465,949.5 | 69,419.2 | 6.71× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 828.9 | 123.4 | 6.72× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 463,053.2 | 68,955.8 | 6.72× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,033.8 | 4,024.8 | 6.72× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 18,736.3 | 2,787.7 | 6.72× faster |
| inner | 3 elements | 974.7 | 145.0 | 6.72× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 351,489.8 | 52,237.5 | 6.73× faster |
| operator.matmul | 3 elements | 1,093.5 | 162.5 | 6.73× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 349,985.2 | 51,982.5 | 6.73× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,284.7 | 1,223.3 | 6.77× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 7,385.0 | 1,090.0 | 6.78× faster |
| Arguments: diff order axis | 8 × 3, float64 | 5,311.8 | 783.0 | 6.78× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,474.0 | 217.3 | 6.78× faster |
| Arguments: stack dtype | 8 × 3, float64 | 4,197.2 | 618.2 | 6.79× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 16,300.0 | 2,400.0 | 6.79× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,965.5 | 1,025.0 | 6.80× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 12,316.5 | 1,811.5 | 6.80× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,965.0 | 730.0 | 6.80× faster |
| Arguments: take clip | 512 × 3, float64 | 7,040.0 | 1,035.0 | 6.80× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,561.5 | 1,258.5 | 6.80× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 682,120.0 | 100,120.0 | 6.81× faster |
| argmin | 3 elements | 1,449.5 | 212.5 | 6.82× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 349,399.5 | 51,218.3 | 6.82× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 8,021,140.0 | 1,174,040.0 | 6.83× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 839,411.0 | 122,828.5 | 6.83× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 912,072.5 | 133,435.0 | 6.84× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 19,500.0 | 2,850.0 | 6.84× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 718,500.8 | 104,993.0 | 6.84× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,807.0 | 991.5 | 6.87× faster |
| Output reuse: copysign | 512 × 3, float64 | 4,437.0 | 645.7 | 6.87× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 352,439.2 | 51,283.7 | 6.87× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 64,275.0 | 9,350.0 | 6.87× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,750.0 | 400.0 | 6.87× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 78,735.0 | 11,440.0 | 6.88× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 449.9 | 6.89× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,240.0 | 470.0 | 6.89× faster |
| Array method: any | 1,024 elements | 2,517.0 | 364.7 | 6.90× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 448,316.2 | 64,825.0 | 6.92× faster |
| Arguments: take wrap | 512 × 3, float64 | 7,125.0 | 1,030.0 | 6.92× faster |
| Output reuse: prod | 512 × 3, float64 | 7,467.2 | 1,079.3 | 6.92× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 7,454.0 | 1,076.0 | 6.93× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 926,675.5 | 133,544.2 | 6.94× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 929,730.7 | 133,612.5 | 6.96× faster |
| Array method: mean | 3 elements | 2,403.0 | 344.5 | 6.98× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 15,381.7 | 2,203.7 | 6.98× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,741.8 | 965.8 | 6.98× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,642.2 | 235.2 | 6.98× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 7,796,080.0 | 1,116,080.0 | 6.99× faster |
| split | 1,024 elements | 8,694.5 | 1,244.5 | 6.99× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 20,300.0 | 2,900.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,059,553.5 | 151,186.3 | 7.01× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,633.6 | 232.8 | 7.02× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 1,128.0 | 160.8 | 7.02× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 801.6 | 114.1 | 7.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,700.0 | 2,800.0 | 7.04× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 846.9 | 120.3 | 7.04× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 13,572.3 | 1,927.7 | 7.04× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,049,424.0 | 149,027.8 | 7.04× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 781,920.0 | 110,800.0 | 7.06× faster |
| array split | 1,024 elements | 7,816.8 | 1,107.5 | 7.06× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,600.0 | 510.0 | 7.06× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,650.0 | 2,500.0 | 7.06× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 907,927.5 | 128,554.2 | 7.06× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 806.2 | 114.1 | 7.07× faster |
| Arguments: array split axis | 512 × 3, float64 | 7,150.0 | 1,010.0 | 7.08× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,907,500.0 | 410,380.0 | 7.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,472.7 | 1,053.9 | 7.09× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,770,040.0 | 390,300.0 | 7.10× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 848.4 | 119.5 | 7.10× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 13,320.0 | 1,875.5 | 7.10× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,022.0 | 1,128.0 | 7.11× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,802.5 | 1,095.2 | 7.12× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,850.0 | 400.0 | 7.12× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 801.6 | 112.5 | 7.12× faster |
| meshgrid | two 3-element vectors | 12,550.3 | 1,756.0 | 7.15× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,600.0 | 2,600.0 | 7.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,300.0 | 600.0 | 7.17× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,800.0 | 2,900.0 | 7.17× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 14,209.5 | 1,981.0 | 7.17× faster |
| split | 3 elements | 7,428.0 | 1,033.0 | 7.19× faster |
| deg2rad | 1,024 elements | 2,124.5 | 295.4 | 7.19× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 468,975.0 | 65,146.0 | 7.20× faster |
| radians | 1,024 elements | 2,355.7 | 327.2 | 7.20× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 69,065.0 | 9,590.0 | 7.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,424.6 | 336.3 | 7.21× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,805.0 | 250.0 | 7.22× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,899.9 | 400.0 | 7.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 12,252.0 | 1,689.2 | 7.25× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,985.5 | 411.5 | 7.26× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,900.0 | 2,600.0 | 7.27× faster |
| argsort | 3 elements, non-monotonic | 1,655.8 | 226.5 | 7.31× faster |
| indices | 2 × 2 | 2,638.0 | 360.0 | 7.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,400.0 | 600.0 | 7.33× faster |
| sin | 1,024 elements | 4,766.7 | 650.0 | 7.33× faster |
| Arguments: interp period | 8 elements | 13,134.0 | 1,789.7 | 7.34× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,273.0 | 309.5 | 7.34× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,145.0 | 700.0 | 7.35× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,951.5 | 1,078.0 | 7.38× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 351,630.0 | 47,650.0 | 7.38× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 14,025.0 | 1,900.0 | 7.38× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 476,943.5 | 64,597.2 | 7.38× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,823,100.0 | 787,540.0 | 7.39× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,734,920.0 | 234,420.0 | 7.40× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,836,420.0 | 787,180.0 | 7.41× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 8,513.5 | 1,148.0 | 7.42× faster |
| cos | 1,024 elements | 4,439.9 | 597.9 | 7.43× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 350.0 | 7.43× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,982.3 | 938.0 | 7.44× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 13,412.5 | 1,800.0 | 7.45× faster |
| array split | 3 elements | 6,745.0 | 903.0 | 7.47× faster |
| Output reuse: vecdot | 512 × 3, float64 | 7,079.8 | 946.5 | 7.48× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 478,469.5 | 63,846.5 | 7.49× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,211.2 | 1,089.3 | 7.54× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 349,857.8 | 46,338.2 | 7.55× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,555.0 | 1,000.0 | 7.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,173.4 | 1,079.3 | 7.57× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 3,543.3 | 465.5 | 7.61× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 349,361.0 | 45,829.8 | 7.62× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 351,062.0 | 45,985.5 | 7.63× faster |
| Output reuse: amax | 8 × 3, float64 | 2,696.2 | 353.0 | 7.64× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 350,159.0 | 45,500.7 | 7.70× faster |
| Output reuse: amin | 8 × 3, float64 | 2,657.7 | 345.0 | 7.70× faster |
| prod | 3 elements | 1,540.8 | 200.0 | 7.70× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 350.0 | 7.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 350.0 | 7.71× faster |
| zeros like | 1,024 elements | 1,614.3 | 208.6 | 7.74× faster |
| round | 3 elements | 1,244.7 | 160.7 | 7.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 8,273.8 | 1,066.8 | 7.76× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 8,274.2 | 1,065.2 | 7.77× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 15,929.8 | 2,049.5 | 7.77× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 4,223.0 | 542.0 | 7.79× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,239.5 | 2,083.6 | 7.79× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 14,914.0 | 1,913.0 | 7.80× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 500.0 | 7.80× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 500.0 | 7.80× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,920.0 | 630.0 | 7.81× faster |
| Output reuse: argmax | 512 × 3, float64 | 7,431.3 | 951.3 | 7.81× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 8,570.0 | 1,095.5 | 7.82× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 15,643.7 | 1,999.3 | 7.82× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 14,215.0 | 1,816.5 | 7.83× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 15,198.5 | 1,941.7 | 7.83× faster |
| ones like | 1,024 elements | 2,028.0 | 258.5 | 7.85× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 22,000.1 | 2,800.0 | 7.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,720.7 | 982.4 | 7.86× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 4,016.5 | 510.5 | 7.87× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,325,710.3 | 168,392.2 | 7.87× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,150.0 | 400.0 | 7.88× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 469,173.0 | 59,559.3 | 7.88× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,215.0 | 7,250.0 | 7.89× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,140.0 | 650.0 | 7.91× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 58,715.0 | 7,415.0 | 7.92× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 20,162.3 | 2,545.5 | 7.92× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,590.0 | 450.0 | 7.98× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 469,028.5 | 58,719.5 | 7.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| Output reuse: std | 512 × 3, float64 | 34,236.7 | 4,274.5 | 8.01× faster |
| cumsum | 3 elements | 1,866.0 | 232.8 | 8.02× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 486,240.0 | 60,642.5 | 8.02× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 183,860.0 | 22,920.0 | 8.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 24,100.0 | 2,999.9 | 8.03× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 23,399.9 | 2,900.0 | 8.07× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 17,672.3 | 2,186.8 | 8.08× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 59,390.0 | 7,320.0 | 8.11× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 18,505.0 | 2,275.5 | 8.13× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,665.5 | 449.5 | 8.15× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,590.0 | 440.0 | 8.16× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 24,500.1 | 3,000.0 | 8.17× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 2,488.8 | 304.5 | 8.17× faster |
| Output reuse: round | 8 × 3, float64 | 1,220.5 | 149.0 | 8.19× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 153,540.0 | 18,740.0 | 8.19× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,640.0 | 200.0 | 8.20× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 485,506.0 | 59,156.5 | 8.21× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 460,847.3 | 55,912.0 | 8.24× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,321,232.5 | 160,282.5 | 8.24× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 461,637.8 | 55,889.2 | 8.26× faster |
| sort | 1,024 elements, non-monotonic, repeated | 22,847.0 | 2,763.3 | 8.27× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 460,302.0 | 55,644.5 | 8.27× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 464,435.0 | 55,778.3 | 8.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| ones like | 3 elements | 1,632.0 | 195.3 | 8.36× faster |
| ones | 3 elements | 1,045.9 | 125.0 | 8.37× faster |
| random.uniform | 3 elements | 2,102.7 | 250.5 | 8.39× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 25,200.1 | 3,000.0 | 8.40× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 701,212.2 | 83,405.7 | 8.41× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 28,168.5 | 3,345.7 | 8.42× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 61,800.0 | 7,310.0 | 8.45× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 62,825.0 | 7,430.0 | 8.46× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,948.2 | 935.5 | 8.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,550.0 | 300.0 | 8.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,800.1 | 800.0 | 8.50× faster |
| linspace: endpoint=False | 512 samples | 5,370.0 | 630.0 | 8.52× faster |
| isneginf | 3 elements | 1,667.2 | 195.5 | 8.53× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,810.0 | 680.0 | 8.54× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,515.0 | 7,305.0 | 8.56× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,300.0 | 500.0 | 8.60× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,885.8 | 219.2 | 8.60× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,610.0 | 535.0 | 8.62× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,700.0 | 6,695.0 | 8.62× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 18,102.7 | 2,095.2 | 8.64× faster |
| unique: return index | 8 elements | 5,705.0 | 660.0 | 8.64× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,506.0 | 983.0 | 8.65× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,565.7 | 873.0 | 8.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 599.9 | 8.67× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,515.0 | 520.0 | 8.68× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 18,381.6 | 2,113.3 | 8.70× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,444.7 | 280.5 | 8.72× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 8,098.0 | 928.3 | 8.72× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 2,148.0 | 246.0 | 8.73× faster |
| Arguments: identity dtype | 512 × 512, int64 | 349,860.0 | 39,985.0 | 8.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 400.0 | 8.75× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 945,060.0 | 108,000.0 | 8.75× faster |
| dot | 3 elements | 802.9 | 91.6 | 8.77× faster |
| mean: empty rows | 576 elements | 9,740.7 | 1,109.3 | 8.78× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,975.0 | 680.0 | 8.79× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,325.0 | 7,190.0 | 8.81× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 55,533.3 | 6,300.0 | 8.81× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,299.9 | 600.0 | 8.83× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 600.0 | 8.83× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 738,572.8 | 83,605.0 | 8.83× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 743,172.0 | 84,081.2 | 8.84× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,520.0 | 285.0 | 8.84× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,453.8 | 277.2 | 8.85× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 654,700.0 | 73,940.0 | 8.85× faster |
| linspace: dtype=int64 | 8 samples | 6,600.0 | 745.0 | 8.86× faster |
| repeat | 1,024 elements | 7,661.7 | 864.3 | 8.87× faster |
| Output reuse: sum | 8 × 3, float64 | 2,459.8 | 277.2 | 8.87× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,100.1 | 800.0 | 8.88× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 2,499.2 | 281.5 | 8.88× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,400.0 | 495.0 | 8.89× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,695.0 | 3,440.0 | 8.92× faster |
| Output reuse: var | 512 × 3, float64 | 32,966.7 | 3,693.8 | 8.93× faster |
| linspace: retstep=True | 512 samples | 5,900.0 | 660.0 | 8.94× faster |
| Arguments: std ddof | 512 × 3, float64 | 33,760.0 | 3,775.0 | 8.94× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 959,460.0 | 107,260.0 | 8.95× faster |
| clip | 3 elements | 2,321.5 | 258.9 | 8.97× faster |
| Output reuse: prod | 8 × 3, float64 | 2,275.3 | 253.5 | 8.98× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,399.9 | 600.0 | 9.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 400.0 | 9.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 600.0 | 9.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 600.0 | 9.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 600.0 | 9.00× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,600.0 | 620.0 | 9.03× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 16,590.8 | 1,836.8 | 9.03× faster |
| tile | 1,024 elements | 3,917.0 | 431.5 | 9.08× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 14,281.2 | 1,572.5 | 9.08× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 12,799.2 | 1,407.8 | 9.09× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,600.0 | 505.0 | 9.11× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 2,363.2 | 258.5 | 9.14× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 502,892.0 | 54,978.5 | 9.15× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 54,966.7 | 6,000.0 | 9.16× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 13,975.0 | 1,520.0 | 9.19× faster |
| hstack | 3 elements | 1,849.0 | 200.8 | 9.21× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 485,149.3 | 52,510.5 | 9.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,400.1 | 800.0 | 9.25× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 12,780.3 | 1,377.0 | 9.28× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 487,461.7 | 52,463.0 | 9.29× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 43,179.8 | 4,633.3 | 9.32× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,340,011.7 | 143,729.0 | 9.32× faster |
| outer | 3 elements | 2,679.3 | 287.2 | 9.33× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 4,208,480.0 | 451,120.0 | 9.33× faster |
| linspace | 1,024 elements | 7,358.3 | 788.5 | 9.33× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 655,520.0 | 70,160.0 | 9.34× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 495,011.5 | 52,972.5 | 9.34× faster |
| mean | 1,024 elements | 3,278.3 | 350.0 | 9.37× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,750.0 | 400.0 | 9.37× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.1 | 700.0 | 9.43× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 983,378.2 | 103,675.5 | 9.49× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,699.9 | 600.0 | 9.50× faster |
| Arguments: var ddof | 512 × 3, float64 | 33,265.0 | 3,500.0 | 9.50× faster |
| Arguments: std dtype | 512 × 3, float64 | 35,580.0 | 3,740.0 | 9.51× faster |
| Output reuse: logical and | 8 × 3, float64 | 2,110.0 | 221.2 | 9.54× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 976,051.3 | 102,299.0 | 9.54× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,700.1 | 700.0 | 9.57× faster |
| 2D vector dot product | pre-existing rows | 725.7 | 75.8 | 9.57× faster |
| zeros like | 3 elements | 1,301.0 | 135.9 | 9.58× faster |
| unique: return index, return counts, return inverse | 512 elements | 35,375.0 | 3,690.0 | 9.59× faster |
| interp.periodic | 3 elements | 11,656.7 | 1,214.0 | 9.60× faster |
| 3D vector dot product | pre-existing rows | 732.7 | 76.3 | 9.61× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 4,537.8 | 470.0 | 9.65× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 4,484.8 | 464.5 | 9.66× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,030.0 | 210.0 | 9.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| linspace: dtype=float64 | 512 samples | 6,480.0 | 670.0 | 9.67× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,630.0 | 580.0 | 9.71× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,799.9 | 700.0 | 9.71× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 157,560.0 | 16,200.0 | 9.73× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 14,585.5 | 1,491.5 | 9.78× faster |
| diagflat | 32 elements | 6,241.2 | 637.0 | 9.80× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 2,417.7 | 246.0 | 9.83× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,202.3 | 122.2 | 9.83× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 2,805.3 | 284.0 | 9.88× faster |
| squared length | 16,384 values, stepped bool | 7,346.2 | 742.8 | 9.89× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 949,920.8 | 95,825.7 | 9.91× faster |
| Output reuse: logical xor | 8 × 3, float64 | 2,082.8 | 209.2 | 9.95× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 883,428.8 | 88,421.8 | 9.99× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.0 | 700.0 | 10.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,000.1 | 700.0 | 10.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 300.0 | 10.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 300.0 | 10.00× faster |
| std | 1,024 elements | 12,639.0 | 1,263.2 | 10.01× faster |
| cumprod | 3 elements | 1,669.9 | 165.3 | 10.10× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 14,990.0 | 1,482.5 | 10.11× faster |
| any | 3 elements | 2,644.2 | 259.2 | 10.20× faster |
| Arguments: var dtype | 512 × 3, float64 | 33,755.0 | 3,290.0 | 10.26× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,093.0 | 301.2 | 10.27× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,200.0 | 700.0 | 10.29× faster |
| ptp | 3 elements | 2,848.2 | 276.8 | 10.29× faster |
| Arguments: var correction | 512 × 3, float64 | 34,040.0 | 3,285.0 | 10.36× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 1,279,319.5 | 122,688.0 | 10.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,300.1 | 700.0 | 10.43× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,300.1 | 700.0 | 10.43× faster |
| var | 1,024 elements | 11,697.8 | 1,119.3 | 10.45× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,333,283.5 | 127,444.2 | 10.46× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,190.0 | 400.0 | 10.47× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 166,815.0 | 15,906.0 | 10.49× faster |
| Output reuse: clip | 8 × 3, float64 | 2,427.0 | 231.0 | 10.51× faster |
| Arguments: unique options | 512 elements | 38,595.0 | 3,670.0 | 10.52× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,159.4 | 300.4 | 10.52× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 15,098.0 | 1,435.5 | 10.52× faster |
| diagflat | 3 elements | 5,276.8 | 501.2 | 10.53× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 15,239.0 | 1,447.0 | 10.53× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,202,502.0 | 113,905.5 | 10.56× faster |
| linspace: dtype=bool | 8 samples | 6,125.0 | 580.0 | 10.56× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 499,524.3 | 47,192.5 | 10.58× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 487,411.8 | 45,901.5 | 10.62× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 693,900.0 | 65,200.0 | 10.64× faster |
| nansum | 1,024 elements, finite/NaN | 10,840.5 | 1,016.2 | 10.67× faster |
| tan | 1,024 elements | 7,154.3 | 668.7 | 10.70× faster |
| Output reuse: take | 512 × 3, float64 | 7,292.7 | 681.5 | 10.70× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 4,551.7 | 425.0 | 10.71× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 456,326.0 | 42,577.5 | 10.72× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 455,571.8 | 42,337.0 | 10.76× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,305.0 | 400.0 | 10.76× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 4,562.7 | 423.7 | 10.77× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 720,740.0 | 66,780.0 | 10.79× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,176,440.8 | 108,582.7 | 10.83× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,054,277.5 | 97,226.2 | 10.84× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 691,940.0 | 63,740.0 | 10.86× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 87,200.5 | 8,025.0 | 10.87× faster |
| amin | 3 elements | 1,470.5 | 135.1 | 10.89× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 1,053,415.0 | 96,738.5 | 10.89× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,346,001.3 | 123,599.8 | 10.89× faster |
| Output reuse: all | 8 × 3, float64 | 2,643.3 | 242.3 | 10.91× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,003,125.5 | 91,848.8 | 10.92× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,439.2 | 314.5 | 10.94× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,016,416.0 | 92,808.3 | 10.95× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,400.0 | 2,500.0 | 10.96× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 454,584.3 | 41,461.8 | 10.96× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 455,899.7 | 41,567.8 | 10.97× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 703,220.0 | 64,080.0 | 10.97× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,066,785.3 | 97,182.0 | 10.98× faster |
| unique: axis=0, return counts | 512 × 2 | 250,020.0 | 22,760.0 | 10.99× faster |
| in-place bitwise xor | 3 elements | 2,200.0 | 200.0 | 11.00× faster |
| Output reuse: any | 8 × 3, float64 | 2,707.5 | 246.0 | 11.01× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,069,970.2 | 96,978.5 | 11.03× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 27,600.0 | 2,500.0 | 11.04× faster |
| Output reuse: all | 512 × 3, float64 | 10,875.3 | 982.2 | 11.07× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,550.0 | 500.0 | 11.10× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,000.0 | 2,700.0 | 11.11× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,680.0 | 600.0 | 11.13× faster |
| isposinf | 3 elements | 2,213.0 | 198.5 | 11.15× faster |
| amax | 3 elements | 1,493.4 | 133.8 | 11.16× faster |
| arccos | 1,024 elements | 7,238.2 | 640.1 | 11.31× faster |
| Output reuse: take | 8 × 3, float64 | 2,190.3 | 193.5 | 11.32× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,600.0 | 1,200.0 | 11.33× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 2,842.0 | 250.7 | 11.33× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,750.0 | 1,300.0 | 11.35× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,620.0 | 230.0 | 11.39× faster |
| Output reuse: logical or | 8 × 3, float64 | 2,180.8 | 190.7 | 11.43× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,600.1 | 1,100.0 | 11.45× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,800.0 | 1,200.0 | 11.50× faster |
| sum | 3 elements | 1,533.2 | 133.2 | 11.51× faster |
| Output reuse: logical and | 512 × 3, float64 | 5,700.5 | 494.2 | 11.53× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 27,700.0 | 2,400.0 | 11.54× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,032.4 | 262.5 | 11.55× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 184,899.0 | 15,957.0 | 11.59× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 98,571.0 | 8,500.5 | 11.60× faster |
| squared length | 3 elements | 859.9 | 74.1 | 11.60× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 481,182.3 | 41,003.0 | 11.74× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 480,258.7 | 40,839.8 | 11.76× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 468,807.0 | 39,679.5 | 11.81× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 52,150.0 | 4,400.0 | 11.85× faster |
| unique: axis=0, return index | 512 × 2 | 262,810.0 | 22,130.0 | 11.88× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 465,010.8 | 39,047.0 | 11.91× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 1,088.3 | 91.2 | 11.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 400.0 | 12.00× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 480,913.5 | 39,926.0 | 12.05× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,765.0 | 146.5 | 12.05× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,998.0 | 331.3 | 12.07× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,017.6 | 332.0 | 12.10× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 482,501.7 | 39,731.5 | 12.14× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,700.0 | 1,200.0 | 12.25× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 36,490.0 | 2,975.0 | 12.27× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 54,100.0 | 4,400.0 | 12.30× faster |
| 3D vector squared length | pre-existing rows | 800.7 | 65.1 | 12.30× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 864,740.0 | 70,080.0 | 12.34× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 4,993.8 | 404.5 | 12.35× faster |
| linspace: dtype=float64 | 8 samples | 5,665.0 | 455.0 | 12.45× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 4,321.0 | 345.7 | 12.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,999.9 | 400.0 | 12.50× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,680.0 | 1,730.0 | 12.53× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,380.0 | 1,780.0 | 12.57× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 500.0 | 12.60× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 6,100,500.0 | 483,100.0 | 12.63× faster |
| linspace: endpoint=False | 8 samples | 4,810.0 | 380.0 | 12.66× faster |
| 2D vector squared length | pre-existing rows | 805.2 | 63.5 | 12.69× faster |
| 2D tile | 2 × 3, reps (2, 2) | 3,591.8 | 283.0 | 12.69× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,660.5 | 208.8 | 12.74× faster |
| linspace: retstep=True | 8 samples | 5,240.0 | 410.0 | 12.78× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 775,523.5 | 60,512.5 | 12.82× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 3,038.8 | 236.3 | 12.86× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 777,751.5 | 60,363.0 | 12.88× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 700,351.8 | 54,275.8 | 12.90× faster |
| Array method: all | 3 elements | 1,443.0 | 111.7 | 12.92× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,635.5 | 203.5 | 12.95× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,900.0 | 1,150.0 | 12.96× faster |
| mean | 3 elements | 2,815.7 | 216.5 | 13.01× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,075.2 | 2,763.0 | 13.06× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,503.1 | 268.0 | 13.07× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,700.0 | 1,200.0 | 13.08× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 22,190.0 | 1,695.0 | 13.09× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 290,640.0 | 22,045.0 | 13.18× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 708,741.5 | 53,750.2 | 13.19× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 6,607,260.0 | 500,360.0 | 13.21× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 1,242.7 | 94.0 | 13.22× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,993.7 | 299.0 | 13.36× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 710,216.2 | 52,725.0 | 13.47× faster |
| random.seed | seed value | 1,481.7 | 110.0 | 13.47× faster |
| tile | 3 elements | 3,198.2 | 236.5 | 13.52× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,440.0 | 550.0 | 13.53× faster |
| Output reuse: nanmax | 8 × 3, float64 | 4,011.5 | 296.0 | 13.55× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 782,701.0 | 57,703.0 | 13.56× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 764,616.5 | 56,259.5 | 13.59× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 19,426.2 | 1,427.0 | 13.61× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,000.0 | 1,100.0 | 13.64× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 19,511.3 | 1,427.7 | 13.67× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 725,039.0 | 52,928.8 | 13.70× faster |
| unravel index | 1,024 elements | 15,699.0 | 1,144.5 | 13.72× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,499.9 | 400.0 | 13.75× faster |
| any | 1,024 elements | 3,544.5 | 255.0 | 13.90× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 400.0 | 14.00× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 14,039,240.0 | 999,480.0 | 14.05× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 18,185.0 | 1,290.0 | 14.10× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 25,400.0 | 1,800.0 | 14.11× faster |
| sum | 128 values, packed bool | 2,558.2 | 178.0 | 14.37× faster |
| Arguments: randint dtype | 8 Boolean elements | 6,732.5 | 466.5 | 14.43× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 13,387.9 | 926.2 | 14.46× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 26,400.0 | 1,800.0 | 14.67× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,250.1 | 900.0 | 14.72× faster |
| mean method: out | 512 × 4 × 3, float64 | 62,215.0 | 4,220.0 | 14.74× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 10,657.8 | 722.5 | 14.75× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,701.5 | 182.8 | 14.78× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 14,815,440.0 | 1,002,020.0 | 14.79× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,400.0 | 900.0 | 14.89× faster |
| mean function: out | 512 × 4 × 3, float64 | 63,625.0 | 4,240.0 | 15.01× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 62,635.0 | 4,170.0 | 15.02× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,410.0 | 1,820.0 | 15.06× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,015.0 | 200.0 | 15.07× faster |
| 3D vector distance | pre-existing rows | 1,981.5 | 130.7 | 15.16× faster |
| linalg.norm | 3 elements | 1,531.3 | 100.5 | 15.24× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 400.0 | 15.25× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 478,822.0 | 31,347.0 | 15.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 13,518.8 | 883.2 | 15.31× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,230.0 | 4,065.0 | 15.31× faster |
| Output reuse: isposinf | 8 × 3, float64 | 2,203.2 | 143.2 | 15.38× faster |
| 2D vector length (norm) | pre-existing rows | 1,348.8 | 87.4 | 15.43× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 400.0 | 15.50× faster |
| squared distance | 3 elements | 1,454.5 | 93.8 | 15.51× faster |
| 3D vector length (norm) | pre-existing rows | 1,363.8 | 87.4 | 15.61× faster |
| Output reuse: ptp | 8 × 3, float64 | 4,352.5 | 278.5 | 15.63× faster |
| 2D vector distance | pre-existing rows | 2,019.0 | 128.7 | 15.69× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 400.0 | 15.75× faster |
| all | 3 elements | 2,421.1 | 152.2 | 15.90× faster |
| roll | 1,024 elements | 9,024.7 | 567.3 | 15.91× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 447,904.7 | 27,936.0 | 16.03× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 466,632.7 | 29,028.8 | 16.07× faster |
| distance | 3 elements | 2,380.7 | 148.0 | 16.09× faster |
| argwhere | 3 elements | 2,685.3 | 166.8 | 16.10× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 200,637.0 | 12,443.0 | 16.12× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,550.0 | 220.0 | 16.14× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 468,641.5 | 28,954.7 | 16.19× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 4,984.5 | 306.0 | 16.29× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,100.0 | 800.0 | 16.37× faster |
| 3D vector squared distance | pre-existing rows | 1,335.5 | 81.2 | 16.45× faster |
| random.randint | 3 elements | 4,987.0 | 300.2 | 16.61× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 514,277.5 | 30,889.8 | 16.65× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 466,340.0 | 27,971.5 | 16.67× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 442,778.3 | 26,489.0 | 16.72× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,400.0 | 800.0 | 16.75× faster |
| 2D vector squared distance | pre-existing rows | 1,331.9 | 79.3 | 16.80× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 468,115.0 | 27,740.7 | 16.87× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 4,153.5 | 246.1 | 16.88× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 6,823.7 | 403.5 | 16.91× faster |
| determinant | 3 × 3 | 3,605.9 | 208.1 | 17.33× faster |
| linalg.det | 3 × 3 | 3,556.6 | 202.0 | 17.61× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,100.0 | 800.0 | 17.62× faster |
| unique: return counts | 8 elements | 9,520.0 | 540.0 | 17.63× faster |
| roll | 3 elements | 8,118.0 | 460.3 | 17.64× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,150.0 | 800.0 | 17.69× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,300.0 | 800.0 | 17.87× faster |
| in-place mod | 1,024 elements | 10,800.0 | 600.0 | 18.00× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 6,980.8 | 387.5 | 18.01× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,499.9 | 300.0 | 18.33× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,800.0 | 800.0 | 18.50× faster |
| normalize | 3 elements | 2,473.0 | 131.8 | 18.76× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 21,198.4 | 1,129.7 | 18.76× faster |
| Output reuse: any | 512 × 3, float64 | 10,618.5 | 563.2 | 18.85× faster |
| nanmax | 3 elements, finite/NaN | 3,041.7 | 161.3 | 18.86× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 4,448.3 | 235.4 | 18.90× faster |
| unique | 1,024 elements | 16,465.5 | 869.8 | 18.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,156.2 | 218.7 | 19.00× faster |
| nanmin | 3 elements, finite/NaN | 3,098.8 | 162.5 | 19.07× faster |
| 3D vector normalization | pre-existing rows | 2,265.4 | 117.8 | 19.24× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 6,586.0 | 342.3 | 19.24× faster |
| Output reuse: var | 8 × 3, float64 | 13,033.8 | 676.5 | 19.27× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,471.9 | 230.1 | 19.44× faster |
| Output reuse: mean | 8 × 3, float64 | 5,296.2 | 271.5 | 19.51× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,411.7 | 225.0 | 19.61× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 16,769.8 | 852.0 | 19.68× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,950.0 | 700.0 | 19.93× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 22,218.4 | 1,114.1 | 19.94× faster |
| 2D vector normalization | pre-existing rows | 2,279.4 | 113.1 | 20.15× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,200.0 | 600.0 | 20.33× faster |
| Output reuse: std | 8 × 3, float64 | 13,957.7 | 669.7 | 20.84× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 71,135.0 | 3,360.0 | 21.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,800.0 | 550.0 | 21.45× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 77,260.0 | 3,600.0 | 21.46× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,000.0 | 600.0 | 21.67× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,760.0 | 770.0 | 21.77× faster |
| sum method: out | 512 × 4 × 3, float64 | 59,430.0 | 2,710.0 | 21.93× faster |
| linspace | 3 elements | 5,765.2 | 262.3 | 21.98× faster |
| allclose | 16 × 16, strided float64, broadcast column | 22,887.5 | 1,037.8 | 22.05× faster |
| Arguments: var ddof | 8 × 3, float64 | 12,874.7 | 581.0 | 22.16× faster |
| sum function: out | 512 × 4 × 3, float64 | 54,990.0 | 2,470.0 | 22.26× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,645.0 | 880.0 | 22.32× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,700.0 | 600.0 | 22.83× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,930.0 | 2,530.0 | 23.29× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 85,210.0 | 3,630.0 | 23.47× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 7,463.5 | 317.8 | 23.49× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,584.3 | 279.5 | 23.56× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 87,145.0 | 3,680.0 | 23.68× faster |
| Array protocol: contains | 3 int64 elements | 1,817.5 | 74.3 | 24.48× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 17,006.0 | 689.0 | 24.68× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,400.0 | 500.0 | 24.80× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 46,163.2 | 1,856.5 | 24.87× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 55,775.0 | 2,240.0 | 24.90× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,100.0 | 600.0 | 25.17× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,350.0 | 600.0 | 25.58× faster |
| Arguments: isclose atol | 8 × 3, float64 | 17,853.3 | 694.0 | 25.73× faster |
| nansum | 3 elements, finite/NaN | 4,728.7 | 183.8 | 25.73× faster |
| Arguments: unique options | 8 elements | 22,905.0 | 882.5 | 25.95× faster |
| Output reuse: logical or | 512 × 3, float64 | 5,159.0 | 195.0 | 26.46× faster |
| Arguments: var correction | 8 × 3, float64 | 13,515.7 | 508.5 | 26.58× faster |
| isclose | 16 × 16, strided float64, broadcast column | 22,018.2 | 825.5 | 26.67× faster |
| unique: return counts | 512 elements | 13,950.0 | 520.0 | 26.83× faster |
| coplanar: integer points | 576 elements | 45,447.0 | 1,666.8 | 27.27× faster |
| Arguments: std ddof | 8 × 3, float64 | 13,715.0 | 495.3 | 27.69× faster |
| isclose | 16 × 16, strided int64, broadcast column | 21,663.2 | 713.0 | 30.38× faster |
| Arguments: std correction | 8 × 3, float64 | 13,215.0 | 423.5 | 31.20× faster |
| unique | 3 elements | 9,300.0 | 269.7 | 34.48× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 20,499.0 | 577.5 | 35.50× faster |
| isclose | 3 elements | 17,523.2 | 449.5 | 38.98× faster |
| Arguments: unique equal nan | 8 elements | 17,330.0 | 441.5 | 39.25× faster |
| Arguments: allclose atol | 8 × 3, float64 | 20,369.2 | 496.0 | 41.07× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 20,327.0 | 487.5 | 41.70× faster |
| sum | 16,384 values, packed bool | 16,213.0 | 385.5 | 42.06× faster |
| Arguments: var dtype | 8 × 3, float64 | 18,704.2 | 430.0 | 43.50× faster |
| Arguments: std dtype | 8 × 3, float64 | 18,983.2 | 425.3 | 44.64× faster |
| std | 3 elements | 10,668.0 | 223.8 | 47.68× faster |
| unique: axis=0, return index | 8 × 2 | 34,840.0 | 670.0 | 52.00× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 134,596.3 | 2,486.0 | 54.14× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 58,470.0 | 1,010.0 | 57.89× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 23,042.0 | 385.8 | 59.73× faster |
| var | 3 elements | 9,908.0 | 165.3 | 59.96× faster |
| unique: axis=0, return counts | 8 × 2 | 45,640.0 | 690.0 | 66.14× faster |
| allclose | 3 elements | 20,787.0 | 304.2 | 68.32× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 80,569.5 | 1,008.3 | 79.91× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 40,182.8 | 343.2 | 117.07× faster |
| cross | 3 elements | 19,692.0 | 144.9 | 135.88× faster |
| 3D vector cross product | pre-existing rows | 17,751.5 | 122.0 | 145.48× faster |
| Array protocol: repr | 3 int64 elements | 24,128.0 | 121.8 | 198.13× faster |
| coplanar | 4 points | 24,029.8 | 73.0 | 329.17× faster |
| coplanar | 1,024 points | 1,501,587.8 | 2,189.5 | 685.81× faster |
| get vector math | Python setting | — | 70.9 | — |
| set vector math | Python setting | — | 62.6 | — |
| vector math | Python setting | — | 1,468.4 | — |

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

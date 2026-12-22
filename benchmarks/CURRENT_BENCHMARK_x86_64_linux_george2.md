# nvarray full benchmark (x86_64, linux)

**Run started** 2026-12-22 12:51 MST on **george2**

Transcendental math: **scalar default**

**9005 benchmark measurements** · **4501 NumPy comparisons**

nvarray faster than NumPy: **4218/4501**
Output reuse at or above 2.0× NumPy: **796/1118**
Median nvarray vs NumPy: **2.71× faster** · Average nvarray vs NumPy: **4.19× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| stack: rank 3, bool, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 6,503.3 | 123,514.0 | 18.99× slower |
| stack: rank 2, bool, column, axis=0 **NumPy wins** | 4,097 × 3 | 3,040.9 | 35,008.3 | 11.51× slower |
| stack: rank 3, bool, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 2,903.7 | 17,787.3 | 6.13× slower |
| 2D reflected true division **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 4,590.1 | 17,106.5 | 3.73× slower |
| stack: rank 2, bool, column, axis=1 **NumPy wins** | 4,097 × 3 | 9,905.6 | 34,951.1 | 3.53× slower |
| stack: rank 2, bool, column, axis=2 **NumPy wins** | 4,097 × 3 | 9,999.5 | 35,040.9 | 3.50× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 24,766.7 | 82,532.0 | 3.33× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 25,696.0 | 81,874.7 | 3.19× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 25,483.4 | 80,354.4 | 3.15× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 25,943.3 | 81,712.0 | 3.15× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 39,953.3 | 123,642.3 | 3.09× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 39,950.4 | 123,631.0 | 3.09× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 40,041.0 | 123,146.0 | 3.08× slower |
| Arguments: repeat counts **NumPy wins** | 512 × 3, float64 | 3,333.3 | 10,238.9 | 3.07× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 25,248.7 | 77,517.3 | 3.07× slower |
| norm: rank 2, int64, contiguous, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 90,184.0 | 266,191.8 | 2.95× slower |
| norm: rank 1, int64, contiguous, axis=None, ord=2 **NumPy wins** | 35,937 elements | 31,904.8 | 85,965.0 | 2.69× slower |
| stack: rank 3, int64, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 33,862.7 | 89,713.0 | 2.65× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 4,217.4 | 11,090.4 | 2.63× slower |
| stack: rank 3, float64, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 35,083.7 | 90,587.7 | 2.58× slower |
| norm: rank 2, int64, reversed, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 103,240.2 | 263,982.6 | 2.56× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 25,290.7 | 62,998.7 | 2.49× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 25,608.7 | 62,910.7 | 2.46× slower |
| stack: rank 2, bool, column, axis=0 **NumPy wins** | 576 × 3 | 2,251.8 | 5,418.3 | 2.41× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 576 × 3 × 5 | 7,442.9 | 17,894.6 | 2.40× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 576 × 3 × 5 | 7,484.1 | 17,913.5 | 2.39× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 576 × 3 × 5 | 7,503.5 | 17,904.9 | 2.39× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 25,859.3 | 61,312.0 | 2.37× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 26,102.0 | 61,488.0 | 2.36× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 24,682.3 | 55,708.7 | 2.26× slower |
| norm: rank 1, int64, reversed, axis=None, ord=2 **NumPy wins** | 35,937 elements | 39,001.6 | 85,882.2 | 2.20× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 5,308.3 | 10,897.9 | 2.05× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 5,330.9 | 10,751.6 | 2.02× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 5,492.7 | 10,906.5 | 1.99× slower |
| stack: rank 2, int64, column, axis=2 **NumPy wins** | 4,097 × 3 | 14,587.6 | 28,640.1 | 1.96× slower |
| stack: rank 2, float64, column, axis=2 **NumPy wins** | 4,097 × 3 | 14,650.8 | 28,632.4 | 1.95× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 5,529.2 | 10,517.5 | 1.90× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 73,521.0 | 136,804.0 | 1.86× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 4,186.2 | 7,764.7 | 1.85× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 72,940.0 | 134,919.0 | 1.85× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 73,808.0 | 136,508.3 | 1.85× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 72,260.0 | 133,419.7 | 1.85× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 74,067.0 | 136,094.0 | 1.84× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 73,678.0 | 135,028.0 | 1.83× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 74,463.7 | 135,851.3 | 1.82× slower |
| linspace: subnormal scalar endpoints, retstep=True **NumPy wins** | 512 samples | 11,243.8 | 20,286.2 | 1.80× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 25,095.7 | 44,852.0 | 1.79× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 74,618.7 | 133,357.3 | 1.79× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 388.5 | 692.4 | 1.78× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 375.7 | 662.2 | 1.76× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 25,802.3 | 45,450.0 | 1.76× slower |
| linspace: subnormal scalar endpoints **NumPy wins** | 512 samples | 11,224.6 | 19,760.3 | 1.76× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 25,915.0 | 45,535.0 | 1.76× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 9 | 25,812.3 | 45,263.0 | 1.75× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 9 | 26,155.3 | 45,355.3 | 1.73× slower |
| hstack: rank 4, bool, reversed, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 602,473.2 | 1,038,713.6 | 1.72× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 25,800.4 | 44,041.0 | 1.71× slower |
| stack: rank 3, float64, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 6,321.2 | 10,780.3 | 1.71× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 26,073.7 | 44,102.3 | 1.69× slower |
| stack: rank 2, bool, column, axis=1 **NumPy wins** | 576 × 3 | 3,236.0 | 5,467.8 | 1.69× slower |
| stack: rank 3, int64, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 6,394.4 | 10,783.8 | 1.69× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 26,469.0 | 44,514.7 | 1.68× slower |
| stack: rank 2, bool, column, axis=2 **NumPy wins** | 576 × 3 | 3,295.1 | 5,526.5 | 1.68× slower |
| Arguments: argsort axis **NumPy wins** | 512 × 3, float64 | 26,515.7 | 43,591.0 | 1.64× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 37,806.3 | 61,879.0 | 1.64× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 38,033.3 | 62,079.3 | 1.63× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 53.7 | 87.0 | 1.62× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 54.2 | 86.5 | 1.60× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 5,445.5 | 8,625.8 | 1.58× slower |
| concatenate: rank 4, bool, reversed, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 601,027.2 | 921,347.2 | 1.53× slower |
| Array method: ravel **NumPy wins** | 3 elements | 140.5 | 214.5 | 1.53× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 5,649.5 | 8,599.7 | 1.52× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 5,473.9 | 8,314.5 | 1.52× slower |
| Arguments: sort axis **NumPy wins** | 512 × 3, float64 | 28,840.0 | 43,507.5 | 1.51× slower |
| stack: rank 3, float64, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 67,643.0 | 101,295.3 | 1.50× slower |
| concatenate: rank 4, bool, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 10,857.5 | 16,248.4 | 1.50× slower |
| stack: rank 3, int64, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 68,557.3 | 101,747.3 | 1.48× slower |
| stack: rank 3, int64, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 67,914.0 | 100,497.3 | 1.48× slower |
| hstack: rank 4, bool, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 11,630.5 | 17,190.9 | 1.48× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 5,639.9 | 8,310.5 | 1.47× slower |
| stack: rank 3, float64, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 69,155.0 | 101,014.7 | 1.46× slower |
| stack: rank 3, int64, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 67,861.6 | 97,594.3 | 1.44× slower |
| stack: rank 3, float64, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 67,770.3 | 97,374.0 | 1.44× slower |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,453.0 | 13,160.0 | 1.39× slower |
| stack: rank 2, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 | 9,513.3 | 13,218.5 | 1.39× slower |
| argmax: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 13,871.2 | 19,087.5 | 1.38× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 38,926.6 | 52,143.7 | 1.34× slower |
| argmin: axis=0, width 2, float64, reversed, irregular **NumPy wins** | 4,097 × 2 | 6,688.1 | 8,944.2 | 1.34× slower |
| stack: rank 3, bool, contiguous, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 39,126.0 | 52,156.7 | 1.33× slower |
| argmin: axis=0, width 2, float64, packed, periodic **NumPy wins** | 4,097 × 2 | 6,703.3 | 8,911.7 | 1.33× slower |
| argmin: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 10,212.0 | 13,542.0 | 1.33× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 13,988.0 | 18,436.7 | 1.32× slower |
| argmin: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 10,165.6 | 13,345.0 | 1.31× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,292.5 | 9,564.4 | 1.31× slower |
| argmin: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 10,239.0 | 13,423.5 | 1.31× slower |
| argmin: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 10,179.1 | 13,299.6 | 1.31× slower |
| concatenate: rank 4, bool, contiguous, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 313,517.2 | 408,113.8 | 1.30× slower |
| argmin: axis=0, width 2, float64, reversed, periodic **NumPy wins** | 4,097 × 2 | 6,870.5 | 8,891.1 | 1.29× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 576 × 3 × 5 | 7,454.4 | 9,643.4 | 1.29× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 14,014.0 | 18,097.3 | 1.29× slower |
| argmin: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 4,097 × 4 | 14,012.2 | 18,082.5 | 1.29× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 14,285.1 | 18,425.3 | 1.29× slower |
| argmin: axis=0, width 2, float64, packed, irregular **NumPy wins** | 4,097 × 2 | 6,890.0 | 8,886.6 | 1.29× slower |
| argmax: axis=0, width 64, float64, reversed, periodic **NumPy wins** | 512 × 64 | 47,217.0 | 60,759.3 | 1.29× slower |
| concatenate: rank 4, bool, stepped, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 331,764.2 | 426,732.8 | 1.29× slower |
| argmin: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 13,995.0 | 17,937.8 | 1.28× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 73,359.7 | 93,898.7 | 1.28× slower |
| argmax: axis=0, width 128, float64, stepped, irregular **NumPy wins** | 4,097 × 128 | 3,569,402.3 | 4,568,209.3 | 1.28× slower |
| stack: rank 2, int64, column, axis=0 **NumPy wins** | 4,097 × 3 | 8,342.2 | 10,671.9 | 1.28× slower |
| argmin: axis=0, width 128, float64, columns, irregular **NumPy wins** | 4,097 × 128 | 209,023.7 | 266,157.3 | 1.27× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 14,078.6 | 17,892.2 | 1.27× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 14,242.3 | 18,079.1 | 1.27× slower |
| stack: rank 2, float64, column, axis=0 **NumPy wins** | 4,097 × 3 | 8,452.2 | 10,723.4 | 1.27× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 73,267.3 | 92,830.4 | 1.27× slower |
| argmax: axis=0, width 2, float64, reversed, irregular **NumPy wins** | 4,097 × 2 | 6,737.9 | 8,526.9 | 1.27× slower |
| argmax: axis=0, width 128, float64, columns, irregular **NumPy wins** | 4,097 × 128 | 212,145.7 | 267,948.0 | 1.26× slower |
| argmax: axis=0, width 2, float64, packed, periodic **NumPy wins** | 4,097 × 2 | 6,759.9 | 8,521.5 | 1.26× slower |
| argmax: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 10,256.6 | 12,914.8 | 1.26× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 14,078.2 | 17,702.6 | 1.26× slower |
| argmax: axis=0, width 32, float64, columns, irregular **NumPy wins** | 4,097 × 32 | 36,495.0 | 45,880.6 | 1.26× slower |
| argmin: axis=0, width 4, float64, packed, irregular **NumPy wins** | 4,097 × 4 | 14,068.3 | 17,661.5 | 1.26× slower |
| argmax: axis=0, width 128, float64, columns, irregular **NumPy wins** | 512 × 128 | 20,405.0 | 25,612.7 | 1.26× slower |
| argmax: axis=0, width 64, float64, columns, irregular **NumPy wins** | 4,097 × 64 | 76,579.7 | 96,121.7 | 1.26× slower |
| argmax: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 10,204.5 | 12,763.0 | 1.25× slower |
| Temporary arrays: multiply **NumPy wins** | 9,801 elements, float64, vector/vector | 5,356.4 | 6,696.5 | 1.25× slower |
| argmin: axis=0, width 32, float64, columns, irregular **NumPy wins** | 4,097 × 32 | 36,536.0 | 45,625.6 | 1.25× slower |
| argmax: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 10,203.4 | 12,732.9 | 1.25× slower |
| concatenate: rank 4, bool, contiguous, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 6,359.6 | 7,930.8 | 1.25× slower |
| argmax: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 4,097 × 4 | 13,984.7 | 17,435.2 | 1.25× slower |
| argmax: axis=0, width 4, float64, packed, irregular **NumPy wins** | 4,097 × 4 | 13,945.3 | 17,376.0 | 1.25× slower |
| argmax: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 10,199.6 | 12,706.4 | 1.25× slower |
| argmax: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 4,097 × 128 | 1,417,211.7 | 1,763,400.4 | 1.24× slower |
| argmax: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 512 × 64 | 62,095.0 | 77,260.0 | 1.24× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,283.6 | 1,596.8 | 1.24× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 14,324.9 | 17,818.4 | 1.24× slower |
| argmax: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 13,989.8 | 17,386.2 | 1.24× slower |
| argmax: axis=0, width 2, float64, packed, irregular **NumPy wins** | 4,097 × 2 | 6,855.3 | 8,514.0 | 1.24× slower |
| argmax: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 512 × 32 | 19,958.5 | 24,782.5 | 1.24× slower |
| argmin: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 13,935.5 | 17,266.5 | 1.24× slower |
| argmax: axis=0, width 128, float64, reversed, periodic **NumPy wins** | 4,097 × 128 | 1,631,571.3 | 2,018,101.3 | 1.24× slower |
| argmin: axis=0, width 128, float64, columns, irregular **NumPy wins** | 512 × 128 | 20,399.7 | 25,087.0 | 1.23× slower |
| concatenate: rank 4, bool, stepped, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 6,446.8 | 7,925.9 | 1.23× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 14,400.4 | 17,696.4 | 1.23× slower |
| argmax: axis=0, width 128, float64, packed, periodic **NumPy wins** | 512 × 128 | 125,247.0 | 153,856.7 | 1.23× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,271.0 | 1,558.2 | 1.23× slower |
| argmax: axis=0, width 2, float64, reversed, periodic **NumPy wins** | 4,097 × 2 | 6,930.4 | 8,480.3 | 1.22× slower |
| argmax: axis=0, width 128, float64, packed, irregular **NumPy wins** | 512 × 128 | 125,708.7 | 153,800.0 | 1.22× slower |
| argmin: axis=0, width 64, float64, columns, irregular **NumPy wins** | 4,097 × 64 | 77,236.0 | 94,414.7 | 1.22× slower |
| argmax: axis=0, width 128, float64, stepped, periodic **NumPy wins** | 4,097 × 128 | 3,582,842.7 | 4,378,498.6 | 1.22× slower |
| argmax: axis=0, width 64, float64, reversed, periodic **NumPy wins** | 4,097 × 64 | 613,568.0 | 744,441.0 | 1.21× slower |
| argmax: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 512 × 64 | 64,100.6 | 77,164.3 | 1.20× slower |
| stack: rank 3, float64, column, axis=3 **NumPy wins** | 576 × 3 × 5 | 10,729.4 | 12,862.6 | 1.20× slower |
| stack: rank 3, int64, column, axis=3 **NumPy wins** | 576 × 3 × 5 | 10,804.9 | 12,936.3 | 1.20× slower |
| argmin: axis=0, width 17, float64, columns, irregular **NumPy wins** | 4,097 × 17 | 19,983.3 | 23,867.7 | 1.19× slower |
| argmax: axis=0, width 32, float64, stepped, periodic **NumPy wins** | 4,097 × 32 | 293,687.7 | 350,423.0 | 1.19× slower |
| argmax: axis=0, width 64, float64, columns, irregular **NumPy wins** | 512 × 64 | 10,300.7 | 12,277.3 | 1.19× slower |
| argmax: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 4,097 × 17 | 110,478.0 | 131,579.7 | 1.19× slower |
| argmax: axis=0, width 32, float64, stepped, irregular **NumPy wins** | 4,097 × 32 | 294,595.7 | 350,782.6 | 1.19× slower |
| argmin: axis=0, width 2, float64, stepped, periodic **NumPy wins** | 4,097 × 2 | 7,741.8 | 9,174.6 | 1.19× slower |
| stack: rank 3, float64, column, axis=2 **NumPy wins** | 576 × 3 × 5 | 10,708.6 | 12,685.1 | 1.18× slower |
| argmax: axis=0, width 17, float64, packed, periodic **NumPy wins** | 4,097 × 17 | 110,949.0 | 131,359.0 | 1.18× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 10,629.4 | 12,572.9 | 1.18× slower |
| argmax: axis=0, width 9, float64, stepped, periodic **NumPy wins** | 4,097 × 9 | 62,266.0 | 73,613.7 | 1.18× slower |
| argmax: axis=0, width 9, float64, stepped, irregular **NumPy wins** | 4,097 × 9 | 62,366.0 | 73,731.7 | 1.18× slower |
| stack: rank 3, int64, column, axis=2 **NumPy wins** | 576 × 3 × 5 | 10,793.0 | 12,756.2 | 1.18× slower |
| argmax: axis=0, width 128, float64, reversed, periodic **NumPy wins** | 512 × 128 | 124,785.7 | 146,419.3 | 1.17× slower |
| argmax: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 4,097 × 17 | 132,482.3 | 155,435.6 | 1.17× slower |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 15,408.4 | 18,077.7 | 1.17× slower |
| argmin: axis=0, width 64, float64, columns, irregular **NumPy wins** | 512 × 64 | 10,334.0 | 12,118.3 | 1.17× slower |
| stack: rank 2, float64, column, axis=2 **NumPy wins** | 576 × 3 | 3,813.2 | 4,471.1 | 1.17× slower |
| argmax: axis=0, width 32, float64, stepped, irregular **NumPy wins** | 512 × 32 | 26,129.0 | 30,581.7 | 1.17× slower |
| stack: rank 2, int64, column, axis=2 **NumPy wins** | 576 × 3 | 3,822.7 | 4,464.0 | 1.17× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 10,616.0 | 12,393.1 | 1.17× slower |
| argmax: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 4,097 × 17 | 133,572.7 | 155,581.7 | 1.16× slower |
| argmax: axis=0, width 17, float64, columns, irregular **NumPy wins** | 4,097 × 17 | 20,156.3 | 23,436.0 | 1.16× slower |
| argmin: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 8,311.6 | 9,652.8 | 1.16× slower |
| argmax: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 4,097 × 17 | 113,410.6 | 131,616.7 | 1.16× slower |
| argmax: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 512 × 128 | 125,884.7 | 146,024.7 | 1.16× slower |
| argmax: axis=0, width 17, float64, packed, irregular **NumPy wins** | 4,097 × 17 | 113,791.3 | 131,386.3 | 1.15× slower |
| argmax: axis=0, width 64, float64, packed, irregular **NumPy wins** | 512 × 64 | 47,848.3 | 55,179.7 | 1.15× slower |
| argmin: axis=0, width 17, float64, packed, periodic **NumPy wins** | 512 × 17 | 8,434.6 | 9,684.0 | 1.15× slower |
| argmax: axis=0, width 2, float64, stepped, periodic **NumPy wins** | 4,097 × 2 | 7,709.5 | 8,811.8 | 1.14× slower |
| argmax: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 4,097 × 32 | 274,501.4 | 313,600.3 | 1.14× slower |
| stack: rank 3, float64, column, axis=1 **NumPy wins** | 576 × 3 × 5 | 10,617.5 | 12,116.0 | 1.14× slower |
| argmax: axis=0, width 9, float64, columns, irregular **NumPy wins** | 4,097 × 9 | 11,307.3 | 12,882.7 | 1.14× slower |
| argmin: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 512 × 17 | 8,542.9 | 9,728.3 | 1.14× slower |
| argmax: axis=0, width 128, float64, packed, irregular **NumPy wins** | 4,097 × 128 | 1,412,873.4 | 1,606,411.0 | 1.14× slower |
| argmax: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 8,315.3 | 9,443.5 | 1.14× slower |
| argmax: axis=0, width 128, float64, stepped, periodic **NumPy wins** | 512 × 128 | 133,534.7 | 151,652.7 | 1.14× slower |
| argmin: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 8,540.8 | 9,665.6 | 1.13× slower |
| argmax: axis=0, width 128, float64, stepped, irregular **NumPy wins** | 512 × 128 | 134,175.0 | 151,737.0 | 1.13× slower |
| argmin: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 8,525.7 | 9,641.0 | 1.13× slower |
| stack: rank 3, int64, column, axis=1 **NumPy wins** | 576 × 3 × 5 | 10,692.8 | 12,078.9 | 1.13× slower |
| argmax: axis=0, width 2, float64, stepped, irregular **NumPy wins** | 4,097 × 2 | 7,824.7 | 8,828.3 | 1.13× slower |
| argmin: axis=0, width 2, float64, stepped, irregular **NumPy wins** | 4,097 × 2 | 7,882.8 | 8,880.7 | 1.13× slower |
| argmax: axis=0, width 64, float64, packed, irregular **NumPy wins** | 4,097 × 64 | 620,508.6 | 698,909.0 | 1.13× slower |
| argmax: axis=0, width 3, float64, stepped, irregular **NumPy wins** | 4,097 × 3 | 12,774.9 | 14,327.6 | 1.12× slower |
| argmax: axis=0, width 64, float64, packed, periodic **NumPy wins** | 4,097 × 64 | 616,294.0 | 690,411.7 | 1.12× slower |
| argmin: axis=0, width 9, float64, columns, irregular **NumPy wins** | 4,097 × 9 | 11,375.3 | 12,630.0 | 1.11× slower |
| argmax: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 8,549.8 | 9,444.6 | 1.10× slower |
| Output reuse: subtract **Below 2.0×** | 99 × 331, float64, column-major input and output | 13,723.7 | 15,133.8 | 1.10× slower |
| asarray **NumPy wins** | 1,024 elements | 82.3 | 90.2 | 1.10× slower |
| Column-major output: subtract **NumPy wins** | 99 × 331, float64, transposed | 13,854.5 | 15,173.4 | 1.10× slower |
| argmin: axis=0, width 8, float64, columns, irregular **NumPy wins** | 4,097 × 8 | 10,221.0 | 11,189.7 | 1.09× slower |
| argmax: axis=0, width 64, float64, reversed, irregular **NumPy wins** | 4,097 × 64 | 616,966.7 | 673,343.0 | 1.09× slower |
| argmax: axis=0, width 3, float64, stepped, periodic **NumPy wins** | 4,097 × 3 | 12,559.4 | 13,698.5 | 1.09× slower |
| stack: rank 2, int64, column, axis=1 **NumPy wins** | 4,097 × 3 | 14,718.4 | 16,047.6 | 1.09× slower |
| argmax: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 8,572.8 | 9,345.6 | 1.09× slower |
| stack: rank 3, bool, contiguous, axis=1 **NumPy wins** | 576 × 3 × 5 | 7,646.5 | 8,329.8 | 1.09× slower |
| argmax: axis=0, width 32, float64, reversed, periodic **NumPy wins** | 4,097 × 32 | 274,679.4 | 298,993.3 | 1.09× slower |
| argmax: axis=0, width 17, float64, packed, periodic **NumPy wins** | 512 × 17 | 8,608.5 | 9,365.7 | 1.09× slower |
| stack: rank 2, float64, column, axis=1 **NumPy wins** | 4,097 × 3 | 14,614.0 | 15,865.0 | 1.09× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 39,907.0 | 43,307.0 | 1.09× slower |
| stack: rank 3, bool, contiguous, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 39,873.0 | 43,232.0 | 1.08× slower |
| argmax: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 512 × 17 | 8,584.2 | 9,306.4 | 1.08× slower |
| argmax: axis=0, width 32, float64, columns, irregular **NumPy wins** | 512 × 32 | 5,436.0 | 5,892.5 | 1.08× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 26,263.1 | 28,435.1 | 1.08× slower |
| argmin: axis=0, width 17, float64, packed, irregular **NumPy wins** | 512 × 17 | 8,861.4 | 9,580.5 | 1.08× slower |
| stack: rank 3, bool, reversed, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 40,035.3 | 43,279.0 | 1.08× slower |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 40,128.7 | 43,358.3 | 1.08× slower |
| argmax: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 4,097 × 64 | 759,265.7 | 817,344.3 | 1.08× slower |
| argmax: axis=0, width 8, float64, columns, irregular **NumPy wins** | 4,097 × 8 | 10,251.6 | 11,021.7 | 1.08× slower |
| argmax: axis=0, width 17, float64, packed, irregular **NumPy wins** | 512 × 17 | 8,740.5 | 9,373.9 | 1.07× slower |
| argmin: axis=0, width 32, float64, columns, irregular **NumPy wins** | 512 × 32 | 5,365.0 | 5,751.0 | 1.07× slower |
| argmax: axis=0, width 32, float64, packed, periodic **NumPy wins** | 4,097 × 32 | 276,744.6 | 296,065.0 | 1.07× slower |
| argmax: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 4,097 × 8 | 39,617.3 | 42,287.7 | 1.07× slower |
| stack: rank 3, bool, inner step, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 40,807.7 | 43,499.6 | 1.07× slower |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 14,115.1 | 15,045.1 | 1.07× slower |
| argmin: axis=0, width 4, float64, columns, irregular **NumPy wins** | 4,097 × 4 | 5,190.6 | 5,528.7 | 1.07× slower |
| argmin: axis=0, width 17, float64, packed, periodic **NumPy wins** | 4,097 × 17 | 110,910.7 | 118,022.0 | 1.06× slower |
| argmin: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 4,097 × 17 | 110,520.7 | 117,587.7 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.4 | 88.7 | 1.06× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 40,684.3 | 43,277.0 | 1.06× slower |
| argmax: axis=0, width 32, float64, packed, irregular **NumPy wins** | 4,097 × 32 | 276,988.6 | 294,567.3 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 82.1 | 87.2 | 1.06× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,813.9 | 8,295.8 | 1.06× slower |
| argmax: axis=0, width 4, float64, columns, irregular **NumPy wins** | 4,097 × 4 | 5,129.2 | 5,430.8 | 1.06× slower |
| argmin: axis=0, width 9, float64, stepped, irregular **NumPy wins** | 4,097 × 9 | 62,310.0 | 65,956.0 | 1.06× slower |
| Temporary arrays: subtract **NumPy wins** | 35,937 elements, float64, vector/scalar | 15,775.1 | 16,643.0 | 1.06× slower |
| argmax: axis=0, width 17, float64, columns, irregular **NumPy wins** | 512 × 17 | 3,188.2 | 3,360.7 | 1.05× slower |
| Arguments: rollaxis start **NumPy wins** | 512 × 1 × 3, float64 | 698.3 | 733.1 | 1.05× slower |
| argmax: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 4,097 × 9 | 45,988.7 | 48,263.7 | 1.05× slower |
| 2D reflected subtraction **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 3,241.1 | 3,390.5 | 1.05× slower |
| Arguments: rollaxis start **NumPy wins** | 8 × 1 × 3, float64 | 687.6 | 718.7 | 1.05× slower |
| argmax: axis=0, width 9, float64, packed, irregular **NumPy wins** | 4,097 × 9 | 45,212.6 | 47,195.7 | 1.04× slower |
| argmax: axis=0, width 8, float64, stepped, periodic **NumPy wins** | 4,097 × 8 | 58,377.0 | 60,935.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.1 | 86.7 | 1.04× slower |
| Temporary arrays: add **NumPy wins** | 9,801 × 3, float64, matrix/matrix | 21,357.5 | 22,270.9 | 1.04× slower |
| argmax: axis=0, width 9, float64, packed, periodic **NumPy wins** | 4,097 × 9 | 45,814.0 | 47,691.6 | 1.04× slower |
| argmin: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 4,097 × 17 | 113,471.0 | 117,808.0 | 1.04× slower |
| Column-major output: divide **NumPy wins** | 99 × 331, float64, transposed | 17,091.9 | 17,648.9 | 1.03× slower |
| argmin: axis=0, width 17, float64, packed, irregular **NumPy wins** | 4,097 × 17 | 113,931.0 | 117,503.0 | 1.03× slower |
| argmax: axis=0, width 8, float64, stepped, irregular **NumPy wins** | 4,097 × 8 | 59,176.0 | 61,002.0 | 1.03× slower |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 8,777.6 | 9,033.2 | 1.03× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 17,086.0 | 17,575.6 | 1.03× slower |
| argmax: axis=0, width 8, float64, packed, irregular **NumPy wins** | 4,097 × 8 | 39,458.7 | 40,564.7 | 1.03× slower |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 4,517.8 | 4,643.5 | 1.03× slower |
| Array method: transpose **NumPy wins** | 3 elements | 242.7 | 249.4 | 1.03× slower |
| Output reuse: stack: rank 1, bool, column, axis=1 **Below 2.0×** | 4,097 elements | 4,514.3 | 4,634.0 | 1.03× slower |
| stack: rank 1, bool, reversed, axis=0 **NumPy wins** | 4,097 elements | 4,540.0 | 4,658.7 | 1.03× slower |
| Output reuse: stack: rank 1, bool, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,518.6 | 4,618.6 | 1.02× slower |
| argmin: axis=0, width 2, float64, columns, irregular **NumPy wins** | 4,097 × 2 | 3,046.4 | 3,113.5 | 1.02× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 26,332.5 | 26,840.4 | 1.02× slower |
| Output reuse: divide **Below 2.0×** | 99 × 331, float64, column-major input and output | 17,199.5 | 17,521.6 | 1.02× slower |
| argmin: axis=0, width 3, float64, stepped, periodic **NumPy wins** | 4,097 × 3 | 12,505.9 | 12,727.9 | 1.02× slower |
| Temporary arrays: subtract **NumPy wins** | 9,801 elements, float64, vector/scalar | 4,345.6 | 4,405.5 | 1.01× slower |
| 2D reflected multiplication **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 3,283.0 | 3,326.6 | 1.01× slower |
| argmin: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 512 × 32 | 19,994.7 | 20,259.0 | 1.01× slower |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 17,240.5 | 17,466.6 | 1.01× slower |
| 2D reflected addition **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 3,312.5 | 3,355.5 | 1.01× slower |
| 2D reflected power **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 8,256.0 | 8,357.5 | 1.01× slower |
| argmin: axis=0, width 128, float64, columns, periodic **NumPy wins** | 4,097 × 128 | 211,204.0 | 213,569.7 | 1.01× slower |
| Output reuse: stack: rank 1, bool, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,568.1 | 4,615.5 | 1.01× slower |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,579.3 | 4,624.9 | 1.01× slower |
| argmin: axis=0, width 9, float64, stepped, periodic **NumPy wins** | 4,097 × 9 | 62,271.0 | 62,716.3 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 46.9 | 47.1 | 1.01× slower |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 8,857.7 | 8,897.8 | 1.00× slower |
| argmax: axis=0, width 64, float64, columns, periodic **NumPy wins** | 4,097 × 64 | 75,894.0 | 76,189.0 | 1.00× slower |
| argmax: axis=0, width 128, float64, columns, periodic **NumPy wins** | 4,097 × 128 | 211,643.7 | 212,342.7 | 1.00× slower |
| Output reuse: stack: rank 1, bool, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,623.0 | 4,637.5 | 1.00× slower |
| stack: rank 1, bool, inner step, axis=0 **NumPy wins** | 4,097 elements | 4,670.6 | 4,681.0 | 1.00× slower |
| argmin: axis=0, width 17, float64, columns, irregular **NumPy wins** | 512 × 17 | 3,212.3 | 3,219.3 | 1.00× slower |
| argmin: axis=0, width 3, float64, stepped, irregular **NumPy wins** | 4,097 × 3 | 12,775.3 | 12,786.4 | 1.00× slower |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 20,997.7 | 20,936.5 | 1.00× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 26,448.3 | 26,368.0 | 1.00× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 21,002.5 | 20,883.4 | 1.01× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 77,207.7 | 76,659.3 | 1.01× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 10,301.7 | 10,225.4 | 1.01× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,448,237.3 | 1,437,005.0 | 1.01× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 802,390.4 | 795,585.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,774.5 | 40,376.0 | 1.01× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 37,053.7 | 36,618.6 | 1.01× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,122.1 | 16,915.0 | 1.01× faster |
| arcsinh | 1,024 elements | 17,055.3 | 16,843.6 | 1.01× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 12,733.0 | 12,551.7 | 1.01× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 7,670.5 | 7,559.0 | 1.01× faster |
| minimum | 35,937 × 1, float64 | 14,681.9 | 14,459.8 | 1.02× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 37,075.0 | 36,503.3 | 1.02× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,319.6 | 5,234.1 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,185.5 | 40,472.5 | 1.02× faster |
| Array protocol: len | 1,024 int64 elements | 47.9 | 47.1 | 1.02× faster |
| sinh | 1,024 elements | 13,956.3 | 13,678.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,070.0 | 49,042.0 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,851.0 | 17,467.5 | 1.02× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,831,478.0 | 1,792,058.0 | 1.02× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 11,528.7 | 11,268.4 | 1.02× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 4,256.1 | 4,157.4 | 1.02× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 46,983.3 | 45,880.3 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,406.5 | 49,160.4 | 1.03× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,815.0 | 1,767.0 | 1.03× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 25,085.1 | 24,422.2 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 213.6 | 207.7 | 1.03× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 20,273.7 | 19,709.0 | 1.03× faster |
| log | 1,024 elements | 6,122.2 | 5,950.7 | 1.03× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 89,412.2 | 86,798.6 | 1.03× faster |
| pow | 1,024 elements | 16,925.2 | 16,427.5 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 9,474.7 | 9,193.0 | 1.03× faster |
| power | 1,024 elements | 16,937.0 | 16,422.3 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,423.0 | 20,764.9 | 1.03× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,559.6 | 4,418.6 | 1.03× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 366,991.6 | 355,018.6 | 1.03× faster |
| arctan | 1,024 elements | 6,285.2 | 6,078.4 | 1.03× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,589.5 | 1,536.5 | 1.03× faster |
| expm1 | 1,024 elements | 7,514.2 | 7,261.7 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,626.0 | 18,932.6 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,606.5 | 20,820.5 | 1.04× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 1,456,262.3 | 1,402,725.7 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,967.5 | 24,046.5 | 1.04× faster |
| log1p | 1,024 elements | 8,393.8 | 8,081.1 | 1.04× faster |
| 2D reflected remainder | 48 × 64 int64, contiguous, scalar 17 | 24,832.5 | 23,879.0 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,069.1 | 17,358.5 | 1.04× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 3,034.3 | 2,914.8 | 1.04× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,580.7 | 4,400.0 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,959.0 | 21,089.0 | 1.04× faster |
| 2D reflected remainder | 48 × 64 int64, reversed, scalar 17 | 25,628.0 | 24,596.0 | 1.04× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 4,275.4 | 4,101.4 | 1.04× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,591.9 | 4,399.3 | 1.04× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,213.0 | 1,161.5 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,255.5 | 24,174.0 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,589.9 | 20,665.0 | 1.04× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 20,364.6 | 19,488.6 | 1.04× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 20,416.3 | 19,521.6 | 1.05× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 22,542.1 | 21,522.8 | 1.05× faster |
| arctan2 | 1,024 elements | 16,711.4 | 15,953.9 | 1.05× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 867.5 | 825.0 | 1.05× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 962.5 | 915.0 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,759.6 | 59,640.8 | 1.05× faster |
| tan | 1,024 elements | 8,103.7 | 7,695.3 | 1.05× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,092.0 | 20,008.5 | 1.05× faster |
| sin | 1,024 elements | 6,817.2 | 6,465.5 | 1.05× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 1,921.0 | 1,820.5 | 1.06× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,033.0 | 18,029.0 | 1.06× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 10,754.9 | 10,186.9 | 1.06× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 4,906.1 | 4,646.5 | 1.06× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,539.8 | 5,246.3 | 1.06× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,412.9 | 5,116.7 | 1.06× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 11,259.6 | 10,639.9 | 1.06× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,415.6 | 5,116.1 | 1.06× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,091.5 | 1,031.0 | 1.06× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 729.6 | 688.9 | 1.06× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,920.3 | 4,644.8 | 1.06× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 2,198.2 | 2,074.9 | 1.06× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 39,662.3 | 37,384.0 | 1.06× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 4,836.8 | 4,557.3 | 1.06× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 32,385.3 | 30,498.6 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,897.0 | 18,717.5 | 1.06× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,724.5 | 26,064.0 | 1.06× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 894.5 | 839.9 | 1.06× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 39,565.3 | 37,121.7 | 1.07× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 367,505.7 | 344,321.6 | 1.07× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 32,698.7 | 30,608.7 | 1.07× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 47,252.0 | 44,119.0 | 1.07× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 512 × 8 | 4,965.7 | 4,632.8 | 1.07× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,680.5 | 5,297.7 | 1.07× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,596.0 | 5,215.0 | 1.07× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,789.4 | 17,509.4 | 1.07× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 915.0 | 852.5 | 1.07× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 13,681.7 | 12,747.2 | 1.07× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,729.7 | 4,405.0 | 1.07× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 19,856.0 | 18,490.2 | 1.07× faster |
| arccos | 1,024 elements | 6,351.5 | 5,912.6 | 1.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,019.5 | 17,705.0 | 1.07× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 512 × 32 | 19,807.8 | 18,417.8 | 1.08× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 9,166.1 | 8,519.6 | 1.08× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 6,420.7 | 5,966.4 | 1.08× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,102.4 | 2,881.0 | 1.08× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 20,569.5 | 19,078.0 | 1.08× faster |
| log2 | 1,024 elements | 7,454.1 | 6,911.7 | 1.08× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 80,218.0 | 74,344.3 | 1.08× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 9,951.9 | 9,222.9 | 1.08× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,184,056.8 | 1,095,707.4 | 1.08× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,929.3 | 9,185.6 | 1.08× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 10,020.5 | 9,269.8 | 1.08× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 1,519.8 | 1,405.4 | 1.08× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,549.7 | 5,124.0 | 1.08× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,796.5 | 17,346.0 | 1.08× faster |
| log10 | 1,024 elements | 9,399.7 | 8,671.3 | 1.08× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 9,954.8 | 9,175.4 | 1.08× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,706.4 | 5,259.2 | 1.09× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,668.4 | 5,220.9 | 1.09× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 2,252.7 | 2,074.4 | 1.09× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 39,429.6 | 36,307.6 | 1.09× faster |
| Array method: tolist | 1,024 elements | 13,921.2 | 12,804.1 | 1.09× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 58,365.6 | 53,576.7 | 1.09× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 11,173.3 | 10,255.0 | 1.09× faster |
| sin out **Below 2.0×** | 512 elements | 3,993.8 | 3,660.6 | 1.09× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 11,146.7 | 10,216.0 | 1.09× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,190,429.4 | 1,090,798.6 | 1.09× faster |
| arcsin | 1,024 elements | 6,246.0 | 5,716.9 | 1.09× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 34,027.3 | 31,121.7 | 1.09× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 69,212.7 | 63,268.4 | 1.09× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 651.5 | 595.2 | 1.09× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 20,994.5 | 19,173.0 | 1.10× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 10,179.1 | 9,282.0 | 1.10× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 762,865.2 | 695,232.4 | 1.10× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,157.9 | 9,256.9 | 1.10× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 45,244.7 | 41,161.4 | 1.10× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,006.5 | 915.0 | 1.10× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 46,091.3 | 41,818.7 | 1.10× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 6,306.6 | 5,721.8 | 1.10× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 10,613.2 | 9,628.1 | 1.10× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 59,175.3 | 53,681.0 | 1.10× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 237,262.4 | 215,013.4 | 1.10× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 9,259.0 | 8,389.6 | 1.10× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,591.5 | 2,347.8 | 1.10× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,193,761.2 | 1,081,116.8 | 1.10× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 5,028.0 | 4,552.5 | 1.10× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 512 × 32 | 20,366.0 | 18,434.2 | 1.10× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 4,528.6 | 4,097.3 | 1.11× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 39,672.7 | 35,868.0 | 1.11× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 86,442.0 | 78,131.7 | 1.11× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,588.3 | 2,338.4 | 1.11× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 26,174.5 | 23,621.0 | 1.11× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,701.9 | 5,144.5 | 1.11× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,610.9 | 2,352.6 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.6 | 123.1 | 1.11× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 22,229.2 | 20,014.5 | 1.11× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 5,112.8 | 4,599.0 | 1.11× faster |
| cos | 1,024 elements | 7,600.7 | 6,827.3 | 1.11× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 2,197.5 | 1,973.7 | 1.11× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 849.5 | 762.9 | 1.11× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,771.0 | 5,182.2 | 1.11× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 512 × 64 | 47,940.7 | 43,038.3 | 1.11× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 34,900.3 | 31,329.3 | 1.11× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 6,083.2 | 5,456.5 | 1.11× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 35,937 × 2 × 3 | 236,090.2 | 211,596.2 | 1.12× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 3,378.4 | 3,025.2 | 1.12× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,623.0 | 2,348.0 | 1.12× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 26,113.3 | 23,360.6 | 1.12× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 3,448.7 | 3,084.1 | 1.12× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,505.0 | 19,221.5 | 1.12× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 2,241.0 | 2,002.8 | 1.12× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 14,383.2 | 12,850.8 | 1.12× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 10,233.6 | 9,143.0 | 1.12× faster |
| Array method: tolist | 3 elements | 126.9 | 113.3 | 1.12× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,410.0 | 4,828.3 | 1.12× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 2,191.8 | 1,955.2 | 1.12× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 268.5 | 239.3 | 1.12× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 7,452.0 | 6,643.5 | 1.12× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 5,125.2 | 4,567.0 | 1.12× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,417.8 | 6,594.8 | 1.12× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 781,255.2 | 694,277.2 | 1.13× faster |
| Arguments: asarray copy | 8 × 3, float64 | 124.8 | 110.9 | 1.13× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 6,485.3 | 5,759.7 | 1.13× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 495.7 | 440.2 | 1.13× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 513.8 | 456.0 | 1.13× faster |
| 2D reflected true division | 48 × 64 int64, reversed, scalar 17 | 4,837.0 | 4,289.4 | 1.13× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,204,516.2 | 1,068,063.6 | 1.13× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 21,374.0 | 18,936.0 | 1.13× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 10,175.0 | 9,013.3 | 1.13× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 140.2 | 123.9 | 1.13× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 39,605.0 | 34,994.0 | 1.13× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 291,570.7 | 257,471.7 | 1.13× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 2,214.2 | 1,954.6 | 1.13× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,482.3 | 4,833.7 | 1.13× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 21,588.3 | 19,024.3 | 1.13× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 7,534.9 | 6,636.7 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 139.1 | 122.5 | 1.14× faster |
| Arguments: identity dtype | 512 × 512, int64 | 43,337.4 | 38,113.5 | 1.14× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 512 × 32 | 20,295.7 | 17,843.3 | 1.14× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,646.2 | 2,325.2 | 1.14× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 10,161.7 | 8,926.6 | 1.14× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,557.5 | 6,635.6 | 1.14× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 19,872.5 | 17,437.7 | 1.14× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 18,463.6 | 16,188.5 | 1.14× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,676.7 | 2,345.6 | 1.14× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,673.5 | 2,341.0 | 1.14× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 45,785.7 | 40,081.0 | 1.14× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,936.5 | 14,812.5 | 1.14× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 8,587.2 | 7,509.4 | 1.14× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 512 × 32 | 19,849.0 | 17,356.0 | 1.14× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 5,217.1 | 4,555.2 | 1.15× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 276,190.0 | 241,015.6 | 1.15× faster |
| divmod | 1,024 elements | 9,985.1 | 8,701.1 | 1.15× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 296,035.0 | 257,770.7 | 1.15× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 478.0 | 414.6 | 1.15× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 540.9 | 469.0 | 1.15× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,909.0 | 5,121.5 | 1.15× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 14,364.9 | 12,450.0 | 1.15× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,705.0 | 2,342.6 | 1.15× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 459.1 | 397.4 | 1.16× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 134,475.7 | 116,315.7 | 1.16× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 470.1 | 406.1 | 1.16× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 4,097 × 3 × 9 | 153,549.3 | 132,645.0 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,743.0 | 2,368.4 | 1.16× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 450.4 | 388.8 | 1.16× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,179.8 | 1,880.5 | 1.16× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 10,286.7 | 8,873.3 | 1.16× faster |
| Array method: transpose | 1,024 elements | 238.5 | 205.6 | 1.16× faster |
| Arguments: array copy | 8 × 3, float64 | 128.4 | 110.6 | 1.16× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 4,097 × 3 × 9 | 146,218.0 | 125,823.0 | 1.16× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 616,256.0 | 529,984.7 | 1.16× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 5,445.5 | 4,680.4 | 1.16× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 4,097 × 3 × 9 | 146,263.0 | 125,699.0 | 1.16× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 78,424.3 | 67,341.0 | 1.16× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 78,256.0 | 67,147.7 | 1.17× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 5,473.3 | 4,693.3 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 175.4 | 150.4 | 1.17× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 154,496.4 | 132,428.4 | 1.17× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 4,097 × 9 | 50,062.4 | 42,900.7 | 1.17× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 21,254.3 | 18,196.7 | 1.17× faster |
| Array protocol: reversed | 3 int64 elements | 286.5 | 245.1 | 1.17× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 152,612.3 | 130,078.0 | 1.17× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 3,488,178.3 | 2,971,354.3 | 1.17× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 9,591.5 | 8,167.6 | 1.17× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 4,097 × 9 | 50,410.4 | 42,926.0 | 1.17× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 145,193.3 | 123,422.0 | 1.18× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 145,247.0 | 123,460.0 | 1.18× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,439.5 | 14,820.5 | 1.18× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 4,097 × 9 | 50,414.4 | 42,841.7 | 1.18× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 145,304.0 | 123,445.7 | 1.18× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 4,097 × 9 | 50,552.7 | 42,922.3 | 1.18× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 3,324,608.7 | 2,819,656.0 | 1.18× faster |
| exp | 1,024 elements | 6,032.0 | 5,115.2 | 1.18× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 39,601.3 | 33,564.7 | 1.18× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 **Below 2.0×** | 4,097 × 3 | 41,334.7 | 34,919.6 | 1.18× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,311.3 | 5,326.9 | 1.18× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 133,187.0 | 112,390.0 | 1.19× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,422.7 | 4,567.7 | 1.19× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,835.0 | 6,597.5 | 1.19× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 17,994.4 | 15,143.8 | 1.19× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 22,483.9 | 18,919.0 | 1.19× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,414.9 | 4,556.2 | 1.19× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 512 × 3 × 9 | 20,048.9 | 16,862.1 | 1.19× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 39,768.0 | 33,446.0 | 1.19× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 7,931.9 | 6,666.8 | 1.19× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 11,275.5 | 9,474.3 | 1.19× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 5,556.5 | 4,660.7 | 1.19× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 9,268.5 | 7,772.4 | 1.19× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 146,348.0 | 122,684.7 | 1.19× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 154,392.0 | 129,159.7 | 1.20× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 146,402.4 | 122,469.0 | 1.20× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 5,556.9 | 4,644.9 | 1.20× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 50,095.0 | 41,862.6 | 1.20× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 3,106.5 | 2,595.4 | 1.20× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 512 × 3 × 9 | 20,237.7 | 16,883.0 | 1.20× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,169.5 | 1,809.0 | 1.20× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 50,281.0 | 41,914.7 | 1.20× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,298.7 | 1,915.4 | 1.20× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 448.2 | 372.4 | 1.20× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 84,252.4 | 69,903.7 | 1.21× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 19,910.0 | 16,512.4 | 1.21× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 276,756.0 | 229,521.7 | 1.21× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 83,774.0 | 69,468.7 | 1.21× faster |
| Array method: tobytes | 3 elements | 107.1 | 88.8 | 1.21× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 50,557.0 | 41,891.4 | 1.21× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 125,842.7 | 104,172.0 | 1.21× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 3,152.9 | 2,609.3 | 1.21× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 50,444.7 | 41,738.0 | 1.21× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 20,405.9 | 16,853.3 | 1.21× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 149,563.7 | 123,424.3 | 1.21× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 146,041.4 | 120,476.4 | 1.21× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 9,517.5 | 7,850.1 | 1.21× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 20,407.9 | 16,826.0 | 1.21× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 20,660.8 | 17,026.0 | 1.21× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 274,332.7 | 225,937.7 | 1.21× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 5,637.4 | 4,640.3 | 1.21× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,232.7 | 4,306.5 | 1.22× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 146,349.3 | 120,436.3 | 1.22× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 50,232.0 | 41,318.0 | 1.22× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 8,839.8 | 7,270.9 | 1.22× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 19,978.1 | 16,428.4 | 1.22× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 5,632.3 | 4,623.6 | 1.22× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 49,991.7 | 41,037.3 | 1.22× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 110,900.0 | 91,026.0 | 1.22× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 126,463.0 | 103,794.7 | 1.22× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 83,594.3 | 68,527.6 | 1.22× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 84,183.3 | 68,954.0 | 1.22× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 48,234.6 | 39,506.8 | 1.22× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 14,074.1 | 11,524.3 | 1.22× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 50,089.0 | 41,003.3 | 1.22× faster |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 513.5 | 420.1 | 1.22× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 47,703.3 | 38,988.7 | 1.22× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 613,545.6 | 500,655.3 | 1.23× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 47,045.0 | 38,374.0 | 1.23× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 8,827.1 | 7,197.8 | 1.23× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 20,232.3 | 16,492.7 | 1.23× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,099.0 | 1,711.0 | 1.23× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 616,013.7 | 501,634.3 | 1.23× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 155,285.3 | 126,352.0 | 1.23× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 6,275.9 | 5,103.0 | 1.23× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 111,073.0 | 90,205.0 | 1.23× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 15,416.8 | 12,511.1 | 1.23× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 108,341.3 | 87,854.0 | 1.23× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 4,967.9 | 4,028.2 | 1.23× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 **Below 2.0×** | 4,097 × 3 | 43,091.5 | 34,919.8 | 1.23× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 50,096.0 | 40,577.0 | 1.23× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 50,264.3 | 40,703.3 | 1.23× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 154,342.3 | 124,983.0 | 1.23× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 64,237.0 | 52,005.0 | 1.24× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 939.5 | 760.5 | 1.24× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 22,270.7 | 18,011.3 | 1.24× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 14,146.5 | 11,428.6 | 1.24× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 154,441.3 | 124,592.3 | 1.24× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 62,148.4 | 50,122.0 | 1.24× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 14,150.5 | 11,407.6 | 1.24× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,260.0 | 1,820.8 | 1.24× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 20,297.1 | 16,327.3 | 1.24× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 20,061.1 | 16,135.1 | 1.24× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 7,562.2 | 6,072.9 | 1.25× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,272.3 | 4,233.3 | 1.25× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 124,353.0 | 99,846.0 | 1.25× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 13,057.7 | 10,480.7 | 1.25× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 7,538.0 | 6,047.3 | 1.25× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 **Below 2.0×** | 4,097 × 3 | 43,528.5 | 34,913.6 | 1.25× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,946.5 | 1,561.0 | 1.25× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 20,462.9 | 16,376.1 | 1.25× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 5,796.9 | 4,638.5 | 1.25× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 125,066.3 | 100,013.0 | 1.25× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 20,269.0 | 16,206.3 | 1.25× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 15,352.1 | 12,261.9 | 1.25× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 146,235.0 | 116,723.0 | 1.25× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,283.2 | 1,820.0 | 1.25× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 5,768.8 | 4,595.9 | 1.26× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 112,161.3 | 89,262.0 | 1.26× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 20,160.3 | 16,043.4 | 1.26× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 14,365.1 | 11,419.1 | 1.26× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,004.7 | 1,593.3 | 1.26× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 985.0 | 782.5 | 1.26× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 590,738.4 | 469,064.2 | 1.26× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 153,193.7 | 121,594.3 | 1.26× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 19,924.4 | 15,787.6 | 1.26× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,105.0 | 2,459.0 | 1.26× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 1,547.8 | 1,225.5 | 1.26× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 22,612.3 | 17,874.5 | 1.27× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 17,550.8 | 13,871.9 | 1.27× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,307.1 | 1,822.2 | 1.27× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 20,304.3 | 16,027.8 | 1.27× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,292.9 | 1,809.9 | 1.27× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 12,985.4 | 10,244.4 | 1.27× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,252.0 | 51,465.4 | 1.27× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 615,155.7 | 484,646.0 | 1.27× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,373,307.4 | 1,081,827.6 | 1.27× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 7,489.0 | 5,899.4 | 1.27× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 50,360.7 | 39,655.7 | 1.27× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 92,976.6 | 73,141.3 | 1.27× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,366,618.8 | 1,074,557.8 | 1.27× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 7,548.0 | 5,925.8 | 1.27× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 17,616.0 | 13,818.6 | 1.27× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,472.6 | 45,859.7 | 1.28× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 7,445.9 | 5,837.2 | 1.28× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 935.0 | 732.5 | 1.28× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 **Below 2.0×** | 576 × 3 × 5 | 22,659.0 | 17,715.4 | 1.28× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 7,532.5 | 5,888.7 | 1.28× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,201.2 | 1,718.1 | 1.28× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,334.0 | 1,820.4 | 1.28× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,321.1 | 1,809.4 | 1.28× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 22,718.5 | 17,706.4 | 1.28× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 7,727.6 | 6,012.3 | 1.29× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 3,164.1 | 2,461.2 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,304.9 | 9,568.7 | 1.29× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 572,515.8 | 445,130.0 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,331.7 | 9,585.9 | 1.29× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 50,050.7 | 38,899.3 | 1.29× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,352.9 | 1,827.3 | 1.29× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 571,485.0 | 443,660.6 | 1.29× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 566,185.2 | 438,782.6 | 1.29× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 146,195.3 | 113,190.0 | 1.29× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 7,605.5 | 5,881.4 | 1.29× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 50,099.3 | 38,714.3 | 1.29× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 14,671.4 | 11,329.4 | 1.29× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,044.0 | 805.5 | 1.30× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 50,321.7 | 38,817.6 | 1.30× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 100,269.0 | 77,301.4 | 1.30× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 96,232.3 | 74,185.0 | 1.30× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 20,195.3 | 15,536.1 | 1.30× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 49,383.0 | 37,986.4 | 1.30× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,370.7 | 1,823.6 | 1.30× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 20,069.7 | 15,431.6 | 1.30× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, float64, column-major input and output | 559.9 | 430.2 | 1.30× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 13,920.0 | 10,691.3 | 1.30× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 274,314.7 | 210,516.3 | 1.30× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 23,261.5 | 17,849.2 | 1.30× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 7,595.5 | 5,827.0 | 1.30× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,395.8 | 1,836.8 | 1.30× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 7,877.3 | 6,038.8 | 1.30× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 576,325.0 | 441,344.2 | 1.31× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 5,732.2 | 4,378.5 | 1.31× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 5,935.6 | 4,533.3 | 1.31× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 12,200.3 | 9,315.9 | 1.31× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 6,474.5 | 4,943.8 | 1.31× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 14,092.1 | 10,753.1 | 1.31× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 13,976.4 | 10,653.5 | 1.31× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 5,939.2 | 4,526.9 | 1.31× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 7,446.4 | 5,672.4 | 1.31× faster |
| Column-major output: add | 16 × 8, float64, transposed | 528.0 | 401.8 | 1.31× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 14,107.7 | 10,732.0 | 1.31× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 6,489.6 | 4,928.4 | 1.32× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 10,765.6 | 8,172.1 | 1.32× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 5,777.3 | 4,381.0 | 1.32× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 7,756.8 | 5,877.4 | 1.32× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 7,793.0 | 5,896.7 | 1.32× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 556.3 | 420.5 | 1.32× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 2,134.4 | 1,613.0 | 1.32× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 10,825.9 | 8,164.7 | 1.33× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,429.9 | 1,832.2 | 1.33× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 14,874.2 | 11,210.8 | 1.33× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 48,435.3 | 36,494.7 | 1.33× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 69,758.3 | 52,437.3 | 1.33× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 69,419.7 | 52,147.7 | 1.33× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 69,550.7 | 52,238.7 | 1.33× faster |
| Output reuse: subtract **Below 2.0×** | 15 × 9, float64, column-major input and output | 562.1 | 421.6 | 1.33× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 727.5 | 545.4 | 1.33× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 723.3 | 542.2 | 1.33× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 662,365.1 | 496,119.3 | 1.34× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 622.1 | 465.9 | 1.34× faster |
| Arguments: astype copy | 512 × 3, float64 | 157.6 | 118.1 | 1.34× faster |
| sqrt | 1,024 elements | 1,149.5 | 860.6 | 1.34× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 12,088.1 | 9,046.2 | 1.34× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 835,210.4 | 624,424.0 | 1.34× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 577.8 | 431.6 | 1.34× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 70,129.0 | 52,360.4 | 1.34× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,452.3 | 1,830.9 | 1.34× faster |
| Array method: reshape | 1,024 elements | 238.3 | 177.8 | 1.34× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 50,169.0 | 37,411.7 | 1.34× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 651,068.1 | 484,491.7 | 1.34× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 7,391.2 | 5,498.2 | 1.34× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 10,731.9 | 7,983.3 | 1.34× faster |
| Arguments: empty dtype | 8 × 3, int64 | 264.9 | 197.0 | 1.34× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 9,327.1 | 6,931.6 | 1.35× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 38,324.2 | 28,431.4 | 1.35× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 3,261.4 | 2,417.8 | 1.35× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 98,652.3 | 73,085.3 | 1.35× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 38,226.2 | 28,303.5 | 1.35× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 67,552.3 | 50,006.7 | 1.35× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 3,327.4 | 2,462.9 | 1.35× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 269.8 | 199.6 | 1.35× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 51,797.6 | 38,288.0 | 1.35× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,370.3 | 3,229.9 | 1.35× faster |
| square | 3 elements | 387.2 | 285.6 | 1.36× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 531,357.0 | 391,661.8 | 1.36× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,506.6 | 1,846.4 | 1.36× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 1,834.5 | 1,349.0 | 1.36× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 67,873.3 | 49,910.3 | 1.36× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 3,291.6 | 2,417.3 | 1.36× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 15,093.4 | 11,072.9 | 1.36× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 9,377.5 | 6,869.0 | 1.37× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 574,073.0 | 420,275.4 | 1.37× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 15,077.3 | 11,026.5 | 1.37× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 10,900.7 | 7,963.6 | 1.37× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 50,837.6 | 37,137.3 | 1.37× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 531,627.2 | 387,810.5 | 1.37× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 7,171.5 | 5,230.7 | 1.37× faster |
| Arguments: astype copy | 8 × 3, float64 | 146.4 | 106.5 | 1.37× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 132,709.3 | 96,534.7 | 1.37× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 9,111.0 | 6,620.5 | 1.38× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 1,363.2 | 990.6 | 1.38× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,395.6 | 3,192.9 | 1.38× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,470.5 | 1,068.0 | 1.38× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,599.0 | 1,160.0 | 1.38× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 490.7 | 355.5 | 1.38× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 657,496.5 | 475,725.2 | 1.38× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 573,696.8 | 415,020.2 | 1.38× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 7,607.2 | 5,495.5 | 1.38× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 7,625.5 | 5,508.0 | 1.38× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 569,492.8 | 410,089.4 | 1.39× faster |
| Output reuse: square **Below 2.0×** | 8 × 3, float64 | 333.1 | 239.8 | 1.39× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 133,597.6 | 96,124.4 | 1.39× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,473,233.0 | 1,059,887.7 | 1.39× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 66,412.0 | 47,759.0 | 1.39× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 2,744.9 | 1,973.5 | 1.39× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 5,271.8 | 3,787.4 | 1.39× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 67,905.0 | 48,712.3 | 1.39× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 4,488.8 | 3,219.5 | 1.39× faster |
| arange: float stop | 10,000 elements | 5,513.4 | 3,938.4 | 1.40× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 15,174.7 | 10,839.7 | 1.40× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 541,862.6 | 386,922.7 | 1.40× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 66,326.0 | 47,355.0 | 1.40× faster |
| Output reuse: multiply **Below 2.0×** | 15 × 9, float64, column-major input and output | 581.9 | 414.7 | 1.40× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,335.5 | 951.0 | 1.40× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 463,186.7 | 329,604.0 | 1.41× faster |
| Output reuse: trunc **Below 2.0×** | 8 × 3, float64 | 335.0 | 238.0 | 1.41× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,380,043.8 | 979,784.8 | 1.41× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,605.5 | 1,139.6 | 1.41× faster |
| Column-major output: multiply | 15 × 9, float64, transposed | 659.1 | 467.8 | 1.41× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,352,617.8 | 959,654.0 | 1.41× faster |
| Column-major output: subtract | 15 × 9, float64, transposed | 622.8 | 441.8 | 1.41× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 15,374.0 | 10,883.2 | 1.41× faster |
| Arguments: full array fill | 8 × 3, float64 | 680.1 | 481.4 | 1.41× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 67,376.7 | 47,661.3 | 1.41× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 844,810.5 | 596,616.8 | 1.42× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 50,090.0 | 35,366.0 | 1.42× faster |
| Column-major output: add | 15 × 9, float64, transposed | 673.2 | 475.2 | 1.42× faster |
| arange: integer step float dtype | 10,000 elements | 5,483.0 | 3,862.7 | 1.42× faster |
| Array method: ravel | 1,024 elements | 140.3 | 98.8 | 1.42× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 2,805.2 | 1,974.5 | 1.42× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 550,374.2 | 387,306.1 | 1.42× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 834,657.9 | 587,178.9 | 1.42× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 8,348.6 | 5,853.0 | 1.43× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 840,139.8 | 588,413.3 | 1.43× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 9,185.1 | 6,428.4 | 1.43× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 14,997.3 | 10,494.3 | 1.43× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,389,514.2 | 971,091.8 | 1.43× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 11,962.6 | 8,339.9 | 1.43× faster |
| arange: float dtype | 10,000 elements | 5,493.2 | 3,820.9 | 1.44× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 8,412.6 | 5,847.0 | 1.44× faster |
| Arguments: ravel multi index modes | 8 elements | 1,058.0 | 735.2 | 1.44× faster |
| arange: descending float | 10,000 elements | 5,547.0 | 3,851.2 | 1.44× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 16,859.9 | 11,703.5 | 1.44× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 9,294.0 | 6,449.2 | 1.44× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 3,385.1 | 2,348.9 | 1.44× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,538.0 | 2,453.5 | 1.44× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 95,967.8 | 66,547.4 | 1.44× faster |
| arange: fractional step | 10,000 elements | 5,553.0 | 3,848.6 | 1.44× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,086,736.4 | 752,316.8 | 1.44× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 11,954.7 | 8,269.7 | 1.45× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 12,094.8 | 8,353.7 | 1.45× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 72,843.4 | 50,281.4 | 1.45× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,378,408.8 | 949,701.2 | 1.45× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,535.0 | 2,434.9 | 1.45× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 334.8 | 230.4 | 1.45× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 9,543.9 | 6,565.9 | 1.45× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 14,657.4 | 10,077.0 | 1.45× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 1,429.0 | 981.0 | 1.46× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 **Below 2.0×** | 576 × 3 | 7,890.7 | 5,414.7 | 1.46× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 8,299.4 | 5,693.4 | 1.46× faster |
| float64 | scalar 1,024 | 132.3 | 90.7 | 1.46× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,374.5 | 942.0 | 1.46× faster |
| isfinite | 1,024 elements | 623.5 | 427.3 | 1.46× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 8,427.0 | 5,774.7 | 1.46× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 1,489,699.7 | 1,020,790.3 | 1.46× faster |
| float64 | scalar 3 | 132.4 | 90.5 | 1.46× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 321.9 | 219.8 | 1.46× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 14,706.3 | 10,033.9 | 1.47× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 9,186.4 | 6,264.8 | 1.47× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 8,311.6 | 5,666.1 | 1.47× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,804.1 | 8,723.5 | 1.47× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 67,496.7 | 45,945.0 | 1.47× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,253.5 | 853.0 | 1.47× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 770,309.3 | 524,142.3 | 1.47× faster |
| floor | 1,024 elements | 623.1 | 424.0 | 1.47× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,177.4 | 8,283.8 | 1.47× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,287.4 | 2,235.7 | 1.47× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 14,685.6 | 9,974.1 | 1.47× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 68,106.3 | 46,256.0 | 1.47× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 3,865.3 | 2,621.7 | 1.47× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 618.4 | 418.9 | 1.48× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 **Below 2.0×** | 576 × 3 | 8,018.2 | 5,427.0 | 1.48× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 953.6 | 644.8 | 1.48× faster |
| sqrt out **Below 2.0×** | 512 elements | 774.7 | 523.4 | 1.48× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 3,874.4 | 2,617.1 | 1.48× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 **Below 2.0×** | 576 × 3 | 7,971.9 | 5,382.5 | 1.48× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 8,396.0 | 5,667.9 | 1.48× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 663,456.5 | 447,385.9 | 1.48× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,105,565.6 | 744,125.0 | 1.49× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 9,234.3 | 6,213.7 | 1.49× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 841,846.2 | 565,651.6 | 1.49× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 14,904.1 | 9,987.1 | 1.49× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,295.3 | 2,205.2 | 1.49× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 14,606.1 | 9,773.0 | 1.49× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 17,211.8 | 11,515.5 | 1.49× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 12,146.1 | 8,106.3 | 1.50× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 306,122.6 | 204,238.0 | 1.50× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 150,507.7 | 100,382.6 | 1.50× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 6,464.0 | 4,309.5 | 1.50× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 6,479.6 | 4,317.5 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,306.5 | 870.0 | 1.50× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 870,468.6 | 579,003.0 | 1.50× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 14,369.0 | 9,554.0 | 1.50× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 151,119.3 | 100,377.0 | 1.51× faster |
| ceil | 1,024 elements | 629.2 | 417.9 | 1.51× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 14,662.0 | 9,729.6 | 1.51× faster |
| integer divide | 1,024 elements, int64 | 2,353.3 | 1,561.6 | 1.51× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 147,499.0 | 97,706.3 | 1.51× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 305,319.8 | 202,000.6 | 1.51× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 14,806.3 | 9,787.9 | 1.51× faster |
| true divide | 1,024 elements | 946.7 | 623.6 | 1.52× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 154,035.3 | 101,459.7 | 1.52× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,114,578.2 | 733,970.6 | 1.52× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,325.0 | 872.0 | 1.52× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,904.2 | 1,252.7 | 1.52× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,116,173.4 | 733,971.8 | 1.52× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,905.3 | 1,252.8 | 1.52× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 856,471.2 | 562,990.0 | 1.52× faster |
| divide | 1,024 elements | 952.4 | 625.9 | 1.52× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,957,146.4 | 1,942,840.6 | 1.52× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 154,267.6 | 101,331.3 | 1.52× faster |
| Output reuse: floor divide **Below 2.0×** | 8 × 3, float64 | 760.4 | 498.1 | 1.53× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 148,441.3 | 97,184.3 | 1.53× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 569.8 | 372.9 | 1.53× faster |
| Array method: reshape | 3 elements | 238.6 | 155.9 | 1.53× faster |
| Arguments: ravel multi index modes | 512 elements | 3,697.5 | 2,414.8 | 1.53× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 17,166.9 | 11,182.5 | 1.54× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 6,340.1 | 4,125.2 | 1.54× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 14,161.6 | 9,201.4 | 1.54× faster |
| integer true divide | 1,024 elements, int64 | 2,407.7 | 1,563.3 | 1.54× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,945.8 | 1,263.2 | 1.54× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,982.2 | 1,285.2 | 1.54× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,942.9 | 1,258.9 | 1.54× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 3,047.3 | 1,974.0 | 1.54× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,955.8 | 1,266.6 | 1.54× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,952.5 | 1,263.4 | 1.55× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 3,044.9 | 1,970.2 | 1.55× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 12,249.0 | 7,906.5 | 1.55× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 28,253.1 | 18,216.7 | 1.55× faster |
| subtract | 1,024 elements | 743.3 | 478.9 | 1.55× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 497,441.3 | 320,257.2 | 1.55× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 7,539.0 | 4,842.2 | 1.56× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,962.0 | 1,259.0 | 1.56× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,582.3 | 6,787.7 | 1.56× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 10,696.2 | 6,855.7 | 1.56× faster |
| normalize | 1,024 elements | 2,703.5 | 1,731.5 | 1.56× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 395,189.9 | 253,019.3 | 1.56× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,602.6 | 6,784.5 | 1.56× faster |
| Column-major output: square | 15 × 9, float64, transposed | 656.5 | 419.4 | 1.57× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 12,010.4 | 7,659.8 | 1.57× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,382.3 | 881.5 | 1.57× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 456.0 | 290.7 | 1.57× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 8 by 35,937 × 1, float64/float64 | 396,740.0 | 252,859.5 | 1.57× faster |
| integer negative | 1,024 elements, int64 | 520.9 | 331.8 | 1.57× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 329,487.7 | 209,761.5 | 1.57× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,949.9 | 1,241.3 | 1.57× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,377.2 | 876.2 | 1.57× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,964.6 | 1,248.8 | 1.57× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 590.7 | 375.4 | 1.57× faster |
| absolute | 1,024 elements | 605.7 | 384.7 | 1.57× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 17,248.5 | 10,953.6 | 1.57× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 326,306.5 | 207,213.8 | 1.57× faster |
| iterable | 3 elements | 132.2 | 83.8 | 1.58× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 13,875.8 | 8,792.9 | 1.58× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 19,984.0 | 12,655.4 | 1.58× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,234.9 | 782.0 | 1.58× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 512 × 3 × 9 | 20,625.6 | 13,059.1 | 1.58× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 7,398.3 | 4,680.8 | 1.58× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 266,148.4 | 168,337.9 | 1.58× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 159,867.3 | 101,098.7 | 1.58× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,189.5 | 1,384.6 | 1.58× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 344,218.9 | 217,315.7 | 1.58× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 512 × 9 | 7,573.0 | 4,780.9 | 1.58× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 5,104.2 | 3,221.0 | 1.58× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 491.3 | 310.0 | 1.58× faster |
| Arguments: empty dtype | 512 × 3, int64 | 326.6 | 205.9 | 1.59× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 76,800.0 | 48,423.3 | 1.59× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 155,105.7 | 97,750.7 | 1.59× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 52,740.3 | 33,220.7 | 1.59× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 267,160.2 | 168,260.5 | 1.59× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 564.5 | 355.5 | 1.59× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 566.4 | 356.4 | 1.59× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 2,014.3 | 1,266.6 | 1.59× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 542,871.0 | 340,947.2 | 1.59× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 155,503.7 | 97,606.0 | 1.59× faster |
| Output reuse: assign int to bool **Below 2.0×** | 576 elements | 459.9 | 288.6 | 1.59× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 594.6 | 373.0 | 1.59× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 615.2 | 385.8 | 1.59× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 10,689.9 | 6,702.5 | 1.59× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 575,415.8 | 360,257.8 | 1.60× faster |
| Array method: all | 1,024 elements | 1,329.2 | 831.8 | 1.60× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,734.8 | 8,589.6 | 1.60× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 10,809.7 | 6,759.7 | 1.60× faster |
| abs | 1,024 elements | 616.8 | 385.6 | 1.60× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 7,334.5 | 4,583.9 | 1.60× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 9 by 35,937 × 1, float64/float64 | 434,490.4 | 271,474.0 | 1.60× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 324,506.9 | 202,690.0 | 1.60× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 434,902.3 | 271,580.0 | 1.60× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 12,258.1 | 7,652.7 | 1.60× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 6,765.0 | 4,221.5 | 1.60× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 1,306.5 | 815.1 | 1.60× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 20,311.0 | 12,669.3 | 1.60× faster |
| random.rand | 1,024 elements | 6,260.5 | 3,903.8 | 1.60× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 10,708.4 | 6,675.4 | 1.60× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 512 × 3 × 9 | 20,603.6 | 12,833.6 | 1.61× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 75,776.0 | 47,095.3 | 1.61× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 549,560.4 | 341,421.0 | 1.61× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 2,035.9 | 1,264.7 | 1.61× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 97,778.7 | 60,689.5 | 1.61× faster |
| Output reuse: not equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,267.4 | 5,751.4 | 1.61× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,729.4 | 6,651.5 | 1.61× faster |
| Column-major output: not equal | 99 × 331, float64, transposed | 9,446.2 | 5,852.5 | 1.61× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 159,680.7 | 98,896.3 | 1.61× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,678.1 | 2,277.6 | 1.61× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 325,177.5 | 201,224.6 | 1.62× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,380.5 | 852.5 | 1.62× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 553,845.0 | 341,973.6 | 1.62× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,793.4 | 6,664.3 | 1.62× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 550,474.8 | 339,855.8 | 1.62× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,221.6 | 3,837.1 | 1.62× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 553,062.8 | 340,867.0 | 1.62× faster |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,268.4 | 5,711.8 | 1.62× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 12,047.4 | 7,420.0 | 1.62× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 554,513.2 | 341,383.6 | 1.62× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 12,581.3 | 7,745.0 | 1.62× faster |
| arange: integer step float dtype | 576 elements | 716.6 | 441.1 | 1.62× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,004.9 | 1,233.6 | 1.63× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 12,058.4 | 7,419.5 | 1.63× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 9,388.4 | 5,770.7 | 1.63× faster |
| arange: bool | 1 elements | 274.0 | 168.3 | 1.63× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 12,121.3 | 7,443.0 | 1.63× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 146,030.0 | 89,666.3 | 1.63× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 158,388.7 | 97,232.7 | 1.63× faster |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 21,050.5 | 12,914.1 | 1.63× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,500.3 | 1,530.6 | 1.63× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 2,957.7 | 1,810.3 | 1.63× faster |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,272.2 | 5,667.0 | 1.64× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 9,501.7 | 5,801.7 | 1.64× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,065.7 | 650.6 | 1.64× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 6,007.5 | 3,664.2 | 1.64× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 1,554.0 | 947.0 | 1.64× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 31,349.7 | 19,102.3 | 1.64× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 1,560.5 | 949.5 | 1.64× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 90,475.7 | 55,046.0 | 1.64× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 90,363.0 | 54,973.0 | 1.64× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,458.8 | 886.8 | 1.64× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 561,363.2 | 340,900.2 | 1.65× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 31,563.5 | 19,158.3 | 1.65× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 494.0 | 299.8 | 1.65× faster |
| Column-major output: equal | 99 × 331, float64, transposed | 9,351.3 | 5,669.3 | 1.65× faster |
| Column-major output: less | 99 × 331, float64, transposed | 9,440.1 | 5,721.8 | 1.65× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 8 by 512 × 1, float64/float64 | 6,753.6 | 4,093.2 | 1.65× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 640.2 | 387.9 | 1.65× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 90,746.0 | 54,966.7 | 1.65× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 9,464.0 | 5,730.9 | 1.65× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 566.5 | 343.1 | 1.65× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 12,625.7 | 7,639.2 | 1.65× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 90,867.3 | 54,967.4 | 1.65× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,447.5 | 875.1 | 1.65× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 571.5 | 345.3 | 1.65× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 148,616.7 | 89,726.3 | 1.66× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 31,739.4 | 19,108.6 | 1.66× faster |
| iterable | 1,024 elements | 137.6 | 82.8 | 1.66× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 9,452.0 | 5,686.4 | 1.66× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 13,446.8 | 8,089.0 | 1.66× faster |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,389.2 | 5,645.8 | 1.66× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 7,073.2 | 4,252.5 | 1.66× faster |
| Output reuse: greater equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,347.5 | 5,617.9 | 1.66× faster |
| Column-major output: less equal | 99 × 331, float64, transposed | 9,586.0 | 5,758.5 | 1.66× faster |
| Output reuse: greater **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,383.4 | 5,630.1 | 1.67× faster |
| Column-major output: greater equal | 99 × 331, float64, transposed | 9,577.6 | 5,743.0 | 1.67× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 50,345.3 | 30,185.7 | 1.67× faster |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,343.4 | 5,600.6 | 1.67× faster |
| Column-major output: greater | 99 × 331, float64, transposed | 9,480.8 | 5,682.6 | 1.67× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 31,876.1 | 19,100.8 | 1.67× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 135,062.3 | 80,927.0 | 1.67× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 12,700.4 | 7,608.6 | 1.67× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 7,577.0 | 4,536.5 | 1.67× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 77,469.0 | 46,378.0 | 1.67× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 136,067.0 | 81,419.7 | 1.67× faster |
| logical and: int64 / float scalar first | 10,000 elements | 13,896.1 | 8,312.8 | 1.67× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 4,097 × 3 × 9 | 154,896.3 | 92,647.0 | 1.67× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,573.7 | 6,919.0 | 1.67× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 **Below 2.0×** | 576 × 3 | 7,576.0 | 4,528.8 | 1.67× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 6,447.5 | 3,854.1 | 1.67× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 135,013.7 | 80,667.4 | 1.67× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 567,046.2 | 338,761.8 | 1.67× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 12,772.9 | 7,627.4 | 1.67× faster |
| minimum | 512 × 1, float64 | 620.7 | 370.5 | 1.68× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 4,982.3 | 2,971.5 | 1.68× faster |
| arange: bool | 2 elements | 282.3 | 168.3 | 1.68× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 7,380.4 | 4,400.2 | 1.68× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 366,304.7 | 218,131.5 | 1.68× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 80,327.0 | 47,808.3 | 1.68× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 7,536.1 | 4,479.5 | 1.68× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 12,303.3 | 7,312.0 | 1.68× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 5,054.9 | 2,999.5 | 1.69× faster |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,478.4 | 5,623.5 | 1.69× faster |
| Output reuse: less **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,487.0 | 5,628.3 | 1.69× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 107,834.3 | 63,936.7 | 1.69× faster |
| Output reuse: less equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,480.3 | 5,620.8 | 1.69× faster |
| Column-major output: less | 128 × 256, float64, transposed | 9,643.1 | 5,716.1 | 1.69× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 70,174.2 | 41,576.8 | 1.69× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 137,298.0 | 81,286.0 | 1.69× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 4,965.1 | 2,938.4 | 1.69× faster |
| add | 3 elements | 370.0 | 218.8 | 1.69× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 15,802.1 | 9,342.3 | 1.69× faster |
| less equal | 1,024 elements | 531.6 | 313.6 | 1.70× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,339.7 | 3,736.4 | 1.70× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,352.5 | 797.0 | 1.70× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 13,156.8 | 7,752.1 | 1.70× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 9,675.3 | 5,699.6 | 1.70× faster |
| Output reuse: remainder **Below 2.0×** | 8 × 3, float64 | 737.1 | 433.8 | 1.70× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 36,315.0 | 21,357.2 | 1.70× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.5 | 764.4 | 1.70× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 2,121.7 | 1,246.7 | 1.70× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,381.3 | 7,862.5 | 1.70× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 107,859.6 | 63,318.3 | 1.70× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 266,199.7 | 156,171.2 | 1.70× faster |
| Output reuse: equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,396.3 | 5,511.0 | 1.71× faster |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,523.5 | 5,583.8 | 1.71× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 267,182.3 | 156,598.1 | 1.71× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 4,987.3 | 2,922.0 | 1.71× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,374.2 | 1,390.0 | 1.71× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 12,895.6 | 7,549.1 | 1.71× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 554.7 | 324.5 | 1.71× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 10,707.8 | 6,262.3 | 1.71× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 90,335.3 | 52,793.6 | 1.71× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 575.0 | 336.0 | 1.71× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 146,631.7 | 85,627.7 | 1.71× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 547.0 | 319.4 | 1.71× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,412.1 | 7,830.9 | 1.71× faster |
| Output reuse: floor **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,732.9 | 6,261.4 | 1.71× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 379,387.8 | 221,065.6 | 1.72× faster |
| Output reuse: add **Below 2.0×** | 512 × 3, float64 | 886.6 | 516.6 | 1.72× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 31,404.5 | 18,293.3 | 1.72× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 9 by 512 × 1, float64/float64 | 7,490.5 | 4,362.7 | 1.72× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 5,135.6 | 2,990.8 | 1.72× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 13,740.4 | 7,998.8 | 1.72× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,120.6 | 1,234.4 | 1.72× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,359.1 | 1,373.2 | 1.72× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 90,652.7 | 52,754.3 | 1.72× faster |
| arange: integer step | 10,000 elements | 3,410.6 | 1,983.4 | 1.72× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 13,043.6 | 7,580.5 | 1.72× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,681.5 | 2,138.5 | 1.72× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,385.1 | 804.5 | 1.72× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,755.0 | 6,244.2 | 1.72× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,314.0 | 761.5 | 1.73× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 31,387.6 | 18,185.4 | 1.73× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,098,349.4 | 1,215,429.0 | 1.73× faster |
| logical and: int64 / float scalar | 10,000 elements | 13,979.5 | 8,092.4 | 1.73× faster |
| Column-major output: floor | 99 × 331, float64, transposed | 10,889.7 | 6,302.7 | 1.73× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 13,833.6 | 8,005.6 | 1.73× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,685.5 | 5,026.3 | 1.73× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 21,746.8 | 12,581.4 | 1.73× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 366,980.7 | 212,233.2 | 1.73× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 471.9 | 272.8 | 1.73× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 90,628.7 | 52,347.4 | 1.73× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 44,366.4 | 25,620.2 | 1.73× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 590.9 | 341.2 | 1.73× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 3,133.6 | 1,808.9 | 1.73× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 90,270.7 | 52,090.7 | 1.73× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 33,560.7 | 19,364.6 | 1.73× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 31,662.1 | 18,263.3 | 1.73× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 31,567.5 | 18,208.2 | 1.73× faster |
| empty | 3 elements | 167.6 | 96.7 | 1.73× faster |
| Output reuse: multiply **Below 2.0×** | 512 × 3, float64 | 884.3 | 510.0 | 1.73× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 489.1 | 281.9 | 1.74× faster |
| Arguments: repeat counts | 8 × 3, float64 | 849.0 | 489.1 | 1.74× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,723.8 | 7,901.1 | 1.74× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,755.1 | 7,917.3 | 1.74× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 21,853.2 | 12,564.8 | 1.74× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 155,626.4 | 89,417.0 | 1.74× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 4,097 × 9 | 52,861.0 | 30,368.6 | 1.74× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 12,588.0 | 7,228.5 | 1.74× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,257.0 | 721.7 | 1.74× faster |
| result type | 1,024 elements | 183.4 | 105.3 | 1.74× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 5,033.0 | 2,888.3 | 1.74× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 12,781.2 | 7,330.1 | 1.74× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 21,657.1 | 12,419.0 | 1.74× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 2,726.7 | 1,563.2 | 1.74× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 31,377.6 | 17,939.1 | 1.75× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 12,787.7 | 7,309.8 | 1.75× faster |
| Output reuse: subtract **Below 2.0×** | 512 × 3, float64 | 885.6 | 505.7 | 1.75× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 146,629.4 | 83,630.0 | 1.75× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 736.4 | 419.9 | 1.75× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 471.9 | 268.9 | 1.75× faster |
| Array method: astype | 1,024 elements | 816.4 | 465.1 | 1.76× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 17,511.4 | 9,975.4 | 1.76× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 **Below 2.0×** | 576 × 3 | 7,565.8 | 4,309.0 | 1.76× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 2,447.2 | 1,393.5 | 1.76× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 21,790.3 | 12,403.4 | 1.76× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 50,473.3 | 28,717.0 | 1.76× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 5,093.0 | 2,897.0 | 1.76× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 435,123.4 | 247,401.5 | 1.76× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 1,641.5 | 933.0 | 1.76× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,331.3 | 51,338.7 | 1.76× faster |
| 2D true divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 907.9 | 515.8 | 1.76× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 717.6 | 407.6 | 1.76× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 435,017.1 | 247,075.6 | 1.76× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 5,086.1 | 2,885.4 | 1.76× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 31,592.5 | 17,916.6 | 1.76× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 12,516.5 | 7,094.5 | 1.76× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 427,519.4 | 242,070.6 | 1.77× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 7,929.6 | 4,488.7 | 1.77× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 7,775.5 | 4,398.5 | 1.77× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 31,350.1 | 17,729.5 | 1.77× faster |
| zeros | 3 elements | 169.9 | 96.1 | 1.77× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 11,518.6 | 6,514.0 | 1.77× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 22,618.1 | 12,790.9 | 1.77× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 576 elements | 455.7 | 257.7 | 1.77× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 721.4 | 407.9 | 1.77× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 5,170.2 | 2,923.2 | 1.77× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 22,670.3 | 12,815.4 | 1.77× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 5,828.4 | 3,294.6 | 1.77× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 828.9 | 468.5 | 1.77× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 5,818.8 | 3,287.0 | 1.77× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,394.7 | 51,032.0 | 1.77× faster |
| in-place floor divide | 1,024 elements | 2,036.0 | 1,148.5 | 1.77× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 557.6 | 314.6 | 1.77× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 5,863.8 | 3,307.7 | 1.77× faster |
| nvarray | 3 elements | 169.9 | 95.8 | 1.77× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 706.4 | 398.1 | 1.77× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 157,476.2 | 88,675.0 | 1.78× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 1,945.0 | 1,095.0 | 1.78× faster |
| zeros | 1,024 elements | 322.7 | 181.6 | 1.78× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 6,766.5 | 3,809.1 | 1.78× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 11,508.3 | 6,468.4 | 1.78× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 22,324.5 | 12,547.5 | 1.78× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,496.9 | 11,519.0 | 1.78× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,590.0 | 50,896.7 | 1.78× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,183.3 | 1,226.0 | 1.78× faster |
| size | 3 elements | 218.7 | 122.8 | 1.78× faster |
| nvarray | 1,024 elements | 292.4 | 164.1 | 1.78× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 12,720.4 | 7,139.3 | 1.78× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,371,480.2 | 769,700.6 | 1.78× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 **Below 2.0×** | 4,097 elements | 5,885.0 | 3,301.1 | 1.78× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 31,562.0 | 17,695.5 | 1.78× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,458.0 | 50,715.0 | 1.78× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 3,215.0 | 1,802.5 | 1.78× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 5,262.4 | 2,949.8 | 1.78× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 2,088,655.6 | 1,170,645.4 | 1.78× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,515.4 | 50,720.0 | 1.78× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 11,964.9 | 6,698.4 | 1.79× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,532.4 | 857.5 | 1.79× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 31,568.5 | 17,632.4 | 1.79× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,719.3 | 50,650.7 | 1.79× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 7,561.1 | 4,219.0 | 1.79× faster |
| size | 1,024 elements | 219.9 | 122.7 | 1.79× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 3,222.4 | 1,797.5 | 1.79× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 90,027.8 | 50,215.2 | 1.79× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 5,329.7 | 2,972.5 | 1.79× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,127.1 | 628.5 | 1.79× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 38,290.0 | 21,348.6 | 1.79× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 31,462.9 | 17,541.4 | 1.79× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 5,132.6 | 2,861.1 | 1.79× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 5,105.7 | 2,845.9 | 1.79× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 395,969.7 | 220,632.6 | 1.79× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 12,659.9 | 7,052.3 | 1.80× faster |
| 2D divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 925.2 | 515.3 | 1.80× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 31,771.1 | 17,690.1 | 1.80× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,726.3 | 50,502.7 | 1.80× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 5,076.1 | 2,824.8 | 1.80× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 12,756.8 | 7,096.9 | 1.80× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 2,800.9 | 1,558.2 | 1.80× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 4,885.5 | 2,714.8 | 1.80× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 2,107,980.4 | 1,171,283.0 | 1.80× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,513.8 | 11,397.8 | 1.80× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 23,318.5 | 12,950.9 | 1.80× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,554.7 | 50,269.7 | 1.80× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 111,988.7 | 62,159.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,151.9 | 639.1 | 1.80× faster |
| sinh | 3 elements | 410.8 | 227.8 | 1.80× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 35,937 × 1 by 8, float64/float64 | 397,917.8 | 220,618.6 | 1.80× faster |
| arcsinh | 3 elements | 419.5 | 232.6 | 1.80× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 13,225.4 | 7,329.7 | 1.80× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 2,106.2 | 1,165.7 | 1.81× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,537.9 | 4,171.4 | 1.81× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 17,813.0 | 9,842.2 | 1.81× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 5,962.7 | 3,293.2 | 1.81× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 112,189.2 | 61,945.4 | 1.81× faster |
| result type | 3 elements | 183.5 | 101.3 | 1.81× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 31,772.1 | 17,529.9 | 1.81× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 12,670.2 | 6,989.3 | 1.81× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 34,172.2 | 18,845.8 | 1.81× faster |
| Array method: min | 1,024 elements | 712.2 | 391.4 | 1.82× faster |
| multiply | 3 elements | 373.5 | 205.3 | 1.82× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 3,280.7 | 1,802.1 | 1.82× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 23,368.6 | 12,828.7 | 1.82× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 **Below 2.0×** | 4,097 elements | 5,969.8 | 3,271.1 | 1.83× faster |
| subtract | 3 elements | 372.1 | 203.8 | 1.83× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 100,790.5 | 55,162.9 | 1.83× faster |
| Array method: max | 1,024 elements | 709.6 | 388.3 | 1.83× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 512 × 3 × 9 | 20,066.1 | 10,976.6 | 1.83× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 368,080.2 | 201,099.7 | 1.83× faster |
| equal | 1,024 elements | 577.5 | 315.5 | 1.83× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 35,763.4 | 19,520.6 | 1.83× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 349,944.9 | 190,870.3 | 1.83× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 576 × 3 | 3,169.9 | 1,728.6 | 1.83× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 915.4 | 499.0 | 1.83× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 6,973.4 | 3,801.3 | 1.83× faster |
| Column-major output: less equal | 15 × 9, float64, transposed | 587.4 | 319.9 | 1.84× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 12,956.0 | 7,050.3 | 1.84× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 23,710.3 | 12,901.3 | 1.84× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 9,201.7 | 5,006.2 | 1.84× faster |
| Arguments: empty like shape | 8 × 3, float64 | 377.9 | 205.5 | 1.84× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 13,308.3 | 7,236.6 | 1.84× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 12,878.9 | 7,002.3 | 1.84× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 512 × 1 by 9, float64/float64 | 7,421.7 | 4,032.7 | 1.84× faster |
| Column-major output: bitwise or | 99 × 331, int64, transposed | 13,452.8 | 7,306.6 | 1.84× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 20,362.7 | 11,054.0 | 1.84× faster |
| Column-major output: add | 128 × 256, int64, transposed | 13,284.1 | 7,210.8 | 1.84× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 12,871.8 | 6,981.6 | 1.84× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 13,256.3 | 7,189.6 | 1.84× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,774.5 | 6,921.6 | 1.85× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 23,122.3 | 12,528.4 | 1.85× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 2,117.2 | 1,147.2 | 1.85× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 512 × 9 | 7,451.2 | 4,035.5 | 1.85× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 512 × 1 by 8, float64/float64 | 6,706.9 | 3,631.9 | 1.85× faster |
| Output reuse: bitwise or **Below 2.0×** | 99 × 331, int64, column-major input and output | 13,469.6 | 7,285.2 | 1.85× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 6,941.0 | 3,754.0 | 1.85× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 690.2 | 373.2 | 1.85× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,314.7 | 3,413.5 | 1.85× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 4,097 × 3 × 9 | 146,379.0 | 79,047.0 | 1.85× faster |
| Column-major output: bitwise and | 99 × 331, int64, transposed | 13,331.8 | 7,198.8 | 1.85× faster |
| Output reuse: greater **Below 2.0×** | 15 × 9, float64, column-major input and output | 594.3 | 320.9 | 1.85× faster |
| Output reuse: right shift **Below 2.0×** | 512 × 3, int64 | 1,166.7 | 629.9 | 1.85× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,780.8 | 6,897.4 | 1.85× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 12,980.8 | 7,004.5 | 1.85× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 4,097 × 9 | 50,273.3 | 27,120.0 | 1.85× faster |
| Output reuse: floor **Below 2.0×** | 15 × 9, float64, column-major input and output | 500.4 | 269.7 | 1.86× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 551.0 | 296.7 | 1.86× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 6,079.2 | 3,269.8 | 1.86× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 512 × 9 | 7,603.8 | 4,086.9 | 1.86× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 6,097.9 | 3,277.3 | 1.86× faster |
| Column-major output: bitwise xor | 99 × 331, int64, transposed | 13,444.2 | 7,225.3 | 1.86× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 4,097 × 9 | 50,541.3 | 27,155.0 | 1.86× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 334.3 | 179.4 | 1.86× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 576 × 3 | 3,206.6 | 1,720.5 | 1.86× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 4,097 × 3 × 9 | 146,773.6 | 78,736.3 | 1.86× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 545.6 | 292.3 | 1.87× faster |
| Arguments: tobytes order | 512 × 3, float64 | 973.8 | 521.5 | 1.87× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,195.5 | 1,175.6 | 1.87× faster |
| Output reuse: greater **Below 2.0×** | 16 × 8, float64, column-major input and output | 592.4 | 317.1 | 1.87× faster |
| Output reuse: bitwise and **Below 2.0×** | 99 × 331, int64, column-major input and output | 13,369.6 | 7,156.8 | 1.87× faster |
| sin out **Below 2.0×** | 8 elements | 431.1 | 230.8 | 1.87× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 23,617.6 | 12,637.0 | 1.87× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 32,472.5 | 17,365.1 | 1.87× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 32,410.3 | 17,308.0 | 1.87× faster |
| integer minimum | 1,024 elements, int64 | 629.8 | 336.2 | 1.87× faster |
| frombuffer.writable | 1,024 elements | 249.3 | 133.0 | 1.87× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 512 × 9 | 7,552.3 | 4,029.8 | 1.87× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 512 × 9 | 7,593.4 | 4,051.1 | 1.87× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 22,739.7 | 12,131.8 | 1.87× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 4,716.0 | 2,515.6 | 1.87× faster |
| 2D add with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 925.8 | 493.5 | 1.88× faster |
| isinf | 1,024 elements | 615.5 | 327.9 | 1.88× faster |
| less | 1,024 elements | 539.9 | 287.6 | 1.88× faster |
| greater | 1,024 elements | 535.1 | 284.8 | 1.88× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 546.7 | 290.8 | 1.88× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 625,379.8 | 332,536.2 | 1.88× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 7,792.8 | 4,142.8 | 1.88× faster |
| Output reuse: add **Below 2.0×** | 99 × 331, int64, column-major input and output | 13,608.3 | 7,234.1 | 1.88× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 608.8 | 323.6 | 1.88× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 2,464.9 | 1,309.9 | 1.88× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 512 × 3 × 9 | 19,964.3 | 10,603.6 | 1.88× faster |
| empty | 1,024 elements | 217.6 | 115.5 | 1.88× faster |
| Column-major output: add | 99 × 331, int64, transposed | 13,614.9 | 7,220.0 | 1.89× faster |
| Output reuse: bitwise xor **Below 2.0×** | 99 × 331, int64, column-major input and output | 13,570.6 | 7,193.7 | 1.89× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 512 × 9 | 7,664.3 | 4,061.0 | 1.89× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 576 × 3 | 3,279.8 | 1,737.7 | 1.89× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 515.9 | 273.2 | 1.89× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 23,657.1 | 12,524.9 | 1.89× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 11,621.6 | 6,149.6 | 1.89× faster |
| Output reuse: sqrt **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 931.9 | 492.9 | 1.89× faster |
| log10 | 3 elements | 400.3 | 211.7 | 1.89× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,154.2 | 610.4 | 1.89× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 634.7 | 335.5 | 1.89× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 3,751.6 | 1,980.3 | 1.89× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 627.1 | 331.0 | 1.89× faster |
| log | 3 elements | 387.0 | 204.0 | 1.90× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 5,902.3 | 3,109.1 | 1.90× faster |
| Output reuse: add **Below 2.0×** | 99 × 331, float64, column-major input and output | 13,658.5 | 7,188.4 | 1.90× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 7,601.2 | 3,999.5 | 1.90× faster |
| trunc | 1,024 elements | 693.2 | 364.7 | 1.90× faster |
| integer operator.subtract | 1,024 elements, int64 | 736.1 | 387.1 | 1.90× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 5,282.6 | 2,776.1 | 1.90× faster |
| integer operator.negative | 1,024 elements, int64 | 611.7 | 321.2 | 1.90× faster |
| Arguments: full like array fill | 8 × 3, float64 | 806.6 | 423.5 | 1.90× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,155.7 | 606.8 | 1.90× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 898.8 | 471.8 | 1.91× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,153.9 | 605.2 | 1.91× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,690,342.6 | 2,459,986.4 | 1.91× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 5,355.5 | 2,808.5 | 1.91× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 512 × 3 × 9 | 20,661.6 | 10,821.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,950.1 | 1,544.6 | 1.91× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 6,295.4 | 3,294.8 | 1.91× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,205.2 | 630.3 | 1.91× faster |
| Column-major output: logical and | 99 × 331, float64, transposed | 37,744.2 | 19,732.8 | 1.91× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 37,695.4 | 19,697.1 | 1.91× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 512 × 3 × 9 | 20,257.6 | 10,578.9 | 1.91× faster |
| expm1 | 3 elements | 391.1 | 204.3 | 1.91× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 331,709.4 | 173,005.6 | 1.92× faster |
| signbit | 1,024 elements | 563.6 | 294.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,899.0 | 1,511.9 | 1.92× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,378.7 | 719.0 | 1.92× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 3,790.3 | 1,976.1 | 1.92× faster |
| not equal | 1,024 elements | 553.9 | 288.7 | 1.92× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 5,914.9 | 3,081.9 | 1.92× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 5,837.8 | 3,039.2 | 1.92× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,186.0 | 1,138.0 | 1.92× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 5,977.8 | 3,111.7 | 1.92× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 373,003.8 | 193,899.2 | 1.92× faster |
| Output reuse: divide **Below 2.0×** | 15 × 9, float64, column-major input and output | 630.7 | 327.7 | 1.92× faster |
| frombuffer.writable | 3 elements | 253.7 | 131.8 | 1.93× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 512 × 3 × 9 | 20,712.3 | 10,756.0 | 1.93× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 373,537.6 | 193,893.2 | 1.93× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,656.9 | 1,897.6 | 1.93× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 512 × 3 × 9 | 20,577.3 | 10,674.1 | 1.93× faster |
| Column-major output: add | 99 × 331, float64, transposed | 13,948.4 | 7,234.1 | 1.93× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 25,046.2 | 12,987.6 | 1.93× faster |
| log1p | 3 elements | 401.5 | 208.0 | 1.93× faster |
| integer operator.add | 1,024 elements, int64 | 745.3 | 385.8 | 1.93× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 23,289.8 | 12,050.8 | 1.93× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 3,696.3 | 1,912.3 | 1.93× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,565.9 | 808.9 | 1.94× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 21,451.6 | 11,074.2 | 1.94× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 663.3 | 342.4 | 1.94× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,275.1 | 658.2 | 1.94× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 3,701.6 | 1,910.4 | 1.94× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 4,097 × 9 | 52,789.7 | 27,212.0 | 1.94× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 512 × 3 × 9 | 20,707.3 | 10,673.6 | 1.94× faster |
| greater equal | 1,024 elements | 550.0 | 283.4 | 1.94× faster |
| negative | 1,024 elements | 598.1 | 308.1 | 1.94× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 4,097 × 9 | 52,805.3 | 27,189.0 | 1.94× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 4,097 × 9 | 50,125.7 | 25,806.0 | 1.94× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,931.0 | 994.0 | 1.94× faster |
| Output reuse: sqrt **Below 2.0×** | 99 × 331, float64, column-major input and output | 25,177.1 | 12,957.8 | 1.94× faster |
| 2D divide with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,000.3 | 514.8 | 1.94× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 13,631.4 | 7,015.2 | 1.94× faster |
| Column-major output: sqrt | 99 × 331, float64, transposed | 25,290.8 | 13,009.5 | 1.94× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 25,241.8 | 12,961.2 | 1.95× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 4,008.7 | 2,058.2 | 1.95× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 13,711.3 | 7,038.1 | 1.95× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 4,097 × 9 | 50,436.3 | 25,885.3 | 1.95× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 6,044.4 | 3,102.1 | 1.95× faster |
| arctan | 3 elements | 392.5 | 201.4 | 1.95× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 4,097 × 3 × 9 | 154,828.7 | 79,358.0 | 1.95× faster |
| 2D true divide with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,004.1 | 514.5 | 1.95× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 4,097 × 3 × 9 | 155,154.7 | 79,425.3 | 1.95× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 9 | 52,812.7 | 27,026.7 | 1.95× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,231.8 | 629.9 | 1.96× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 23,409.6 | 11,966.2 | 1.96× faster |
| arctan2 | 3 elements | 417.3 | 213.3 | 1.96× faster |
| 2D multiply with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 916.3 | 468.2 | 1.96× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 3,930.8 | 2,008.0 | 1.96× faster |
| Column-major output: greater equal | 15 × 9, float64, transposed | 583.9 | 297.9 | 1.96× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 9 | 52,695.7 | 26,885.3 | 1.96× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 30,150.3 | 15,379.2 | 1.96× faster |
| Column-major output: multiply | 99 × 331, float64, transposed | 14,053.7 | 7,167.6 | 1.96× faster |
| Output reuse: multiply **Below 2.0×** | 99 × 331, float64, column-major input and output | 13,922.5 | 7,098.7 | 1.96× faster |
| log2 | 3 elements | 391.4 | 199.5 | 1.96× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 9,158.1 | 4,666.7 | 1.96× faster |
| random.uniform | 1,024 elements | 7,900.7 | 4,025.7 | 1.96× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 85,167.7 | 43,392.6 | 1.96× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 9,196.7 | 4,683.0 | 1.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,531.2 | 779.6 | 1.96× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,121.1 | 570.3 | 1.97× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 13,566.5 | 6,901.5 | 1.97× faster |
| squeeze | 1 × 16 × 64 | 296.4 | 150.6 | 1.97× faster |
| Output reuse: absolute **Below 2.0×** | 15 × 9, float64, column-major input and output | 455.7 | 231.5 | 1.97× faster |
| arcsin | 3 elements | 391.7 | 198.9 | 1.97× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,113.1 | 564.9 | 1.97× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 7,404.8 | 3,758.0 | 1.97× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 4,097 × 3 × 9 | 146,066.7 | 74,105.7 | 1.97× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,006.0 | 1,523.8 | 1.97× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 4,097 × 3 × 9 | 146,205.0 | 74,067.7 | 1.97× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,072.2 | 543.1 | 1.97× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 155,092.0 | 78,548.7 | 1.97× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 154,838.7 | 78,398.3 | 1.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,315.1 | 665.6 | 1.98× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 455.0 | 230.1 | 1.98× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,277.1 | 645.9 | 1.98× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,302.9 | 658.8 | 1.98× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,873.6 | 1,452.8 | 1.98× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,285.2 | 1,660.2 | 1.98× faster |
| 2D vector addition | pre-existing rows | 399.4 | 201.8 | 1.98× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 6,052.4 | 3,057.5 | 1.98× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,129.0 | 570.3 | 1.98× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 3, float64/float64 | 3,945.9 | 1,993.0 | 1.98× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 563.4 | 284.4 | 1.98× faster |
| exp | 3 elements | 388.3 | 195.9 | 1.98× faster |
| arange: integer step | 576 elements | 648.3 | 327.1 | 1.98× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 1,378.5 | 695.4 | 1.98× faster |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 13,822.5 | 6,968.3 | 1.98× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,031.6 | 1,527.2 | 1.99× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 13,867.9 | 6,985.6 | 1.99× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 5,930.6 | 2,984.8 | 1.99× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,865.0 | 2,447.1 | 1.99× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 6,021.6 | 3,026.4 | 1.99× faster |
| Column-major output: sqrt | 15 × 9, float64, transposed | 691.4 | 347.1 | 1.99× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 14,093.3 | 7,067.8 | 1.99× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 2,614.8 | 1,310.9 | 1.99× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,035.1 | 1,518.4 | 2.00× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,294.8 | 647.8 | 2.00× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 9,250.7 | 4,622.6 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,793.1 | 1,395.7 | 2.00× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 9,108.1 | 4,548.1 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,991.2 | 1,493.5 | 2.00× faster |
| Column-major output: not equal | 15 × 9, float64, transposed | 586.3 | 292.7 | 2.00× faster |
| frombuffer | 1,024 elements | 256.1 | 127.5 | 2.01× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,510.4 | 751.7 | 2.01× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,148.3 | 571.0 | 2.01× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 206,547.9 | 102,704.6 | 2.01× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,089.8 | 541.6 | 2.01× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 1,137.5 | 564.4 | 2.02× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,258.4 | 624.1 | 2.02× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,740.2 | 1,850.7 | 2.02× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,080.7 | 534.6 | 2.02× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,776,495.0 | 2,362,762.0 | 2.02× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 20,124.2 | 9,951.8 | 2.02× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 206,598.3 | 102,136.3 | 2.02× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,315.6 | 650.2 | 2.02× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,017.2 | 502.7 | 2.02× faster |
| cumprod | 1,024 elements | 5,254.2 | 2,596.5 | 2.02× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 467,852.6 | 231,116.3 | 2.02× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,316.7 | 650.2 | 2.03× faster |
| Output reuse: negative | 15 × 9, float64, column-major input and output | 634.7 | 313.4 | 2.03× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 3,904.0 | 1,927.5 | 2.03× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,368.2 | 1,168.6 | 2.03× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 9,136.1 | 4,508.2 | 2.03× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 4,337.5 | 2,140.0 | 2.03× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,234.9 | 609.2 | 2.03× faster |
| Column-major output: less | 15 × 9, float64, transposed | 568.6 | 280.5 | 2.03× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,082.7 | 1,519.9 | 2.03× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 4,861.6 | 2,396.9 | 2.03× faster |
| Output reuse: not equal | 15 × 9, float64, column-major input and output | 572.3 | 282.0 | 2.03× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 5,040.1 | 2,483.8 | 2.03× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 7,591.1 | 3,739.0 | 2.03× faster |
| empty like | 3 elements | 283.4 | 139.5 | 2.03× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,085.3 | 533.9 | 2.03× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 2,686.7 | 1,321.5 | 2.03× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 4,097 × 3 | 8,990.9 | 4,421.4 | 2.03× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,238.8 | 609.0 | 2.03× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 802,363.2 | 394,378.8 | 2.03× faster |
| integer mod | 3 elements, int64 | 383.8 | 188.5 | 2.04× faster |
| integer remainder | 3 elements, int64 | 383.6 | 188.4 | 2.04× faster |
| Column-major output: less | 16 × 8, float64, transposed | 534.4 | 262.3 | 2.04× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 10,227.1 | 5,017.5 | 2.04× faster |
| Column-major output: add | 16 × 8, int64, transposed | 590.4 | 289.6 | 2.04× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 974.2 | 477.9 | 2.04× faster |
| Output reuse: greater equal | 15 × 9, float64, column-major input and output | 548.3 | 268.9 | 2.04× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 19,858.4 | 9,732.1 | 2.04× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 10,060.2 | 4,927.8 | 2.04× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,101.9 | 539.6 | 2.04× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 2,196.3 | 1,075.4 | 2.04× faster |
| Column-major output: equal | 15 × 9, float64, transposed | 535.7 | 262.2 | 2.04× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 4,076.4 | 1,995.0 | 2.04× faster |
| Output reuse: negative | 99 × 331, float64, column-major input and output | 9,971.2 | 4,879.3 | 2.04× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 802,245.0 | 392,477.8 | 2.04× faster |
| column stack | 1,024 elements | 2,691.1 | 1,315.7 | 2.05× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,874,122.6 | 916,260.4 | 2.05× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 572.4 | 279.8 | 2.05× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 9,247.0 | 4,518.9 | 2.05× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,430.2 | 1,675.9 | 2.05× faster |
| arange: descending float | 576 elements | 798.2 | 389.3 | 2.05× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 580.3 | 282.9 | 2.05× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 4,097 elements | 3,946.0 | 1,923.4 | 2.05× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,202.3 | 586.0 | 2.05× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 938.0 | 456.9 | 2.05× faster |
| 3D vector subtraction | pre-existing rows | 397.3 | 193.5 | 2.05× faster |
| Arguments: empty like shape | 512 × 3, float64 | 437.4 | 213.1 | 2.05× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 20,181.7 | 9,829.0 | 2.05× faster |
| Column-major output: negative | 99 × 331, float64, transposed | 10,124.2 | 4,930.5 | 2.05× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 1,205.5 | 587.0 | 2.05× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,264.6 | 615.1 | 2.06× faster |
| Arguments: interp period | 512 elements | 16,453.9 | 8,003.1 | 2.06× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 550.9 | 267.9 | 2.06× faster |
| Arguments: interp boundaries | 512 elements | 3,164.7 | 1,538.4 | 2.06× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 4,688.8 | 2,278.1 | 2.06× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 16,633.1 | 8,079.8 | 2.06× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,081.0 | 1,982.0 | 2.06× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 588.6 | 285.7 | 2.06× faster |
| 3D vector addition | pre-existing rows | 418.0 | 202.8 | 2.06× faster |
| Output reuse: invert | 99 × 331, int64, column-major input and output | 10,204.5 | 4,949.7 | 2.06× faster |
| ndim | 3 elements | 179.5 | 87.1 | 2.06× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 921.9 | 446.9 | 2.06× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 611.9 | 296.4 | 2.06× faster |
| ndim | 1,024 elements | 180.0 | 87.2 | 2.06× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 4,403.2 | 2,131.9 | 2.07× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 10,058.3 | 4,866.0 | 2.07× faster |
| Column-major output: absolute | 99 × 331, float64, transposed | 10,387.6 | 5,018.9 | 2.07× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 90,629.4 | 43,770.3 | 2.07× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 925.7 | 447.0 | 2.07× faster |
| 2D vector subtraction | pre-existing rows | 396.4 | 191.3 | 2.07× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,304.0 | 628.4 | 2.08× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,369.2 | 659.7 | 2.08× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 393.3 | 189.4 | 2.08× faster |
| Output reuse: greater equal | 512 × 3, float64 | 726.4 | 349.8 | 2.08× faster |
| Output reuse: logical not | 15 × 9, float64, column-major input and output | 602.8 | 290.2 | 2.08× faster |
| Column-major output: bitwise and | 15 × 9, int64, transposed | 538.8 | 259.1 | 2.08× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 492.2 | 236.6 | 2.08× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 509.7 | 245.0 | 2.08× faster |
| 2D vector component-wise multiplication | pre-existing rows | 399.5 | 192.0 | 2.08× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 130,064.3 | 62,511.7 | 2.08× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 90,879.7 | 43,671.3 | 2.08× faster |
| Output reuse: equal | 15 × 9, float64, column-major input and output | 610.4 | 293.3 | 2.08× faster |
| Output reuse: add | 1,024 elements, packed float64 | 693.3 | 333.1 | 2.08× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 50,065.7 | 24,051.4 | 2.08× faster |
| Output reuse: bitwise and | 15 × 9, int64, column-major input and output | 482.7 | 231.8 | 2.08× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 928.0 | 445.6 | 2.08× faster |
| frombuffer | 3 elements | 260.9 | 125.1 | 2.09× faster |
| concatenate | 1,024 elements | 1,107.9 | 531.1 | 2.09× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 566.6 | 271.6 | 2.09× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 145,783.7 | 69,803.4 | 2.09× faster |
| sin | 3 elements | 341.6 | 163.5 | 2.09× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 558.3 | 267.2 | 2.09× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,113.2 | 532.7 | 2.09× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 526.4 | 251.9 | 2.09× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 424,804.8 | 203,227.4 | 2.09× faster |
| Column-major output: logical not | 15 × 9, float64, transposed | 774.6 | 370.5 | 2.09× faster |
| arange: fractional step | 576 elements | 814.9 | 389.8 | 2.09× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,977.4 | 1,423.8 | 2.09× faster |
| Column-major output: invert | 99 × 331, int64, transposed | 10,605.6 | 5,070.4 | 2.09× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 146,202.0 | 69,855.7 | 2.09× faster |
| Array method: flatten | 3 elements | 248.2 | 118.5 | 2.09× faster |
| integer multiply | 1,024 elements, int64 | 780.8 | 372.6 | 2.10× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 50,358.3 | 24,031.7 | 2.10× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,342.3 | 640.5 | 2.10× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 31,717.6 | 15,131.2 | 2.10× faster |
| Output reuse: less equal | 15 × 9, float64, column-major input and output | 584.1 | 278.6 | 2.10× faster |
| tan | 3 elements | 346.6 | 165.3 | 2.10× faster |
| Column-major output: logical and | 15 × 9, float64, transposed | 807.1 | 384.9 | 2.10× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64, strided output | 10,549.1 | 5,029.5 | 2.10× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,080.9 | 515.0 | 2.10× faster |
| Output reuse: logical xor | 99 × 331, float64, column-major input and output | 37,683.8 | 17,920.5 | 2.10× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 | 9,028.4 | 4,292.9 | 2.10× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 12,867.9 | 6,117.5 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,403.1 | 667.0 | 2.10× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 12,892.4 | 6,127.6 | 2.10× faster |
| Output reuse: greater | 512 × 3, float64 | 743.8 | 353.5 | 2.10× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,459.6 | 693.6 | 2.10× faster |
| Arguments: bincount minlength | 8 elements | 448.9 | 213.3 | 2.10× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 37,664.2 | 17,895.8 | 2.10× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 4,052.7 | 1,925.5 | 2.10× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,978.9 | 3,315.6 | 2.10× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,238.0 | 2,013.0 | 2.11× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,380.1 | 1,605.1 | 2.11× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 10,667.6 | 5,062.6 | 2.11× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,271.0 | 2,026.8 | 2.11× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 562.2 | 266.7 | 2.11× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 1,633.0 | 774.5 | 2.11× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 481.0 | 228.1 | 2.11× faster |
| Column-major output: logical xor | 99 × 331, float64, transposed | 37,838.0 | 17,937.5 | 2.11× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 584.2 | 276.7 | 2.11× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 4,716.2 | 2,233.8 | 2.11× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 487.9 | 231.0 | 2.11× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 4,097 elements | 3,974.2 | 1,880.8 | 2.11× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 358,108.0 | 169,397.9 | 2.11× faster |
| Output reuse: bitwise xor | 15 × 9, int64, column-major input and output | 523.6 | 247.6 | 2.11× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 933.5 | 441.4 | 2.12× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,034.5 | 489.1 | 2.12× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,333.9 | 2,521.3 | 2.12× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 37,808.8 | 17,865.7 | 2.12× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 4,728.5 | 2,233.8 | 2.12× faster |
| integer subtract | 1,024 elements, int64 | 662.3 | 312.6 | 2.12× faster |
| Column-major output: logical xor | 15 × 9, float64, transposed | 640.2 | 302.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,061.4 | 500.5 | 2.12× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 10,313.5 | 4,860.9 | 2.12× faster |
| Column-major output: divide | 15 × 9, float64, transposed | 670.9 | 316.1 | 2.12× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 31,569.8 | 14,872.6 | 2.12× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 12,688.7 | 5,977.2 | 2.12× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 21,299.6 | 10,030.3 | 2.12× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 4,097 × 9 | 25,693.0 | 12,092.0 | 2.12× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 2,629.9 | 1,237.6 | 2.12× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 17,234.5 | 8,110.7 | 2.12× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,117.3 | 525.7 | 2.13× faster |
| integer floor divide | 3 elements, int64 | 385.1 | 181.1 | 2.13× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 454.1 | 213.5 | 2.13× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 706.4 | 332.1 | 2.13× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 535.1 | 251.4 | 2.13× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 17,254.9 | 8,106.3 | 2.13× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 4,097 × 9 | 25,892.3 | 12,163.3 | 2.13× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 599.9 | 281.7 | 2.13× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 5,274.9 | 2,476.9 | 2.13× faster |
| argsort | 64 × 64, bool, strided axis 0 | 28,289.3 | 13,275.4 | 2.13× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 10,633.2 | 4,988.8 | 2.13× faster |
| integer operator.power | 3 elements, int64 | 392.6 | 184.1 | 2.13× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 4,052.1 | 1,899.5 | 2.13× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,095.7 | 513.5 | 2.13× faster |
| multiply | 1,024 elements | 661.9 | 309.9 | 2.14× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 136,581.3 | 63,910.3 | 2.14× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,028.8 | 1,417.2 | 2.14× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,176.2 | 549.7 | 2.14× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 434.0 | 202.7 | 2.14× faster |
| Output reuse: invert | 15 × 9, int64, column-major input and output | 455.3 | 212.5 | 2.14× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 136,616.3 | 63,751.7 | 2.14× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 4,070.5 | 1,896.3 | 2.15× faster |
| interp.periodic | 1,024 elements | 38,272.0 | 17,829.2 | 2.15× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 136,357.3 | 63,507.0 | 2.15× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 588.0 | 273.8 | 2.15× faster |
| Column-major output: add | 15 × 9, int64, transposed | 695.0 | 323.6 | 2.15× faster |
| Output reuse: add | 15 × 9, int64, column-major input and output | 584.9 | 272.1 | 2.15× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 1,248.0 | 580.6 | 2.15× faster |
| Arguments: transpose axes | 512 × 3, float64 | 478.5 | 222.6 | 2.15× faster |
| Output reuse: absolute | 99 × 331, float64, column-major input and output | 10,531.8 | 4,896.7 | 2.15× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 645.7 | 300.2 | 2.15× faster |
| fmax | 1,024 elements | 797.1 | 370.4 | 2.15× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 11,669.5 | 5,422.3 | 2.15× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 12,418.0 | 5,768.7 | 2.15× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,215.4 | 564.1 | 2.15× faster |
| 3D vector component-wise multiplication | pre-existing rows | 417.7 | 193.8 | 2.16× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 1,249.5 | 579.5 | 2.16× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 1,626.0 | 754.0 | 2.16× faster |
| Column-major output: bitwise xor | 15 × 9, int64, transposed | 630.4 | 292.3 | 2.16× faster |
| floor divide | 1,024 elements | 9,021.3 | 4,182.0 | 2.16× faster |
| Output reuse: bitwise or | 15 × 9, int64, column-major input and output | 583.6 | 270.5 | 2.16× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 541.0 | 250.3 | 2.16× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 23,098.3 | 10,688.1 | 2.16× faster |
| integer greater | 1,024 elements, int64 | 647.4 | 299.4 | 2.16× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,359.4 | 628.6 | 2.16× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 23,123.1 | 10,692.1 | 2.16× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 306,012.4 | 141,449.0 | 2.16× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 4,071,103.4 | 1,879,350.8 | 2.17× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 129,311.0 | 59,677.3 | 2.17× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 505.0 | 233.0 | 2.17× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 306,466.0 | 141,422.0 | 2.17× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 22,128.4 | 10,200.1 | 2.17× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 136,536.4 | 62,927.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,074.9 | 495.0 | 2.17× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 21,596.2 | 9,938.8 | 2.17× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,320.8 | 1,526.3 | 2.18× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 357,710.4 | 164,375.0 | 2.18× faster |
| integer operator.multiply | 1,024 elements, int64 | 791.3 | 363.6 | 2.18× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 640.7 | 294.3 | 2.18× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 616.7 | 283.2 | 2.18× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 2,653.5 | 1,217.7 | 2.18× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,501.6 | 689.1 | 2.18× faster |
| pow | 3 elements | 414.4 | 190.1 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,434.5 | 1,575.6 | 2.18× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 129,023.0 | 59,167.0 | 2.18× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 587.7 | 269.4 | 2.18× faster |
| Column-major output: bitwise or | 15 × 9, int64, transposed | 563.8 | 258.2 | 2.18× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,679.5 | 1,685.0 | 2.18× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 2,550.8 | 1,168.1 | 2.18× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 21,729.5 | 9,947.7 | 2.18× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 4,759.9 | 2,178.9 | 2.18× faster |
| power | 3 elements | 415.6 | 190.1 | 2.19× faster |
| Column-major output: greater | 15 × 9, float64, transposed | 577.9 | 264.3 | 2.19× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 753,374.2 | 344,213.8 | 2.19× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 317,068.8 | 144,749.6 | 2.19× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,339.3 | 1,980.0 | 2.19× faster |
| cos | 3 elements | 357.8 | 163.3 | 2.19× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,085.8 | 495.1 | 2.19× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 21,681.1 | 9,882.9 | 2.19× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 4,809.4 | 2,192.0 | 2.19× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 2,382.3 | 1,084.8 | 2.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,073.9 | 489.0 | 2.20× faster |
| integer greater equal | 1,024 elements, int64 | 653.3 | 297.4 | 2.20× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 4,008.0 | 1,824.2 | 2.20× faster |
| Arguments: transpose axes | 8 × 3, float64 | 466.9 | 212.3 | 2.20× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 2,337.7 | 1,063.0 | 2.20× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 3,781.8 | 1,719.3 | 2.20× faster |
| Array method: copy | 3 elements | 242.8 | 110.4 | 2.20× faster |
| operator.divmod | 3 elements | 988.5 | 449.2 | 2.20× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 21,597.6 | 9,814.5 | 2.20× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,839.7 | 835.8 | 2.20× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 2,391.7 | 1,085.2 | 2.20× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 15,355.6 | 6,966.0 | 2.20× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,348.9 | 2,424.8 | 2.21× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 25,366.8 | 11,498.2 | 2.21× faster |
| Column-major output: square | 16 × 8, float64, transposed | 537.4 | 243.4 | 2.21× faster |
| Column-major output: floor | 15 × 9, float64, transposed | 620.2 | 280.6 | 2.21× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 130,062.0 | 58,837.3 | 2.21× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 2,341.4 | 1,059.0 | 2.21× faster |
| integer add | 1,024 elements, int64 | 689.6 | 311.6 | 2.21× faster |
| integer less | 1,024 elements, int64 | 662.3 | 299.3 | 2.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,326.3 | 1,953.5 | 2.21× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 63,298.0 | 28,550.0 | 2.22× faster |
| Column-major output: square | 99 × 331, float64, transposed | 10,404.2 | 4,692.0 | 2.22× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 1,233.2 | 555.9 | 2.22× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 29,018.1 | 13,076.9 | 2.22× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 4,046.4 | 1,821.6 | 2.22× faster |
| integer less equal | 1,024 elements, int64 | 666.3 | 300.0 | 2.22× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 379.6 | 170.8 | 2.22× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 1,626.6 | 730.3 | 2.23× faster |
| fmin | 1,024 elements | 786.7 | 352.5 | 2.23× faster |
| searchsorted | 1,024 elements | 13,706.2 | 6,138.1 | 2.23× faster |
| integer divmod | 3 elements, int64 | 937.2 | 419.2 | 2.24× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 636.9 | 284.7 | 2.24× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 20,523.0 | 9,173.4 | 2.24× faster |
| Arguments: sort axis | 8 × 3, float64 | 1,051.4 | 469.5 | 2.24× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 17,091.0 | 7,626.3 | 2.24× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 7,678.0 | 3,419.6 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,765.5 | 1,676.5 | 2.25× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 7,664.7 | 3,412.4 | 2.25× faster |
| rint | 1,024 elements | 683.0 | 303.8 | 2.25× faster |
| where(condition): 1d | 8 elements | 373.5 | 166.1 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 802.9 | 356.9 | 2.25× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 2,577.6 | 1,145.7 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 803.3 | 356.9 | 2.25× faster |
| arccos | 3 elements | 353.9 | 157.2 | 2.25× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 2,389.9 | 1,061.3 | 2.25× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 3,880.7 | 1,720.3 | 2.26× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 20,656.4 | 9,154.8 | 2.26× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 905,264.8 | 400,919.2 | 2.26× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 552.5 | 244.6 | 2.26× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 5,061.8 | 2,238.4 | 2.26× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 9,236.8 | 4,084.1 | 2.26× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 3,908.0 | 1,724.8 | 2.27× faster |
| fromiter | 3 elements | 550.8 | 243.1 | 2.27× faster |
| Output reuse: logical xor | 15 × 9, float64, column-major input and output | 633.8 | 279.6 | 2.27× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 32,901.8 | 14,509.4 | 2.27× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 2,361.1 | 1,041.2 | 2.27× faster |
| Output reuse: divide | 8 × 3, float64 | 557.8 | 245.9 | 2.27× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,101.5 | 485.5 | 2.27× faster |
| reshape | 1,024 elements | 641.0 | 282.5 | 2.27× faster |
| Output reuse: less | 15 × 9, float64, column-major input and output | 576.7 | 253.9 | 2.27× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,844.1 | 2,131.1 | 2.27× faster |
| unravel index | 3 elements | 805.5 | 354.2 | 2.27× faster |
| Array protocol: unpickle | 3 int64 elements | 2,749.9 | 1,208.9 | 2.27× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 3,722.3 | 1,635.5 | 2.28× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 11,715.4 | 5,142.6 | 2.28× faster |
| rad2deg | 3 elements | 326.9 | 143.5 | 2.28× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,572.7 | 2,006.4 | 2.28× faster |
| Column-major output: square | 128 × 256, float64, transposed | 10,551.9 | 4,629.7 | 2.28× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 11,666.9 | 5,114.8 | 2.28× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 492.5 | 215.9 | 2.28× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 729.0 | 319.4 | 2.28× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 614.7 | 269.3 | 2.28× faster |
| Array method: copy | 1,024 elements | 412.4 | 180.6 | 2.28× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 3,980.6 | 1,742.6 | 2.28× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 621.1 | 271.9 | 2.28× faster |
| concatenate | 3 elements | 587.7 | 257.1 | 2.29× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 20,590.3 | 9,006.3 | 2.29× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,503.0 | 1,094.4 | 2.29× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,721.9 | 2,064.5 | 2.29× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,089.6 | 476.3 | 2.29× faster |
| Arguments: array dtype | 8 × 3, int64 | 2,331.4 | 1,018.9 | 2.29× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,680.3 | 2,045.0 | 2.29× faster |
| Arguments: interp boundaries | 8 elements | 1,397.0 | 610.4 | 2.29× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 3,734.3 | 1,630.9 | 2.29× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 3,753.1 | 1,638.0 | 2.29× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 10,876.2 | 4,746.0 | 2.29× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 72,453.9 | 31,595.7 | 2.29× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,098.5 | 478.6 | 2.30× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,948.8 | 1,719.3 | 2.30× faster |
| Output reuse: add | 8 × 3, float64 | 555.7 | 241.9 | 2.30× faster |
| Column-major output: absolute | 15 × 9, float64, transposed | 544.3 | 236.8 | 2.30× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 2,406.6 | 1,046.5 | 2.30× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 358,957.9 | 156,093.0 | 2.30× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 947.4 | 411.9 | 2.30× faster |
| isfinite | 3 elements | 390.9 | 169.8 | 2.30× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 72,794.0 | 31,604.3 | 2.30× faster |
| Array method: flatten | 1,024 elements | 426.4 | 184.7 | 2.31× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,862.2 | 2,539.9 | 2.31× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 20,599.4 | 8,923.9 | 2.31× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 3,786.8 | 1,639.8 | 2.31× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,099.4 | 476.0 | 2.31× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,679.6 | 2,025.8 | 2.31× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,104.8 | 478.0 | 2.31× faster |
| argmax | 1,024 elements | 1,158.6 | 501.1 | 2.31× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 3,787.0 | 1,636.8 | 2.31× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 17,161.1 | 7,409.6 | 2.32× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 2,406.5 | 1,039.0 | 2.32× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 12,650.3 | 5,459.3 | 2.32× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 17,159.9 | 7,403.9 | 2.32× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,105,480.8 | 476,812.5 | 2.32× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 2,259.7 | 974.2 | 2.32× faster |
| integer maximum | 1,024 elements, int64 | 688.5 | 296.4 | 2.32× faster |
| integer absolute | 1,024 elements, int64 | 610.5 | 262.8 | 2.32× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,306,671.0 | 992,342.2 | 2.32× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 10,632.4 | 4,573.2 | 2.32× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 10,518.1 | 4,517.0 | 2.33× faster |
| atleast 1d | 1,024 elements | 247.0 | 105.9 | 2.33× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 40,178.5 | 17,224.8 | 2.33× faster |
| signbit | 3 elements | 379.2 | 162.6 | 2.33× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 3,820.1 | 1,636.9 | 2.33× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,797.0 | 3,768.0 | 2.33× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 37,541.8 | 16,067.0 | 2.34× faster |
| Output reuse: square | 99 × 331, float64, column-major input and output | 10,663.3 | 4,561.4 | 2.34× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 37,478.5 | 16,030.8 | 2.34× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,126.5 | 481.8 | 2.34× faster |
| Arguments: unravel index order | 8 coordinates, F order | 1,156.8 | 494.7 | 2.34× faster |
| all | 1,024 elements | 1,975.3 | 844.3 | 2.34× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 3,871.9 | 1,654.8 | 2.34× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 12,085.1 | 5,164.8 | 2.34× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,316,601.8 | 989,483.8 | 2.34× faster |
| Output reuse: less equal | 512 × 3, float64 | 728.2 | 311.0 | 2.34× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 18,750.8 | 7,998.5 | 2.34× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,028.2 | 438.5 | 2.35× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,806.0 | 2,049.0 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 730.5 | 311.1 | 2.35× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 2,267.7 | 965.4 | 2.35× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 8,365.5 | 3,561.0 | 2.35× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 954.5 | 406.3 | 2.35× faster |
| ceil | 3 elements | 340.1 | 144.7 | 2.35× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 357,621.8 | 152,109.4 | 2.35× faster |
| radians | 3 elements | 335.4 | 142.7 | 2.35× faster |
| transpose | 1 × 3 | 371.9 | 158.2 | 2.35× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,367.4 | 3,981.3 | 2.35× faster |
| Column-major output: invert | 15 × 9, int64, transposed | 564.2 | 239.7 | 2.35× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 83,983.6 | 35,680.3 | 2.35× faster |
| Column-major output: negative | 15 × 9, float64, transposed | 612.4 | 260.1 | 2.35× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 478.3 | 203.1 | 2.35× faster |
| Array method: astype | 3 elements | 331.2 | 140.4 | 2.36× faster |
| isscalar | 3 elements | 686.4 | 290.9 | 2.36× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 88,225.7 | 37,379.7 | 2.36× faster |
| integer abs | 1,024 elements, int64 | 620.2 | 262.7 | 2.36× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,157.8 | 490.4 | 2.36× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,364.4 | 577.8 | 2.36× faster |
| atleast 1d | 3 elements | 246.0 | 104.2 | 2.36× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,343.1 | 568.3 | 2.36× faster |
| Arguments: fromiter count | 8 Python integers | 696.9 | 294.6 | 2.37× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 12,897.5 | 5,453.0 | 2.37× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 35,653.2 | 15,054.9 | 2.37× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,687.1 | 1,979.1 | 2.37× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 796.5 | 336.1 | 2.37× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64, strided output | 10,687.4 | 4,506.2 | 2.37× faster |
| empty like | 1,024 elements | 341.2 | 143.9 | 2.37× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,104.6 | 465.7 | 2.37× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,850.6 | 2,465.9 | 2.37× faster |
| sqrt out | 8 elements | 373.7 | 157.5 | 2.37× faster |
| transpose | 16 × 64 | 369.4 | 155.7 | 2.37× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,721.5 | 1,989.0 | 2.37× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,035.6 | 436.2 | 2.37× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 40,228.6 | 16,941.4 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 734.8 | 309.4 | 2.37× faster |
| Output reuse: equal | 512 × 3, float64 | 722.4 | 304.2 | 2.38× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,153.1 | 485.5 | 2.38× faster |
| integer operator.greater | 1,024 elements, int64 | 704.1 | 296.4 | 2.38× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,034.7 | 435.4 | 2.38× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 561.8 | 236.4 | 2.38× faster |
| arange: float stop | 576 elements | 737.2 | 310.0 | 2.38× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 3,307.5 | 1,390.7 | 2.38× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 626.7 | 263.5 | 2.38× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 12,180.8 | 5,119.5 | 2.38× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 357,824.6 | 150,256.6 | 2.38× faster |
| Arguments: astype dtype | 8 × 3, float64 | 366.3 | 153.8 | 2.38× faster |
| add | 1,024 elements | 746.0 | 313.1 | 2.38× faster |
| right shift | 1,024 elements | 731.0 | 306.7 | 2.38× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 40,218.1 | 16,872.4 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 738.8 | 309.9 | 2.38× faster |
| shape | 3 elements | 203.1 | 85.1 | 2.38× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 5,258.5 | 2,203.7 | 2.39× faster |
| Output reuse: multiply | 8 × 3, float64 | 565.0 | 236.7 | 2.39× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,032.6 | 432.5 | 2.39× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 84,246.7 | 35,275.0 | 2.39× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,794.6 | 1,588.4 | 2.39× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,230.0 | 514.8 | 2.39× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 40,166.6 | 16,803.8 | 2.39× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,762.5 | 1,573.1 | 2.39× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 537.7 | 224.8 | 2.39× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,773.1 | 1,995.3 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,714.0 | 3,642.5 | 2.39× faster |
| isnan | 3 elements | 386.5 | 161.6 | 2.39× faster |
| rint | 3 elements | 377.7 | 157.7 | 2.40× faster |
| atleast 2d | 1,024 elements | 468.7 | 195.5 | 2.40× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 10,728.9 | 4,469.8 | 2.40× faster |
| isnan | 1,024 elements | 587.4 | 244.7 | 2.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,165.2 | 485.4 | 2.40× faster |
| Output reuse: not equal | 512 × 3, float64 | 727.4 | 303.0 | 2.40× faster |
| Output reuse: less | 512 × 3, float64 | 726.5 | 302.4 | 2.40× faster |
| degrees | 3 elements | 343.1 | 142.8 | 2.40× faster |
| hypot | 3 elements | 390.3 | 162.4 | 2.40× faster |
| deg2rad | 3 elements | 344.4 | 143.1 | 2.41× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 9,155.3 | 3,804.3 | 2.41× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,610.2 | 1,500.0 | 2.41× faster |
| Output reuse: logical not | 99 × 331, float64, column-major input and output | 22,610.5 | 9,391.9 | 2.41× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 22,555.9 | 9,360.2 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 17,930.5 | 7,436.0 | 2.41× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 90,535.3 | 37,530.3 | 2.41× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 359,835.3 | 149,147.8 | 2.41× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 22,780.8 | 9,441.1 | 2.41× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,112.5 | 460.9 | 2.41× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,864.0 | 1,600.9 | 2.41× faster |
| floor | 3 elements | 356.9 | 147.7 | 2.42× faster |
| atleast 2d | 3 elements | 466.6 | 193.1 | 2.42× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 9,796.4 | 4,054.3 | 2.42× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,170.0 | 484.1 | 2.42× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,093.2 | 452.0 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 731.5 | 302.4 | 2.42× faster |
| Column-major output: logical not | 99 × 331, float64, transposed | 22,742.6 | 9,400.8 | 2.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,984.6 | 1,233.6 | 2.42× faster |
| squared distance | 1,024 elements | 1,615.5 | 667.7 | 2.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,751.9 | 1,963.8 | 2.42× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 30,178.2 | 12,463.0 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 802.6 | 331.4 | 2.42× faster |
| shape | 1,024 elements | 204.4 | 84.4 | 2.42× faster |
| Output reuse: subtract | 8 × 3, float64 | 572.5 | 236.2 | 2.42× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,416.4 | 1,409.2 | 2.42× faster |
| isinf | 3 elements | 394.2 | 162.5 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,114.1 | 459.3 | 2.43× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 1,436.5 | 592.0 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,890.9 | 7,785.4 | 2.43× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,346.2 | 2,203.2 | 2.43× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 30,240.5 | 12,460.6 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,853.7 | 1,587.5 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,103.0 | 454.3 | 2.43× faster |
| Arguments: tile reps | 512 × 3, float64 | 11,891.3 | 4,897.3 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,836.5 | 7,757.5 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,043.4 | 429.6 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,103.7 | 454.4 | 2.43× faster |
| Arguments: bincount weights | 8 elements | 509.5 | 209.7 | 2.43× faster |
| integer operator.remainder | 3 elements, int64 | 423.4 | 174.2 | 2.43× faster |
| Output reuse: clip | 512 × 3, float64 | 2,433.2 | 1,000.5 | 2.43× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 357,301.7 | 146,909.8 | 2.43× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 90,804.3 | 37,334.4 | 2.43× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 13,652.1 | 5,605.3 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,738.4 | 7,283.0 | 2.44× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 9,766.0 | 4,000.9 | 2.44× faster |
| integer operator.less | 1,024 elements, int64 | 716.9 | 293.6 | 2.44× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,873.4 | 1,994.9 | 2.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,590.1 | 1,058.8 | 2.45× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 371,813.2 | 151,945.6 | 2.45× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 1,221.6 | 498.8 | 2.45× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 930.4 | 379.8 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,174.5 | 7,825.0 | 2.45× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 31,652.6 | 12,909.6 | 2.45× faster |
| isscalar | 1,024 elements | 686.5 | 279.9 | 2.45× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 2,810.8 | 1,146.0 | 2.45× faster |
| in-place right shift | 1,024 elements | 1,231.5 | 502.0 | 2.45× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 1,981.1 | 807.2 | 2.45× faster |
| Output reuse: Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 60,327.0 | 24,578.1 | 2.45× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 8,059.5 | 3,282.5 | 2.46× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,800.4 | 732.5 | 2.46× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,862.6 | 1,571.1 | 2.46× faster |
| Output reuse: degrees | 8 × 3, float64 | 348.1 | 141.6 | 2.46× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 4,111.3 | 1,671.0 | 2.46× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,155.7 | 2,094.9 | 2.46× faster |
| arange | 1,024 elements | 679.8 | 276.1 | 2.46× faster |
| Column-major output: logical or | 15 × 9, float64, transposed | 656.8 | 266.7 | 2.46× faster |
| bitwise not | 3 elements | 333.8 | 135.4 | 2.46× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 692.0 | 280.5 | 2.47× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,305,972.2 | 934,658.8 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,007.5 | 7,295.5 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,105.5 | 6,928.1 | 2.47× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 8,128.9 | 3,291.1 | 2.47× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 4,961.4 | 2,008.3 | 2.47× faster |
| 2D tile | 48 × 64, reps (2, 3) | 9,100.0 | 3,683.3 | 2.47× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 30,586.4 | 12,368.7 | 2.47× faster |
| 3D vector component-wise division | pre-existing rows | 386.3 | 156.2 | 2.47× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 3,534.7 | 1,428.2 | 2.47× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 818.7 | 330.8 | 2.47× faster |
| integer operator.absolute | 1,024 elements, int64 | 666.4 | 269.2 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,164.0 | 7,334.0 | 2.48× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 30,448.4 | 12,294.0 | 2.48× faster |
| sign | 3 elements | 342.4 | 138.2 | 2.48× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 2,727.6 | 1,100.8 | 2.48× faster |
| integer operator.less equal | 1,024 elements, int64 | 731.8 | 295.2 | 2.48× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 88,171.0 | 35,567.0 | 2.48× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 8,129.0 | 3,277.4 | 2.48× faster |
| integer equal | 1,024 elements, int64 | 598.0 | 241.1 | 2.48× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,506.7 | 1,413.7 | 2.48× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 643.3 | 259.3 | 2.48× faster |
| operator.floordiv | 3 elements | 415.3 | 167.3 | 2.48× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 43,072.6 | 17,346.5 | 2.48× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 31,470.8 | 12,670.0 | 2.48× faster |
| in-place true divide | 1,024 elements | 1,559.0 | 627.5 | 2.48× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,973.3 | 1,599.1 | 2.48× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,197.1 | 481.7 | 2.49× faster |
| fmin.different | 1,024 elements | 740.6 | 297.8 | 2.49× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 558,653.6 | 224,575.2 | 2.49× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,989.5 | 1,603.4 | 2.49× faster |
| integer operator.greater equal | 1,024 elements, int64 | 726.8 | 292.1 | 2.49× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 410.1 | 164.7 | 2.49× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 8,190.2 | 3,286.2 | 2.49× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,796.0 | 1,522.0 | 2.49× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,077.9 | 432.1 | 2.49× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,818.3 | 1,931.6 | 2.49× faster |
| Arguments: tobytes order | 8 × 3, float64 | 364.9 | 146.3 | 2.49× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 2,114,123.6 | 847,116.2 | 2.50× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 43,222.5 | 17,311.9 | 2.50× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 3,517.3 | 1,407.3 | 2.50× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 645.2 | 258.1 | 2.50× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 43,296.7 | 17,322.4 | 2.50× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,762.7 | 6,706.2 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,274.5 | 6,909.4 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 805.3 | 321.9 | 2.50× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 39,990.7 | 15,982.6 | 2.50× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 17,803.0 | 7,111.2 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,697.5 | 1,476.5 | 2.50× faster |
| invert | 3 elements | 333.8 | 133.2 | 2.51× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 39,905.0 | 15,927.0 | 2.51× faster |
| logical and | 1,024 elements | 1,614.9 | 644.3 | 2.51× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 43,427.9 | 17,324.7 | 2.51× faster |
| bitwise invert | 3 elements | 333.6 | 133.1 | 2.51× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 807.4 | 322.0 | 2.51× faster |
| interp | 3 elements | 806.2 | 321.5 | 2.51× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,759.5 | 6,677.7 | 2.51× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 801.2 | 319.2 | 2.51× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,081.5 | 430.7 | 2.51× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 933.8 | 371.8 | 2.51× faster |
| where(condition): 2d | 512 × 2 | 5,536.4 | 2,203.8 | 2.51× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 40,061.1 | 15,944.0 | 2.51× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 897.9 | 357.3 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,161.5 | 6,826.5 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,157.0 | 7,610.0 | 2.52× faster |
| Output reuse: square | 512 × 3, float64 | 711.0 | 282.3 | 2.52× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 40,153.6 | 15,925.4 | 2.52× faster |
| interp.unordered | 3 elements | 818.9 | 324.7 | 2.52× faster |
| 2D vector component-wise division | pre-existing rows | 385.9 | 152.9 | 2.52× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,213.5 | 877.1 | 2.52× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 2,036.9 | 806.8 | 2.52× faster |
| integer negative | 3 elements, int64 | 338.5 | 134.0 | 2.53× faster |
| clip | 64 × 64, int64, broadcast array bounds | 11,364.1 | 4,499.5 | 2.53× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 746.0 | 295.2 | 2.53× faster |
| integer not equal | 1,024 elements, int64 | 607.2 | 240.2 | 2.53× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,118.1 | 442.3 | 2.53× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 425,736.6 | 168,412.4 | 2.53× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 88,924.7 | 35,152.0 | 2.53× faster |
| array | 3 elements | 334.6 | 132.2 | 2.53× faster |
| Output reuse: logical and | 15 × 9, float64, column-major input and output | 791.2 | 312.5 | 2.53× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 40,177.8 | 15,867.6 | 2.53× faster |
| minimum | 1,024 elements | 646.0 | 255.1 | 2.53× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,071.2 | 422.8 | 2.53× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 720,006.2 | 283,949.8 | 2.54× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 40,547.9 | 15,987.0 | 2.54× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 913.6 | 359.9 | 2.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 748.8 | 295.0 | 2.54× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 607.3 | 239.0 | 2.54× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 3,758.6 | 1,479.1 | 2.54× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 18,682.9 | 7,345.8 | 2.54× faster |
| Output reuse: Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 19,469.0 | 7,652.0 | 2.54× faster |
| logical and | 3 elements | 391.6 | 153.8 | 2.55× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,250.0 | 2,062.0 | 2.55× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 955.2 | 375.1 | 2.55× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,582.7 | 1,406.1 | 2.55× faster |
| Column-major output: add | 128 × 256, float64, transposed | 18,284.2 | 7,174.0 | 2.55× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 5,336.7 | 2,093.5 | 2.55× faster |
| where(condition): 1d | 512 elements | 1,457.3 | 571.1 | 2.55× faster |
| nanmax | 1,024 elements, finite/NaN | 2,936.1 | 1,150.7 | 2.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,065.9 | 1,199.7 | 2.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.9 | 430.6 | 2.56× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,459.3 | 570.3 | 2.56× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,178.2 | 2,022.9 | 2.56× faster |
| count nonzero | 16,384 values, packed bool | 1,023.2 | 399.4 | 2.56× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 8,426.9 | 3,289.3 | 2.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,193.9 | 465.9 | 2.56× faster |
| where(condition): 2d | 8 × 2 | 656.7 | 256.2 | 2.56× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 8,340.5 | 3,253.1 | 2.56× faster |
| maximum | 1,024 elements | 659.1 | 257.0 | 2.56× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 174,946.8 | 68,168.0 | 2.57× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,561.1 | 1,387.5 | 2.57× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 8,933.4 | 3,479.4 | 2.57× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,332.4 | 2,074.4 | 2.57× faster |
| Output reuse: isnan | 512 × 3, float64 | 584.6 | 227.4 | 2.57× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 642.3 | 249.8 | 2.57× faster |
| trunc | 3 elements | 388.5 | 151.0 | 2.57× faster |
| squeeze | 1 × 3 | 290.0 | 112.7 | 2.57× faster |
| diagonal | 32 × 32 | 610.9 | 237.4 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,310.0 | 7,114.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,187.9 | 461.5 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,026.5 | 1,175.0 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,560.0 | 7,202.5 | 2.58× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 175,162.6 | 67,974.5 | 2.58× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 8,472.2 | 3,287.8 | 2.58× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,279.7 | 2,048.5 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,268.0 | 2,044.0 | 2.58× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 910.0 | 353.0 | 2.58× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,514.9 | 1,363.0 | 2.58× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,244.0 | 2,033.5 | 2.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,734.5 | 672.0 | 2.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,732.8 | 671.3 | 2.58× faster |
| diagonal | 1 × 3 | 615.2 | 238.1 | 2.58× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,551.5 | 600.0 | 2.59× faster |
| squared length | 16,384 values, packed bool | 1,021.2 | 394.9 | 2.59× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 908.7 | 351.3 | 2.59× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,045.8 | 404.2 | 2.59× faster |
| copysign | 3 elements | 416.0 | 160.7 | 2.59× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,140.7 | 440.4 | 2.59× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 174,818.3 | 67,448.4 | 2.59× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,176.2 | 453.8 | 2.59× faster |
| reshape | 3 elements | 672.4 | 259.3 | 2.59× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 5,062.9 | 1,952.0 | 2.59× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 174,986.7 | 67,433.2 | 2.59× faster |
| frombuffer.offset | 1,024 elements | 499.3 | 192.4 | 2.60× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 723.7 | 278.8 | 2.60× faster |
| integer absolute | 3 elements, int64 | 330.8 | 127.4 | 2.60× faster |
| integer abs | 3 elements, int64 | 330.5 | 127.3 | 2.60× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 5,980.3 | 2,302.2 | 2.60× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,640.1 | 1,401.2 | 2.60× faster |
| bincount | 3 elements | 380.3 | 146.4 | 2.60× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 8,975.3 | 3,452.8 | 2.60× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,260.2 | 2,023.5 | 2.60× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,090.0 | 1,188.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,047.1 | 402.6 | 2.60× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,375.5 | 2,066.4 | 2.60× faster |
| Output reuse: concatenate | 8 × 3, float64 | 701.4 | 269.6 | 2.60× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 45,068.6 | 17,321.5 | 2.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,120.5 | 430.5 | 2.60× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,330.8 | 2,047.0 | 2.60× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 560,135.8 | 215,046.8 | 2.60× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,024.5 | 1,161.0 | 2.61× faster |
| around.decimals | 3 elements | 2,250.9 | 861.9 | 2.61× faster |
| fliplr | 1,024 elements | 353.6 | 135.4 | 2.61× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 45,248.9 | 17,295.3 | 2.62× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 14,495.6 | 5,540.0 | 2.62× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 10,807.0 | 4,129.4 | 2.62× faster |
| bitwise or | 1,024 elements | 680.4 | 259.9 | 2.62× faster |
| in-place floor divide | 3 elements | 889.5 | 339.5 | 2.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,435.6 | 1,692.6 | 2.62× faster |
| where | 1,024 elements | 1,725.8 | 658.1 | 2.62× faster |
| round.decimals | 3 elements | 2,290.7 | 873.3 | 2.62× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 16,825.4 | 6,412.8 | 2.62× faster |
| Output reuse: logical or | 15 × 9, float64, column-major input and output | 641.1 | 244.3 | 2.62× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,140.0 | 1,196.1 | 2.63× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,112.9 | 423.8 | 2.63× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,064.4 | 404.7 | 2.63× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 56,216.8 | 21,371.5 | 2.63× faster |
| frombuffer.offset | 3 elements | 504.3 | 191.6 | 2.63× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 634.9 | 241.0 | 2.63× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,967.6 | 1,506.1 | 2.63× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 16,829.9 | 6,387.7 | 2.63× faster |
| bitwise and | 1,024 elements | 678.6 | 257.5 | 2.64× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,044.9 | 395.8 | 2.64× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,368.0 | 2,033.0 | 2.64× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 915.5 | 346.6 | 2.64× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 911.6 | 345.1 | 2.64× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,596.9 | 1,739.9 | 2.64× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 553,937.5 | 209,543.5 | 2.64× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,077.4 | 6,825.5 | 2.65× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 56,514.6 | 21,337.9 | 2.65× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 554,406.7 | 209,174.2 | 2.65× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,059.4 | 399.5 | 2.65× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,219.2 | 459.6 | 2.65× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,137.3 | 428.6 | 2.65× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,069,939.2 | 403,234.6 | 2.65× faster |
| Arguments: diag offset | 512 × 3, float64 | 904.1 | 340.6 | 2.65× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,004.6 | 378.5 | 2.65× faster |
| bitwise xor | 1,024 elements | 685.0 | 257.9 | 2.66× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,060.8 | 399.3 | 2.66× faster |
| matmul | 1,024 elements | 873.6 | 328.9 | 2.66× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 914.0 | 343.7 | 2.66× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,906.1 | 1,092.5 | 2.66× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,923.3 | 1,471.2 | 2.67× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,099.4 | 1,536.9 | 2.67× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,580.3 | 592.4 | 2.67× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 5,958.6 | 2,232.0 | 2.67× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,571.2 | 963.0 | 2.67× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,824,942.8 | 683,458.2 | 2.67× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,363.9 | 1,259.2 | 2.67× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 7,003.9 | 2,620.4 | 2.67× faster |
| Arguments: diag offset | 8 × 3, float64 | 889.8 | 332.4 | 2.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 963.3 | 359.8 | 2.68× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,820,267.8 | 679,629.2 | 2.68× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 710.0 | 265.0 | 2.68× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 594,917.8 | 222,044.0 | 2.68× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,110.5 | 1,533.8 | 2.68× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 932.3 | 347.7 | 2.68× faster |
| Output reuse: invert | 512 × 3, int64 | 667.6 | 248.9 | 2.68× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,210.1 | 451.0 | 2.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,433.7 | 1,652.6 | 2.68× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 5,859.8 | 2,183.3 | 2.68× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 607.3 | 226.2 | 2.68× faster |
| count nonzero | 3 elements | 272.6 | 101.5 | 2.69× faster |
| Arguments: eye dtype | 512 × 3, int64 | 1,367.3 | 509.1 | 2.69× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 1,374.2 | 511.7 | 2.69× faster |
| Output reuse: logical and | 99 × 331, float64, column-major input and output | 37,536.7 | 13,973.6 | 2.69× faster |
| copysign | 1,024 elements | 1,307.3 | 486.1 | 2.69× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 33,330.1 | 12,381.8 | 2.69× faster |
| flip | 3 elements | 413.1 | 153.4 | 2.69× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,309.4 | 1,600.2 | 2.69× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 37,535.5 | 13,933.5 | 2.69× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 924.3 | 342.9 | 2.70× faster |
| isclose | 128 × 128, strided float64, broadcast column | 69,702.4 | 25,854.6 | 2.70× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,310.9 | 1,598.8 | 2.70× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,046.9 | 387.9 | 2.70× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,150.6 | 426.4 | 2.70× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,150.6 | 426.3 | 2.70× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 3,836.4 | 1,420.5 | 2.70× faster |
| fabs | 3 elements | 379.3 | 140.4 | 2.70× faster |
| arange | 3 elements | 366.7 | 135.6 | 2.70× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,130.3 | 1,526.8 | 2.71× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 7,933.8 | 2,930.9 | 2.71× faster |
| in-place multiply | 1,024 elements | 1,247.6 | 460.5 | 2.71× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,059.9 | 391.2 | 2.71× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 934.9 | 345.0 | 2.71× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 7,098.0 | 2,617.5 | 2.71× faster |
| flip | 1,024 elements | 416.2 | 153.5 | 2.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,126.1 | 415.0 | 2.71× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,108.4 | 408.5 | 2.71× faster |
| square | 1,024 elements | 685.6 | 252.6 | 2.71× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 409.1 | 150.5 | 2.72× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 29,616.8 | 10,891.2 | 2.72× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,143.7 | 1,523.0 | 2.72× faster |
| bitwise invert | 1,024 elements | 561.9 | 206.5 | 2.72× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,246.6 | 1,192.5 | 2.72× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 934.3 | 342.9 | 2.72× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,036.7 | 380.4 | 2.72× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,030.9 | 378.2 | 2.73× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,112.7 | 2,973.0 | 2.73× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 677.0 | 248.0 | 2.73× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,165.0 | 1,159.0 | 2.73× faster |
| allclose | 128 × 128, strided float64, broadcast column | 71,509.7 | 26,185.4 | 2.73× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,248.6 | 457.1 | 2.73× faster |
| maximum | 3 elements | 383.0 | 140.2 | 2.73× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 718.6 | 263.0 | 2.73× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,125.6 | 411.9 | 2.73× faster |
| Arguments: full dtype | 512 × 3, int64 | 1,423.5 | 520.9 | 2.73× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 643.5 | 235.4 | 2.73× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,032.8 | 377.8 | 2.73× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 12,557.7 | 4,593.2 | 2.73× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,025.5 | 375.0 | 2.73× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,661.8 | 973.3 | 2.73× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 29,841.6 | 10,911.2 | 2.73× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 878.5 | 321.2 | 2.74× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,364.8 | 1,595.0 | 2.74× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,083.1 | 395.5 | 2.74× faster |
| in-place subtract | 1,024 elements | 1,095.5 | 400.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,067.5 | 9,516.0 | 2.74× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,303.5 | 2,300.5 | 2.74× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 931.5 | 339.8 | 2.74× faster |
| isclose | 128 × 128, strided int64, broadcast column | 72,246.1 | 26,346.2 | 2.74× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,179.8 | 1,524.2 | 2.74× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 931.0 | 339.4 | 2.74× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 5,391.4 | 1,965.3 | 2.74× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 5,478.2 | 1,996.9 | 2.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,193.1 | 1,163.3 | 2.74× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,102.0 | 1,494.0 | 2.75× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,182.3 | 1,522.9 | 2.75× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 534,896.9 | 194,526.0 | 2.75× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,326.1 | 481.9 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,741.0 | 9,352.0 | 2.75× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 724.0 | 263.0 | 2.75× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 7,826.2 | 2,842.6 | 2.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 941.1 | 341.7 | 2.75× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,358.7 | 2,671.6 | 2.75× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 15,297.9 | 5,553.0 | 2.75× faster |
| bitwise not | 1,024 elements | 555.6 | 201.6 | 2.76× faster |
| integer positive | 3 elements, int64 | 333.2 | 120.8 | 2.76× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,599.0 | 6,381.5 | 2.76× faster |
| Output reuse: radians | 8 × 3, float64 | 348.4 | 126.3 | 2.76× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,946.1 | 3,241.2 | 2.76× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 4,078.4 | 1,477.5 | 2.76× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 536,364.0 | 194,232.3 | 2.76× faster |
| fmin | 3 elements | 443.7 | 160.5 | 2.76× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,149.1 | 415.7 | 2.76× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,931.7 | 698.7 | 2.76× faster |
| fliplr | 3 elements | 355.1 | 128.3 | 2.77× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 209,610.9 | 75,709.5 | 2.77× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,938.5 | 1,421.5 | 2.77× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 7,416.5 | 2,676.4 | 2.77× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,156.1 | 417.0 | 2.77× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,191.9 | 2,953.1 | 2.77× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,906.0 | 6,452.0 | 2.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 3,888.2 | 1,400.8 | 2.78× faster |
| nonzero | 3 elements | 533.0 | 192.0 | 2.78× faster |
| fmax | 3 elements | 449.1 | 161.7 | 2.78× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,113.7 | 401.0 | 2.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,786.3 | 1,002.7 | 2.78× faster |
| operator.right shift | 1,024 elements | 837.2 | 301.2 | 2.78× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 937.6 | 337.3 | 2.78× faster |
| dot | 1,024 elements | 638.0 | 229.5 | 2.78× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 941.5 | 338.5 | 2.78× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,966.8 | 1,066.7 | 2.78× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 8,668.3 | 3,115.0 | 2.78× faster |
| integer operator.equal | 1,024 elements, int64 | 653.8 | 234.8 | 2.78× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,352.3 | 1,562.3 | 2.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,262.9 | 1,529.1 | 2.79× faster |
| positive | 3 elements | 334.8 | 120.0 | 2.79× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,336.0 | 2,270.0 | 2.79× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 1,779.9 | 637.6 | 2.79× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 939.9 | 336.5 | 2.79× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 12,697.7 | 4,545.1 | 2.79× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 45,753.3 | 16,376.8 | 2.79× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 688.8 | 246.5 | 2.79× faster |
| integer divide | 3 elements, int64 | 841.9 | 301.3 | 2.79× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 3,912,093.4 | 1,399,620.4 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,149.8 | 411.2 | 2.80× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,811,522.6 | 1,004,977.6 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 951.7 | 340.2 | 2.80× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,723,075.6 | 2,044,722.2 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 941.3 | 336.3 | 2.80× faster |
| Arguments: take clip | 512 × 3, float64 | 2,409.3 | 860.6 | 2.80× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,818,758.0 | 1,006,905.0 | 2.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,190.5 | 425.1 | 2.80× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 15,240.8 | 5,438.2 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 950.1 | 339.0 | 2.80× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 23,150.5 | 8,256.2 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,045.6 | 372.7 | 2.81× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,018.5 | 1,431.3 | 2.81× faster |
| integer true divide | 3 elements, int64 | 837.7 | 298.4 | 2.81× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 945.3 | 336.7 | 2.81× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,410.0 | 2,281.5 | 2.81× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,288.9 | 1,525.4 | 2.81× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,992.4 | 3,196.8 | 2.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,220.9 | 1,500.2 | 2.81× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,231.4 | 437.5 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,120.0 | 8,920.4 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,750.5 | 8,433.5 | 2.82× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,868.0 | 1,018.4 | 2.82× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 724.0 | 257.0 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,302.6 | 8,975.5 | 2.82× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,340.5 | 2,248.5 | 2.82× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,118.3 | 396.3 | 2.82× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 924.9 | 327.7 | 2.82× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 18,059.7 | 6,394.6 | 2.82× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 33,071.8 | 11,709.3 | 2.82× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,041.3 | 368.6 | 2.82× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,134.1 | 401.4 | 2.83× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 910.2 | 321.8 | 2.83× faster |
| Arguments: array dtype | 512 × 3, int64 | 122,162.0 | 43,188.3 | 2.83× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 559,744.2 | 197,776.2 | 2.83× faster |
| sqrt | 3 elements | 326.9 | 115.5 | 2.83× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 90,595.1 | 32,001.5 | 2.83× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 7,877.2 | 2,781.9 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,030.2 | 1,422.4 | 2.83× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 1,122.2 | 396.0 | 2.83× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 4,055.2 | 1,431.0 | 2.83× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,125.5 | 8,861.0 | 2.84× faster |
| column stack | 3 elements | 1,643.2 | 579.5 | 2.84× faster |
| true divide | 3 elements | 360.3 | 127.0 | 2.84× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,337.9 | 1,529.1 | 2.84× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,169.0 | 411.8 | 2.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,677.0 | 943.0 | 2.84× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,006.5 | 354.5 | 2.84× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 91,111.5 | 32,059.7 | 2.84× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 953.2 | 335.2 | 2.84× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,845.0 | 4,515.9 | 2.84× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 33,088.1 | 11,628.8 | 2.85× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,703.0 | 598.0 | 2.85× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,128.0 | 396.0 | 2.85× faster |
| divide | 3 elements | 361.1 | 126.8 | 2.85× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,414.1 | 1,197.5 | 2.85× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,153.8 | 404.7 | 2.85× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,208.5 | 8,490.5 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,179.2 | 412.9 | 2.86× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 5,446.9 | 1,907.0 | 2.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,107.6 | 387.5 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 22,883.0 | 8,004.5 | 2.86× faster |
| floor divide | 3 elements | 399.1 | 139.6 | 2.86× faster |
| minimum | 3 elements | 397.7 | 139.0 | 2.86× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,876.0 | 2,052.7 | 2.86× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 2,419.1 | 844.6 | 2.86× faster |
| Arguments: bincount minlength | 512 elements | 912.8 | 318.7 | 2.86× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 37,498.5 | 13,087.6 | 2.87× faster |
| Output reuse: sign | 512 × 3, float64 | 1,669.8 | 582.7 | 2.87× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 7,851.8 | 2,738.2 | 2.87× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 677.5 | 236.2 | 2.87× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 15,199.2 | 5,299.7 | 2.87× faster |
| Arguments: eye dtype | 8 × 3, int64 | 1,132.1 | 394.1 | 2.87× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 2,426.6 | 844.4 | 2.87× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,160.0 | 403.5 | 2.87× faster |
| Output reuse: logical or | 99 × 331, float64, column-major input and output | 37,506.1 | 13,046.3 | 2.87× faster |
| integer maximum | 3 elements, int64 | 372.5 | 129.5 | 2.88× faster |
| Column-major output: logical or | 99 × 331, float64, transposed | 37,661.4 | 13,082.2 | 2.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,247.4 | 1,127.8 | 2.88× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,136.8 | 394.7 | 2.88× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 977,038.5 | 339,169.5 | 2.88× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 917.1 | 318.2 | 2.88× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 37,621.2 | 13,051.2 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,069.5 | 7,997.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,691.0 | 1,279.5 | 2.88× faster |
| Arguments: argsort axis | 8 × 3, float64 | 1,330.5 | 461.2 | 2.89× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 2,436.8 | 843.7 | 2.89× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,328.0 | 1,152.0 | 2.89× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,048,977.8 | 1,401,149.6 | 2.89× faster |
| Output reuse: rint | 8 × 3, float64 | 317.2 | 109.7 | 2.89× faster |
| hypot | 1,024 elements | 9,148.1 | 3,164.9 | 2.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,186.5 | 1,448.0 | 2.89× faster |
| integer operator.not equal | 1,024 elements, int64 | 680.4 | 235.3 | 2.89× faster |
| round.decimals | 1,024 elements | 3,642.5 | 1,259.6 | 2.89× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 7,925.1 | 2,738.2 | 2.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,813.7 | 972.1 | 2.89× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 932.9 | 322.3 | 2.89× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,139.3 | 393.4 | 2.90× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 970.2 | 334.9 | 2.90× faster |
| Output reuse: vecdot | 8 × 3, float64 | 819.2 | 282.8 | 2.90× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 7,827.9 | 2,701.6 | 2.90× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 18,148.4 | 6,263.4 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,060.5 | 2,780.5 | 2.90× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 4,300.1 | 1,482.5 | 2.90× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 918.4 | 316.6 | 2.90× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 379,886.4 | 130,874.4 | 2.90× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,086.8 | 374.3 | 2.90× faster |
| integer operator.negative | 3 elements, int64 | 357.7 | 123.1 | 2.91× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,134.5 | 7,957.0 | 2.91× faster |
| Array protocol: pickle | 3 int64 elements | 4,179.0 | 1,436.4 | 2.91× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,979,273.0 | 2,054,701.2 | 2.91× faster |
| logical xor | 1,024 elements | 1,610.8 | 553.2 | 2.91× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,593.5 | 8,787.5 | 2.91× faster |
| Arguments: bincount weights | 512 elements | 1,035.3 | 355.3 | 2.91× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 2,711.0 | 930.2 | 2.91× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 214,885.8 | 73,698.3 | 2.92× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,601.4 | 1,235.0 | 2.92× faster |
| sort | 3 elements, non-monotonic | 816.5 | 280.0 | 2.92× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,491.2 | 511.0 | 2.92× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 215,489.7 | 73,841.7 | 2.92× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 206,495.3 | 70,742.1 | 2.92× faster |
| 2D vector absolute value | pre-existing rows | 343.1 | 117.5 | 2.92× faster |
| Array protocol: contains | 1,024 int64 elements | 1,679.2 | 575.2 | 2.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,183.0 | 405.1 | 2.92× faster |
| Output reuse: sqrt | 8 × 3, float64 | 321.4 | 110.0 | 2.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,212.7 | 1,441.7 | 2.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,156.5 | 1,422.5 | 2.92× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 295,269.8 | 100,956.4 | 2.92× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 7,750.2 | 2,649.2 | 2.93× faster |
| Output reuse: sign | 8 × 3, float64 | 352.5 | 120.5 | 2.93× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 2,473.1 | 844.6 | 2.93× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 2,611.8 | 891.9 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,769.0 | 8,457.5 | 2.93× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 1,552.5 | 530.0 | 2.93× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 31,302.9 | 10,679.6 | 2.93× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,135.3 | 387.2 | 2.93× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,695.5 | 918.3 | 2.94× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,476.8 | 1,184.1 | 2.94× faster |
| vstack | 1,024 elements | 2,438.1 | 830.3 | 2.94× faster |
| random.rand | 3 elements | 541.3 | 184.3 | 2.94× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 206,738.0 | 70,397.4 | 2.94× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,635.5 | 6,001.4 | 2.94× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,153.3 | 392.3 | 2.94× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 926.0 | 314.9 | 2.94× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 944.2 | 321.1 | 2.94× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,012.8 | 1,024.4 | 2.94× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 7,826.2 | 2,659.5 | 2.94× faster |
| Output reuse: floor | 8 × 3, float64 | 335.7 | 114.1 | 2.94× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,774.0 | 1,281.5 | 2.94× faster |
| abs | 3 elements | 342.8 | 116.4 | 2.95× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,180.8 | 1,418.9 | 2.95× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 703.5 | 238.7 | 2.95× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,513.5 | 8,317.5 | 2.95× faster |
| operator.matmul | 1,024 elements | 869.7 | 295.1 | 2.95× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 947.7 | 321.5 | 2.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,460.3 | 495.2 | 2.95× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,686.0 | 5,996.5 | 2.95× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,029.9 | 2,382.5 | 2.95× faster |
| logical xor | 3 elements | 376.6 | 127.6 | 2.95× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 6,206.2 | 2,101.7 | 2.95× faster |
| sign | 1,024 elements | 1,206.1 | 408.3 | 2.95× faster |
| around.decimals | 1,024 elements | 3,661.7 | 1,239.0 | 2.96× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 7,796.6 | 2,637.1 | 2.96× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 47,729.7 | 16,142.2 | 2.96× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 47,732.8 | 16,140.6 | 2.96× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 31,519.9 | 10,654.2 | 2.96× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 729.7 | 246.6 | 2.96× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 304,988.6 | 103,038.0 | 2.96× faster |
| Output reuse: add | 32,768 elements, packed float64 | 18,592.9 | 6,276.8 | 2.96× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,092.1 | 2,730.8 | 2.96× faster |
| in-place power | 3 elements | 436.0 | 147.0 | 2.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,926.7 | 1,324.1 | 2.97× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 4,648.7 | 1,567.2 | 2.97× faster |
| Output reuse: ceil | 8 × 3, float64 | 334.1 | 112.6 | 2.97× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,941.0 | 2,675.5 | 2.97× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,276.0 | 2,114.0 | 2.97× faster |
| array equal | 1,024 elements | 1,681.3 | 566.1 | 2.97× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,124.2 | 377.9 | 2.98× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 6,198.4 | 2,082.6 | 2.98× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 5,948.6 | 1,998.0 | 2.98× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,443.7 | 1,156.1 | 2.98× faster |
| integer operator.invert | 3 elements, int64 | 362.4 | 121.6 | 2.98× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 580,190.2 | 194,636.4 | 2.98× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 374,060.2 | 125,466.0 | 2.98× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,430.4 | 1,821.3 | 2.98× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 300,126.2 | 100,632.8 | 2.98× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,859.6 | 1,964.2 | 2.98× faster |
| invert | 1,024 elements | 583.0 | 195.3 | 2.99× faster |
| integer minimum | 3 elements, int64 | 388.7 | 130.2 | 2.99× faster |
| inner | 1,024 elements | 856.1 | 286.7 | 2.99× faster |
| sort | 64 × 64, bool, strided axis 0 | 21,026.0 | 7,038.1 | 2.99× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,176.0 | 2,066.5 | 2.99× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,318.8 | 1,109.9 | 2.99× faster |
| Arguments: searchsorted right | 512 elements | 982.2 | 328.4 | 2.99× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,945.0 | 4,325.5 | 2.99× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 7,747.7 | 2,587.9 | 2.99× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,990.6 | 998.9 | 2.99× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,496.5 | 1,500.5 | 3.00× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 7,761.2 | 2,588.6 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,967.0 | 1,322.5 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,102.3 | 367.5 | 3.00× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 253,538,340.0 | 84,515,779.5 | 3.00× faster |
| 3D vector absolute value | pre-existing rows | 352.7 | 117.6 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,575.0 | 7,853.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,174.3 | 390.6 | 3.01× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,119.8 | 372.0 | 3.01× faster |
| Output reuse: hypot | 8 × 3, float64 | 764.0 | 253.7 | 3.01× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 540,377.8 | 179,373.5 | 3.01× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,134.1 | 2,699.4 | 3.01× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,205.2 | 399.9 | 3.01× faster |
| bitwise or | 3 elements | 382.0 | 126.6 | 3.02× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 3,342.8 | 1,106.4 | 3.02× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,675.5 | 7,503.5 | 3.02× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 889.9 | 294.5 | 3.02× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 538,681.7 | 178,234.0 | 3.02× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 736.1 | 243.5 | 3.02× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 90,415.7 | 29,896.3 | 3.02× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 4,365.8 | 1,443.3 | 3.02× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,118.7 | 369.7 | 3.03× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,031.0 | 671.2 | 3.03× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 484,612.1 | 159,953.7 | 3.03× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,200.1 | 3,034.0 | 3.03× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 911.7 | 300.6 | 3.03× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 90,636.3 | 29,862.0 | 3.04× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,523.6 | 1,489.5 | 3.04× faster |
| logical not | 1,024 elements | 1,079.5 | 355.4 | 3.04× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,619.5 | 1,191.2 | 3.04× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,259.5 | 414.5 | 3.04× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 949.3 | 312.3 | 3.04× faster |
| operator.xor | 1,024 elements | 725.1 | 238.3 | 3.04× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 364.1 | 119.6 | 3.04× faster |
| diag | 3 elements | 1,051.7 | 345.5 | 3.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,769.5 | 1,238.5 | 3.04× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,169.0 | 384.1 | 3.04× faster |
| broadcast arrays | 3 elements | 1,076.1 | 353.4 | 3.04× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 294,554.8 | 96,739.4 | 3.04× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,098.6 | 2,002.6 | 3.05× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,790.5 | 7,480.6 | 3.05× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,514.7 | 1,153.4 | 3.05× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 483,457.9 | 158,582.9 | 3.05× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,822.5 | 1,252.6 | 3.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,309.7 | 1,412.2 | 3.05× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,836.9 | 1,584.1 | 3.05× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 3,341.2 | 1,093.9 | 3.05× faster |
| left shift | 1,024 elements | 693.9 | 227.1 | 3.06× faster |
| Output reuse: signbit | 8 × 3, float64 | 322.3 | 105.5 | 3.06× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,530.9 | 1,154.7 | 3.06× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,525.4 | 1,152.6 | 3.06× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,399.8 | 1,111.3 | 3.06× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,925.0 | 1,609.0 | 3.06× faster |
| negative | 3 elements | 362.3 | 118.3 | 3.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,134.0 | 1,023.1 | 3.06× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,374.1 | 1,101.3 | 3.06× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,760.0 | 1,226.5 | 3.07× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 4,840.0 | 1,578.2 | 3.07× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 741.3 | 241.7 | 3.07× faster |
| integer pow | 3 elements, int64 | 363.2 | 118.4 | 3.07× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 7,694.8 | 2,507.8 | 3.07× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 7,739.0 | 2,521.7 | 3.07× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,646.4 | 1,187.9 | 3.07× faster |
| integer power | 3 elements, int64 | 363.8 | 118.5 | 3.07× faster |
| diff | 1,024 elements | 2,477.8 | 806.5 | 3.07× faster |
| bool | scalar 3 | 258.1 | 83.9 | 3.08× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,503.1 | 1,139.0 | 3.08× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 233,146.0 | 75,801.6 | 3.08× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,711.1 | 2,504.8 | 3.08× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,155.7 | 1,024.8 | 3.08× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,568.4 | 4,405.7 | 3.08× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 3,222.8 | 1,045.9 | 3.08× faster |
| logical and: int64 / float scalar first | 576 elements | 1,782.5 | 578.3 | 3.08× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 11,796.6 | 3,825.6 | 3.08× faster |
| bool | scalar 1,024 | 257.8 | 83.6 | 3.08× faster |
| logical not | 3 elements | 347.7 | 112.6 | 3.09× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,651.5 | 1,183.0 | 3.09× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,553.8 | 1,151.0 | 3.09× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 62,827,048.2 | 20,340,073.7 | 3.09× faster |
| logical or | 3 elements | 378.0 | 122.4 | 3.09× faster |
| broadcast arrays | 1,024 elements | 1,092.9 | 353.7 | 3.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,029.5 | 978.9 | 3.09× faster |
| copy | 3 elements | 431.8 | 139.5 | 3.10× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,714.0 | 1,199.6 | 3.10× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,975.2 | 1,605.9 | 3.10× faster |
| squared length | 1,024 elements | 707.4 | 228.3 | 3.10× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 228,640.9 | 73,701.4 | 3.10× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,809.0 | 582.7 | 3.10× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 3,499.5 | 1,127.1 | 3.11× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 27,823.5 | 8,957.5 | 3.11× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 23,664.1 | 7,613.0 | 3.11× faster |
| absolute | 3 elements | 360.5 | 116.0 | 3.11× faster |
| array equiv | 1,024 elements | 1,982.2 | 637.6 | 3.11× faster |
| squared length | 128 values, packed bool | 246.4 | 79.2 | 3.11× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,821.9 | 4,766.6 | 3.11× faster |
| Output reuse: abs | 8 × 3, float64 | 332.1 | 106.8 | 3.11× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 2,388.0 | 767.4 | 3.11× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,467.8 | 792.7 | 3.11× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,536.9 | 1,134.6 | 3.12× faster |
| integer operator.absolute | 3 elements, int64 | 367.9 | 118.0 | 3.12× faster |
| Arguments: unique equal nan | 512 elements | 11,074.4 | 3,551.2 | 3.12× faster |
| integer positive | 1,024 elements, int64 | 592.7 | 190.0 | 3.12× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,730.1 | 1,516.0 | 3.12× faster |
| nanmin | 1,024 elements, finite/NaN | 2,855.9 | 914.2 | 3.12× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,179.3 | 377.5 | 3.12× faster |
| in-place left shift | 1,024 elements | 1,113.6 | 355.5 | 3.13× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 5,473.7 | 1,745.8 | 3.14× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,955.0 | 1,261.0 | 3.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,301.4 | 1,369.9 | 3.14× faster |
| Output reuse: negative | 8 × 3, float64 | 332.6 | 105.9 | 3.14× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,553.5 | 1,131.6 | 3.14× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,457.3 | 1,100.3 | 3.14× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 632.1 | 201.0 | 3.14× faster |
| bitwise xor | 3 elements | 365.3 | 116.2 | 3.14× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,360.9 | 1,067.4 | 3.15× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 2,406.2 | 763.6 | 3.15× faster |
| Output reuse: isnan | 8 × 3, float64 | 340.7 | 108.1 | 3.15× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 628.8 | 199.5 | 3.15× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 40,125.2 | 12,716.0 | 3.16× faster |
| in-place add | 1,024 elements | 1,100.0 | 348.5 | 3.16× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,097.1 | 981.1 | 3.16× faster |
| 3D vector unary plus | pre-existing rows | 357.7 | 113.2 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,213.2 | 383.9 | 3.16× faster |
| in-place power | 1,024 elements | 773.5 | 244.5 | 3.16× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 2,377.7 | 750.8 | 3.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,381.6 | 1,067.8 | 3.17× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,590.3 | 817.5 | 3.17× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 2,597.1 | 817.9 | 3.18× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 3,265.6 | 1,028.3 | 3.18× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,308.4 | 411.6 | 3.18× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 3,569.8 | 1,122.7 | 3.18× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 2,607.5 | 820.0 | 3.18× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,613.4 | 821.7 | 3.18× faster |
| not equal | 3 elements | 377.8 | 118.8 | 3.18× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 233,097.5 | 73,276.7 | 3.18× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,147.7 | 988.7 | 3.18× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,080.1 | 1,909.5 | 3.18× faster |
| ix | 1,024 elements | 1,948.6 | 611.4 | 3.19× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,621.5 | 1,136.0 | 3.19× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,821.9 | 571.2 | 3.19× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,486.9 | 466.1 | 3.19× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 620,018.8 | 194,297.8 | 3.19× faster |
| isneginf | 1,024 elements | 1,801.3 | 564.5 | 3.19× faster |
| logical and: int64 / float scalar | 576 elements | 1,830.6 | 573.3 | 3.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,866.0 | 1,524.0 | 3.19× faster |
| integer operator.true divide | 3 elements, int64 | 864.5 | 270.7 | 3.19× faster |
| Arguments: ones dtype | 512 × 3, int64 | 1,327.5 | 415.4 | 3.20× faster |
| Array method: prod | 1,024 elements | 1,738.0 | 543.7 | 3.20× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,928.2 | 1,228.6 | 3.20× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,165.1 | 5,680.4 | 3.20× faster |
| vecdot | 1,024 elements | 881.1 | 275.3 | 3.20× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 2,376.3 | 742.3 | 3.20× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,577.5 | 1,117.5 | 3.20× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 2,637.7 | 823.8 | 3.20× faster |
| Array method: sum | 1,024 elements | 756.4 | 236.2 | 3.20× faster |
| greater | 3 elements | 380.0 | 118.7 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,318.0 | 3,533.0 | 3.20× faster |
| Array method: prod | 3 elements | 647.6 | 202.1 | 3.20× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,127.4 | 5,656.6 | 3.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,055.6 | 953.4 | 3.20× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,495.4 | 1,089.7 | 3.21× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,602.2 | 1,434.6 | 3.21× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 188,957.8 | 58,857.9 | 3.21× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 188,978.5 | 58,863.7 | 3.21× faster |
| eye | 2 × 2 | 1,060.9 | 330.1 | 3.21× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 188,969.3 | 58,795.6 | 3.21× faster |
| less | 3 elements | 379.7 | 118.0 | 3.22× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 189,215.8 | 58,812.3 | 3.22× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 2,634.9 | 818.5 | 3.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,455.7 | 1,692.8 | 3.22× faster |
| ptp | 1,024 elements | 2,531.5 | 785.4 | 3.22× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,123.0 | 2,827.1 | 3.23× faster |
| outer | 1,024 elements | 11,895.4 | 3,685.8 | 3.23× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,588.1 | 800.2 | 3.23× faster |
| ix | 3 elements | 1,909.7 | 590.4 | 3.23× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,250.5 | 3,475.0 | 3.24× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,192.7 | 1,294.8 | 3.24× faster |
| integer operator.invert | 1,024 elements, int64 | 602.3 | 186.0 | 3.24× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,206.3 | 1,298.3 | 3.24× faster |
| less equal | 3 elements | 377.9 | 116.6 | 3.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,490.3 | 1,691.5 | 3.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,984.7 | 1,227.4 | 3.25× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,093.9 | 2,801.0 | 3.25× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,424.3 | 7,828.0 | 3.25× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 2,662.2 | 819.6 | 3.25× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,873.0 | 4,576.5 | 3.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,712.0 | 1,142.0 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,352.5 | 3,492.0 | 3.25× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 553,307.4 | 170,089.2 | 3.25× faster |
| Output reuse: positive | 8 × 3, float64 | 335.4 | 103.1 | 3.25× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,999.5 | 614.5 | 3.25× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 554,065.6 | 170,061.6 | 3.26× faster |
| argmin | 1,024 elements | 1,168.7 | 358.7 | 3.26× faster |
| integer greater | 3 elements, int64 | 375.6 | 115.3 | 3.26× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 3,874.1 | 1,189.0 | 3.26× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,821.5 | 1,171.0 | 3.26× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 175,432.5 | 53,736.4 | 3.26× faster |
| integer multiply | 3 elements, int64 | 363.2 | 111.0 | 3.27× faster |
| bitwise and | 3 elements | 379.3 | 115.9 | 3.27× faster |
| integer not equal | 3 elements, int64 | 382.2 | 116.8 | 3.27× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 4,906.1 | 1,499.4 | 3.27× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,035.3 | 7,955.0 | 3.27× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,888.4 | 1,187.5 | 3.27× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 959.0 | 292.8 | 3.27× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,431.5 | 1,047.4 | 3.28× faster |
| copy | 1,024 elements | 701.0 | 213.6 | 3.28× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,269.5 | 3,433.5 | 3.28× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,679.4 | 816.0 | 3.28× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,702.1 | 7,823.1 | 3.29× faster |
| cumsum | 1,024 elements | 3,905.7 | 1,188.3 | 3.29× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 6,365.7 | 1,935.9 | 3.29× faster |
| diag | 32 elements | 1,453.6 | 442.0 | 3.29× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,310.5 | 3,438.5 | 3.29× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,510.4 | 458.9 | 3.29× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,588.7 | 1,393.8 | 3.29× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,009.8 | 82,292.6 | 3.29× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,580.6 | 1,086.8 | 3.29× faster |
| integer greater equal | 3 elements, int64 | 371.6 | 112.8 | 3.30× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,510.7 | 458.4 | 3.30× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 3,531.9 | 1,071.4 | 3.30× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,680.8 | 1,419.6 | 3.30× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,051.6 | 318.6 | 3.30× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 553,736.5 | 167,748.7 | 3.30× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 270,944.6 | 82,073.9 | 3.30× faster |
| integer operator.positive | 3 elements, int64 | 370.9 | 112.3 | 3.30× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 174,698.1 | 52,899.4 | 3.30× faster |
| 2D vector unary plus | pre-existing rows | 372.3 | 112.7 | 3.30× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,025.0 | 1,218.5 | 3.30× faster |
| flatnonzero | 3 elements | 916.7 | 277.5 | 3.30× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,277.0 | 386.5 | 3.30× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 2,626.1 | 793.9 | 3.31× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 3,500.8 | 1,058.2 | 3.31× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 1,060.7 | 320.4 | 3.31× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,508.0 | 455.4 | 3.31× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 1,067.6 | 322.4 | 3.31× faster |
| integer subtract | 3 elements, int64 | 362.6 | 109.5 | 3.31× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 310,784.8 | 93,824.0 | 3.31× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 554,339.2 | 167,103.7 | 3.32× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,105.0 | 3,648.0 | 3.32× faster |
| hstack | 1,024 elements | 1,781.1 | 535.7 | 3.32× faster |
| Output reuse: isfinite | 8 × 3, float64 | 342.0 | 102.9 | 3.32× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 6,358.9 | 1,911.9 | 3.33× faster |
| integer equal | 3 elements, int64 | 383.5 | 115.2 | 3.33× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,889.3 | 1,467.7 | 3.33× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,177.8 | 653.5 | 3.33× faster |
| right shift | 3 elements | 363.3 | 109.0 | 3.33× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,336.8 | 5,498.5 | 3.33× faster |
| distance | 1,024 elements | 2,353.7 | 705.6 | 3.34× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,072.7 | 321.2 | 3.34× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,498.5 | 4,640.0 | 3.34× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 475,725.7 | 142,392.0 | 3.34× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 6,377.9 | 1,908.1 | 3.34× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,825.4 | 2,638.3 | 3.35× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,075.0 | 2,712.4 | 3.35× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 479,580.4 | 143,201.0 | 3.35× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,231.0 | 3,649.0 | 3.35× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,215.5 | 3,345.5 | 3.35× faster |
| equal | 3 elements | 396.2 | 118.0 | 3.36× faster |
| integer less equal | 3 elements, int64 | 383.0 | 113.8 | 3.37× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,288.0 | 3,648.9 | 3.37× faster |
| Output reuse: fabs | 8 × 3, float64 | 348.8 | 103.6 | 3.37× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,467.3 | 1,622.4 | 3.37× faster |
| integer less | 3 elements, int64 | 383.6 | 113.8 | 3.37× faster |
| fmin.different | 3 elements | 415.7 | 123.3 | 3.37× faster |
| mod | 3 elements | 405.4 | 120.2 | 3.37× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 3,092.1 | 916.9 | 3.37× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,318.1 | 7,803.3 | 3.37× faster |
| Output reuse: invert | 8 × 3, int64 | 324.7 | 96.3 | 3.37× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,900.3 | 563.3 | 3.37× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 13,873.7 | 4,111.5 | 3.37× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,812.6 | 1,129.4 | 3.38× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 710.7 | 210.4 | 3.38× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 3,107.4 | 919.2 | 3.38× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 13,869.8 | 4,100.7 | 3.38× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,853.1 | 547.7 | 3.38× faster |
| 3D vector negation | pre-existing rows | 363.8 | 107.4 | 3.39× faster |
| vstack | 3 elements | 1,788.2 | 528.0 | 3.39× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,490.0 | 1,325.0 | 3.39× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,387.3 | 999.4 | 3.39× faster |
| full | 1,024 elements | 1,037.8 | 306.2 | 3.39× faster |
| 2D vector negation | pre-existing rows | 363.5 | 107.2 | 3.39× faster |
| logical and: int64 / int scalar first | 10,000 elements | 13,951.4 | 4,109.2 | 3.40× faster |
| arange: float dtype | 576 elements | 728.1 | 214.5 | 3.40× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 75,397.5 | 22,204.9 | 3.40× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,228.0 | 3,596.5 | 3.40× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 3,379.5 | 993.8 | 3.40× faster |
| eye | 32 × 32 | 1,535.5 | 451.3 | 3.40× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,993.6 | 2,347.6 | 3.41× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,788.3 | 1,111.8 | 3.41× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 303.1 | 88.9 | 3.41× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,407.6 | 705.9 | 3.41× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,860.7 | 1,128.9 | 3.42× faster |
| logical and: int64 / int scalar | 10,000 elements | 13,990.3 | 4,086.5 | 3.42× faster |
| left shift | 3 elements | 369.4 | 107.9 | 3.42× faster |
| operator.left shift | 1,024 elements | 750.6 | 219.1 | 3.43× faster |
| Output reuse: round | 512 × 3, float64 | 1,310.0 | 382.3 | 3.43× faster |
| Array method: any | 3 elements | 1,123.5 | 327.6 | 3.43× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,434.0 | 1,292.6 | 3.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,224.5 | 1,814.0 | 3.43× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,421.8 | 997.2 | 3.43× faster |
| greater equal | 3 elements | 396.1 | 115.3 | 3.43× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,733.6 | 2,250.3 | 3.44× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 29,601.4 | 8,601.0 | 3.44× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,670.8 | 1,937.5 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,430.0 | 1,286.4 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,403.5 | 988.0 | 3.44× faster |
| Output reuse: isinf | 8 × 3, float64 | 341.9 | 99.2 | 3.45× faster |
| Arguments: take wrap | 8 × 3, float64 | 981.6 | 284.8 | 3.45× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 3,646.2 | 1,057.7 | 3.45× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 6,323.8 | 1,833.1 | 3.45× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,669.2 | 1,063.5 | 3.45× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,408.3 | 987.1 | 3.45× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 76,613.8 | 22,146.3 | 3.46× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,629.5 | 3,068.0 | 3.46× faster |
| diff | 3 elements | 1,783.9 | 514.9 | 3.46× faster |
| Output reuse: logical not | 8 × 3, float64 | 430.3 | 124.1 | 3.47× faster |
| array equal | 3 elements | 1,261.1 | 363.8 | 3.47× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,951.6 | 1,138.3 | 3.47× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 3,550.6 | 1,022.5 | 3.47× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 310,113.6 | 89,270.0 | 3.47× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,646.0 | 4,501.0 | 3.48× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,105.2 | 2,618.8 | 3.48× faster |
| Arguments: full like dtype | 8 × 3, int64 | 1,093.7 | 314.5 | 3.48× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,058.5 | 4,323.5 | 3.48× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,742.8 | 1,074.5 | 3.48× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,286.3 | 2,091.5 | 3.48× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 10,532.5 | 3,022.5 | 3.48× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,529.0 | 1,299.0 | 3.49× faster |
| array equiv | 3 elements | 1,525.5 | 437.4 | 3.49× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,782.5 | 1,084.3 | 3.49× faster |
| integer add | 3 elements, int64 | 381.0 | 109.1 | 3.49× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,706.6 | 2,207.7 | 3.49× faster |
| Arguments: take clip | 8 × 3, float64 | 972.2 | 278.4 | 3.49× faster |
| Arguments: full dtype | 8 × 3, int64 | 906.8 | 259.2 | 3.50× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,311.6 | 374.3 | 3.50× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 31,551.1 | 9,003.0 | 3.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 308.7 | 88.1 | 3.50× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,074.7 | 306.6 | 3.51× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,405.0 | 1,256.0 | 3.51× faster |
| full like | 1,024 elements | 1,219.7 | 347.8 | 3.51× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 11,640.0 | 3,317.0 | 3.51× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,648.5 | 3,033.0 | 3.51× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 18,950.6 | 5,397.2 | 3.51× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,779.4 | 1,075.9 | 3.51× faster |
| remainder | 3 elements | 423.2 | 120.3 | 3.52× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,332.8 | 1,512.7 | 3.53× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 304.5 | 86.4 | 3.53× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,134.3 | 2,022.3 | 3.53× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 954.7 | 270.5 | 3.53× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,659.9 | 1,886.2 | 3.53× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,418.5 | 2,949.5 | 3.53× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,731.5 | 1,339.5 | 3.53× faster |
| rollaxis | 1 × 3 | 615.1 | 173.9 | 3.54× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,315.0 | 371.8 | 3.54× faster |
| trace | 32 × 32 | 1,040.5 | 294.1 | 3.54× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,004.4 | 3,109.5 | 3.54× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 311.3 | 87.9 | 3.54× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 762.2 | 215.2 | 3.54× faster |
| rollaxis | 16 × 64 | 614.6 | 173.4 | 3.55× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,383,661.4 | 390,233.0 | 3.55× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,539.0 | 3,253.0 | 3.55× faster |
| isposinf | 1,024 elements | 2,234.2 | 629.3 | 3.55× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,798.2 | 1,069.8 | 3.55× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,446.1 | 1,533.4 | 3.55× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,423.4 | 1,526.4 | 3.55× faster |
| integer operator.positive | 1,024 elements, int64 | 644.7 | 181.4 | 3.55× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 963.4 | 271.0 | 3.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,720.9 | 1,326.5 | 3.56× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,037.7 | 2,538.4 | 3.56× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,445.9 | 406.0 | 3.56× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 299.3 | 84.0 | 3.56× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,407.7 | 394.7 | 3.57× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,486.5 | 1,536.9 | 3.57× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,563.1 | 5,474.9 | 3.57× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 3,699.8 | 1,035.3 | 3.57× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 307.2 | 85.9 | 3.57× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,452.2 | 1,523.8 | 3.58× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 7,521.3 | 2,101.1 | 3.58× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,213.6 | 339.0 | 3.58× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,824.0 | 1,347.5 | 3.58× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 5,670.8 | 1,583.3 | 3.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,343.5 | 1,212.0 | 3.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,620.5 | 1,289.0 | 3.58× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,250.0 | 348.5 | 3.59× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 133,172.0 | 37,084.4 | 3.59× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,150.5 | 3,662.0 | 3.59× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,987.4 | 2,499.1 | 3.60× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,626.5 | 3,231.5 | 3.60× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,510.5 | 1,253.5 | 3.60× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 3,695.2 | 1,026.8 | 3.60× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,081.9 | 856.3 | 3.60× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,959.2 | 1,099.8 | 3.60× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 44,692.0 | 12,406.1 | 3.60× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,125.1 | 867.3 | 3.60× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,514.5 | 1,252.5 | 3.60× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 10,924.5 | 3,027.4 | 3.61× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 1,107.3 | 306.5 | 3.61× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 1,227.1 | 339.5 | 3.61× faster |
| intp | scalar 3 | 292.3 | 80.9 | 3.61× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 5,736.9 | 1,586.7 | 3.62× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,422.0 | 1,222.4 | 3.62× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,774.0 | 1,319.6 | 3.62× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,866.7 | 1,620.5 | 3.62× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,192.5 | 3,642.5 | 3.62× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,922.9 | 530.8 | 3.62× faster |
| Arguments: searchsorted right | 8 elements | 939.4 | 259.3 | 3.62× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 371,620.7 | 102,445.2 | 3.63× faster |
| Array method: max | 3 elements | 545.9 | 150.4 | 3.63× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,950,804.6 | 537,334.4 | 3.63× faster |
| integer operator.greater equal | 3 elements, int64 | 395.1 | 108.8 | 3.63× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 11,801.5 | 3,249.0 | 3.63× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 46,964.8 | 12,929.0 | 3.63× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,308.1 | 360.0 | 3.63× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,958.9 | 1,087.2 | 3.64× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,138.4 | 1,682.2 | 3.65× faster |
| stack | 1,024 elements | 2,562.3 | 702.0 | 3.65× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 5,629.0 | 1,541.3 | 3.65× faster |
| 2D vector addition | indexed row, tuple as right operand | 851.9 | 233.1 | 3.65× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,291.4 | 352.6 | 3.66× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,963,099.6 | 535,867.2 | 3.66× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,058.0 | 1,379.5 | 3.67× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,723.3 | 2,375.9 | 3.67× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,009.2 | 1,091.1 | 3.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,504.9 | 1,226.0 | 3.67× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 199,658.6 | 54,175.2 | 3.69× faster |
| cross | 1,024 × 3 | 23,318.9 | 6,327.3 | 3.69× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,665.5 | 2,351.3 | 3.69× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,864.4 | 505.8 | 3.69× faster |
| Array method: min | 3 elements | 547.4 | 148.5 | 3.69× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,974.0 | 1,349.5 | 3.69× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 6,036.7 | 1,634.1 | 3.69× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,455.5 | 393.9 | 3.69× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,792.1 | 1,026.2 | 3.70× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,134.0 | 3,554.0 | 3.70× faster |
| integer operator.less | 3 elements, int64 | 394.4 | 106.3 | 3.71× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 200,470.9 | 54,053.5 | 3.71× faster |
| integer operator.equal | 3 elements, int64 | 395.3 | 106.5 | 3.71× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,349.8 | 363.5 | 3.71× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,323.4 | 1,701.5 | 3.72× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 958.9 | 258.0 | 3.72× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,873.1 | 1,579.8 | 3.72× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,417.5 | 1,188.1 | 3.72× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,305.6 | 1,425.8 | 3.72× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,260.0 | 3,551.5 | 3.73× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 30,916.7 | 8,265.1 | 3.74× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,354.2 | 1,163.6 | 3.74× faster |
| trace | 1 × 3 | 1,021.3 | 272.9 | 3.74× faster |
| argwhere | 1,024 elements | 5,129.1 | 1,370.2 | 3.74× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,184.0 | 316.1 | 3.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,335.3 | 1,157.2 | 3.75× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,884.4 | 502.9 | 3.75× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,402.5 | 374.0 | 3.75× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 39,873.5 | 10,627.5 | 3.75× faster |
| operator.right shift | 3 elements | 392.5 | 104.6 | 3.75× faster |
| Array protocol: iter | 1,024 int64 elements | 29,016.4 | 7,728.5 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,879.6 | 500.2 | 3.76× faster |
| Output reuse: fmin | 8 × 3, float64 | 583.7 | 155.3 | 3.76× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 967.3 | 257.1 | 3.76× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 814.8 | 216.6 | 3.76× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,372.1 | 1,427.9 | 3.76× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 62,410.7 | 16,585.7 | 3.76× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 6,580.7 | 1,748.2 | 3.76× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 270,473.6 | 71,801.8 | 3.77× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,725.0 | 1,254.0 | 3.77× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 62,387.3 | 16,550.9 | 3.77× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,203.8 | 849.5 | 3.77× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 34,029.5 | 9,022.9 | 3.77× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,934.9 | 2,102.6 | 3.77× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 270,804.5 | 71,696.9 | 3.78× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,396.2 | 1,162.5 | 3.78× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,238.2 | 1,384.6 | 3.78× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,500.4 | 924.7 | 3.79× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 3,681.7 | 972.1 | 3.79× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 1,252.1 | 330.6 | 3.79× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 39,784.0 | 10,493.0 | 3.79× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,409.0 | 3,272.0 | 3.79× faster |
| count nonzero | 128 values, packed bool | 246.7 | 65.1 | 3.79× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 49,771.6 | 13,116.8 | 3.79× faster |
| int64 | scalar 1,024 | 308.9 | 81.4 | 3.80× faster |
| random.randint | 1,024 elements | 11,350.6 | 2,988.8 | 3.80× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,403.5 | 1,159.2 | 3.80× faster |
| int64 | scalar 3 | 308.3 | 81.1 | 3.80× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 13,301.3 | 3,499.7 | 3.80× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 13,797.5 | 3,627.8 | 3.80× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 39,903.0 | 10,472.8 | 3.81× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 8,849.4 | 2,322.4 | 3.81× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 6,815.0 | 1,788.2 | 3.81× faster |
| linalg.norm | 1,024 elements | 1,182.1 | 310.2 | 3.81× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 7,846.7 | 2,058.7 | 3.81× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,409.4 | 1,156.7 | 3.81× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,576.4 | 937.4 | 3.82× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,278.6 | 1,907.3 | 3.82× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 62,194.5 | 16,274.7 | 3.82× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,196.7 | 1,621.2 | 3.82× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,585.7 | 2,245.8 | 3.82× faster |
| integer operator.not equal | 3 elements, int64 | 412.8 | 108.0 | 3.82× faster |
| intp | scalar 1,024 | 308.6 | 80.6 | 3.83× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,174.3 | 306.6 | 3.83× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,706.4 | 5,144.2 | 3.83× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,553.1 | 405.4 | 3.83× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,427.3 | 1,416.6 | 3.83× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,450.1 | 639.1 | 3.83× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,438.5 | 375.0 | 3.84× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 3,584.9 | 932.9 | 3.84× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 19,887.4 | 5,170.2 | 3.85× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 990.9 | 257.5 | 3.85× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 74,346.1 | 19,287.1 | 3.85× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,091.5 | 283.0 | 3.86× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,725.5 | 965.5 | 3.86× faster |
| operator.left shift | 3 elements | 400.3 | 103.7 | 3.86× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 74,107.5 | 19,202.4 | 3.86× faster |
| integer operator.greater | 3 elements, int64 | 410.5 | 106.4 | 3.86× faster |
| clip | 16 × 16, int64, broadcast array bounds | 3,237.8 | 838.8 | 3.86× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 61,016.4 | 15,788.7 | 3.86× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 623,251.2 | 161,089.0 | 3.87× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 476.3 | 123.1 | 3.87× faster |
| ravel multi index | 3 elements | 1,020.9 | 263.6 | 3.87× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,623.9 | 1,968.3 | 3.87× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 475.8 | 122.8 | 3.88× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,014.4 | 1,293.0 | 3.88× faster |
| operator.xor | 3 elements | 397.1 | 102.3 | 3.88× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 476,205.8 | 122,652.9 | 3.88× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,615.1 | 1,188.1 | 3.88× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,314.2 | 1,110.5 | 3.88× faster |
| integer operator.bitwise or | 3 elements, int64 | 395.5 | 101.7 | 3.89× faster |
| integer operator.add | 3 elements, int64 | 394.4 | 101.3 | 3.89× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,637.8 | 420.7 | 3.89× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,615.3 | 1,698.1 | 3.90× faster |
| integer operator.less equal | 3 elements, int64 | 420.3 | 107.9 | 3.90× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 61,362.1 | 15,740.5 | 3.90× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,213.4 | 1,337.0 | 3.90× faster |
| in-place bitwise xor | 1,024 elements | 1,094.0 | 280.5 | 3.90× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,427.7 | 1,391.5 | 3.90× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 963.7 | 246.6 | 3.91× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 476,522.6 | 121,955.4 | 3.91× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 14,179.7 | 3,626.8 | 3.91× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,584.5 | 3,216.5 | 3.91× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 2,342.9 | 598.3 | 3.92× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 13,823.1 | 3,528.5 | 3.92× faster |
| 2D vector addition | indexed row, tuple as left operand | 842.2 | 214.8 | 3.92× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,560.5 | 907.5 | 3.92× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,933.0 | 1,002.0 | 3.93× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 729,926.4 | 185,793.6 | 3.93× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,303,463.2 | 585,222.8 | 3.94× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,315,871.6 | 588,029.2 | 3.94× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 26,252.7 | 6,662.5 | 3.94× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 13,659.6 | 3,464.8 | 3.94× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 2,524.9 | 639.7 | 3.95× faster |
| squared length | 128 values, stepped bool | 280.8 | 71.1 | 3.95× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 494.8 | 125.3 | 3.95× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,895.6 | 3,264.5 | 3.95× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,500.3 | 632.9 | 3.95× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,995.7 | 2,023.6 | 3.95× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,355.5 | 1,102.1 | 3.95× faster |
| integer operator.subtract | 3 elements, int64 | 390.7 | 98.8 | 3.95× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 2,354.8 | 594.5 | 3.96× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,125.5 | 1,545.0 | 3.96× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,952.0 | 744.5 | 3.97× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 826.7 | 208.5 | 3.97× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,217.1 | 306.4 | 3.97× faster |
| integer operator.bitwise and | 3 elements, int64 | 409.9 | 103.2 | 3.97× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 31,782.0 | 7,997.1 | 3.97× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,624.8 | 1,162.7 | 3.98× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,900.9 | 729.0 | 3.98× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,116.0 | 1,536.6 | 3.98× faster |
| in-place bitwise and | 1,024 elements | 1,117.0 | 280.5 | 3.98× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 835.7 | 209.8 | 3.98× faster |
| Arguments: randint dtype | 512 Boolean elements | 5,187.9 | 1,301.8 | 3.99× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,215.8 | 555.9 | 3.99× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 48,162.9 | 12,080.8 | 3.99× faster |
| Arguments: full array fill | 512 × 3, float64 | 3,067.1 | 769.3 | 3.99× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 853.8 | 214.0 | 3.99× faster |
| Output reuse: fmax | 8 × 3, float64 | 616.8 | 154.5 | 3.99× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,637.0 | 410.2 | 3.99× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,150.5 | 1,039.5 | 3.99× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,619.9 | 405.6 | 3.99× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,541.2 | 1,637.7 | 3.99× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,249.0 | 1,814.5 | 4.00× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,924.5 | 731.6 | 4.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 12,958.5 | 3,239.5 | 4.00× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 2,588.7 | 647.1 | 4.00× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 168,245.7 | 42,025.4 | 4.00× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 320,042.4 | 79,938.4 | 4.00× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 7,666.5 | 1,914.2 | 4.00× faster |
| 3D vector addition | indexed row, tuple as right operand | 870.7 | 217.4 | 4.01× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 3,224.0 | 804.0 | 4.01× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 844.6 | 210.6 | 4.01× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,890.1 | 1,219.0 | 4.01× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,635.2 | 1,653.4 | 4.01× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,326.0 | 579.6 | 4.01× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 8,677.7 | 2,161.9 | 4.01× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 32,030.2 | 7,979.3 | 4.01× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,099.0 | 1,269.5 | 4.02× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,429.4 | 5,331.5 | 4.02× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,134,602.6 | 778,910.8 | 4.02× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 7,693.0 | 1,909.8 | 4.03× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 20,786.5 | 5,157.5 | 4.03× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 633,869.4 | 157,275.7 | 4.03× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,343.7 | 1,077.3 | 4.03× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,333.1 | 578.5 | 4.03× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 31,436.4 | 7,791.9 | 4.03× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 862.0 | 213.4 | 4.04× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 937.7 | 232.1 | 4.04× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,273.1 | 562.5 | 4.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,459.0 | 1,598.0 | 4.04× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,820.4 | 2,429.3 | 4.04× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,881.6 | 959.8 | 4.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,270.9 | 1,548.5 | 4.05× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,177.5 | 784.5 | 4.05× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,967.5 | 1,226.0 | 4.05× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,288.5 | 564.5 | 4.05× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,536.6 | 872.3 | 4.05× faster |
| integer operator.multiply | 3 elements, int64 | 410.1 | 101.2 | 4.05× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 39,989.9 | 9,858.2 | 4.06× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,139.5 | 1,265.0 | 4.06× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,262.5 | 556.5 | 4.07× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,551.5 | 5,297.9 | 4.07× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 850.7 | 209.1 | 4.07× faster |
| rad2deg | 1,024 elements | 1,748.5 | 429.7 | 4.07× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 40,196.9 | 9,877.7 | 4.07× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,218.3 | 1,772.4 | 4.07× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,315.5 | 568.5 | 4.07× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 425,943.0 | 104,561.8 | 4.07× faster |
| 3D vector addition | indexed row, tuple as left operand | 890.1 | 218.5 | 4.07× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,798.7 | 1,422.3 | 4.08× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 946.8 | 232.2 | 4.08× faster |
| Output reuse: argmin | 8 × 3, float64 | 877.8 | 214.7 | 4.09× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 2,414.2 | 590.3 | 4.09× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,613.5 | 883.5 | 4.09× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,280.0 | 1,290.5 | 4.09× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,111.7 | 271.6 | 4.09× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 496.6 | 121.2 | 4.10× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,341.0 | 571.5 | 4.10× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 2,117.5 | 516.7 | 4.10× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,297.5 | 560.5 | 4.10× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,335.1 | 569.0 | 4.10× faster |
| Output reuse: argmax | 8 × 3, float64 | 876.1 | 213.4 | 4.11× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 168,778.9 | 41,098.1 | 4.11× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 856.0 | 208.3 | 4.11× faster |
| determinant | 32 × 32 | 9,463.9 | 2,301.0 | 4.11× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 868.2 | 211.0 | 4.11× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,397.5 | 582.5 | 4.12× faster |
| Array protocol: iter | 3 int64 elements | 576.3 | 140.0 | 4.12× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 865.4 | 210.0 | 4.12× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 435,897.1 | 105,744.9 | 4.12× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,501.8 | 1,091.4 | 4.12× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,201.3 | 291.2 | 4.13× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,327.0 | 563.0 | 4.13× faster |
| degrees | 1,024 elements | 1,751.5 | 423.7 | 4.13× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 191,778.6 | 46,351.3 | 4.14× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,962.6 | 474.3 | 4.14× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,643.0 | 5,226.5 | 4.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 922.6 | 222.8 | 4.14× faster |
| full like | 3 elements | 880.4 | 212.5 | 4.14× faster |
| linalg.det | 32 × 32 | 9,512.4 | 2,294.9 | 4.15× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 8,297.8 | 2,001.0 | 4.15× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 201,781.4 | 48,639.5 | 4.15× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 2,139.3 | 515.6 | 4.15× faster |
| Output reuse: sum | 512 × 3, float64 | 9,034.0 | 2,177.2 | 4.15× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,152.7 | 277.7 | 4.15× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 201,682.5 | 48,569.7 | 4.15× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,753.1 | 2,106.5 | 4.16× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 837.7 | 201.6 | 4.16× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 2,046.0 | 492.3 | 4.16× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,501.0 | 3,003.5 | 4.16× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 2,402.2 | 577.1 | 4.16× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 192,214.7 | 46,173.3 | 4.16× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,261.0 | 543.1 | 4.16× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,375.0 | 570.4 | 4.16× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 201,467.2 | 48,339.4 | 4.17× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,036.0 | 1,208.0 | 4.17× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 7,710.6 | 1,847.5 | 4.17× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 2,729.1 | 653.8 | 4.17× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,363.0 | 5,115.5 | 4.18× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,297.5 | 549.9 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,277.5 | 1,740.5 | 4.18× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,432.0 | 581.6 | 4.18× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,214.5 | 290.4 | 4.18× faster |
| full | 3 elements | 691.8 | 165.3 | 4.18× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 3,282.0 | 784.1 | 4.19× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,143.6 | 272.8 | 4.19× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,524.9 | 1,079.1 | 4.19× faster |
| Output reuse: copysign | 8 × 3, float64 | 564.4 | 134.5 | 4.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,185.9 | 282.5 | 4.20× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 855.2 | 203.6 | 4.20× faster |
| ones | 1,024 elements | 1,075.6 | 256.1 | 4.20× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 6,346.4 | 1,510.8 | 4.20× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,066.8 | 491.9 | 4.20× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 6,856.0 | 1,629.0 | 4.21× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,179.8 | 280.1 | 4.21× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 2,347.8 | 557.4 | 4.21× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,728.1 | 647.6 | 4.21× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,975.4 | 1,417.7 | 4.21× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 2,498.6 | 591.8 | 4.22× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,149.0 | 1,692.9 | 4.22× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 204,219.5 | 48,355.0 | 4.22× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 930.2 | 220.2 | 4.22× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,712.2 | 1,352.0 | 4.23× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,291.5 | 542.0 | 4.23× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 20,852.0 | 4,932.0 | 4.23× faster |
| logical or | 1,024 elements | 1,617.4 | 382.5 | 4.23× faster |
| amax | 1,024 elements | 1,410.1 | 333.1 | 4.23× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,116.1 | 499.9 | 4.23× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 2,398.1 | 566.5 | 4.23× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,946.3 | 1,168.2 | 4.23× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 7,503.9 | 1,770.6 | 4.24× faster |
| amin | 1,024 elements | 1,427.3 | 336.6 | 4.24× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 893.5 | 210.6 | 4.24× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,152.0 | 507.3 | 4.24× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 936.1 | 220.6 | 4.24× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,193.9 | 1,458.9 | 4.25× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 4,486.3 | 1,056.6 | 4.25× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 5,119.4 | 1,205.5 | 4.25× faster |
| Output reuse: argmin | 512 × 3, float64 | 3,987.1 | 938.4 | 4.25× faster |
| Arguments: ones dtype | 8 × 3, int64 | 874.0 | 205.6 | 4.25× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 3,014.3 | 708.0 | 4.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,463.0 | 343.3 | 4.26× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,179.8 | 276.8 | 4.26× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 2,341.3 | 549.2 | 4.26× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 1,198.4 | 281.0 | 4.26× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,180.2 | 276.6 | 4.27× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,894.3 | 443.8 | 4.27× faster |
| in-place bitwise or | 1,024 elements | 1,071.5 | 251.0 | 4.27× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 3,483.8 | 814.9 | 4.28× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 997,105.8 | 233,149.4 | 4.28× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,851.8 | 432.6 | 4.28× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 874.5 | 204.2 | 4.28× faster |
| positive | 1,024 elements | 806.2 | 188.2 | 4.28× faster |
| identity | 2 × 2 | 1,510.4 | 352.5 | 4.28× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 6,473.2 | 1,510.6 | 4.29× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 17,524.5 | 4,088.7 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,430.5 | 566.9 | 4.29× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,926.2 | 1,380.0 | 4.29× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,471.8 | 1,739.8 | 4.29× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,203.4 | 5,162.0 | 4.30× faster |
| Output reuse: minimum | 8 × 3, float64 | 583.2 | 135.6 | 4.30× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,441.5 | 4,982.5 | 4.30× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,550.7 | 824.6 | 4.31× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,798.9 | 417.7 | 4.31× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 919.5 | 213.2 | 4.31× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 3,030.6 | 702.6 | 4.31× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 34,922.6 | 8,094.8 | 4.31× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,682.9 | 853.5 | 4.31× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,148.3 | 497.8 | 4.32× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,748.1 | 1,100.1 | 4.32× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 7,037.8 | 1,627.8 | 4.32× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,890.1 | 1,361.4 | 4.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,516.0 | 581.5 | 4.33× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 381,213.8 | 88,089.6 | 4.33× faster |
| take | 1,024 elements | 2,303.2 | 532.1 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 915.0 | 211.3 | 4.33× faster |
| Array method: any | 1,024 elements | 1,432.5 | 330.7 | 4.33× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 470,405.7 | 108,545.7 | 4.33× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,218.0 | 281.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,142.4 | 263.6 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,205.7 | 278.1 | 4.33× faster |
| interp | 1,024 elements | 7,325.3 | 1,689.7 | 4.34× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,736.8 | 1,092.3 | 4.34× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,388.6 | 550.5 | 4.34× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,754.8 | 864.9 | 4.34× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 381,872.7 | 87,902.1 | 4.34× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 919.8 | 211.7 | 4.34× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,919.4 | 901.4 | 4.35× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,350.7 | 1,230.5 | 4.35× faster |
| Output reuse: maximum | 8 × 3, float64 | 587.5 | 135.1 | 4.35× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,537.5 | 813.1 | 4.35× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 537.8 | 123.5 | 4.35× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,528.0 | 580.5 | 4.35× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,934.1 | 1,131.2 | 4.36× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,178.6 | 270.1 | 4.36× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,096,197.2 | 1,167,655.0 | 4.36× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,110.3 | 1,399.9 | 4.36× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,463.2 | 1,478.9 | 4.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,820.0 | 873.5 | 4.37× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,191.2 | 272.3 | 4.37× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,367.1 | 1,226.7 | 4.38× faster |
| around | 1,024 elements | 1,394.7 | 318.7 | 4.38× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,786,402.6 | 1,093,496.4 | 4.38× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 515,564.9 | 117,753.0 | 4.38× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,021.0 | 233.1 | 4.38× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 2,610.6 | 596.1 | 4.38× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,118,915.6 | 1,168,194.2 | 4.38× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 2,338.4 | 533.3 | 4.38× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,465.4 | 562.1 | 4.39× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,194.5 | 272.1 | 4.39× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 76,051.6 | 17,317.9 | 4.39× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 2,608.5 | 594.0 | 4.39× faster |
| Output reuse: positive | 512 × 3, float64 | 956.9 | 217.7 | 4.40× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,711.2 | 1,525.3 | 4.40× faster |
| identity | 32 × 32 | 2,006.2 | 455.9 | 4.40× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,817,278.2 | 1,094,493.8 | 4.40× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,162.0 | 263.6 | 4.41× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 2,541.0 | 576.2 | 4.41× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,345.1 | 531.6 | 4.41× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,662.5 | 1,283.5 | 4.41× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 525.1 | 119.0 | 4.41× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 816.4 | 185.0 | 4.41× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 520,531.2 | 117,923.3 | 4.41× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 7,055.1 | 1,597.3 | 4.42× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,227.2 | 277.8 | 4.42× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 6,677.7 | 1,511.4 | 4.42× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 5,787.0 | 1,309.3 | 4.42× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,199.3 | 271.3 | 4.42× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,644.6 | 1,275.5 | 4.43× faster |
| Arguments: index range | 512 × 3, float64 | 26,983.0 | 6,094.1 | 4.43× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,914.4 | 1,786.7 | 4.43× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,689.2 | 1,510.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,245.0 | 506.5 | 4.43× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 526.2 | 118.5 | 4.44× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 195,446.1 | 43,992.5 | 4.44× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,268.5 | 510.0 | 4.45× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,232.1 | 276.9 | 4.45× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 479,090.8 | 107,686.4 | 4.45× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,664.7 | 598.8 | 4.45× faster |
| Output reuse: less equal | 8 × 3, float64 | 560.2 | 125.9 | 4.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,723.5 | 836.0 | 4.45× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,230.2 | 275.7 | 4.46× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 4,939.0 | 1,106.5 | 4.46× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,661.7 | 596.3 | 4.46× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,038.1 | 232.5 | 4.47× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,711.2 | 1,726.6 | 4.47× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 2,678.9 | 599.8 | 4.47× faster |
| integer operator.power | 1,024 elements, int64 | 2,435.1 | 545.1 | 4.47× faster |
| broadcast shapes | 3 elements | 1,122.6 | 251.2 | 4.47× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,009.5 | 896.0 | 4.47× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,223.1 | 273.2 | 4.48× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 2,054.2 | 458.3 | 4.48× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 7,254.8 | 1,617.8 | 4.48× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 76,744.8 | 17,046.3 | 4.50× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 477,252.1 | 105,958.9 | 4.50× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 476,086.0 | 105,695.1 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,509.0 | 557.0 | 4.50× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,203.7 | 1,376.7 | 4.51× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 2,678.1 | 594.2 | 4.51× faster |
| bincount | 1,024 elements | 1,305.9 | 289.4 | 4.51× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,511.9 | 777.6 | 4.52× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 5,068.7 | 1,121.7 | 4.52× faster |
| repeat | 3 elements | 873.1 | 193.2 | 4.52× faster |
| divmod | 3 elements | 980.7 | 216.9 | 4.52× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,749.5 | 829.0 | 4.52× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,954.8 | 873.6 | 4.53× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,380.5 | 525.4 | 4.53× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 3,293.7 | 727.0 | 4.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,614.8 | 1,237.6 | 4.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,613.4 | 1,236.9 | 4.54× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 3,289.9 | 724.2 | 4.54× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 20,790.0 | 4,564.5 | 4.55× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,392.0 | 1,182.5 | 4.56× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,232.5 | 1,585.7 | 4.56× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,118.0 | 4,410.5 | 4.56× faster |
| broadcast shapes | 1,024 elements | 1,123.4 | 246.2 | 4.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,963.5 | 4,592.0 | 4.57× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 3,285.2 | 719.4 | 4.57× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 65,287.7 | 14,285.7 | 4.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,107.0 | 4,399.5 | 4.57× faster |
| round | 1,024 elements | 1,242.4 | 271.8 | 4.57× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,084.5 | 2,862.0 | 4.57× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 26,621.3 | 5,815.0 | 4.58× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 1,252.5 | 273.5 | 4.58× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 25,221.4 | 5,506.1 | 4.58× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,346.5 | 512.1 | 4.58× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 194,462.4 | 42,429.1 | 4.58× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,548.0 | 1,210.5 | 4.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,882.5 | 847.0 | 4.58× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 196,065.4 | 42,771.0 | 4.58× faster |
| coplanar: integer points | 10,000 elements | 124,442.4 | 27,138.9 | 4.59× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 26,835.4 | 5,850.9 | 4.59× faster |
| Output reuse: greater | 8 × 3, float64 | 559.4 | 121.8 | 4.59× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,205.5 | 1,133.1 | 4.59× faster |
| Arguments: isclose atol | 512 × 3, float64 | 18,313.2 | 3,985.4 | 4.60× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,812.5 | 4,523.6 | 4.60× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,062.2 | 230.7 | 4.60× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 193,942.2 | 42,100.1 | 4.61× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,423.5 | 526.0 | 4.61× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,053.1 | 228.4 | 4.61× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,158.4 | 901.6 | 4.61× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,050.8 | 227.7 | 4.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,907.0 | 1,713.1 | 4.62× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,504.5 | 542.5 | 4.62× faster |
| moveaxis | 16 × 64 | 2,081.5 | 450.8 | 4.62× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,863.5 | 4,517.5 | 4.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,109.5 | 1,753.5 | 4.62× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,065.3 | 230.4 | 4.62× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,313.5 | 499.5 | 4.63× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,028.3 | 2,595.9 | 4.63× faster |
| moveaxis | 1 × 3 | 2,102.9 | 453.7 | 4.63× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,499.9 | 1,401.6 | 4.64× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 201,655.4 | 43,472.7 | 4.64× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 201,766.0 | 43,485.8 | 4.64× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 201,385.7 | 43,395.9 | 4.64× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 944.6 | 203.5 | 4.64× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 18,447.0 | 3,970.6 | 4.65× faster |
| Arguments: full like array fill | 512 × 3, float64 | 3,304.0 | 711.2 | 4.65× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 20,981.4 | 4,515.1 | 4.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,857.0 | 4,484.5 | 4.65× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 4,938.0 | 1,061.7 | 4.65× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,484.0 | 534.0 | 4.65× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,389.0 | 513.5 | 4.65× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,336.5 | 502.1 | 4.65× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 15,681.2 | 3,368.8 | 4.65× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,411.5 | 517.9 | 4.66× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 5,111.8 | 1,097.8 | 4.66× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 194,573.6 | 41,781.6 | 4.66× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 521,297.0 | 111,913.9 | 4.66× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,039.5 | 223.0 | 4.66× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 519,926.9 | 111,515.6 | 4.66× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 201,194.0 | 43,117.6 | 4.67× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 1,019.5 | 218.4 | 4.67× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 426,223.8 | 91,276.5 | 4.67× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 5,624.4 | 1,204.2 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,268.0 | 484.6 | 4.68× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 38,858.9 | 8,299.5 | 4.68× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,037.5 | 221.4 | 4.69× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 3,301.7 | 704.1 | 4.69× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,482.2 | 1,380.7 | 4.69× faster |
| Output reuse: less | 8 × 3, float64 | 558.1 | 118.9 | 4.70× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,988.1 | 1,061.7 | 4.70× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,346.1 | 499.1 | 4.70× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 2,687.2 | 571.5 | 4.70× faster |
| ones like | 1,024 elements | 1,395.0 | 296.1 | 4.71× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 38,413.0 | 8,151.1 | 4.71× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 13,433.1 | 2,849.4 | 4.71× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 438,805.5 | 92,962.5 | 4.72× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,356.9 | 499.0 | 4.72× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,481.0 | 525.0 | 4.73× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,008.2 | 5,502.7 | 4.73× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,249.0 | 475.5 | 4.73× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,220.1 | 1,102.5 | 4.73× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 7,171.8 | 1,514.2 | 4.74× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,727.2 | 1,208.7 | 4.74× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 38,839.8 | 8,190.4 | 4.74× faster |
| matmul | 3 elements | 768.9 | 162.1 | 4.74× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,457.0 | 518.0 | 4.74× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 377,049.4 | 79,434.0 | 4.75× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 58,441.7 | 12,303.9 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,556.5 | 537.5 | 4.76× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 58,466.5 | 12,290.9 | 4.76× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,787.0 | 796.0 | 4.76× faster |
| Arguments: fromiter count | 512 Python integers | 10,273.3 | 2,159.1 | 4.76× faster |
| interp.unordered | 1,024 elements | 61,277.6 | 12,878.2 | 4.76× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 8,621.9 | 1,811.7 | 4.76× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 38,651.5 | 8,117.2 | 4.76× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,897.0 | 1,238.0 | 4.76× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,054.2 | 221.2 | 4.77× faster |
| Output reuse: equal | 8 × 3, float64 | 563.5 | 118.2 | 4.77× faster |
| 2D vector subtraction | existing row, tuple as left operand | 670.9 | 140.8 | 4.77× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,401.5 | 503.5 | 4.77× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 591,045.0 | 123,817.6 | 4.77× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,259.0 | 473.0 | 4.78× faster |
| 2D vector addition | existing row, tuple as right operand | 685.0 | 143.4 | 4.78× faster |
| Output reuse: not equal | 8 × 3, float64 | 564.7 | 118.2 | 4.78× faster |
| stack | 3 elements | 1,800.8 | 376.5 | 4.78× faster |
| count nonzero | 1,024 elements | 786.6 | 164.4 | 4.78× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,241.5 | 1,095.5 | 4.78× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,854.4 | 805.5 | 4.79× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,345.6 | 1,117.0 | 4.79× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,351.5 | 491.0 | 4.79× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,120.3 | 233.8 | 4.79× faster |
| vecdot | 3 elements | 761.3 | 158.8 | 4.79× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,256.5 | 470.5 | 4.80× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,886.9 | 2,060.8 | 4.80× faster |
| clip | 1,024 elements | 2,198.1 | 457.9 | 4.80× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,135.6 | 444.1 | 4.81× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,439.5 | 506.5 | 4.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,392.5 | 1,119.0 | 4.82× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,359.0 | 489.5 | 4.82× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,215.5 | 873.8 | 4.82× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 390,605.6 | 80,881.6 | 4.83× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,126.4 | 233.2 | 4.83× faster |
| 3D vector addition | existing row, tuple as right operand | 701.5 | 145.1 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,351.5 | 1,107.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,462.5 | 509.0 | 4.84× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 5,085.6 | 1,050.8 | 4.84× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 670.3 | 138.4 | 4.84× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,897.5 | 1,217.1 | 4.85× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 7,214.2 | 1,486.5 | 4.85× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,399.9 | 906.4 | 4.85× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,152.5 | 1,060.0 | 4.86× faster |
| Output reuse: greater equal | 8 × 3, float64 | 560.4 | 115.2 | 4.87× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,139.0 | 1,055.5 | 4.87× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,535.5 | 520.5 | 4.87× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,639.4 | 952.0 | 4.87× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,064.0 | 1,037.0 | 4.88× faster |
| Output reuse: stack | 8 × 3, float64 | 2,145.0 | 438.9 | 4.89× faster |
| meshgrid | two 32-element vectors | 11,506.8 | 2,354.3 | 4.89× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,132.7 | 231.7 | 4.89× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 670.8 | 137.0 | 4.90× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,332.1 | 476.0 | 4.90× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,433.0 | 496.5 | 4.90× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 513,415.2 | 104,743.0 | 4.90× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,363.9 | 481.0 | 4.91× faster |
| 2D vector addition | existing row, tuple as left operand | 688.9 | 140.0 | 4.92× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,851,561.2 | 376,080.0 | 4.92× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 335,938.7 | 68,136.4 | 4.93× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,581.4 | 1,334.5 | 4.93× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,501.5 | 506.5 | 4.94× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,856,237.6 | 375,265.2 | 4.95× faster |
| integer power | 1,024 elements, int64 | 2,349.1 | 474.8 | 4.95× faster |
| 2D vector subtraction | existing row, tuple as right operand | 681.9 | 137.8 | 4.95× faster |
| Array protocol: repr | 1,024 int64 elements | 29,439.9 | 5,949.7 | 4.95× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 181,065.6 | 36,581.4 | 4.95× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,467.5 | 902.0 | 4.95× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,849.5 | 1,180.0 | 4.96× faster |
| indices | 32 × 32 | 3,190.4 | 643.6 | 4.96× faster |
| 3D vector subtraction | existing row, tuple as left operand | 703.6 | 141.9 | 4.96× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 338,253.2 | 68,210.3 | 4.96× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 518,436.0 | 104,406.1 | 4.97× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,397.7 | 1,086.5 | 4.97× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 349,382.6 | 70,320.4 | 4.97× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,626.0 | 931.0 | 4.97× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,033.6 | 1,013.0 | 4.97× faster |
| take | 3 elements | 882.8 | 177.6 | 4.97× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 338,926.9 | 68,150.9 | 4.97× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 692.8 | 139.3 | 4.97× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 701.5 | 141.0 | 4.97× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 338,912.7 | 68,114.8 | 4.98× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,252.0 | 452.4 | 4.98× faster |
| Arguments: unravel index order | 512 coordinates, F order | 13,085.9 | 2,629.1 | 4.98× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 349,154.8 | 70,124.9 | 4.98× faster |
| where | 3 elements | 814.9 | 163.6 | 4.98× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 63,832.9 | 12,803.1 | 4.99× faster |
| 3D vector addition | existing row, tuple as left operand | 705.8 | 141.4 | 4.99× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 154,595.1 | 30,914.6 | 5.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,450.5 | 889.0 | 5.01× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,170.9 | 1,032.0 | 5.01× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,837.0 | 1,762.5 | 5.01× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,285.0 | 455.5 | 5.02× faster |
| fromiter | 1,024 elements | 19,886.5 | 3,963.9 | 5.02× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 180,361.5 | 35,939.0 | 5.02× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 705.8 | 140.6 | 5.02× faster |
| repeat | 1,024 elements | 2,852.7 | 568.0 | 5.02× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 519,860.8 | 103,418.8 | 5.03× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,151.0 | 1,024.5 | 5.03× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 79,122.7 | 15,727.1 | 5.03× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 4,895,617.2 | 972,840.2 | 5.03× faster |
| integer pow | 1,024 elements, int64 | 2,365.5 | 470.0 | 5.03× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 520,677.1 | 103,426.3 | 5.03× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 466,721.4 | 92,686.3 | 5.04× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,713.5 | 1,132.6 | 5.04× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 27,571.1 | 5,460.4 | 5.05× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 7,946.8 | 1,572.4 | 5.05× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,444.0 | 483.5 | 5.06× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,404.0 | 475.6 | 5.06× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,514.7 | 1,086.3 | 5.08× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,481.0 | 488.5 | 5.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,851.0 | 1,151.5 | 5.08× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 22,040.0 | 4,335.2 | 5.08× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,180.6 | 232.1 | 5.09× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,132.5 | 419.2 | 5.09× faster |
| outer | 3 elements | 1,750.8 | 344.2 | 5.09× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 7,247.2 | 1,424.4 | 5.09× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 705.3 | 138.6 | 5.09× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 41,135.8 | 8,084.6 | 5.09× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 7,199.4 | 1,414.9 | 5.09× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,181.6 | 232.1 | 5.09× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 32,036.2 | 6,289.8 | 5.09× faster |
| Arguments: index range | 8 × 3, float64 | 2,191.1 | 429.2 | 5.11× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,463.5 | 482.5 | 5.11× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,298.1 | 841.7 | 5.11× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 32,112.4 | 6,283.7 | 5.11× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,180.1 | 230.7 | 5.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,876.0 | 1,147.6 | 5.12× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 712.3 | 139.1 | 5.12× faster |
| prod | 1,024 elements | 2,440.4 | 475.9 | 5.13× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 3,383.7 | 658.6 | 5.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,240.5 | 1,019.0 | 5.14× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,734.0 | 1,697.5 | 5.15× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,946.6 | 1,544.0 | 5.15× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,186.2 | 230.5 | 5.15× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 524.8 | 102.0 | 5.15× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 2,779.4 | 539.4 | 5.15× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,110,570.2 | 1,961,001.2 | 5.16× faster |
| linspace: dtype=bool | 512 samples | 6,332.5 | 1,227.6 | 5.16× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 42,708.0 | 8,278.2 | 5.16× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,909.6 | 1,145.5 | 5.16× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 73,544.9 | 14,244.2 | 5.16× faster |
| mean: empty rows | 10,000 elements | 13,544.5 | 2,621.4 | 5.17× faster |
| linspace | 1,024 elements | 5,172.4 | 1,001.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,741.5 | 917.5 | 5.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,299.4 | 1,217.1 | 5.18× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,377.7 | 652.1 | 5.18× faster |
| broadcast to | 1,024 elements | 2,230.4 | 430.4 | 5.18× faster |
| array | 1,024 elements | 30,118.7 | 5,811.1 | 5.18× faster |
| 3D vector subtraction | existing row, tuple as right operand | 722.0 | 139.1 | 5.19× faster |
| logical and: int64 / int scalar first | 576 elements | 1,846.2 | 354.6 | 5.21× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 8,081.5 | 1,552.3 | 5.21× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,512.0 | 1,056.0 | 5.22× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 376,178.1 | 71,982.7 | 5.23× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 11,659.1 | 2,229.0 | 5.23× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,128.5 | 1,170.0 | 5.24× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 731.0 | 139.5 | 5.24× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,916.9 | 937.5 | 5.24× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 378,449.5 | 72,031.1 | 5.25× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 676.1 | 128.6 | 5.26× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,976.4 | 1,135.9 | 5.26× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,758.4 | 902.9 | 5.27× faster |
| zeros like: dtype=bool | 8 elements | 1,022.4 | 193.7 | 5.28× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,417.5 | 458.0 | 5.28× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 183,214.1 | 34,642.0 | 5.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,780.7 | 903.7 | 5.29× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,038.0 | 762.5 | 5.30× faster |
| Output reuse: mean | 512 × 3, float64 | 11,469.1 | 2,165.1 | 5.30× faster |
| flatnonzero | 1,024 elements | 3,444.0 | 649.5 | 5.30× faster |
| Array method: mean | 1,024 elements | 2,368.9 | 446.6 | 5.30× faster |
| nonzero | 1,024 elements | 2,948.2 | 555.2 | 5.31× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,539.1 | 665.9 | 5.31× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,028.7 | 1,133.9 | 5.32× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 3,046.3 | 572.7 | 5.32× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,453.0 | 461.1 | 5.32× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 2,873.4 | 540.1 | 5.32× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,472.5 | 464.5 | 5.32× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,361.5 | 443.5 | 5.32× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 481,068.3 | 90,233.3 | 5.33× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,002.5 | 1,125.7 | 5.33× faster |
| broadcast to | 3 elements | 2,163.6 | 405.3 | 5.34× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 6,836.8 | 1,280.6 | 5.34× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,917.3 | 546.4 | 5.34× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 259,849.8 | 48,651.8 | 5.34× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,769.8 | 1,079.3 | 5.35× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,398.0 | 448.5 | 5.35× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,715.5 | 881.5 | 5.35× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 722.5 | 135.0 | 5.35× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,658.5 | 869.0 | 5.36× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,392.6 | 2,124.1 | 5.36× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 5,975.6 | 1,114.1 | 5.36× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 7,559.1 | 1,408.7 | 5.37× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,789.7 | 518.9 | 5.38× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 183,748.6 | 34,157.6 | 5.38× faster |
| linspace: dtype=int64 | 512 samples | 7,107.7 | 1,321.1 | 5.38× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,498,510.4 | 464,087.0 | 5.38× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,335.5 | 433.5 | 5.39× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 8,176.4 | 1,517.2 | 5.39× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,580.0 | 848.5 | 5.40× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,423.5 | 448.5 | 5.40× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 707.5 | 130.9 | 5.40× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,375.5 | 438.5 | 5.42× faster |
| integer operator.matmul | 3 elements, int64 | 758.7 | 140.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,874.0 | 899.0 | 5.42× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 2,463.9 | 454.4 | 5.42× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 6,204.8 | 1,143.0 | 5.43× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,052.3 | 1,114.0 | 5.43× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,320.0 | 427.0 | 5.43× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,625.5 | 850.5 | 5.44× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,223.5 | 408.0 | 5.45× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 4,775.7 | 876.4 | 5.45× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,903.5 | 1,082.9 | 5.45× faster |
| logical and: int64 / int scalar | 576 elements | 1,931.0 | 354.2 | 5.45× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,501.5 | 458.5 | 5.46× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,371.0 | 434.5 | 5.46× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,927.5 | 353.1 | 5.46× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,971.5 | 910.3 | 5.46× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,478.7 | 2,285.0 | 5.46× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,236.6 | 226.2 | 5.47× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,146.5 | 392.5 | 5.47× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 7,512.4 | 1,373.5 | 5.47× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,376,491.8 | 982,803.0 | 5.47× faster |
| Arguments: interp period | 8 elements | 8,952.8 | 1,635.2 | 5.48× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,245.5 | 410.0 | 5.48× faster |
| zeros like: dtype=int | 8 elements | 1,024.5 | 187.1 | 5.48× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,885.5 | 343.9 | 5.48× faster |
| zeros like: dtype=float | 8 elements | 1,024.8 | 186.7 | 5.49× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,303.5 | 419.5 | 5.49× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,919.0 | 349.1 | 5.50× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,188.4 | 1,125.6 | 5.50× faster |
| in-place bitwise or | 3 elements | 786.5 | 143.0 | 5.50× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 171,821.5 | 31,241.2 | 5.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,373.0 | 431.4 | 5.50× faster |
| Arguments: split axis | 8 × 3, float64 | 5,586.4 | 1,015.6 | 5.50× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,026,150.4 | 2,001,570.6 | 5.51× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,163.5 | 392.5 | 5.51× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,260.5 | 954.0 | 5.51× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 7,073.6 | 1,281.2 | 5.52× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,341.0 | 422.5 | 5.54× faster |
| searchsorted | 3 elements | 912.3 | 164.6 | 5.54× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,899.8 | 1,786.1 | 5.54× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,370.4 | 427.5 | 5.55× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 88,077.7 | 15,879.0 | 5.55× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,671.4 | 1,020.9 | 5.56× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 415,626.1 | 74,771.7 | 5.56× faster |
| around | 3 elements | 936.3 | 168.3 | 5.56× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,322.5 | 417.5 | 5.56× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,519.6 | 990.9 | 5.57× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 7,513.4 | 1,347.7 | 5.57× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,885.0 | 696.5 | 5.58× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 7,827.2 | 1,403.2 | 5.58× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,421.0 | 433.1 | 5.59× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,962.6 | 350.8 | 5.60× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,466.6 | 1,154.5 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,319.0 | 414.0 | 5.60× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 672.2 | 119.9 | 5.60× faster |
| Arguments: split axis | 512 × 3, float64 | 5,714.4 | 1,019.2 | 5.61× faster |
| radians | 1,024 elements | 1,751.9 | 312.2 | 5.61× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 5,981.8 | 1,065.5 | 5.61× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 20,398.1 | 3,632.1 | 5.62× faster |
| Output reuse: radians | 512 × 3, float64 | 2,393.3 | 426.1 | 5.62× faster |
| deg2rad | 1,024 elements | 1,751.7 | 311.4 | 5.62× faster |
| zeros like: dtype=bool | 512 elements | 1,132.5 | 201.2 | 5.63× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,385.5 | 423.5 | 5.63× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,232.4 | 396.0 | 5.64× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 310,594.8 | 55,076.2 | 5.64× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,302,452.0 | 1,825,183.2 | 5.64× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,368.5 | 419.6 | 5.65× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 2,775.7 | 490.8 | 5.66× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,137.9 | 908.0 | 5.66× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,734.8 | 1,013.5 | 5.66× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,419.1 | 427.5 | 5.66× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,456.0 | 433.9 | 5.66× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 310,520.8 | 54,863.8 | 5.66× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,292.5 | 405.0 | 5.66× faster |
| in-place bitwise and | 3 elements | 810.0 | 143.0 | 5.67× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 1,104.8 | 194.8 | 5.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,621.0 | 814.5 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,499.6 | 440.5 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,335.9 | 411.5 | 5.68× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 679.8 | 119.7 | 5.68× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 652.8 | 115.0 | 5.68× faster |
| expand dims | 3 elements | 1,318.3 | 232.1 | 5.68× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,753.6 | 1,012.0 | 5.69× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 476,187.2 | 83,731.6 | 5.69× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,293.0 | 403.0 | 5.69× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,645.0 | 992.1 | 5.69× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,049.5 | 711.5 | 5.69× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,357.0 | 414.0 | 5.69× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,448.0 | 429.9 | 5.69× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,285.0 | 1,103.5 | 5.70× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,319.5 | 407.0 | 5.70× faster |
| Arguments: allclose atol | 512 × 3, float64 | 20,641.2 | 3,621.2 | 5.70× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 270,682.2 | 47,439.8 | 5.71× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,183.0 | 908.2 | 5.71× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 652.5 | 114.3 | 5.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,458.0 | 430.5 | 5.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,319.5 | 406.0 | 5.71× faster |
| argsort | 3 elements, non-monotonic | 1,150.6 | 201.4 | 5.71× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,378.5 | 416.3 | 5.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,645.1 | 812.4 | 5.72× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,145.0 | 374.0 | 5.74× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 160,141.8 | 27,877.3 | 5.74× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,172.3 | 47,168.1 | 5.75× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 678.2 | 117.9 | 5.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,721.5 | 821.0 | 5.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,373.5 | 412.5 | 5.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,448.0 | 425.0 | 5.76× faster |
| fabs | 1,024 elements | 1,825.9 | 316.7 | 5.77× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,845.5 | 666.0 | 5.77× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,427.4 | 420.0 | 5.78× faster |
| Arguments: flip axis | 512 × 3, float64 | 1,270.2 | 219.8 | 5.78× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,206.9 | 381.6 | 5.78× faster |
| in-place left shift | 3 elements | 833.1 | 144.0 | 5.78× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,110.8 | 364.6 | 5.79× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,178.1 | 203.3 | 5.79× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 13,247.3 | 2,285.7 | 5.80× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 12,513.1 | 2,156.0 | 5.80× faster |
| zeros like: dtype=int | 512 elements | 1,268.3 | 218.4 | 5.81× faster |
| expand dims | 1,024 elements | 1,342.2 | 230.9 | 5.81× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,289.8 | 1,598.0 | 5.81× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,258.0 | 388.0 | 5.82× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,342.0 | 1,603.1 | 5.83× faster |
| in-place right shift | 3 elements | 842.0 | 144.5 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,335.5 | 400.0 | 5.84× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,746.9 | 983.8 | 5.84× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,260.8 | 1,584.0 | 5.85× faster |
| Arguments: flip axis | 8 × 3, float64 | 1,245.3 | 213.0 | 5.85× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,328.0 | 398.0 | 5.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,602.1 | 785.0 | 5.86× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,099.6 | 1,039.0 | 5.87× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 481,340.1 | 81,982.5 | 5.87× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,726.1 | 464.1 | 5.87× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,084.0 | 1,035.7 | 5.87× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,545.4 | 433.3 | 5.87× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,317.7 | 734.9 | 5.88× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,320.0 | 394.5 | 5.88× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 160,282.2 | 27,211.8 | 5.89× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,373.5 | 402.6 | 5.90× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 12,702.1 | 2,153.9 | 5.90× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 317,222.1 | 53,733.2 | 5.90× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,423.5 | 410.5 | 5.90× faster |
| Output reuse: right shift | 8 × 3, int64 | 667.9 | 113.1 | 5.90× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,794.0 | 811.0 | 5.91× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,804.9 | 982.0 | 5.91× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 316,180.9 | 53,436.1 | 5.92× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,196.6 | 202.0 | 5.92× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,553.5 | 430.6 | 5.93× faster |
| unique: return index | 512 elements | 14,765.6 | 2,488.6 | 5.93× faster |
| Output reuse: stack | 512 × 3, float64 | 7,089.9 | 1,194.6 | 5.93× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 317,176.1 | 53,431.5 | 5.94× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 318,729.4 | 53,674.2 | 5.94× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,932,815.6 | 1,840,457.4 | 5.94× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 1,916.6 | 322.2 | 5.95× faster |
| zeros like: dtype=float | 512 elements | 1,305.3 | 219.5 | 5.95× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 6,347.5 | 1,064.9 | 5.96× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 316,407.7 | 53,052.5 | 5.96× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,478.7 | 247.8 | 5.97× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,907.0 | 1,155.3 | 5.98× faster |
| interp.periodic | 3 elements | 8,837.4 | 1,476.4 | 5.99× faster |
| in-place mod | 3 elements | 845.1 | 141.0 | 5.99× faster |
| Array method: sum | 3 elements | 539.1 | 89.8 | 6.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,381.9 | 1,060.5 | 6.02× faster |
| in-place true divide | 3 elements | 873.1 | 145.1 | 6.02× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,190.9 | 364.0 | 6.02× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,590.8 | 762.6 | 6.02× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,117.9 | 1,346.5 | 6.03× faster |
| array split | 1,024 elements | 5,731.7 | 949.5 | 6.04× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,565.4 | 921.5 | 6.04× faster |
| in-place subtract | 3 elements | 827.5 | 137.0 | 6.04× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,500,484.6 | 744,937.2 | 6.04× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,353.1 | 720.3 | 6.04× faster |
| split | 1,024 elements | 6,267.7 | 1,034.8 | 6.06× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 923,910.2 | 152,382.0 | 6.06× faster |
| in-place bitwise xor | 3 elements | 867.5 | 143.0 | 6.07× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 907,915.0 | 149,039.0 | 6.09× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,538,091.8 | 744,622.4 | 6.09× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 6,978.3 | 1,144.2 | 6.10× faster |
| operator.matmul | 3 elements | 787.1 | 128.8 | 6.11× faster |
| Output reuse: left shift | 8 × 3, int64 | 668.7 | 109.4 | 6.11× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,683.9 | 602.2 | 6.12× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,138.1 | 839.8 | 6.12× faster |
| inner | 3 elements | 742.4 | 121.3 | 6.12× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 7,001.3 | 1,143.0 | 6.13× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 161,190.7 | 26,296.0 | 6.13× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,230.2 | 852.4 | 6.14× faster |
| sum | 1,024 elements | 1,489.4 | 242.7 | 6.14× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,408.0 | 1,366.5 | 6.15× faster |
| meshgrid | two 3-element vectors | 10,342.4 | 1,678.8 | 6.16× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 6,204.3 | 1,006.9 | 6.16× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 906,915.4 | 147,117.8 | 6.16× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,076.5 | 1,309.4 | 6.17× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,794.8 | 452.3 | 6.18× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,301.5 | 1,329.0 | 6.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,299.9 | 1,328.6 | 6.25× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 329,810.0 | 52,658.0 | 6.26× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 929,042.4 | 148,049.4 | 6.28× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,568.8 | 887.4 | 6.28× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,713.5 | 432.0 | 6.28× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,895.0 | 1,097.5 | 6.28× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,314.5 | 368.0 | 6.29× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,591.1 | 888.2 | 6.29× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,275.5 | 361.5 | 6.30× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 6,351.4 | 1,008.9 | 6.30× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 329,864.8 | 52,391.2 | 6.30× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,330.1 | 2,910.3 | 6.30× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,168.4 | 503.0 | 6.30× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 20,351.3 | 3,226.9 | 6.31× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,932.7 | 1,256.1 | 6.32× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,731.6 | 274.1 | 6.32× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,249.0 | 1,305.0 | 6.32× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,219.0 | 1,299.0 | 6.33× faster |
| split | 3 elements | 5,508.2 | 870.5 | 6.33× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,893.9 | 3,141.8 | 6.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,137.5 | 1,283.0 | 6.34× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 9,197.9 | 1,447.9 | 6.35× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,132.0 | 334.5 | 6.37× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,710.0 | 737.5 | 6.39× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,919.7 | 300.5 | 6.39× faster |
| hstack | 3 elements | 1,170.5 | 182.8 | 6.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,167.0 | 338.5 | 6.40× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,436.1 | 3,191.9 | 6.40× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 2,068.2 | 322.0 | 6.42× faster |
| in-place add | 3 elements | 823.0 | 128.1 | 6.43× faster |
| in-place multiply | 3 elements | 833.0 | 129.6 | 6.43× faster |
| mod | 1,024 elements | 8,096.4 | 1,258.8 | 6.43× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 5,956.4 | 926.0 | 6.43× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,679.1 | 261.0 | 6.43× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,039.9 | 936.8 | 6.45× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,143.7 | 1,107.4 | 6.45× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,675.0 | 569.5 | 6.45× faster |
| argmin | 3 elements | 907.2 | 140.4 | 6.46× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 350,567.2 | 54,253.9 | 6.46× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,791.0 | 1,049.0 | 6.47× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 350,634.0 | 54,056.3 | 6.49× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 2,552.2 | 392.9 | 6.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,327.4 | 664.6 | 6.51× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 31,326.6 | 4,810.6 | 6.51× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,650.5 | 560.5 | 6.51× faster |
| 2D vector cross product | pre-existing rows | 454.1 | 69.7 | 6.52× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,056.7 | 1,234.7 | 6.53× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,836.1 | 1,352.8 | 6.53× faster |
| array split | 3 elements | 5,075.5 | 776.9 | 6.53× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,912.8 | 905.0 | 6.53× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,642.0 | 709.0 | 6.55× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,933.4 | 906.0 | 6.55× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 159,829.7 | 24,354.2 | 6.56× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,926.3 | 1,207.1 | 6.57× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,969.5 | 1,211.2 | 6.58× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,633.0 | 1,915.5 | 6.60× faster |
| argmax | 3 elements | 952.7 | 143.9 | 6.62× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 361,816.6 | 54,512.0 | 6.64× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 13,269.6 | 1,997.7 | 6.64× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,663.8 | 10,180.9 | 6.65× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,168.2 | 1,078.2 | 6.65× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 31,542.0 | 4,743.6 | 6.65× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,726.9 | 1,763.4 | 6.65× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,339.0 | 351.6 | 6.65× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 169,887.1 | 25,516.3 | 6.66× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 81,712.8 | 12,269.8 | 6.66× faster |
| zeros like | 1,024 elements | 1,171.3 | 175.8 | 6.66× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 484,208.0 | 72,590.9 | 6.67× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,839.1 | 1,772.8 | 6.68× faster |
| ptp | 3 elements | 2,034.5 | 304.3 | 6.69× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 120,923.4 | 18,081.6 | 6.69× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,440.5 | 663.0 | 6.70× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,602.5 | 537.5 | 6.70× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 37,076.0 | 5,518.6 | 6.72× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,233.9 | 10,151.9 | 6.72× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 4,945.5 | 735.8 | 6.72× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 7,580.6 | 1,124.6 | 6.74× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,241.1 | 331.5 | 6.76× faster |
| ones like | 3 elements | 1,054.7 | 155.9 | 6.76× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,009.9 | 1,179.6 | 6.79× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,803.2 | 1,736.7 | 6.80× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,119.0 | 753.0 | 6.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,251.0 | 330.5 | 6.81× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 58,067.9 | 8,524.7 | 6.81× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 90,676.7 | 13,301.0 | 6.82× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 90,235.7 | 13,182.0 | 6.85× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 880,645.8 | 128,554.2 | 6.85× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,284.5 | 478.1 | 6.87× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,153.5 | 313.0 | 6.88× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 372,031.2 | 53,838.6 | 6.91× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 371,839.6 | 53,675.4 | 6.93× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,952.9 | 1,147.7 | 6.93× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 37,150.7 | 5,360.3 | 6.93× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 712.0 | 102.7 | 6.93× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,444.0 | 352.4 | 6.93× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,376.6 | 486.3 | 6.94× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,948.0 | 568.0 | 6.95× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,185,542.0 | 744,650.6 | 6.96× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,326.0 | 334.0 | 6.96× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,448.0 | 351.1 | 6.97× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,665.0 | 381.6 | 6.98× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,131.0 | 305.1 | 6.99× faster |
| tile | 1,024 elements | 3,010.0 | 430.6 | 6.99× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 170,796.8 | 24,403.6 | 7.00× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,727.8 | 818.2 | 7.00× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,764.4 | 1,679.7 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,178.0 | 310.9 | 7.00× faster |
| indices | 2 × 2 | 2,239.6 | 319.5 | 7.01× faster |
| Output reuse: take | 512 × 3, float64 | 3,493.1 | 497.3 | 7.02× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,161.3 | 876.4 | 7.03× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,782.5 | 538.0 | 7.03× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,149.6 | 305.0 | 7.05× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,313.7 | 1,888.3 | 7.05× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,180.5 | 309.0 | 7.06× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,715.3 | 809.9 | 7.06× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 880,755.8 | 124,422.0 | 7.08× faster |
| Array method: mean | 3 elements | 2,132.4 | 301.1 | 7.08× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,380,465.6 | 758,729.2 | 7.09× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,606.3 | 930.6 | 7.10× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,653.5 | 2,481.5 | 7.11× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,575.2 | 924.1 | 7.12× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,105.9 | 998.3 | 7.12× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,752.1 | 386.6 | 7.12× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,002.5 | 702.5 | 7.12× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 87,532.8 | 12,281.8 | 7.13× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,465.8 | 205.6 | 7.13× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,098.5 | 294.0 | 7.14× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,201.1 | 588.5 | 7.14× faster |
| ravel multi index | 1,024 elements | 5,895.0 | 825.4 | 7.14× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,091.8 | 992.5 | 7.15× faster |
| round | 3 elements | 893.8 | 125.0 | 7.15× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,532.6 | 1,192.6 | 7.15× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,619.9 | 645.7 | 7.16× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,563.5 | 914.7 | 7.18× faster |
| linspace: endpoint=False | 512 samples | 4,592.0 | 639.2 | 7.18× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,069.5 | 288.0 | 7.19× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,402.7 | 472.6 | 7.20× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,877.7 | 8,584.8 | 7.21× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,884.5 | 400.0 | 7.21× faster |
| remainder | 1,024 elements | 8,460.8 | 1,171.5 | 7.22× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 176,763.8 | 24,472.7 | 7.22× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,754.6 | 796.0 | 7.23× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 177,075.3 | 24,491.0 | 7.23× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 945,946.8 | 130,654.6 | 7.24× faster |
| Output reuse: prod | 512 × 3, float64 | 8,633.0 | 1,188.4 | 7.26× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,832.8 | 389.7 | 7.27× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,262.7 | 448.6 | 7.27× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 934,947.0 | 128,538.0 | 7.27× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,818.5 | 1,624.1 | 7.28× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,818.4 | 387.0 | 7.28× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 170,255.4 | 23,355.1 | 7.29× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,710.4 | 234.2 | 7.30× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,833.5 | 797.6 | 7.31× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,227.5 | 304.5 | 7.32× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,802.4 | 8,568.1 | 7.33× faster |
| cumsum | 3 elements | 1,362.0 | 185.3 | 7.35× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,603.5 | 1,575.5 | 7.36× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,837.3 | 385.2 | 7.37× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 4,033.8 | 545.2 | 7.40× faster |
| Output reuse: round | 8 × 3, float64 | 871.6 | 117.7 | 7.40× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 3,549.6 | 479.2 | 7.41× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,767.0 | 373.5 | 7.41× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 293,426.2 | 39,574.8 | 7.41× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,455.5 | 330.4 | 7.43× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,621.5 | 890.6 | 7.43× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,567.0 | 882.4 | 7.44× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,792.1 | 1,584.1 | 7.44× faster |
| random.uniform | 3 elements | 1,730.9 | 232.2 | 7.45× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 3,551.1 | 476.5 | 7.45× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,749.7 | 1,039.7 | 7.45× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,153.3 | 953.3 | 7.50× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 183,213.7 | 24,394.4 | 7.51× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,108.0 | 680.0 | 7.51× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,719.2 | 1,027.0 | 7.52× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 182,886.6 | 24,305.6 | 7.52× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,025.0 | 664.5 | 7.56× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 706.8 | 93.0 | 7.60× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,917.1 | 251.1 | 7.64× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,926.0 | 383.1 | 7.64× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,795.5 | 365.5 | 7.65× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 721.9 | 94.1 | 7.67× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,367.1 | 438.5 | 7.68× faster |
| ones | 3 elements | 784.2 | 102.0 | 7.69× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 714.9 | 93.0 | 7.69× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,322.5 | 302.0 | 7.69× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,266.2 | 553.5 | 7.71× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,696.0 | 2,814.0 | 7.71× faster |
| mean: empty rows | 576 elements | 6,759.9 | 876.1 | 7.72× faster |
| var | 1,024 elements | 10,339.3 | 1,339.6 | 7.72× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 727.1 | 94.1 | 7.73× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 712.4 | 92.1 | 7.74× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,038.4 | 392.6 | 7.74× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,090.5 | 270.1 | 7.74× faster |
| isneginf | 3 elements | 1,230.3 | 158.7 | 7.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,636.5 | 339.9 | 7.76× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,319.5 | 299.0 | 7.76× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 720.7 | 92.9 | 7.76× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,279.0 | 3,385.1 | 7.76× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,339.1 | 558.5 | 7.77× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,340.5 | 301.0 | 7.78× faster |
| clip | 3 elements | 1,700.6 | 218.6 | 7.78× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,146.4 | 917.8 | 7.79× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 407,212.8 | 52,268.8 | 7.79× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,715.1 | 219.6 | 7.81× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,186.0 | 279.5 | 7.82× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,555.9 | 835.0 | 7.85× faster |
| linspace: retstep=True | 512 samples | 5,220.3 | 662.8 | 7.88× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,388.5 | 302.4 | 7.90× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,302.5 | 290.0 | 7.94× faster |
| std | 1,024 elements | 11,071.9 | 1,391.9 | 7.95× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,433.6 | 180.2 | 7.96× faster |
| squared length | 16,384 values, stepped bool | 5,879.0 | 738.3 | 7.96× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,759.0 | 3,484.2 | 7.97× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 306,652.9 | 38,488.4 | 7.97× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 2,193.2 | 274.9 | 7.98× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 306,847.0 | 38,459.6 | 7.98× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,383.0 | 298.5 | 7.98× faster |
| Output reuse: std | 512 × 3, float64 | 29,209.5 | 3,657.2 | 7.99× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,778.0 | 347.6 | 7.99× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,260.0 | 282.0 | 8.02× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 309,105.8 | 38,496.8 | 8.03× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 309,567.0 | 38,518.1 | 8.04× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,692.9 | 1,079.2 | 8.05× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 25,383.3 | 3,151.0 | 8.06× faster |
| dot | 3 elements | 536.9 | 66.6 | 8.07× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,666.3 | 700.3 | 8.09× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,947.3 | 240.0 | 8.11× faster |
| 3D vector dot product | pre-existing rows | 544.7 | 67.1 | 8.12× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,355.4 | 289.5 | 8.14× faster |
| 2D vector dot product | pre-existing rows | 541.2 | 66.5 | 8.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,368.6 | 290.5 | 8.15× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,010.5 | 246.5 | 8.16× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,715.5 | 700.6 | 8.16× faster |
| diagflat | 32 elements | 4,324.7 | 528.2 | 8.19× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,076.0 | 253.5 | 8.19× faster |
| operator.divmod | 1,024 elements | 10,123.0 | 1,232.5 | 8.21× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,496.5 | 547.0 | 8.22× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,009.8 | 728.8 | 8.25× faster |
| zeros like | 3 elements | 893.4 | 108.2 | 8.26× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,671.5 | 565.0 | 8.27× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,101.5 | 375.0 | 8.27× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,519.8 | 183.6 | 8.28× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 2,900.1 | 348.7 | 8.32× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,085.9 | 731.6 | 8.32× faster |
| Output reuse: sum | 8 × 3, float64 | 1,847.1 | 220.9 | 8.36× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 48,387.4 | 5,784.1 | 8.37× faster |
| Output reuse: amax | 512 × 3, float64 | 18,949.6 | 2,263.5 | 8.37× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,219.5 | 503.7 | 8.38× faster |
| isclose | 1,024 elements | 17,134.0 | 2,042.4 | 8.39× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 866.4 | 103.0 | 8.41× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,941.2 | 230.5 | 8.42× faster |
| Output reuse: amin | 512 × 3, float64 | 18,896.6 | 2,243.3 | 8.42× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 12,247.2 | 1,452.1 | 8.43× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 351,287.1 | 41,518.4 | 8.46× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,976.0 | 351.5 | 8.47× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 12,342.0 | 1,452.1 | 8.50× faster |
| linalg.det | 3 × 3 | 2,226.2 | 261.8 | 8.50× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 2,727.4 | 320.7 | 8.51× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,412.5 | 1,811.8 | 8.51× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,791.8 | 3,501.9 | 8.51× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 347,503.9 | 40,774.2 | 8.52× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 728,983.7 | 85,534.8 | 8.52× faster |
| mean | 1,024 elements | 2,650.3 | 310.9 | 8.52× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 351,133.2 | 41,152.6 | 8.53× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 728,613.7 | 85,383.5 | 8.53× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 3,271.9 | 383.2 | 8.54× faster |
| determinant | 3 × 3 | 2,236.4 | 261.9 | 8.54× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,685.5 | 547.0 | 8.57× faster |
| Arguments: std correction | 512 × 3, float64 | 29,612.4 | 3,455.8 | 8.57× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,417.8 | 165.2 | 8.58× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,973.3 | 3,487.6 | 8.59× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 5,785.6 | 671.2 | 8.62× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,201.2 | 255.1 | 8.63× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 350,459.3 | 40,557.0 | 8.64× faster |
| linspace: dtype=int64 | 8 samples | 5,579.7 | 645.5 | 8.64× faster |
| linspace: dtype=float64 | 512 samples | 5,575.5 | 645.0 | 8.64× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 12,599.5 | 1,456.7 | 8.65× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 465,651.4 | 53,729.0 | 8.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,137.6 | 246.5 | 8.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,211.7 | 254.9 | 8.68× faster |
| cumprod | 3 elements | 1,210.1 | 139.3 | 8.69× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,860.5 | 327.9 | 8.72× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,941.5 | 566.5 | 8.72× faster |
| integer divmod | 1,024 elements, int64 | 10,138.5 | 1,159.8 | 8.74× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,413.0 | 161.4 | 8.75× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 12,782.7 | 1,458.4 | 8.76× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,923.7 | 219.2 | 8.77× faster |
| 3D vector squared length | pre-existing rows | 579.0 | 66.0 | 8.78× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 467,444.5 | 53,039.9 | 8.81× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,914.5 | 2,935.4 | 8.83× faster |
| squared length | 3 elements | 576.8 | 65.3 | 8.83× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,823.0 | 3,261.0 | 8.84× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,222.5 | 250.5 | 8.87× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,951.5 | 332.5 | 8.88× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,701.8 | 1,205.1 | 8.88× faster |
| diagflat | 3 elements | 3,823.5 | 430.3 | 8.89× faster |
| 2D vector squared length | pre-existing rows | 580.1 | 65.1 | 8.91× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,699.1 | 1,199.7 | 8.92× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,676.8 | 1,196.2 | 8.93× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 2,885.3 | 322.5 | 8.95× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 20,440.8 | 2,271.0 | 9.00× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 345,819.0 | 38,228.6 | 9.05× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 331,575.1 | 36,648.2 | 9.05× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 729,749.2 | 80,574.4 | 9.06× faster |
| Output reuse: var | 512 × 3, float64 | 28,321.8 | 3,123.7 | 9.07× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,843.0 | 313.6 | 9.07× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 346,896.6 | 38,165.2 | 9.09× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 331,292.4 | 36,435.9 | 9.09× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,733.2 | 520.1 | 9.10× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 730,796.7 | 80,301.1 | 9.10× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,745.8 | 1,179.5 | 9.11× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 329,738.7 | 36,104.4 | 9.13× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 468,584.7 | 51,266.9 | 9.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,312.9 | 253.0 | 9.14× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 468,311.8 | 51,165.0 | 9.15× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,578.9 | 281.7 | 9.15× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,819.1 | 1,181.8 | 9.15× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 349,720.6 | 38,197.3 | 9.16× faster |
| Output reuse: prod | 8 × 3, float64 | 1,753.3 | 191.4 | 9.16× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 330,503.4 | 36,034.7 | 9.17× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,104.5 | 1,644.9 | 9.18× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 348,572.5 | 37,839.7 | 9.21× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 347,920.8 | 37,756.3 | 9.21× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 348,972.6 | 37,830.0 | 9.22× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 353,329.0 | 38,296.7 | 9.23× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 348,902.7 | 37,746.2 | 9.24× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 328,794.2 | 35,544.9 | 9.25× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 329,554.4 | 35,578.9 | 9.26× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,221.1 | 3,043.0 | 9.27× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,723.7 | 185.6 | 9.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,285.5 | 246.0 | 9.29× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,251.0 | 565.0 | 9.29× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,630.2 | 605.0 | 9.31× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,604.6 | 279.8 | 9.31× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,822.5 | 517.4 | 9.32× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 3,105.9 | 333.1 | 9.32× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,453.8 | 262.2 | 9.36× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,627.2 | 173.7 | 9.37× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,640.4 | 601.3 | 9.38× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 3,047.3 | 323.9 | 9.41× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,895.9 | 306.5 | 9.45× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 2,762.4 | 291.3 | 9.48× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,744.6 | 1,130.5 | 9.50× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,925.1 | 2,092.5 | 9.52× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 466,432.2 | 48,818.4 | 9.55× faster |
| unique: return index | 8 elements | 4,857.5 | 507.0 | 9.58× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,230.4 | 232.0 | 9.61× faster |
| Output reuse: amax | 8 × 3, float64 | 2,041.1 | 212.1 | 9.62× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,446.5 | 565.5 | 9.63× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,089.4 | 3,015.8 | 9.65× faster |
| Output reuse: amin | 8 × 3, float64 | 2,057.1 | 213.1 | 9.65× faster |
| linspace: dtype=bool | 8 samples | 5,196.2 | 536.0 | 9.69× faster |
| Arguments: var correction | 512 × 3, float64 | 28,811.5 | 2,971.7 | 9.70× faster |
| Output reuse: all | 8 × 3, float64 | 1,815.8 | 186.8 | 9.72× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,272.5 | 233.5 | 9.73× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 468,397.5 | 48,096.8 | 9.74× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,741.2 | 2,934.6 | 9.79× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,810.6 | 184.9 | 9.79× faster |
| prod | 3 elements | 1,333.5 | 136.0 | 9.80× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 81,263.5 | 8,272.7 | 9.82× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,755.7 | 177.9 | 9.87× faster |
| linspace: endpoint=False | 8 samples | 3,768.5 | 381.8 | 9.87× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 2,564.5 | 259.6 | 9.88× faster |
| any | 3 elements | 1,845.2 | 186.8 | 9.88× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 158,727.1 | 16,055.9 | 9.89× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 412,655.8 | 41,512.6 | 9.94× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 412,723.9 | 41,419.8 | 9.96× faster |
| Output reuse: take | 8 × 3, float64 | 1,460.8 | 146.6 | 9.97× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 668.0 | 67.0 | 9.97× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,418.1 | 141.7 | 10.00× faster |
| isposinf | 3 elements | 1,591.7 | 159.0 | 10.01× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 728,682.0 | 72,439.8 | 10.06× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,571.1 | 553.8 | 10.06× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,942.2 | 192.7 | 10.08× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 730,006.8 | 72,423.9 | 10.08× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 669.6 | 66.4 | 10.08× faster |
| Output reuse: any | 8 × 3, float64 | 1,845.8 | 183.0 | 10.08× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,189.4 | 217.0 | 10.09× faster |
| Output reuse: all | 512 × 3, float64 | 8,394.4 | 827.4 | 10.15× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 3,368.1 | 330.4 | 10.19× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,013,407.4 | 487,900.6 | 10.28× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,564.0 | 345.0 | 10.33× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,775.8 | 462.2 | 10.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,045.0 | 486.5 | 10.37× faster |
| linspace: subnormal scalar endpoints | 8 samples | 5,545.4 | 530.9 | 10.45× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,568.6 | 341.2 | 10.46× faster |
| allclose | 1,024 elements | 19,046.9 | 1,806.9 | 10.54× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 413,747.4 | 39,023.9 | 10.60× faster |
| linspace: retstep=True | 8 samples | 4,306.8 | 405.9 | 10.61× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 12,028.1 | 1,129.3 | 10.65× faster |
| Array method: all | 3 elements | 983.0 | 92.1 | 10.67× faster |
| unravel index | 1,024 elements | 15,413.9 | 1,433.0 | 10.76× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,359.6 | 219.2 | 10.77× faster |
| Output reuse: clip | 8 × 3, float64 | 1,780.5 | 165.3 | 10.77× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 413,076.5 | 38,310.3 | 10.78× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 89,054.7 | 8,258.8 | 10.78× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,013.2 | 2,956.2 | 10.83× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 174,380.0 | 16,076.2 | 10.85× faster |
| Arguments: tile reps | 8 × 3, float64 | 2,974.2 | 273.3 | 10.88× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 12,545.4 | 1,150.3 | 10.91× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,750,694.0 | 978,021.0 | 10.99× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,147.2 | 103.8 | 11.05× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,694.4 | 5,485.6 | 11.06× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 12,449.5 | 1,123.5 | 11.08× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,629.7 | 5,470.0 | 11.08× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,436,192.4 | 488,308.6 | 11.13× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,022.5 | 1,071.5 | 11.22× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 12,816.0 | 1,137.1 | 11.27× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,436.1 | 5,441.6 | 11.29× faster |
| Arguments: size axis | 512 × 3, float64 | 1,760.7 | 155.5 | 11.32× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 7,390.4 | 652.8 | 11.32× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,097.5 | 1,068.0 | 11.33× faster |
| Arguments: unique options | 512 elements | 32,265.5 | 2,846.4 | 11.34× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 371,808.9 | 32,692.6 | 11.37× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 371,712.5 | 32,551.7 | 11.42× faster |
| any | 1,024 elements | 2,179.2 | 190.7 | 11.43× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,559.8 | 5,384.1 | 11.43× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,313.5 | 5,535.6 | 11.44× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,176.5 | 1,063.5 | 11.45× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,054.0 | 790.7 | 11.45× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,051.5 | 1,306.4 | 11.52× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,837.4 | 245.2 | 11.57× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,366.0 | 5,471.8 | 11.58× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 316,879.2 | 27,207.6 | 11.65× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 316,821.1 | 27,199.8 | 11.65× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,427,586.0 | 980,518.4 | 11.65× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,736.3 | 5,467.6 | 11.66× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,927.7 | 5,444.5 | 11.74× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,108.9 | 1,030.5 | 11.75× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 7,728.8 | 657.2 | 11.76× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,090.5 | 1,276.5 | 11.82× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 317,413.0 | 26,774.9 | 11.85× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,815.5 | 237.0 | 11.88× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 317,546.1 | 26,712.9 | 11.89× faster |
| Arguments: size axis | 8 × 3, float64 | 1,740.3 | 145.4 | 11.97× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 413,133.4 | 34,232.7 | 12.07× faster |
| sum | 3 elements | 1,215.2 | 100.5 | 12.09× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 341,145.0 | 28,136.3 | 12.12× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,675.1 | 385.5 | 12.13× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 341,426.3 | 28,129.9 | 12.14× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 413,209.5 | 34,009.0 | 12.15× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 343,100.2 | 28,202.1 | 12.17× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,610.6 | 214.4 | 12.17× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 342,374.9 | 28,107.4 | 12.18× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,154.6 | 1,488.8 | 12.19× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,228.7 | 510.1 | 12.21× faster |
| linspace: dtype=float64 | 8 samples | 4,687.7 | 383.8 | 12.21× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 341,210.4 | 27,912.9 | 12.22× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 341,845.9 | 27,933.9 | 12.24× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,243.0 | 2,225.0 | 12.24× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,078.0 | 1,064.0 | 12.29× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 341,368.3 | 27,760.5 | 12.30× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 342,247.0 | 27,795.5 | 12.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,551.5 | 369.5 | 12.32× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 23,320.6 | 1,887.4 | 12.36× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,311.5 | 2,372.0 | 12.36× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,160.1 | 1,058.5 | 12.43× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,808.1 | 1,671.8 | 12.45× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,849.5 | 228.8 | 12.45× faster |
| amax | 3 elements | 1,208.3 | 96.7 | 12.49× faster |
| random.seed | seed value | 1,392.4 | 111.4 | 12.50× faster |
| amin | 3 elements | 1,201.9 | 96.0 | 12.52× faster |
| argwhere | 3 elements | 1,823.8 | 145.5 | 12.53× faster |
| integer mod | 1,024 elements, int64 | 8,439.6 | 669.7 | 12.60× faster |
| integer remainder | 1,024 elements, int64 | 8,447.3 | 669.3 | 12.62× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,575.0 | 359.0 | 12.74× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,025.0 | 1,021.5 | 12.75× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,646.7 | 128.6 | 12.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,352.5 | 339.5 | 12.82× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 372,527.5 | 28,991.5 | 12.85× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,423.3 | 654.7 | 12.87× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 372,018.9 | 28,889.0 | 12.88× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,811.4 | 218.2 | 12.89× faster |
| Arguments: randint dtype | 8 Boolean elements | 4,662.0 | 361.3 | 12.90× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 657,697.6 | 50,735.6 | 12.96× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 655,081.2 | 50,304.7 | 13.02× faster |
| roll | 1,024 elements | 6,227.3 | 475.1 | 13.11× faster |
| tile | 3 elements | 2,412.7 | 183.4 | 13.16× faster |
| linalg.norm | 3 elements | 1,036.9 | 78.5 | 13.21× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 372,043.2 | 28,146.1 | 13.22× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,271.5 | 999.5 | 13.28× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 37,496.4 | 2,822.7 | 13.28× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,029.3 | 1,507.7 | 13.29× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 372,068.7 | 27,956.4 | 13.31× faster |
| integer floor divide | 1,024 elements, int64 | 8,327.1 | 624.9 | 13.33× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,004.2 | 1,498.6 | 13.35× faster |
| 2D vector distance | pre-existing rows | 1,550.7 | 116.1 | 13.35× faster |
| distance | 3 elements | 1,551.2 | 116.0 | 13.37× faster |
| Output reuse: ptp | 8 × 3, float64 | 2,966.9 | 220.8 | 13.44× faster |
| 3D vector squared distance | pre-existing rows | 1,004.7 | 74.7 | 13.45× faster |
| 3D vector distance | pre-existing rows | 1,568.4 | 116.3 | 13.49× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,772.2 | 1,168.0 | 13.50× faster |
| 2D vector length (norm) | pre-existing rows | 1,054.3 | 77.8 | 13.56× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,879.8 | 2,711.7 | 13.60× faster |
| operator.floordiv | 1,024 elements | 8,373.7 | 613.5 | 13.65× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,450.0 | 325.6 | 13.67× faster |
| 3D vector length (norm) | pre-existing rows | 1,076.2 | 78.7 | 13.68× faster |
| unique: axis=0, return counts | 512 × 2 | 195,172.1 | 14,249.2 | 13.70× faster |
| squared distance | 3 elements | 1,002.4 | 72.3 | 13.86× faster |
| random.randint | 3 elements | 3,961.9 | 282.7 | 14.01× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 271,702.7 | 19,125.4 | 14.21× faster |
| mean | 3 elements | 2,407.0 | 169.4 | 14.21× faster |
| 2D vector squared distance | pre-existing rows | 1,008.3 | 70.9 | 14.22× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,502.5 | 105.0 | 14.31× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 656,663.2 | 45,625.6 | 14.39× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 659,206.3 | 45,672.9 | 14.43× faster |
| Output reuse: any | 512 × 3, float64 | 7,530.5 | 521.3 | 14.45× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 21,170.0 | 1,462.8 | 14.47× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 655,537.4 | 45,208.8 | 14.50× faster |
| unique: axis=0, return index | 512 × 2 | 204,469.6 | 14,087.0 | 14.51× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 657,870.9 | 45,317.7 | 14.52× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,020.7 | 4,339.4 | 14.52× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,653.0 | 864.7 | 14.63× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,470.9 | 168.6 | 14.66× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,086.2 | 4,349.0 | 14.74× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,272.7 | 1,576.3 | 14.76× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,537.0 | 304.9 | 14.88× faster |
| all | 3 elements | 1,604.9 | 107.6 | 14.92× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 4,795.1 | 319.2 | 15.02× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,421.5 | 760.0 | 15.03× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 11,614.0 | 758.6 | 15.31× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 315,183.2 | 20,420.3 | 15.43× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 180,230.8 | 11,658.6 | 15.46× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 316,739.1 | 20,423.2 | 15.51× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 316,800.9 | 20,354.2 | 15.56× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,970.4 | 190.1 | 15.62× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 229,003.8 | 14,634.2 | 15.65× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,682.1 | 1,831.4 | 15.66× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,692.5 | 1,830.5 | 15.67× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,472.3 | 4,362.1 | 15.70× faster |
| normalize | 3 elements | 1,733.2 | 110.2 | 15.73× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,621.5 | 355.5 | 15.81× faster |
| linspace | 3 elements | 3,942.2 | 247.9 | 15.90× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 330,218.3 | 20,645.1 | 15.99× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 329,043.6 | 20,567.4 | 16.00× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 330,628.0 | 20,611.8 | 16.04× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 328,261.8 | 20,448.3 | 16.05× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 330,596.3 | 20,593.2 | 16.05× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,598.1 | 721.9 | 16.06× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,137.7 | 4,303.2 | 16.07× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,805.0 | 358.5 | 16.19× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 4,881.3 | 301.1 | 16.21× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,548.1 | 706.6 | 16.34× faster |
| 2D vector normalization | pre-existing rows | 1,799.2 | 110.0 | 16.35× faster |
| roll | 3 elements | 5,624.2 | 342.8 | 16.41× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,125.2 | 920.8 | 16.43× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,106.3 | 912.7 | 16.55× faster |
| sum | 128 values, packed bool | 2,088.1 | 125.3 | 16.67× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,697.0 | 751.5 | 16.90× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,557.5 | 743.0 | 16.90× faster |
| Output reuse: mean | 8 × 3, float64 | 3,785.4 | 223.5 | 16.94× faster |
| 3D vector normalization | pre-existing rows | 1,874.2 | 110.0 | 17.04× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 5,044.9 | 295.8 | 17.05× faster |
| nansum | 1,024 elements, finite/NaN | 7,246.0 | 422.5 | 17.15× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,303.5 | 700.5 | 17.56× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,481.3 | 196.1 | 17.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,533.5 | 702.0 | 17.85× faster |
| unique: return counts | 8 elements | 8,772.2 | 483.8 | 18.13× faster |
| unique | 1,024 elements | 10,185.7 | 551.5 | 18.47× faster |
| nanmax | 3 elements, finite/NaN | 2,556.2 | 138.3 | 18.48× faster |
| nanmin | 3 elements, finite/NaN | 2,538.1 | 137.3 | 18.49× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,633.7 | 195.9 | 18.55× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,534.5 | 296.0 | 18.70× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 5,051.0 | 267.6 | 18.87× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,719.5 | 303.0 | 18.88× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,767.3 | 146.4 | 18.90× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,448.0 | 757.5 | 19.07× faster |
| Output reuse: var | 8 × 3, float64 | 9,309.6 | 483.1 | 19.27× faster |
| allclose | 16 × 16, strided float64, broadcast column | 21,175.4 | 1,077.0 | 19.66× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,851.6 | 195.5 | 19.70× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,579.5 | 537.0 | 19.70× faster |
| Array protocol: contains | 3 int64 elements | 1,388.2 | 70.2 | 19.79× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,197.0 | 551.0 | 20.32× faster |
| coplanar: integer points | 576 elements | 33,434.4 | 1,624.4 | 20.58× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,301.0 | 1,158.0 | 20.99× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,463.0 | 498.0 | 21.01× faster |
| Arguments: unique equal nan | 8 elements | 8,604.8 | 405.7 | 21.21× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,122.6 | 523.0 | 21.27× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,591.3 | 2,883.8 | 21.36× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,908.0 | 1,160.5 | 21.46× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,625.3 | 214.4 | 21.57× faster |
| Output reuse: std | 8 × 3, float64 | 10,041.4 | 465.1 | 21.59× faster |
| isclose | 16 × 16, strided float64, broadcast column | 19,669.3 | 906.5 | 21.70× faster |
| sum | 16,384 values, packed bool | 9,743.9 | 443.3 | 21.98× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,070.9 | 2,819.5 | 22.01× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 4,896.1 | 218.1 | 22.44× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,672.6 | 2,710.1 | 22.76× faster |
| Arguments: var ddof | 8 × 3, float64 | 9,844.1 | 431.0 | 22.84× faster |
| isclose | 16 × 16, strided int64, broadcast column | 20,236.7 | 859.7 | 23.54× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,612.2 | 2,652.7 | 23.60× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 32,615.7 | 1,368.0 | 23.84× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 13,070.8 | 536.8 | 24.35× faster |
| Arguments: var correction | 8 × 3, float64 | 9,770.8 | 398.8 | 24.50× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,229.5 | 739.4 | 24.65× faster |
| Arguments: isclose atol | 8 × 3, float64 | 13,239.5 | 536.2 | 24.69× faster |
| nansum | 3 elements, finite/NaN | 3,523.9 | 139.0 | 25.36× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,284.1 | 394.9 | 26.04× faster |
| Arguments: unique options | 8 elements | 18,142.0 | 686.0 | 26.45× faster |
| in-place mod | 1,024 elements | 8,973.0 | 332.9 | 26.95× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,752.5 | 352.3 | 27.68× faster |
| Arguments: std correction | 8 × 3, float64 | 10,199.9 | 363.6 | 28.05× faster |
| isclose | 3 elements | 13,419.9 | 477.7 | 28.09× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,813.5 | 452.0 | 28.35× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,869.5 | 449.5 | 28.63× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,517.2 | 1,978.0 | 29.08× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,276.5 | 352.8 | 29.13× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,822.5 | 1,962.2 | 29.47× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,153.0 | 478.5 | 29.58× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,863.7 | 1,989.7 | 29.58× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,441.8 | 1,936.0 | 30.19× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 14,796.6 | 488.4 | 30.30× faster |
| unique | 3 elements | 6,974.9 | 227.6 | 30.64× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,239.5 | 451.0 | 31.57× faster |
| unique: return counts | 512 elements | 12,686.5 | 399.7 | 31.74× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 14,931.7 | 379.1 | 39.39× faster |
| Arguments: allclose atol | 8 × 3, float64 | 15,074.5 | 379.2 | 39.76× faster |
| allclose | 3 elements | 15,180.0 | 344.7 | 44.04× faster |
| std | 3 elements | 9,158.3 | 200.9 | 45.58× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 16,614.9 | 337.9 | 49.17× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 120,480.7 | 2,397.6 | 50.25× faster |
| unique: axis=0, return index | 8 × 2 | 32,168.3 | 637.2 | 50.48× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,982.1 | 758.3 | 55.36× faster |
| var | 3 elements | 8,679.7 | 155.1 | 55.96× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 52,007.3 | 870.8 | 59.72× faster |
| unique: axis=0, return counts | 8 × 2 | 39,133.7 | 655.0 | 59.75× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 30,577.3 | 260.1 | 117.56× faster |
| cross | 3 elements | 14,727.9 | 115.1 | 127.95× faster |
| 3D vector cross product | pre-existing rows | 14,736.5 | 114.9 | 128.29× faster |
| Array protocol: repr | 3 int64 elements | 19,177.1 | 101.9 | 188.24× faster |
| coplanar | 4 points | 20,266.2 | 69.1 | 293.43× faster |
| coplanar | 1,024 points | 1,141,261.5 | 2,329.1 | 490.01× faster |
| get vector math | Python setting | — | 57.7 | — |
| set vector math | Python setting | — | 54.3 | — |
| vector math | Python setting | — | 1,062.1 | — |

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

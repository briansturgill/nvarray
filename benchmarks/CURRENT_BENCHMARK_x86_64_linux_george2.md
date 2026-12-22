# nvarray full benchmark (x86_64, linux)

**Run started** 2026-12-22 07:54 MST on **george2**

Transcendental math: **scalar default**

**8813 benchmark measurements** · **4405 NumPy comparisons**

nvarray faster than NumPy: **4148/4405**
Output reuse at or above 2.0× NumPy: **781/1070**
Median nvarray vs NumPy: **2.77× faster** · Average nvarray vs NumPy: **4.28× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| stack: rank 3, bool, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 6,585.3 | 123,407.7 | 18.74× slower |
| stack: rank 2, bool, column, axis=0 **NumPy wins** | 4,097 × 3 | 3,167.0 | 34,925.5 | 11.03× slower |
| stack: rank 3, bool, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 2,995.0 | 17,959.9 | 6.00× slower |
| 2D reflected true division **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 4,789.5 | 17,088.5 | 3.57× slower |
| stack: rank 2, bool, column, axis=1 **NumPy wins** | 4,097 × 3 | 10,113.5 | 34,943.3 | 3.46× slower |
| stack: rank 2, bool, column, axis=2 **NumPy wins** | 4,097 × 3 | 10,167.7 | 34,997.9 | 3.44× slower |
| Arguments: repeat counts **NumPy wins** | 512 × 3, float64 | 3,333.5 | 10,616.8 | 3.18× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 40,237.7 | 123,502.3 | 3.07× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 40,353.7 | 123,668.0 | 3.06× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 40,376.0 | 123,494.7 | 3.06× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 25,228.0 | 77,132.4 | 3.06× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 25,203.3 | 75,758.0 | 3.01× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 24,666.3 | 73,213.0 | 2.97× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 25,810.7 | 76,313.0 | 2.96× slower |
| norm: rank 2, int64, contiguous, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 91,037.0 | 264,919.2 | 2.91× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 25,437.6 | 72,398.0 | 2.85× slower |
| stack: rank 3, float64, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 33,727.0 | 88,274.0 | 2.62× slower |
| stack: rank 3, int64, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 34,122.0 | 88,452.0 | 2.59× slower |
| norm: rank 2, int64, reversed, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 104,621.2 | 263,896.8 | 2.52× slower |
| norm: rank 1, int64, contiguous, axis=None, ord=2 **NumPy wins** | 35,937 elements | 34,824.2 | 83,417.6 | 2.40× slower |
| norm: rank 1, int64, reversed, axis=None, ord=2 **NumPy wins** | 35,937 elements | 37,799.0 | 89,515.2 | 2.37× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 576 × 3 × 5 | 7,606.9 | 18,000.9 | 2.37× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 576 × 3 × 5 | 7,716.6 | 17,956.3 | 2.33× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 576 × 3 × 5 | 7,763.4 | 18,059.6 | 2.33× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 24,733.3 | 57,045.7 | 2.31× slower |
| stack: rank 2, bool, column, axis=0 **NumPy wins** | 576 × 3 | 2,386.3 | 5,407.5 | 2.27× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 25,401.0 | 55,955.3 | 2.20× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 25,723.3 | 55,738.7 | 2.17× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 25,651.3 | 55,134.0 | 2.15× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 4,206.6 | 8,888.9 | 2.11× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 26,063.3 | 54,330.3 | 2.08× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 9 | 25,112.0 | 51,595.7 | 2.05× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 25,411.0 | 51,945.0 | 2.04× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 25,789.6 | 51,958.6 | 2.01× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 25,804.7 | 51,711.0 | 2.00× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 9 | 26,081.3 | 52,037.7 | 2.00× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 26,058.3 | 51,851.7 | 1.99× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 26,121.3 | 51,640.7 | 1.98× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 26,531.0 | 51,844.3 | 1.95× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 5,298.1 | 10,197.7 | 1.92× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 5,293.4 | 10,112.6 | 1.91× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 74,175.3 | 140,116.0 | 1.89× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 74,495.0 | 140,445.7 | 1.89× slower |
| stack: rank 2, float64, column, axis=2 **NumPy wins** | 4,097 × 3 | 14,697.6 | 27,652.1 | 1.88× slower |
| stack: rank 2, int64, column, axis=2 **NumPy wins** | 4,097 × 3 | 14,776.7 | 27,657.6 | 1.87× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 4,231.0 | 7,828.4 | 1.85× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 5,506.3 | 10,147.2 | 1.84× slower |
| linspace: subnormal scalar endpoints **NumPy wins** | 512 samples | 10,991.3 | 19,810.5 | 1.80× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 5,529.3 | 9,876.8 | 1.79× slower |
| linspace: subnormal scalar endpoints, retstep=True **NumPy wins** | 512 samples | 11,454.4 | 20,288.9 | 1.77× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 385.4 | 675.0 | 1.75× slower |
| hstack: rank 4, bool, reversed, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 601,123.4 | 1,039,348.4 | 1.73× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 73,413.0 | 126,759.3 | 1.73× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 382.1 | 654.6 | 1.71× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 71,800.7 | 119,038.0 | 1.66× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 53.8 | 88.5 | 1.64× slower |
| stack: rank 2, bool, column, axis=1 **NumPy wins** | 576 × 3 | 3,315.1 | 5,441.8 | 1.64× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 53.9 | 88.4 | 1.64× slower |
| Arguments: argsort axis **NumPy wins** | 512 × 3, float64 | 27,117.3 | 44,421.3 | 1.64× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 38,164.7 | 62,224.3 | 1.63× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 38,191.0 | 62,045.7 | 1.62× slower |
| stack: rank 2, bool, column, axis=2 **NumPy wins** | 576 × 3 | 3,376.8 | 5,460.3 | 1.62× slower |
| stack: rank 3, float64, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 6,660.8 | 10,656.4 | 1.60× slower |
| stack: rank 3, int64, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 6,722.2 | 10,675.7 | 1.59× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 73,606.3 | 114,178.7 | 1.55× slower |
| Arguments: sort axis **NumPy wins** | 512 × 3, float64 | 29,033.2 | 44,602.1 | 1.54× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 10,749.3 | 16,479.7 | 1.53× slower |
| concatenate: rank 4, bool, reversed, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 602,435.2 | 918,226.2 | 1.52× slower |
| stack: rank 3, float64, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 66,075.7 | 100,692.7 | 1.52× slower |
| stack: rank 3, float64, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 66,820.0 | 101,570.0 | 1.52× slower |
| stack: rank 3, int64, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 66,363.7 | 100,751.3 | 1.52× slower |
| stack: rank 3, int64, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 66,977.3 | 101,484.6 | 1.52× slower |
| argmax: axis=0, width 64, float64, packed, irregular **NumPy wins** | 512 × 64 | 40,703.0 | 61,517.3 | 1.51× slower |
| concatenate: rank 4, bool, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 10,860.7 | 16,284.1 | 1.50× slower |
| argmax: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 4,097 × 128 | 1,715,682.0 | 2,536,433.0 | 1.48× slower |
| hstack: rank 4, bool, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 11,708.7 | 17,205.3 | 1.47× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 71,742.0 | 105,046.7 | 1.46× slower |
| stack: rank 3, float64, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 66,809.3 | 97,629.0 | 1.46× slower |
| stack: rank 3, int64, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 67,251.7 | 97,392.0 | 1.45× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 5,425.5 | 7,854.8 | 1.45× slower |
| argmax: axis=0, width 128, float64, packed, irregular **NumPy wins** | 4,097 × 128 | 1,709,850.3 | 2,445,991.3 | 1.43× slower |
| argmax: axis=0, width 128, float64, reversed, periodic **NumPy wins** | 4,097 × 128 | 1,920,517.3 | 2,740,718.0 | 1.43× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 74,431.7 | 105,764.3 | 1.42× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 74,460.3 | 105,767.7 | 1.42× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 74,041.0 | 104,765.7 | 1.41× slower |
| argmax: axis=0, width 128, float64, packed, periodic **NumPy wins** | 4,097 × 128 | 1,317,696.0 | 1,860,366.7 | 1.41× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 5,404.7 | 7,553.1 | 1.40× slower |
| stack: rank 2, int64, column, axis=0 **NumPy wins** | 4,097 × 3 | 8,589.6 | 11,980.2 | 1.39× slower |
| stack: rank 2, float64, column, axis=0 **NumPy wins** | 4,097 × 3 | 8,599.5 | 11,972.7 | 1.39× slower |
| Temporary arrays: subtract **NumPy wins** | 9,801 elements, float64, vector/scalar | 4,523.6 | 6,269.3 | 1.39× slower |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,600.9 | 13,267.8 | 1.38× slower |
| stack: rank 2, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 | 9,628.3 | 13,276.0 | 1.38× slower |
| argmax: axis=0, width 32, float64, stepped, irregular **NumPy wins** | 512 × 32 | 22,633.8 | 31,142.5 | 1.38× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 5,716.7 | 7,779.7 | 1.36× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 14,004.7 | 18,875.4 | 1.35× slower |
| stack: rank 3, bool, contiguous, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 39,094.4 | 52,419.7 | 1.34× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 38,933.3 | 52,116.3 | 1.34× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 73,305.0 | 97,396.7 | 1.33× slower |
| argmax: axis=0, width 128, float64, stepped, irregular **NumPy wins** | 4,097 × 128 | 3,731,773.7 | 4,935,796.7 | 1.32× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 5,724.5 | 7,541.6 | 1.32× slower |
| Temporary arrays: subtract **NumPy wins** | 35,937 elements, float64, vector/scalar | 15,783.9 | 20,777.5 | 1.32× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 14,282.7 | 18,786.1 | 1.32× slower |
| argmin: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 10,286.7 | 13,490.9 | 1.31× slower |
| argmax: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 4,097 × 4 | 13,630.0 | 17,844.8 | 1.31× slower |
| concatenate: rank 4, bool, contiguous, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 312,419.0 | 407,934.0 | 1.31× slower |
| argmin: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 10,345.4 | 13,389.4 | 1.29× slower |
| argmin: axis=0, width 2, float64, packed, periodic **NumPy wins** | 4,097 × 2 | 6,907.3 | 8,915.0 | 1.29× slower |
| argmin: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 10,340.8 | 13,315.0 | 1.29× slower |
| argmin: axis=0, width 2, float64, reversed, periodic **NumPy wins** | 4,097 × 2 | 6,906.8 | 8,881.7 | 1.29× slower |
| argmin: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 10,253.7 | 13,184.5 | 1.29× slower |
| argmin: axis=0, width 2, float64, packed, irregular **NumPy wins** | 4,097 × 2 | 6,898.4 | 8,868.7 | 1.29× slower |
| concatenate: rank 4, bool, stepped, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 330,853.8 | 424,881.4 | 1.28× slower |
| argmin: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 4,097 × 4 | 13,627.0 | 17,474.2 | 1.28× slower |
| argmin: axis=0, width 2, float64, reversed, irregular **NumPy wins** | 4,097 × 2 | 6,941.7 | 8,900.6 | 1.28× slower |
| concatenate: rank 4, bool, stepped, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 6,166.3 | 7,898.9 | 1.28× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,504.5 | 9,613.2 | 1.28× slower |
| argmin: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 13,837.5 | 17,693.8 | 1.28× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 576 × 3 × 5 | 7,553.3 | 9,641.9 | 1.28× slower |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 4,330.6 | 5,526.5 | 1.28× slower |
| concatenate: rank 4, bool, contiguous, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 6,195.7 | 7,896.3 | 1.27× slower |
| argmax: axis=0, width 128, float64, columns, irregular **NumPy wins** | 4,097 × 128 | 219,964.3 | 279,814.4 | 1.27× slower |
| argmin: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 13,889.3 | 17,528.7 | 1.26× slower |
| argmax: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 13,824.2 | 17,437.7 | 1.26× slower |
| argmax: axis=0, width 32, float64, columns, irregular **NumPy wins** | 4,097 × 32 | 36,384.0 | 45,854.0 | 1.26× slower |
| argmax: axis=0, width 128, float64, columns, irregular **NumPy wins** | 512 × 128 | 19,789.3 | 24,934.3 | 1.26× slower |
| argmax: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 13,898.3 | 17,509.2 | 1.26× slower |
| argmin: axis=0, width 128, float64, columns, irregular **NumPy wins** | 4,097 × 128 | 220,914.3 | 278,000.3 | 1.26× slower |
| argmax: axis=0, width 4, float64, packed, irregular **NumPy wins** | 4,097 × 4 | 13,829.7 | 17,384.8 | 1.26× slower |
| argmin: axis=0, width 4, float64, packed, irregular **NumPy wins** | 4,097 × 4 | 13,802.7 | 17,339.8 | 1.26× slower |
| argmax: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 10,345.6 | 12,936.1 | 1.25× slower |
| argmin: axis=0, width 32, float64, columns, irregular **NumPy wins** | 4,097 × 32 | 36,613.7 | 45,607.7 | 1.25× slower |
| argmax: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 10,279.5 | 12,761.3 | 1.24× slower |
| argmin: axis=0, width 128, float64, columns, irregular **NumPy wins** | 512 × 128 | 19,689.3 | 24,410.7 | 1.24× slower |
| argmax: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 10,317.2 | 12,777.3 | 1.24× slower |
| argmax: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 10,417.0 | 12,884.9 | 1.24× slower |
| argmax: axis=0, width 2, float64, packed, periodic **NumPy wins** | 4,097 × 2 | 6,916.7 | 8,518.0 | 1.23× slower |
| argmax: axis=0, width 128, float64, packed, periodic **NumPy wins** | 512 × 128 | 124,785.0 | 153,342.0 | 1.23× slower |
| argmax: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 512 × 64 | 62,785.0 | 76,923.7 | 1.23× slower |
| argmax: axis=0, width 2, float64, packed, irregular **NumPy wins** | 4,097 × 2 | 6,949.4 | 8,513.4 | 1.23× slower |
| argmax: axis=0, width 2, float64, reversed, periodic **NumPy wins** | 4,097 × 2 | 6,947.2 | 8,502.2 | 1.22× slower |
| argmax: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 4,097 × 64 | 890,295.0 | 1,084,800.3 | 1.22× slower |
| argmax: axis=0, width 64, float64, columns, irregular **NumPy wins** | 4,097 × 64 | 79,389.3 | 96,109.0 | 1.21× slower |
| argmax: axis=0, width 2, float64, reversed, irregular **NumPy wins** | 4,097 × 2 | 7,032.9 | 8,506.5 | 1.21× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 10,716.9 | 12,961.4 | 1.21× slower |
| stack: rank 3, int64, column, axis=3 **NumPy wins** | 576 × 3 × 5 | 10,896.7 | 13,166.1 | 1.21× slower |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 15,768.6 | 18,995.5 | 1.20× slower |
| argmax: axis=0, width 32, float64, stepped, periodic **NumPy wins** | 4,097 × 32 | 290,395.7 | 349,612.0 | 1.20× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 13,931.6 | 16,747.4 | 1.20× slower |
| stack: rank 3, float64, column, axis=3 **NumPy wins** | 576 × 3 × 5 | 10,927.0 | 13,117.7 | 1.20× slower |
| argmax: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 512 × 128 | 122,715.0 | 146,119.0 | 1.19× slower |
| stack: rank 3, int64, column, axis=2 **NumPy wins** | 576 × 3 × 5 | 10,868.3 | 12,938.5 | 1.19× slower |
| argmax: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 4,097 × 17 | 110,722.3 | 131,627.0 | 1.19× slower |
| argmax: axis=0, width 64, float64, columns, irregular **NumPy wins** | 512 × 64 | 10,307.3 | 12,241.0 | 1.19× slower |
| argmax: axis=0, width 32, float64, stepped, irregular **NumPy wins** | 4,097 × 32 | 293,940.0 | 347,947.7 | 1.18× slower |
| argmax: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 4,097 × 17 | 134,415.0 | 159,007.0 | 1.18× slower |
| argmin: axis=0, width 64, float64, columns, irregular **NumPy wins** | 512 × 64 | 10,245.0 | 12,111.7 | 1.18× slower |
| argmax: axis=0, width 17, float64, packed, irregular **NumPy wins** | 4,097 × 17 | 111,250.7 | 131,479.3 | 1.18× slower |
| argmax: axis=0, width 9, float64, stepped, periodic **NumPy wins** | 4,097 × 9 | 62,300.4 | 73,621.3 | 1.18× slower |
| stack: rank 3, float64, column, axis=2 **NumPy wins** | 576 × 3 × 5 | 10,953.9 | 12,939.6 | 1.18× slower |
| argmax: axis=0, width 9, float64, stepped, irregular **NumPy wins** | 4,097 × 9 | 62,427.3 | 73,650.0 | 1.18× slower |
| argmax: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 512 × 64 | 65,221.6 | 76,935.0 | 1.18× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,311.1 | 1,543.7 | 1.18× slower |
| argmin: axis=0, width 17, float64, columns, irregular **NumPy wins** | 4,097 × 17 | 20,371.3 | 23,897.7 | 1.17× slower |
| argmin: axis=0, width 64, float64, columns, irregular **NumPy wins** | 4,097 × 64 | 78,797.3 | 92,392.7 | 1.17× slower |
| Temporary arrays: multiply **NumPy wins** | 9,801 elements, float64, vector/vector | 5,178.9 | 6,060.4 | 1.17× slower |
| argmax: axis=0, width 128, float64, stepped, periodic **NumPy wins** | 4,097 × 128 | 3,917,711.4 | 4,575,747.3 | 1.17× slower |
| stack: rank 2, int64, column, axis=2 **NumPy wins** | 576 × 3 | 3,895.2 | 4,544.9 | 1.17× slower |
| argmax: axis=0, width 128, float64, reversed, periodic **NumPy wins** | 512 × 128 | 125,349.3 | 145,898.7 | 1.16× slower |
| argmin: axis=0, width 2, float64, stepped, periodic **NumPy wins** | 4,097 × 2 | 7,674.7 | 8,923.5 | 1.16× slower |
| argmax: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 4,097 × 17 | 113,415.7 | 131,583.3 | 1.16× slower |
| argmax: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 8,632.7 | 10,015.4 | 1.16× slower |
| stack: rank 2, float64, column, axis=2 **NumPy wins** | 576 × 3 | 3,932.9 | 4,562.4 | 1.16× slower |
| argmax: axis=0, width 64, float64, packed, periodic **NumPy wins** | 4,097 × 64 | 611,957.7 | 709,592.7 | 1.16× slower |
| argmax: axis=0, width 128, float64, stepped, periodic **NumPy wins** | 512 × 128 | 130,936.3 | 151,763.7 | 1.16× slower |
| argmax: axis=0, width 17, float64, packed, periodic **NumPy wins** | 4,097 × 17 | 113,673.0 | 131,423.3 | 1.16× slower |
| argmax: axis=0, width 2, float64, stepped, periodic **NumPy wins** | 4,097 × 2 | 7,738.1 | 8,934.5 | 1.15× slower |
| argmax: axis=0, width 9, float64, columns, irregular **NumPy wins** | 4,097 × 9 | 11,211.7 | 12,910.0 | 1.15× slower |
| argmax: axis=0, width 128, float64, packed, irregular **NumPy wins** | 512 × 128 | 127,018.4 | 145,839.0 | 1.15× slower |
| argmax: axis=0, width 128, float64, stepped, irregular **NumPy wins** | 512 × 128 | 132,113.7 | 151,638.0 | 1.15× slower |
| argmax: axis=0, width 17, float64, columns, irregular **NumPy wins** | 4,097 × 17 | 20,409.4 | 23,384.7 | 1.15× slower |
| argmax: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 4,097 × 17 | 136,287.3 | 156,008.3 | 1.14× slower |
| argmax: axis=0, width 64, float64, packed, irregular **NumPy wins** | 4,097 × 64 | 612,918.3 | 697,924.0 | 1.14× slower |
| argmin: axis=0, width 64, float64, packed, irregular **NumPy wins** | 512 × 64 | 40,625.7 | 46,089.4 | 1.13× slower |
| stack: rank 3, int64, column, axis=1 **NumPy wins** | 576 × 3 × 5 | 10,744.5 | 12,173.6 | 1.13× slower |
| argmin: axis=0, width 9, float64, columns, irregular **NumPy wins** | 4,097 × 9 | 11,183.3 | 12,670.3 | 1.13× slower |
| stack: rank 3, float64, column, axis=1 **NumPy wins** | 576 × 3 × 5 | 10,797.0 | 12,202.4 | 1.13× slower |
| argmin: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 8,563.5 | 9,636.8 | 1.13× slower |
| argmax: axis=0, width 32, float64, columns, irregular **NumPy wins** | 512 × 32 | 5,363.5 | 6,011.7 | 1.12× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,317.7 | 1,477.0 | 1.12× slower |
| argmin: axis=0, width 8, float64, columns, irregular **NumPy wins** | 4,097 × 8 | 10,146.3 | 11,362.0 | 1.12× slower |
| argmax: axis=0, width 2, float64, stepped, irregular **NumPy wins** | 4,097 × 2 | 7,966.0 | 8,873.2 | 1.11× slower |
| argmax: axis=0, width 8, float64, packed, irregular **NumPy wins** | 4,097 × 8 | 37,621.7 | 41,800.4 | 1.11× slower |
| argmin: axis=0, width 32, float64, columns, irregular **NumPy wins** | 512 × 32 | 5,281.7 | 5,859.8 | 1.11× slower |
| argmax: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 4,097 × 32 | 274,420.7 | 304,161.3 | 1.11× slower |
| argmax: axis=0, width 32, float64, packed, periodic **NumPy wins** | 4,097 × 32 | 275,767.7 | 305,438.6 | 1.11× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 14,262.3 | 15,763.1 | 1.11× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 26,314.9 | 29,058.5 | 1.10× slower |
| argmin: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 8,738.6 | 9,636.8 | 1.10× slower |
| argmax: axis=0, width 32, float64, reversed, periodic **NumPy wins** | 4,097 × 32 | 274,757.0 | 302,948.6 | 1.10× slower |
| argmin: axis=0, width 2, float64, stepped, irregular **NumPy wins** | 4,097 × 2 | 7,945.6 | 8,750.0 | 1.10× slower |
| argmax: axis=0, width 8, float64, columns, irregular **NumPy wins** | 4,097 × 8 | 10,232.0 | 11,200.7 | 1.09× slower |
| argmin: axis=0, width 17, float64, packed, periodic **NumPy wins** | 512 × 17 | 8,878.4 | 9,630.5 | 1.08× slower |
| stack: rank 2, int64, column, axis=1 **NumPy wins** | 4,097 × 3 | 14,655.5 | 15,888.9 | 1.08× slower |
| argmax: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 8,789.9 | 9,528.6 | 1.08× slower |
| stack: rank 3, bool, reversed, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 40,110.3 | 43,419.7 | 1.08× slower |
| argmin: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 512 × 17 | 8,954.2 | 9,684.9 | 1.08× slower |
| stack: rank 3, bool, contiguous, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 40,298.6 | 43,478.3 | 1.08× slower |
| argmax: axis=0, width 64, float64, reversed, irregular **NumPy wins** | 4,097 × 64 | 640,906.0 | 691,388.0 | 1.08× slower |
| argmax: axis=0, width 3, float64, stepped, irregular **NumPy wins** | 4,097 × 3 | 12,727.6 | 13,716.8 | 1.08× slower |
| argmax: axis=0, width 64, float64, reversed, periodic **NumPy wins** | 4,097 × 64 | 635,464.7 | 684,620.0 | 1.08× slower |
| argmin: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 8,894.2 | 9,578.3 | 1.08× slower |
| stack: rank 2, float64, column, axis=1 **NumPy wins** | 4,097 × 3 | 14,759.6 | 15,886.5 | 1.08× slower |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 40,071.0 | 43,063.3 | 1.07× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 40,184.0 | 43,152.0 | 1.07× slower |
| stack: rank 3, bool, inner step, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 40,902.7 | 43,584.7 | 1.07× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,828.3 | 8,329.1 | 1.06× slower |
| argmin: axis=0, width 17, float64, packed, irregular **NumPy wins** | 512 × 17 | 8,971.2 | 9,544.4 | 1.06× slower |
| argmin: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 4,097 × 17 | 110,916.7 | 117,664.0 | 1.06× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 40,946.3 | 43,398.3 | 1.06× slower |
| argmin: axis=0, width 17, float64, packed, irregular **NumPy wins** | 4,097 × 17 | 111,227.4 | 117,661.0 | 1.06× slower |
| stack: rank 3, bool, contiguous, axis=1 **NumPy wins** | 576 × 3 × 5 | 7,921.8 | 8,360.2 | 1.06× slower |
| argmin: axis=0, width 9, float64, stepped, irregular **NumPy wins** | 4,097 × 9 | 62,312.7 | 65,695.6 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 82.0 | 86.3 | 1.05× slower |
| argmin: axis=0, width 9, float64, stepped, periodic **NumPy wins** | 4,097 × 9 | 62,412.3 | 65,649.7 | 1.05× slower |
| argmax: axis=0, width 4, float64, stepped, irregular **NumPy wins** | 4,097 × 4 | 20,243.5 | 21,253.7 | 1.05× slower |
| argmax: axis=0, width 32, float64, packed, irregular **NumPy wins** | 4,097 × 32 | 275,831.7 | 289,275.7 | 1.05× slower |
| argmax: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 8,925.6 | 9,331.7 | 1.05× slower |
| argmin: axis=0, width 4, float64, columns, irregular **NumPy wins** | 4,097 × 4 | 5,473.5 | 5,718.3 | 1.04× slower |
| argmax: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 512 × 17 | 8,983.2 | 9,366.1 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 82.5 | 86.0 | 1.04× slower |
| argmax: axis=0, width 17, float64, packed, periodic **NumPy wins** | 512 × 17 | 8,967.0 | 9,331.3 | 1.04× slower |
| Arguments: rollaxis start **NumPy wins** | 512 × 1 × 3, float64 | 745.3 | 774.5 | 1.04× slower |
| 2D reflected subtraction **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 3,296.0 | 3,418.5 | 1.04× slower |
| argmin: axis=0, width 17, float64, packed, periodic **NumPy wins** | 4,097 × 17 | 113,689.0 | 117,869.3 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.4 | 86.4 | 1.04× slower |
| argmax: axis=0, width 17, float64, packed, irregular **NumPy wins** | 512 × 17 | 8,992.3 | 9,312.4 | 1.04× slower |
| argmax: axis=0, width 8, float64, stepped, irregular **NumPy wins** | 4,097 × 8 | 58,980.7 | 61,021.0 | 1.03× slower |
| argmin: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 4,097 × 17 | 113,354.3 | 117,119.4 | 1.03× slower |
| argmax: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 4,097 × 64 | 834,399.7 | 862,057.7 | 1.03× slower |
| argmax: axis=0, width 3, float64, stepped, periodic **NumPy wins** | 4,097 × 3 | 13,804.0 | 14,218.1 | 1.03× slower |
| argmax: axis=0, width 8, float64, stepped, periodic **NumPy wins** | 4,097 × 8 | 59,185.3 | 60,942.3 | 1.03× slower |
| argmin: axis=0, width 64, float64, columns, periodic **NumPy wins** | 4,097 × 64 | 75,916.0 | 78,131.6 | 1.03× slower |
| argmax: axis=0, width 32, float64, reversed, periodic **NumPy wins** | 512 × 32 | 19,300.8 | 19,801.3 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.5 | 85.7 | 1.03× slower |
| argmin: axis=0, width 32, float64, stepped, irregular **NumPy wins** | 512 × 32 | 22,523.8 | 23,088.5 | 1.03× slower |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 8,765.2 | 8,962.6 | 1.02× slower |
| argmax: axis=0, width 4, float64, columns, irregular **NumPy wins** | 4,097 × 4 | 5,500.8 | 5,622.5 | 1.02× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 26,020.1 | 26,454.4 | 1.02× slower |
| argmin: axis=0, width 2, float64, columns, irregular **NumPy wins** | 4,097 × 2 | 3,034.2 | 3,075.2 | 1.01× slower |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 4,595.5 | 4,647.0 | 1.01× slower |
| argmin: axis=0, width 3, float64, columns, irregular **NumPy wins** | 4,097 × 3 | 4,054.6 | 4,097.0 | 1.01× slower |
| Output reuse: stack: rank 1, bool, column, axis=1 **Below 2.0×** | 4,097 elements | 4,590.8 | 4,636.9 | 1.01× slower |
| Output reuse: stack: rank 1, bool, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,596.3 | 4,635.0 | 1.01× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 14,069.3 | 14,126.7 | 1.00× slower |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 8,857.8 | 8,887.2 | 1.00× slower |
| argmax: axis=0, width 3, float64, columns, irregular **NumPy wins** | 4,097 × 3 | 4,137.7 | 4,146.9 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 46.9 | 47.0 | 1.00× slower |
| argmin: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 222,650.0 | 222,493.7 | 1.00× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 12,654.1 | 12,641.2 | 1.00× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 26,431.4 | 26,361.1 | 1.00× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 36,791.4 | 36,615.3 | 1.00× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 220,842.7 | 219,786.0 | 1.00× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 20,975.0 | 20,865.6 | 1.01× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 10,292.3 | 10,215.9 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 47.9 | 47.4 | 1.01× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 1,451.1 | 1,436.0 | 1.01× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,690.8 | 4,640.3 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,862.0 | 40,406.0 | 1.01× faster |
| Arguments: rollaxis start | 8 × 1 × 3, float64 | 726.4 | 717.8 | 1.01× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,663,739.7 | 1,641,536.3 | 1.01× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 22,169.4 | 21,857.4 | 1.01× faster |
| arcsinh | 1,024 elements | 16,670.6 | 16,434.4 | 1.01× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 37,012.0 | 36,485.3 | 1.01× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,287.7 | 5,208.3 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 12,750.5 | 12,533.1 | 1.02× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,243.6 | 16,946.1 | 1.02× faster |
| power | 1,024 elements | 16,729.5 | 16,437.1 | 1.02× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,304.1 | 5,207.6 | 1.02× faster |
| sinh | 1,024 elements | 13,954.2 | 13,696.2 | 1.02× faster |
| pow | 1,024 elements | 16,739.4 | 16,426.4 | 1.02× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 512 × 3 × 9 | 14,052.9 | 13,788.1 | 1.02× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,365.5 | 5,262.5 | 1.02× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 24,967.8 | 24,485.5 | 1.02× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 512 × 3 × 9 | 14,438.0 | 14,154.4 | 1.02× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 10,607.7 | 10,381.2 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,345.4 | 40,447.0 | 1.02× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 47,053.3 | 46,003.3 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,176.5 | 48,986.5 | 1.02× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 11,515.5 | 11,232.8 | 1.03× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 38,177.7 | 37,186.0 | 1.03× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 38,291.0 | 37,279.7 | 1.03× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 77,873.4 | 75,809.7 | 1.03× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 19,844.7 | 19,310.7 | 1.03× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 38,196.7 | 37,159.7 | 1.03× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,534,574.3 | 1,488,058.0 | 1.03× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 19,042.0 | 18,464.4 | 1.03× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 18,244.1 | 17,684.9 | 1.03× faster |
| expm1 | 1,024 elements | 7,503.8 | 7,269.0 | 1.03× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 20,090.7 | 19,445.4 | 1.03× faster |
| arctan | 1,024 elements | 6,244.7 | 6,041.6 | 1.03× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 46,900.3 | 45,367.0 | 1.03× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 89,208.9 | 86,278.5 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,934.0 | 17,340.0 | 1.03× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 19,080.7 | 18,428.7 | 1.04× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 3,390.1 | 3,272.1 | 1.04× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 19,252.8 | 18,580.5 | 1.04× faster |
| minimum | 35,937 × 1, float64 | 14,820.9 | 14,292.2 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,539.5 | 20,769.5 | 1.04× faster |
| sin | 1,024 elements | 6,867.7 | 6,619.8 | 1.04× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 3,412.5 | 3,282.9 | 1.04× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 40,534.7 | 38,965.0 | 1.04× faster |
| log | 1,024 elements | 6,166.4 | 5,927.5 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,683.5 | 20,842.0 | 1.04× faster |
| 2D reflected remainder | 48 × 64 int64, reversed, scalar 17 | 25,660.0 | 24,658.5 | 1.04× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 1,363,719.0 | 1,308,147.0 | 1.04× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,877,158.3 | 1,800,313.7 | 1.04× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 47,892.3 | 45,926.7 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 218.4 | 209.3 | 1.04× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,862.5 | 19,029.9 | 1.04× faster |
| 2D reflected remainder | 48 × 64 int64, contiguous, scalar 17 | 24,928.5 | 23,872.6 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 25,229.5 | 24,151.5 | 1.04× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 51,345.0 | 49,130.5 | 1.05× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,633.1 | 4,432.9 | 1.05× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,608.3 | 4,404.7 | 1.05× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 37,519.7 | 35,849.3 | 1.05× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,815.5 | 20,832.9 | 1.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,099.0 | 17,281.5 | 1.05× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,376.5 | 24,225.4 | 1.05× faster |
| log1p | 1,024 elements | 8,418.4 | 8,036.1 | 1.05× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 76,699.3 | 73,210.3 | 1.05× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 40,538.6 | 38,677.7 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,652.0 | 20,649.5 | 1.05× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,109.0 | 21,071.0 | 1.05× faster |
| arctan2 | 1,024 elements | 16,667.1 | 15,875.5 | 1.05× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 47,838.7 | 45,529.3 | 1.05× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 512 × 3 × 9 | 14,467.1 | 13,764.4 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 20,028.1 | 19,036.1 | 1.05× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 22,628.7 | 21,481.3 | 1.05× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 11,215.2 | 10,638.5 | 1.05× faster |
| tan | 1,024 elements | 8,237.4 | 7,810.1 | 1.05× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 725.1 | 687.4 | 1.05× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 3,020.7 | 2,862.8 | 1.06× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,636.5 | 1,550.0 | 1.06× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,376.4 | 5,088.6 | 1.06× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,518.4 | 5,221.0 | 1.06× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 20,207.2 | 19,115.8 | 1.06× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,667.0 | 4,409.7 | 1.06× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 4,896.5 | 4,622.0 | 1.06× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 10,775.9 | 10,169.2 | 1.06× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,810.5 | 4,536.1 | 1.06× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,871.6 | 1,764.6 | 1.06× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,530.6 | 5,210.6 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,856.8 | 60,033.5 | 1.06× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,113.5 | 1,046.5 | 1.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,210.5 | 19,916.0 | 1.06× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 512 × 32 | 19,670.0 | 18,457.8 | 1.07× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,796.0 | 26,072.0 | 1.07× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 512 × 17 | 3,521.0 | 3,301.9 | 1.07× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 9,494.9 | 8,901.9 | 1.07× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 20,111.8 | 18,839.9 | 1.07× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 78,045.0 | 73,072.3 | 1.07× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,917.2 | 4,601.6 | 1.07× faster |
| Array method: tolist | 1,024 elements | 13,810.8 | 12,923.7 | 1.07× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 13,599.1 | 12,706.1 | 1.07× faster |
| arccos | 1,024 elements | 6,383.6 | 5,963.1 | 1.07× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 4,859.3 | 4,537.8 | 1.07× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,517.7 | 2,350.3 | 1.07× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,503.4 | 2,335.1 | 1.07× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 512 × 32 | 19,780.2 | 18,414.8 | 1.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,124.1 | 17,801.1 | 1.07× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,827.0 | 17,522.5 | 1.07× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,461.4 | 5,080.8 | 1.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,131.0 | 17,784.0 | 1.08× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 9,176.9 | 8,522.4 | 1.08× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,766.5 | 4,422.5 | 1.08× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 81,127.0 | 75,105.3 | 1.08× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,075.6 | 64,832.0 | 1.08× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,530.0 | 5,111.5 | 1.08× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 32,660.7 | 30,187.0 | 1.08× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,648.3 | 5,220.1 | 1.08× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,188,948.0 | 1,098,148.8 | 1.08× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 266.8 | 246.1 | 1.08× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 9,779.4 | 9,020.7 | 1.08× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 645.8 | 595.5 | 1.08× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,845.5 | 17,357.0 | 1.09× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,551.7 | 2,346.7 | 1.09× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 19,268.5 | 17,710.0 | 1.09× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 39,571.4 | 36,319.0 | 1.09× faster |
| log10 | 1,024 elements | 9,450.8 | 8,669.7 | 1.09× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 42,197.0 | 38,680.3 | 1.09× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 10,053.9 | 9,210.4 | 1.09× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 32,769.6 | 30,019.3 | 1.09× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 19,417.5 | 17,775.5 | 1.09× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 13,810.4 | 12,631.4 | 1.09× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 9,879.7 | 9,033.6 | 1.09× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 9,153.8 | 8,367.1 | 1.09× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 32,731.3 | 29,843.0 | 1.10× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 58,769.6 | 53,565.0 | 1.10× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,971.7 | 9,083.1 | 1.10× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 33,204.3 | 30,193.4 | 1.10× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 6,314.2 | 5,740.2 | 1.10× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 512 × 8 | 5,099.7 | 4,634.3 | 1.10× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 10,007.1 | 9,090.9 | 1.10× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 82,117.4 | 74,572.7 | 1.10× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 11,253.0 | 10,218.3 | 1.10× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,096.5 | 19,156.5 | 1.10× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,536.4 | 2,302.9 | 1.10× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 10,122.9 | 9,189.9 | 1.10× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,647.0 | 5,125.8 | 1.10× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,627.8 | 5,100.3 | 1.10× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 59,090.4 | 53,549.0 | 1.10× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 25,506.5 | 23,113.9 | 1.10× faster |
| sin out **Below 2.0×** | 512 elements | 4,070.0 | 3,688.2 | 1.10× faster |
| arcsin | 1,024 elements | 6,265.0 | 5,674.8 | 1.10× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 4,988.9 | 4,507.2 | 1.11× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,203,689.6 | 1,084,852.0 | 1.11× faster |
| cos | 1,024 elements | 7,616.7 | 6,864.1 | 1.11× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 20,238.5 | 18,229.2 | 1.11× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 932.5 | 839.9 | 1.11× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,357.3 | 4,823.7 | 1.11× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,098.1 | 1,888.1 | 1.11× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 512 × 32 | 19,691.8 | 17,719.3 | 1.11× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 11,262.3 | 10,118.3 | 1.11× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,275.6 | 1,145.9 | 1.11× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 508.1 | 456.1 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 135.9 | 122.0 | 1.11× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 14,334.3 | 12,859.0 | 1.11× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 35,937 × 2 × 3 | 239,299.8 | 214,599.2 | 1.12× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,206,946.6 | 1,081,780.0 | 1.12× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 490.7 | 439.8 | 1.12× faster |
| log2 | 1,024 elements | 7,502.9 | 6,713.3 | 1.12× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 5,104.5 | 4,560.8 | 1.12× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 140.2 | 125.2 | 1.12× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 5,087.1 | 4,538.7 | 1.12× faster |
| Array method: tolist | 3 elements | 124.7 | 111.2 | 1.12× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 824,730.3 | 735,545.0 | 1.12× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 787,080.8 | 701,506.0 | 1.12× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,419.5 | 4,826.3 | 1.12× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 445.2 | 396.3 | 1.12× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 9,994.0 | 8,892.0 | 1.12× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,614.9 | 2,326.0 | 1.12× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,200.3 | 1,956.8 | 1.12× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,630.1 | 2,339.0 | 1.12× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 22,415.8 | 19,933.8 | 1.12× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,028.5 | 914.0 | 1.13× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 14,340.0 | 12,738.6 | 1.13× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,298.9 | 9,147.9 | 1.13× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 512 × 17 | 3,551.6 | 3,154.5 | 1.13× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 6,469.3 | 5,744.0 | 1.13× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 782,624.2 | 694,038.4 | 1.13× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 388,482.9 | 344,265.6 | 1.13× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 131,939.3 | 116,832.3 | 1.13× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 10,398.3 | 9,203.9 | 1.13× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 6,138.5 | 5,424.4 | 1.13× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 5,425.3 | 4,791.5 | 1.13× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 10,127.0 | 8,938.7 | 1.13× faster |
| Arguments: identity dtype | 512 × 512, int64 | 43,235.0 | 38,158.7 | 1.13× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 535.6 | 472.0 | 1.13× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 956.0 | 842.1 | 1.14× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 512 × 32 | 19,673.0 | 17,327.7 | 1.14× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,624.3 | 2,310.1 | 1.14× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,263.8 | 2,872.9 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 125.2 | 110.2 | 1.14× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 2,019.6 | 1,772.9 | 1.14× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,632.4 | 2,309.8 | 1.14× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 38,282.3 | 33,541.3 | 1.14× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 3,438,359.7 | 3,012,051.3 | 1.14× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 463.7 | 405.9 | 1.14× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 5,435.6 | 4,755.2 | 1.14× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 274,195.3 | 239,859.3 | 1.14× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 388,653.5 | 339,927.1 | 1.14× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,543.4 | 6,597.0 | 1.14× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,242.9 | 4,583.9 | 1.14× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 38,147.0 | 33,349.0 | 1.14× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 273,847.0 | 239,351.3 | 1.14× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,526.1 | 6,568.5 | 1.15× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 38,230.3 | 33,340.6 | 1.15× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 8,605.2 | 7,502.7 | 1.15× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,064.4 | 928.1 | 1.15× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 294,524.7 | 256,758.6 | 1.15× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 292,829.7 | 255,088.7 | 1.15× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 40,494.3 | 35,233.3 | 1.15× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 17,027.0 | 14,814.5 | 1.15× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,236,725.4 | 1,075,355.4 | 1.15× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 7,618.4 | 6,609.5 | 1.15× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 453.5 | 393.4 | 1.15× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 108,417.7 | 93,987.3 | 1.15× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 477.0 | 413.1 | 1.15× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 237,567.0 | 205,455.0 | 1.16× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 22,041.8 | 19,056.3 | 1.16× faster |
| Arguments: array copy | 512 × 3, float64 | 140.2 | 121.2 | 1.16× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 18,559.8 | 16,035.1 | 1.16× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 40,550.0 | 35,032.0 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,744.4 | 2,369.3 | 1.16× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 7,651.9 | 6,596.5 | 1.16× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 518,271.6 | 446,547.2 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 286.7 | 246.8 | 1.16× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 107,800.3 | 92,785.3 | 1.16× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 6,633.7 | 5,709.0 | 1.16× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 42,269.0 | 36,370.7 | 1.16× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 276,086.0 | 237,546.7 | 1.16× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,952.0 | 5,110.7 | 1.16× faster |
| Arguments: array copy | 8 × 3, float64 | 128.2 | 109.8 | 1.17× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 995.5 | 852.0 | 1.17× faster |
| Array method: reshape | 1,024 elements | 208.9 | 178.5 | 1.17× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 11,550.4 | 9,860.3 | 1.17× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 442.6 | 377.8 | 1.17× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 130,839.3 | 111,612.3 | 1.17× faster |
| exp | 1,024 elements | 6,052.7 | 5,159.2 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 176.5 | 150.5 | 1.17× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 5,543.9 | 4,719.6 | 1.17× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 5,562.4 | 4,727.3 | 1.18× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 145,197.0 | 123,373.7 | 1.18× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 145,289.3 | 123,394.0 | 1.18× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 2,273.9 | 1,930.2 | 1.18× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,540.0 | 14,877.0 | 1.18× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 20,696.2 | 17,540.5 | 1.18× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 145,670.0 | 123,429.7 | 1.18× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 **Below 2.0×** | 4,097 × 3 | 41,180.4 | 34,865.4 | 1.18× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 122,553.3 | 103,735.0 | 1.18× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 126,914.7 | 107,082.3 | 1.19× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 2,266.6 | 1,902.0 | 1.19× faster |
| divmod | 1,024 elements | 10,282.6 | 8,622.6 | 1.19× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 5,636.9 | 4,724.0 | 1.19× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 20,265.7 | 16,970.0 | 1.19× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 916.1 | 767.0 | 1.19× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 5,661.7 | 4,736.5 | 1.20× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 2,265.8 | 1,892.3 | 1.20× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,178.7 | 1,817.2 | 1.20× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 2,292.4 | 1,910.7 | 1.20× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 9,705.4 | 8,087.8 | 1.20× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,915.8 | 6,592.5 | 1.20× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 2,268.2 | 1,888.9 | 1.20× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 5,334.8 | 4,426.1 | 1.21× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 2,286.0 | 1,896.6 | 1.21× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 8,838.7 | 7,330.4 | 1.21× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,570.2 | 3,788.8 | 1.21× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,531.0 | 4,580.6 | 1.21× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 8,998.8 | 7,447.0 | 1.21× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 62,667.6 | 51,786.7 | 1.21× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,341.4 | 5,231.4 | 1.21× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 149,684.0 | 123,364.0 | 1.21× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 609,592.7 | 502,287.3 | 1.21× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 8,027.1 | 6,611.0 | 1.21× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,188.5 | 1,800.2 | 1.22× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 83,459.3 | 68,604.3 | 1.22× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 83,466.4 | 68,536.0 | 1.22× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 5,416.0 | 4,446.0 | 1.22× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 83,409.0 | 68,391.7 | 1.22× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 9,251.1 | 7,585.0 | 1.22× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 83,428.3 | 68,373.7 | 1.22× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 4,989.1 | 4,086.8 | 1.22× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 95,174.6 | 77,878.7 | 1.22× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 47,011.3 | 38,459.2 | 1.22× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 3,595,033.0 | 2,938,581.3 | 1.22× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 4,624.0 | 3,777.2 | 1.22× faster |
| Array method: tobytes | 3 elements | 106.8 | 87.1 | 1.23× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 3,207.3 | 2,609.1 | 1.23× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 47,037.3 | 38,246.0 | 1.23× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 46,918.0 | 38,117.7 | 1.23× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,237.5 | 1,817.0 | 1.23× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 17,088.5 | 13,865.0 | 1.23× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,219.7 | 1,800.5 | 1.23× faster |
| 2D reflected true division | 48 × 64 int64, reversed, scalar 17 | 4,849.0 | 3,932.0 | 1.23× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 14,207.6 | 11,511.4 | 1.23× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 **Below 2.0×** | 4,097 × 3 | 42,985.4 | 34,824.6 | 1.23× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 14,172.4 | 11,481.1 | 1.23× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,675.7 | 3,783.9 | 1.24× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 14,062.3 | 11,380.0 | 1.24× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,246.2 | 1,817.1 | 1.24× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 **Below 2.0×** | 4,097 × 3 | 43,089.4 | 34,851.6 | 1.24× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,236.5 | 1,808.0 | 1.24× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 3,198.8 | 2,585.0 | 1.24× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 5,813.5 | 4,692.0 | 1.24× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 560,370.0 | 451,969.0 | 1.24× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,358,769.4 | 1,095,169.6 | 1.24× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 3,405.7 | 2,744.3 | 1.24× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 14,384.6 | 11,581.1 | 1.24× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 4,716.6 | 3,795.6 | 1.24× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 614,304.6 | 494,121.7 | 1.24× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 6,348.4 | 5,106.4 | 1.24× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 47,754.3 | 38,386.7 | 1.24× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,474.2 | 4,400.0 | 1.24× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 12,939.8 | 10,383.4 | 1.25× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 107,152.3 | 85,974.7 | 1.25× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,282.8 | 1,831.0 | 1.25× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 14,468.9 | 11,600.1 | 1.25× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,388.7 | 4,316.7 | 1.25× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 276,354.3 | 221,041.7 | 1.25× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 843,682.3 | 674,716.0 | 1.25× faster |
| Array method: transpose | 1,024 elements | 259.2 | 207.2 | 1.25× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 22,386.2 | 17,880.0 | 1.25× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 47,989.7 | 38,310.0 | 1.25× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,264.4 | 1,806.3 | 1.25× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 1,539.1 | 1,226.3 | 1.26× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 125,377.3 | 99,886.0 | 1.26× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,282.1 | 1,815.7 | 1.26× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 14,256.7 | 11,335.2 | 1.26× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 107,842.3 | 85,708.3 | 1.26× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 17,383.2 | 13,812.7 | 1.26× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 125,302.4 | 99,331.3 | 1.26× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,300.2 | 1,821.8 | 1.26× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 **Below 2.0×** | 576 × 3 × 5 | 22,585.3 | 17,871.6 | 1.26× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 5,805.1 | 4,590.3 | 1.26× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,380,749.2 | 1,090,765.4 | 1.27× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 22,691.4 | 17,895.8 | 1.27× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,006.0 | 1,582.0 | 1.27× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,327.0 | 1,831.2 | 1.27× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 22,846.4 | 17,931.7 | 1.27× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 19,998.4 | 15,687.4 | 1.27× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,136.5 | 2,455.6 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,297.8 | 45,627.2 | 1.28× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 702.0 | 549.1 | 1.28× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 9,698.2 | 7,578.9 | 1.28× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,333.2 | 1,820.7 | 1.28× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,169.6 | 1,685.9 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,347.3 | 9,580.5 | 1.29× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 583,686.8 | 452,760.8 | 1.29× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 72,691.3 | 56,379.6 | 1.29× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 13,190.9 | 10,225.1 | 1.29× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 3,468.6 | 2,686.4 | 1.29× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 577,397.0 | 446,788.8 | 1.29× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 577,602.8 | 446,923.8 | 1.29× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,029.0 | 1,568.0 | 1.29× faster |
| Column-major output: add | 16 × 8, float64, transposed | 519.4 | 401.3 | 1.29× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 94,721.0 | 73,181.0 | 1.29× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 632,958.0 | 488,671.3 | 1.30× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 547,364.4 | 422,180.6 | 1.30× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 145,884.7 | 112,506.0 | 1.30× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 64,726.3 | 49,867.1 | 1.30× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 65,145.7 | 50,082.7 | 1.30× faster |
| Array method: transpose | 3 elements | 265.6 | 204.0 | 1.30× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,379.1 | 1,826.5 | 1.30× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 132,670.7 | 101,819.3 | 1.30× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 15,559.3 | 11,913.3 | 1.31× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,403.1 | 9,492.6 | 1.31× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 3,173.0 | 2,426.4 | 1.31× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 7,504.5 | 5,733.3 | 1.31× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 15,511.7 | 11,844.1 | 1.31× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 23,482.4 | 17,922.0 | 1.31× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 572,351.6 | 436,730.6 | 1.31× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 14,219.8 | 10,839.0 | 1.31× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,129.6 | 10,762.8 | 1.31× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 14,252.5 | 10,846.7 | 1.31× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,126.1 | 10,748.4 | 1.31× faster |
| square | 3 elements | 385.4 | 292.7 | 1.32× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,013.5 | 769.6 | 1.32× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 985.9 | 748.5 | 1.32× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,246.0 | 3,222.6 | 1.32× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 711.0 | 539.3 | 1.32× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,314.9 | 3,266.7 | 1.32× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 5,985.3 | 4,525.8 | 1.32× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 49,535.7 | 37,421.0 | 1.32× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,284.8 | 1,724.6 | 1.32× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 12,144.5 | 9,165.2 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 156.6 | 118.0 | 1.33× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 640,301.3 | 481,557.3 | 1.33× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 590.4 | 443.7 | 1.33× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 69,746.3 | 52,378.3 | 1.33× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 12,039.1 | 9,039.8 | 1.33× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 49,877.3 | 37,438.0 | 1.33× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 94,357.0 | 70,791.0 | 1.33× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 70,004.0 | 52,503.3 | 1.33× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 69,947.6 | 52,453.0 | 1.33× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 564.2 | 423.0 | 1.33× faster |
| Array method: reshape | 3 elements | 208.2 | 155.9 | 1.34× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 69,598.3 | 52,117.0 | 1.34× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,071.0 | 801.5 | 1.34× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 10,766.6 | 8,054.1 | 1.34× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 268.8 | 200.9 | 1.34× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 2,168.6 | 1,620.0 | 1.34× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 3,239.9 | 2,416.7 | 1.34× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 9,419.1 | 7,025.8 | 1.34× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 9,976.9 | 7,438.5 | 1.34× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 10,913.6 | 8,131.4 | 1.34× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 7,106.3 | 5,292.6 | 1.34× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 9,440.9 | 7,030.8 | 1.34× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 17,336.4 | 12,908.0 | 1.34× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 6,085.4 | 4,530.2 | 1.34× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 50,162.7 | 37,324.3 | 1.34× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 17,287.9 | 12,843.6 | 1.35× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 92,969.3 | 69,013.7 | 1.35× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 3,261.3 | 2,420.5 | 1.35× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 49,922.0 | 37,015.3 | 1.35× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 10,813.6 | 8,015.5 | 1.35× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 10,939.7 | 8,108.8 | 1.35× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 490.4 | 362.8 | 1.35× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 665.4 | 491.4 | 1.35× faster |
| Arguments: empty dtype | 8 × 3, int64 | 264.0 | 194.6 | 1.36× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 7,426.1 | 5,470.0 | 1.36× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 661,019.6 | 485,644.3 | 1.36× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 19,996.4 | 14,645.4 | 1.37× faster |
| Arguments: astype copy | 8 × 3, float64 | 145.1 | 106.2 | 1.37× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 3,314.5 | 2,423.3 | 1.37× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 5,236.4 | 3,825.4 | 1.37× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,630.5 | 1,190.5 | 1.37× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,527.0 | 1,113.5 | 1.37× faster |
| Output reuse: square **Below 2.0×** | 8 × 3, float64 | 327.6 | 238.9 | 1.37× faster |
| Output reuse: trunc **Below 2.0×** | 8 × 3, float64 | 330.2 | 240.5 | 1.37× faster |
| sqrt | 1,024 elements | 1,183.6 | 861.9 | 1.37× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 20,056.1 | 14,574.6 | 1.38× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 578,610.4 | 420,450.8 | 1.38× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 15,379.9 | 11,173.1 | 1.38× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 667,044.9 | 483,957.8 | 1.38× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 20,592.7 | 14,905.6 | 1.38× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 15,424.6 | 11,164.0 | 1.38× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,344,555.4 | 969,995.2 | 1.39× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 3,015.9 | 2,174.5 | 1.39× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 998.5 | 719.0 | 1.39× faster |
| Array method: ravel | 1,024 elements | 139.5 | 100.4 | 1.39× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 1,833.1 | 1,319.1 | 1.39× faster |
| Arguments: ravel multi index modes | 8 elements | 983.6 | 706.9 | 1.39× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 50,246.4 | 36,108.7 | 1.39× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 846,550.1 | 608,356.1 | 1.39× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 20,293.0 | 14,581.6 | 1.39× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 50,011.6 | 35,898.0 | 1.39× faster |
| Array method: ravel | 3 elements | 140.1 | 100.5 | 1.39× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 50,339.7 | 36,042.7 | 1.40× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 850,470.9 | 608,923.7 | 1.40× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 573,708.6 | 410,446.2 | 1.40× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 15,377.6 | 10,996.5 | 1.40× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 38,418.2 | 27,469.6 | 1.40× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 38,403.1 | 27,438.2 | 1.40× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 648,533.2 | 463,321.9 | 1.40× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 89,938.2 | 64,247.5 | 1.40× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 1,394.4 | 992.9 | 1.40× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 15,413.9 | 10,941.5 | 1.41× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 66,429.7 | 47,090.3 | 1.41× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 146,397.0 | 103,624.7 | 1.41× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 563,812.4 | 399,063.5 | 1.41× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 2,790.3 | 1,973.6 | 1.41× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,377,348.4 | 974,154.4 | 1.41× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 844,610.5 | 596,512.7 | 1.42× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 3,870.8 | 2,731.2 | 1.42× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 3,045.6 | 2,148.5 | 1.42× faster |
| arange: float stop | 10,000 elements | 5,537.4 | 3,883.6 | 1.43× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,369,278.4 | 959,514.8 | 1.43× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 8,388.1 | 5,877.5 | 1.43× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 7,671.3 | 5,374.4 | 1.43× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 67,411.7 | 47,225.3 | 1.43× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 574,473.0 | 402,326.6 | 1.43× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 136,468.7 | 95,550.0 | 1.43× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 154,469.7 | 108,126.7 | 1.43× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 565,884.1 | 396,107.5 | 1.43× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 67,315.3 | 47,012.0 | 1.43× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,582.4 | 1,101.4 | 1.44× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 12,579.4 | 8,747.5 | 1.44× faster |
| arange: integer step float dtype | 10,000 elements | 5,541.1 | 3,849.9 | 1.44× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 14,929.9 | 10,364.8 | 1.44× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,483.5 | 2,417.7 | 1.44× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 12,550.4 | 8,708.0 | 1.44× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,520.8 | 2,437.6 | 1.44× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 3,860.7 | 2,672.7 | 1.44× faster |
| ceil | 1,024 elements | 613.4 | 424.1 | 1.45× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 19,980.9 | 13,785.3 | 1.45× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 66,582.7 | 45,931.7 | 1.45× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 338.9 | 233.4 | 1.45× faster |
| arange: descending float | 10,000 elements | 5,589.2 | 3,843.5 | 1.45× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 66,445.4 | 45,690.0 | 1.45× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 66,228.7 | 45,514.7 | 1.46× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 12,203.6 | 8,385.4 | 1.46× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,088,102.0 | 747,075.8 | 1.46× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 854,665.2 | 586,739.7 | 1.46× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 668,042.7 | 458,453.5 | 1.46× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 306,634.6 | 210,409.6 | 1.46× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 305,619.6 | 209,690.0 | 1.46× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 12,226.5 | 8,385.7 | 1.46× faster |
| arange: fractional step | 10,000 elements | 5,598.6 | 3,836.7 | 1.46× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 68,979.0 | 47,248.3 | 1.46× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 512 × 3 × 9 | 20,639.3 | 14,128.9 | 1.46× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,118.4 | 8,292.7 | 1.46× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,181.9 | 8,330.5 | 1.46× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,089,738.0 | 745,116.2 | 1.46× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 50,470.7 | 34,507.0 | 1.46× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,262.8 | 2,228.1 | 1.46× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,415,055.6 | 966,320.0 | 1.46× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,103,436.2 | 752,805.0 | 1.47× faster |
| float64 | scalar 3 | 133.6 | 91.0 | 1.47× faster |
| Output reuse: subtract **Below 2.0×** | 512 × 3, float64 | 901.5 | 613.9 | 1.47× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 321.2 | 218.7 | 1.47× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 66,382.3 | 45,172.3 | 1.47× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 955.8 | 649.6 | 1.47× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 50,166.7 | 34,086.0 | 1.47× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,253.4 | 2,209.5 | 1.47× faster |
| floor | 1,024 elements | 624.1 | 423.6 | 1.47× faster |
| arange: float dtype | 10,000 elements | 5,530.3 | 3,753.5 | 1.47× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 10,824.1 | 7,332.8 | 1.48× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,100,011.4 | 744,481.4 | 1.48× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 7,673.7 | 5,191.3 | 1.48× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,873.5 | 8,700.6 | 1.48× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 4,566.0 | 3,084.3 | 1.48× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 **Below 2.0×** | 576 × 3 | 7,954.9 | 5,370.7 | 1.48× faster |
| float64 | scalar 1,024 | 133.7 | 90.1 | 1.48× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 390,658.4 | 263,029.3 | 1.49× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 17,648.6 | 11,878.4 | 1.49× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,427.5 | 959.5 | 1.49× faster |
| Array method: astype | 1,024 elements | 767.1 | 514.9 | 1.49× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 8,447.8 | 5,669.6 | 1.49× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 8,386.9 | 5,618.8 | 1.49× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 8,453.5 | 5,659.3 | 1.49× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 96,371.6 | 64,456.5 | 1.50× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 8,384.6 | 5,606.5 | 1.50× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 9,605.7 | 6,419.5 | 1.50× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 **Below 2.0×** | 576 × 3 | 8,029.5 | 5,366.1 | 1.50× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 2,955.0 | 1,974.2 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,410.0 | 942.0 | 1.50× faster |
| isfinite | 1,024 elements | 632.0 | 421.9 | 1.50× faster |
| Output reuse: multiply **Below 2.0×** | 512 × 3, float64 | 922.5 | 615.1 | 1.50× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 153,079.7 | 101,962.0 | 1.50× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 17,804.0 | 11,857.5 | 1.50× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 1,512.1 | 1,006.5 | 1.50× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 **Below 2.0×** | 576 × 3 | 8,117.9 | 5,396.6 | 1.50× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 634.7 | 421.9 | 1.50× faster |
| Arguments: ravel multi index modes | 512 elements | 3,609.7 | 2,398.6 | 1.50× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,897.5 | 1,260.8 | 1.51× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 10,409.1 | 6,906.7 | 1.51× faster |
| integer divide | 1,024 elements, int64 | 2,355.9 | 1,563.2 | 1.51× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 153,938.3 | 102,089.0 | 1.51× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 7,571.6 | 5,020.5 | 1.51× faster |
| Output reuse: add **Below 2.0×** | 512 × 3, float64 | 909.7 | 603.2 | 1.51× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 151,689.0 | 100,460.3 | 1.51× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 151,703.3 | 100,399.3 | 1.51× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 14,886.6 | 9,841.0 | 1.51× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 14,900.0 | 9,846.0 | 1.51× faster |
| Arguments: full array fill | 8 × 3, float64 | 652.7 | 431.3 | 1.51× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,897.5 | 1,253.1 | 1.51× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 461,767.4 | 304,537.4 | 1.52× faster |
| Array method: all | 1,024 elements | 1,261.1 | 831.6 | 1.52× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 10,477.8 | 6,896.7 | 1.52× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,908.3 | 1,255.8 | 1.52× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 857,183.6 | 564,021.4 | 1.52× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 19,981.0 | 13,142.4 | 1.52× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 154,533.0 | 101,584.7 | 1.52× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 14,739.0 | 9,681.4 | 1.52× faster |
| integer true divide | 1,024 elements, int64 | 2,384.4 | 1,564.9 | 1.52× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 154,392.7 | 101,236.7 | 1.53× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 14,813.7 | 9,709.5 | 1.53× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,923.4 | 1,257.7 | 1.53× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 4,097 × 3 × 9 | 156,060.0 | 102,026.0 | 1.53× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 887,896.0 | 579,192.8 | 1.53× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 3,580.0 | 2,334.5 | 1.53× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,940.8 | 1,263.7 | 1.54× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 13,821.1 | 8,998.7 | 1.54× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,815.3 | 3,132.1 | 1.54× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,383.0 | 899.5 | 1.54× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 149,601.7 | 97,264.7 | 1.54× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 14,057.7 | 9,138.7 | 1.54× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 8,646.6 | 5,618.6 | 1.54× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 156,417.6 | 101,561.7 | 1.54× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 12,634.6 | 8,198.0 | 1.54× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,944.5 | 1,261.6 | 1.54× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 10,391.9 | 6,740.0 | 1.54× faster |
| arange: bool | 2 elements | 286.9 | 186.1 | 1.54× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,597.3 | 58,724.4 | 1.54× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 156,154.0 | 101,211.6 | 1.54× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 14,913.0 | 9,662.5 | 1.54× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 14,686.0 | 9,514.9 | 1.54× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 10,215.5 | 6,618.2 | 1.54× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 156,473.6 | 101,280.7 | 1.54× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 150,466.3 | 97,370.0 | 1.55× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 155,899.6 | 100,834.7 | 1.55× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,322.0 | 855.0 | 1.55× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 581.6 | 376.0 | 1.55× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 13,959.5 | 9,013.7 | 1.55× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,796.2 | 3,096.8 | 1.55× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 450.8 | 290.7 | 1.55× faster |
| logical and: int64 / float scalar first | 10,000 elements | 13,988.6 | 9,016.0 | 1.55× faster |
| sqrt out **Below 2.0×** | 512 elements | 811.0 | 522.7 | 1.55× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 8,587.2 | 5,525.0 | 1.55× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 14,762.6 | 9,495.9 | 1.55× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 556.0 | 356.9 | 1.56× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 12,647.2 | 8,116.8 | 1.56× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 52,762.0 | 33,858.7 | 1.56× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 9,686.7 | 6,213.0 | 1.56× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,119.6 | 1,359.4 | 1.56× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 2,425.5 | 1,552.0 | 1.56× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,954.1 | 1,249.8 | 1.56× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 10,421.3 | 6,660.8 | 1.56× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 7,366.5 | 4,707.3 | 1.56× faster |
| normalize | 1,024 elements | 2,718.7 | 1,736.5 | 1.57× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 1,261.4 | 805.6 | 1.57× faster |
| divide | 1,024 elements | 976.5 | 623.6 | 1.57× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 2,010.2 | 1,281.4 | 1.57× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 383,442.8 | 244,290.1 | 1.57× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 495,633.4 | 315,691.5 | 1.57× faster |
| logical and: int64 / float scalar | 10,000 elements | 14,127.9 | 8,993.9 | 1.57× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 154,796.3 | 98,524.0 | 1.57× faster |
| iterable | 3 elements | 130.7 | 83.1 | 1.57× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 20,116.9 | 12,793.4 | 1.57× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 28,779.9 | 18,287.8 | 1.57× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 155,908.7 | 99,059.7 | 1.57× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 94,969.5 | 60,304.2 | 1.57× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 530,195.4 | 336,327.2 | 1.58× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 50,179.0 | 31,795.0 | 1.58× faster |
| subtract | 1,024 elements | 755.6 | 478.4 | 1.58× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 14,892.7 | 9,428.0 | 1.58× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 14,878.5 | 9,417.2 | 1.58× faster |
| Output reuse: floor divide **Below 2.0×** | 8 × 3, float64 | 793.5 | 502.0 | 1.58× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 558.8 | 353.5 | 1.58× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 593.3 | 375.2 | 1.58× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 531,833.6 | 335,958.4 | 1.58× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,576.4 | 6,679.2 | 1.58× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,970.7 | 1,244.3 | 1.58× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 2,000.8 | 1,262.5 | 1.58× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 14,392.1 | 9,071.2 | 1.59× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 34,321.8 | 21,629.4 | 1.59× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 615.6 | 387.8 | 1.59× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 145,734.7 | 91,680.7 | 1.59× faster |
| true divide | 1,024 elements | 988.9 | 622.0 | 1.59× faster |
| iterable | 1,024 elements | 133.3 | 83.8 | 1.59× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 155,623.7 | 97,824.3 | 1.59× faster |
| Output reuse: assign int to bool **Below 2.0×** | 576 elements | 462.6 | 290.6 | 1.59× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,674.6 | 6,698.3 | 1.59× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,447.9 | 1,535.7 | 1.59× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 7,496.2 | 4,700.2 | 1.59× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 61,149.6 | 38,324.4 | 1.60× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 489.7 | 306.5 | 1.60× faster |
| where | 1,024 elements | 1,688.7 | 1,056.7 | 1.60× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 551,529.8 | 345,103.8 | 1.60× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 512 × 3 × 9 | 20,156.4 | 12,594.6 | 1.60× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 7,604.4 | 4,750.9 | 1.60× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 632.4 | 394.2 | 1.60× faster |
| minimum | 512 × 1, float64 | 616.3 | 383.6 | 1.61× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 550,064.2 | 342,294.0 | 1.61× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 154,971.3 | 96,409.3 | 1.61× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 355,890.2 | 221,181.7 | 1.61× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,670.2 | 6,630.6 | 1.61× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 20,195.1 | 12,538.0 | 1.61× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 548,214.2 | 340,346.4 | 1.61× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 2,284.7 | 1,418.2 | 1.61× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,254.5 | 3,881.1 | 1.61× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 6,361.1 | 3,945.5 | 1.61× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 5,191.1 | 3,219.0 | 1.61× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 4,097 × 9 | 50,283.3 | 31,160.3 | 1.61× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 7,687.5 | 4,755.6 | 1.62× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,358.0 | 55,844.7 | 1.62× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,429.3 | 55,884.0 | 1.62× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,288.0 | 3,885.5 | 1.62× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 4,097 × 9 | 50,594.0 | 31,255.0 | 1.62× faster |
| Arguments: empty dtype | 512 × 3, int64 | 334.6 | 206.7 | 1.62× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,748.0 | 6,635.6 | 1.62× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 552,267.8 | 340,769.6 | 1.62× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 107,604.4 | 66,274.3 | 1.62× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 50,290.0 | 30,912.3 | 1.63× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 11,184.8 | 6,868.8 | 1.63× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 13,147.0 | 8,066.1 | 1.63× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 20,441.1 | 12,536.6 | 1.63× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 20,234.1 | 12,405.8 | 1.63× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 7,709.1 | 4,721.9 | 1.63× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,061.6 | 649.9 | 1.63× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,394.1 | 851.8 | 1.64× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 1,975.8 | 1,206.5 | 1.64× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 20,463.0 | 12,488.0 | 1.64× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 76,401.3 | 46,622.0 | 1.64× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 566.9 | 345.9 | 1.64× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 5,065.7 | 3,088.8 | 1.64× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 12,752.8 | 7,774.5 | 1.64× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 273,082.4 | 166,470.1 | 1.64× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 90,410.3 | 55,107.3 | 1.64× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 50,642.7 | 30,837.7 | 1.64× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 145,828.7 | 88,704.3 | 1.64× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 12,596.9 | 7,661.2 | 1.64× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 50,444.3 | 30,678.7 | 1.64× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,439.0 | 875.0 | 1.64× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 273,620.1 | 166,373.4 | 1.64× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 512 × 3 × 9 | 20,034.9 | 12,174.8 | 1.65× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 76,329.6 | 46,379.7 | 1.65× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 489.9 | 297.5 | 1.65× faster |
| arange: bool | 1 elements | 278.0 | 168.8 | 1.65× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 50,222.3 | 30,456.7 | 1.65× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 7,334.1 | 4,445.3 | 1.65× faster |
| arange: integer step | 10,000 elements | 3,420.8 | 2,073.1 | 1.65× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,295.0 | 1,390.4 | 1.65× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 146,561.7 | 88,738.3 | 1.65× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,693.4 | 2,235.3 | 1.65× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 19,992.6 | 12,095.7 | 1.65× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,545.7 | 6,376.8 | 1.65× faster |
| Arguments: repeat counts | 8 × 3, float64 | 806.9 | 487.8 | 1.65× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 4,097 × 9 | 50,269.3 | 30,382.3 | 1.65× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 4,097 × 3 × 9 | 145,896.0 | 88,178.0 | 1.65× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 76,267.4 | 46,090.0 | 1.65× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,407.6 | 850.6 | 1.65× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 4,097 × 9 | 50,461.7 | 30,472.0 | 1.66× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,244.0 | 1,354.9 | 1.66× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 4,097 × 3 × 9 | 146,221.7 | 88,183.3 | 1.66× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 146,585.4 | 88,386.3 | 1.66× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 565.6 | 341.0 | 1.66× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 5,040.5 | 3,038.6 | 1.66× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 50,383.3 | 30,361.0 | 1.66× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 12,262.1 | 7,387.3 | 1.66× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 12,593.0 | 7,584.6 | 1.66× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 77,123.6 | 46,429.7 | 1.66× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 4,978.1 | 2,996.8 | 1.66× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 19,869.4 | 11,957.2 | 1.66× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 107,463.0 | 64,598.0 | 1.66× faster |
| integer negative | 1,024 elements, int64 | 556.9 | 334.5 | 1.66× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 467.0 | 280.1 | 1.67× faster |
| abs | 1,024 elements | 639.0 | 383.2 | 1.67× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 7,563.5 | 4,535.0 | 1.67× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 134,438.7 | 80,543.3 | 1.67× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 12,675.3 | 7,591.1 | 1.67× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 575.2 | 344.4 | 1.67× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 12,381.1 | 7,398.4 | 1.67× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 90,341.7 | 53,930.7 | 1.68× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 560,031.8 | 334,285.6 | 1.68× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 12,624.6 | 7,533.5 | 1.68× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 463,480.6 | 276,562.6 | 1.68× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 135,027.6 | 80,517.3 | 1.68× faster |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 21,190.2 | 12,631.1 | 1.68× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 7,260.0 | 4,327.3 | 1.68× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,330.0 | 792.5 | 1.68× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 50,760.3 | 30,240.7 | 1.68× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 574,494.6 | 342,229.4 | 1.68× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 2,993.6 | 1,782.4 | 1.68× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 148,797.7 | 88,572.7 | 1.68× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 7,595.8 | 4,520.6 | 1.68× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 370,105.7 | 220,250.0 | 1.68× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 5,036.1 | 2,995.8 | 1.68× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 148,595.0 | 88,332.0 | 1.68× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 544.6 | 323.7 | 1.68× faster |
| absolute | 1,024 elements | 646.0 | 383.8 | 1.68× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 12,823.6 | 7,616.8 | 1.68× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,866,604.2 | 1,108,619.2 | 1.68× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 136,014.7 | 80,703.0 | 1.69× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 165,857.3 | 98,315.0 | 1.69× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 20,602.9 | 12,195.4 | 1.69× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 20,415.1 | 12,080.6 | 1.69× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 135,884.0 | 80,366.0 | 1.69× faster |
| argsort | 16 × 64, bool, strided axis 0 | 14,316.4 | 8,464.4 | 1.69× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 12,797.5 | 7,565.3 | 1.69× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 7,609.8 | 4,497.6 | 1.69× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 12,222.6 | 7,223.4 | 1.69× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 4,858.0 | 2,870.4 | 1.69× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 13,191.9 | 7,793.9 | 1.69× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 105,905.0 | 62,548.7 | 1.69× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 705.0 | 416.4 | 1.69× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 9,525.1 | 5,625.2 | 1.69× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 512 × 9 | 7,616.5 | 4,494.5 | 1.69× faster |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,342.4 | 5,510.9 | 1.70× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 12,365.4 | 7,285.3 | 1.70× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 36,327.4 | 21,402.0 | 1.70× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 5,190.9 | 3,057.8 | 1.70× faster |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,457.4 | 5,564.3 | 1.70× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,406.5 | 826.5 | 1.70× faster |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,397.4 | 5,515.4 | 1.70× faster |
| Column-major output: less | 128 × 256, float64, transposed | 9,570.9 | 5,615.8 | 1.70× faster |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,412.4 | 5,522.2 | 1.70× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 33,293.4 | 19,519.7 | 1.71× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 366,779.1 | 214,986.4 | 1.71× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 7,582.3 | 4,443.0 | 1.71× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 20,032.4 | 11,738.4 | 1.71× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,477.3 | 865.4 | 1.71× faster |
| in-place floor divide | 1,024 elements | 1,967.0 | 1,150.5 | 1.71× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 9,605.3 | 5,604.6 | 1.71× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 18,095.1 | 10,558.3 | 1.71× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,770.3 | 5,116.0 | 1.71× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 512 × 3 × 9 | 20,644.3 | 12,038.0 | 1.71× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,240.3 | 3,053.9 | 1.72× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 7,303.7 | 4,254.7 | 1.72× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 90,621.7 | 52,778.3 | 1.72× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 548.8 | 319.5 | 1.72× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 31,556.4 | 18,358.9 | 1.72× faster |
| nvarray | 3 elements | 169.8 | 98.7 | 1.72× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 17,860.8 | 10,384.8 | 1.72× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 7,538.1 | 4,382.6 | 1.72× faster |
| nvarray | 1,024 elements | 292.4 | 170.0 | 1.72× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,467.5 | 853.0 | 1.72× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 **Below 2.0×** | 576 × 3 | 7,573.6 | 4,400.1 | 1.72× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,775.8 | 2,192.9 | 1.72× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,371.5 | 796.5 | 1.72× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 722.8 | 419.6 | 1.72× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 484.1 | 281.0 | 1.72× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 9,847.8 | 5,714.2 | 1.72× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,477.0 | 856.0 | 1.73× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,117.0 | 1,226.8 | 1.73× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 2,473.4 | 1,432.7 | 1.73× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 9,673.1 | 5,602.9 | 1.73× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 7,918.3 | 4,580.4 | 1.73× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 679.3 | 392.7 | 1.73× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 31,328.5 | 18,105.4 | 1.73× faster |
| arange: integer step float dtype | 576 elements | 789.9 | 456.4 | 1.73× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 7,057.2 | 4,077.1 | 1.73× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 106,702.8 | 61,624.7 | 1.73× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 4,097 × 9 | 52,743.3 | 30,436.4 | 1.73× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 634.4 | 365.9 | 1.73× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 2,081,892.4 | 1,200,603.4 | 1.73× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 22,049.9 | 12,714.0 | 1.73× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 428,873.9 | 247,179.1 | 1.74× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 2,082,796.6 | 1,199,495.6 | 1.74× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 12,875.0 | 7,411.2 | 1.74× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 1,619.0 | 931.9 | 1.74× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 **Below 2.0×** | 576 × 3 | 7,708.3 | 4,434.3 | 1.74× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 31,344.5 | 18,026.1 | 1.74× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 429,834.2 | 247,106.6 | 1.74× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,104,523.0 | 1,209,394.8 | 1.74× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 3,159.5 | 1,814.9 | 1.74× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,341.8 | 11,684.6 | 1.74× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,578.3 | 52,029.3 | 1.74× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,485.9 | 853.5 | 1.74× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 710.8 | 408.1 | 1.74× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 5,196.2 | 2,982.8 | 1.74× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 22,112.1 | 12,691.8 | 1.74× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 90,614.0 | 51,972.0 | 1.74× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 430,093.1 | 246,677.9 | 1.74× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 5,083.3 | 2,915.4 | 1.74× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 8 by 35,937 × 1, float64/float64 | 385,383.0 | 220,657.4 | 1.75× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 21,827.1 | 12,494.7 | 1.75× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 379,787.9 | 217,360.8 | 1.75× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 466.0 | 266.7 | 1.75× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 12,953.3 | 7,409.4 | 1.75× faster |
| random.rand | 1,024 elements | 6,240.2 | 3,569.4 | 1.75× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 22,669.0 | 12,966.6 | 1.75× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 7,805.6 | 4,464.2 | 1.75× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,395.0 | 797.8 | 1.75× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,256.8 | 718.6 | 1.75× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 7,784.0 | 4,449.8 | 1.75× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 22,655.7 | 12,951.3 | 1.75× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 4,097 × 3 × 9 | 155,273.3 | 88,736.6 | 1.75× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 21,896.1 | 12,510.1 | 1.75× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 35,937 × 1 by 8, float64/float64 | 386,373.6 | 220,679.2 | 1.75× faster |
| integer operator.negative | 1,024 elements, int64 | 593.4 | 338.7 | 1.75× faster |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,671.1 | 5,519.2 | 1.75× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 9 by 35,937 × 1, float64/float64 | 428,697.2 | 244,610.4 | 1.75× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 816.8 | 465.8 | 1.75× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 7,886.4 | 4,492.8 | 1.76× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 7,885.3 | 4,489.3 | 1.76× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 512 × 3 × 9 | 19,977.7 | 11,372.1 | 1.76× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 22,458.5 | 12,782.9 | 1.76× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 597.9 | 340.2 | 1.76× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 155,906.9 | 88,687.8 | 1.76× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 5,288.8 | 3,008.2 | 1.76× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 9,889.3 | 5,624.6 | 1.76× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 6,238.4 | 3,544.7 | 1.76× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 6,782.6 | 3,853.3 | 1.76× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 389,003.0 | 220,840.7 | 1.76× faster |
| zeros | 3 elements | 169.6 | 96.2 | 1.76× faster |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,700.0 | 5,502.2 | 1.76× faster |
| 2D divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 914.2 | 517.2 | 1.77× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 22,658.6 | 12,814.0 | 1.77× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 6,369.2 | 3,596.5 | 1.77× faster |
| Arguments: tobytes order | 512 × 3, float64 | 946.3 | 534.2 | 1.77× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 426,350.0 | 240,659.5 | 1.77× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 6,569.3 | 3,707.7 | 1.77× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 6,791.9 | 3,826.2 | 1.78× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 576 elements | 454.1 | 255.8 | 1.78× faster |
| Output reuse: remainder **Below 2.0×** | 8 × 3, float64 | 770.2 | 433.4 | 1.78× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 36,095.4 | 20,308.9 | 1.78× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 6,408.0 | 3,605.3 | 1.78× faster |
| size | 1,024 elements | 218.2 | 122.7 | 1.78× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 2,118.5 | 1,190.8 | 1.78× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 156,893.8 | 88,188.0 | 1.78× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 20,404.6 | 11,464.1 | 1.78× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 582.5 | 326.9 | 1.78× faster |
| empty | 3 elements | 169.7 | 95.2 | 1.78× faster |
| 2D true divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 920.9 | 516.6 | 1.78× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 5,899.6 | 3,308.4 | 1.78× faster |
| size | 3 elements | 217.5 | 121.9 | 1.78× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 38,204.8 | 21,409.2 | 1.78× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 512 × 3 × 9 | 21,243.2 | 11,903.7 | 1.78× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 7,552.0 | 4,225.3 | 1.79× faster |
| zeros | 1,024 elements | 321.2 | 179.7 | 1.79× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 7,731.8 | 4,323.1 | 1.79× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 146,623.4 | 81,964.0 | 1.79× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 11,575.3 | 6,464.1 | 1.79× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 **Below 2.0×** | 4,097 elements | 5,872.3 | 3,277.6 | 1.79× faster |
| sinh | 3 elements | 409.9 | 228.7 | 1.79× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 11,559.4 | 6,447.9 | 1.79× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 386,148.6 | 215,310.4 | 1.79× faster |
| arcsinh | 3 elements | 419.4 | 233.8 | 1.79× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 272,533.2 | 151,888.5 | 1.79× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 50,188.0 | 27,965.0 | 1.79× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 363,995.2 | 202,628.6 | 1.80× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 4,037,969.0 | 2,247,203.8 | 1.80× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,255.7 | 2,924.4 | 1.80× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 31,573.6 | 17,557.6 | 1.80× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 273,708.1 | 152,185.7 | 1.80× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 5,892.6 | 3,272.7 | 1.80× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 62,614.5 | 34,771.1 | 1.80× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 1,679.5 | 932.5 | 1.80× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 34,032.1 | 18,891.6 | 1.80× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 1,666.0 | 924.5 | 1.80× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,248,189.8 | 1,800,047.2 | 1.80× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,188.7 | 1,212.9 | 1.80× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 4,097 × 9 | 50,279.7 | 27,795.3 | 1.81× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 2,541.2 | 1,403.5 | 1.81× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 2,814.6 | 1,554.5 | 1.81× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 50,600.7 | 27,918.6 | 1.81× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,826.5 | 7,072.0 | 1.81× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 11,891.1 | 6,552.0 | 1.81× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 23,486.5 | 12,918.6 | 1.82× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 33,964.8 | 18,675.2 | 1.82× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 13,729.6 | 7,546.5 | 1.82× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 524.2 | 288.1 | 1.82× faster |
| Output reuse: right shift **Below 2.0×** | 512 × 3, int64 | 1,144.8 | 629.1 | 1.82× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,779.6 | 11,408.0 | 1.82× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 34,361.0 | 18,862.6 | 1.82× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 680.6 | 373.4 | 1.82× faster |
| empty | 1,024 elements | 212.2 | 116.4 | 1.82× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 146,419.7 | 80,316.3 | 1.82× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 4,097 × 9 | 50,652.3 | 27,779.0 | 1.82× faster |
| Column-major output: add | 128 × 256, int64, transposed | 13,663.4 | 7,488.6 | 1.82× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 4,097 × 3 × 9 | 146,120.3 | 80,066.3 | 1.82× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,318.5 | 3,461.0 | 1.83× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 20,407.7 | 11,165.1 | 1.83× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 23,464.5 | 12,835.8 | 1.83× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 4,097 × 3 × 9 | 146,576.3 | 80,041.7 | 1.83× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 5,937.0 | 3,236.6 | 1.83× faster |
| add | 3 elements | 398.0 | 216.9 | 1.83× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,644.1 | 4,165.5 | 1.84× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 6,885.4 | 3,747.4 | 1.84× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 100,948.5 | 54,922.6 | 1.84× faster |
| Array method: max | 1,024 elements | 715.9 | 389.3 | 1.84× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 390,283.2 | 212,191.1 | 1.84× faster |
| Arguments: empty like shape | 8 × 3, float64 | 378.6 | 205.7 | 1.84× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,387.0 | 753.5 | 1.84× faster |
| Array method: min | 1,024 elements | 719.5 | 390.7 | 1.84× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 512 × 9 | 7,625.1 | 4,140.0 | 1.84× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 4,688.0 | 2,545.1 | 1.84× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 13,708.5 | 7,441.0 | 1.84× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 11,691.2 | 6,336.1 | 1.85× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 388,148.1 | 210,133.5 | 1.85× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 2,113.7 | 1,144.1 | 1.85× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 505.7 | 273.7 | 1.85× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 13,093.1 | 7,084.7 | 1.85× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,023.4 | 3,798.3 | 1.85× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,914.8 | 6,981.3 | 1.85× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 2,643.2 | 1,428.7 | 1.85× faster |
| less equal | 1,024 elements | 584.1 | 315.7 | 1.85× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 7,755.8 | 4,191.8 | 1.85× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 592.3 | 319.9 | 1.85× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 13,735.9 | 7,414.5 | 1.85× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 512 × 9 | 7,630.7 | 4,117.4 | 1.85× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 333.2 | 179.7 | 1.85× faster |
| equal | 1,024 elements | 588.2 | 316.9 | 1.86× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,525.1 | 7,283.1 | 1.86× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 464,546.4 | 249,860.1 | 1.86× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 364,002.6 | 195,775.0 | 1.86× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,153.4 | 620.3 | 1.86× faster |
| isinf | 1,024 elements | 616.7 | 331.5 | 1.86× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,762.1 | 7,391.1 | 1.86× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 13,073.2 | 7,014.1 | 1.86× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 8 by 512 × 1, float64/float64 | 6,818.1 | 3,656.5 | 1.86× faster |
| integer maximum | 1,024 elements, int64 | 680.9 | 364.4 | 1.87× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 42,989.4 | 22,984.3 | 1.87× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 3,341.1 | 1,786.2 | 1.87× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 512 × 9 | 7,616.1 | 4,070.4 | 1.87× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 6,043.7 | 3,229.4 | 1.87× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 6,532.0 | 3,488.9 | 1.87× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 512 × 9 | 7,601.1 | 4,051.6 | 1.88× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 7,754.2 | 4,132.8 | 1.88× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 32,470.1 | 17,304.6 | 1.88× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,866.9 | 2,593.6 | 1.88× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,340.0 | 713.9 | 1.88× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 14,069.0 | 7,488.9 | 1.88× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,201.8 | 1,704.2 | 1.88× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 32,912.4 | 17,514.7 | 1.88× faster |
| log1p | 3 elements | 396.0 | 210.5 | 1.88× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 85,490.3 | 45,415.0 | 1.88× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 5,930.9 | 3,148.6 | 1.88× faster |
| Column-major output: add | 16 × 8, int64, transposed | 573.1 | 304.2 | 1.88× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,811.4 | 7,329.5 | 1.88× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,167.5 | 619.4 | 1.88× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 2,935.6 | 1,556.3 | 1.89× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 2,048.5 | 1,084.5 | 1.89× faster |
| argsort | 64 × 64, bool, strided axis 0 | 28,389.8 | 15,023.0 | 1.89× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 **Below 2.0×** | 4,097 elements | 6,076.9 | 3,215.1 | 1.89× faster |
| log10 | 3 elements | 397.3 | 210.1 | 1.89× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 22,933.5 | 12,120.0 | 1.89× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 36,286.1 | 19,168.4 | 1.89× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 5,913.2 | 3,123.6 | 1.89× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 2,134.2 | 1,126.9 | 1.89× faster |
| frombuffer.writable | 3 elements | 253.6 | 133.8 | 1.90× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 32,442.2 | 17,118.4 | 1.90× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 596.7 | 314.8 | 1.90× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 3,345.3 | 1,764.6 | 1.90× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 512 × 1 by 9, float64/float64 | 7,588.9 | 4,002.6 | 1.90× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 3,380.8 | 1,781.3 | 1.90× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 10,105.4 | 5,323.3 | 1.90× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,831.2 | 7,284.7 | 1.90× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 698.4 | 367.4 | 1.90× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 23,736.1 | 12,479.3 | 1.90× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 512 × 1 by 8, float64/float64 | 6,928.3 | 3,641.9 | 1.90× faster |
| expm1 | 3 elements | 391.6 | 205.8 | 1.90× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 23,728.2 | 12,463.3 | 1.90× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 576 × 3 | 3,245.4 | 1,702.9 | 1.91× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 512 × 3 × 9 | 20,631.1 | 10,825.0 | 1.91× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 5,949.7 | 3,120.8 | 1.91× faster |
| Output reuse: sqrt **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 955.5 | 500.3 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,241.6 | 1,696.7 | 1.91× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,135.4 | 593.6 | 1.91× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 512 × 9 | 7,441.0 | 3,883.8 | 1.92× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 533.2 | 278.0 | 1.92× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 9 by 512 × 1, float64/float64 | 7,695.4 | 4,012.3 | 1.92× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 6,338.1 | 3,304.3 | 1.92× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 512 × 3 × 9 | 20,671.7 | 10,776.3 | 1.92× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 5,962.8 | 3,107.7 | 1.92× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 373,404.2 | 194,401.8 | 1.92× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 596.5 | 310.3 | 1.92× faster |
| Output reuse: greater **Below 2.0×** | 16 × 8, float64, column-major input and output | 595.6 | 309.8 | 1.92× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 25,319.3 | 13,163.3 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,206.2 | 1,666.3 | 1.92× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 4,851.1 | 2,520.5 | 1.92× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,178.8 | 612.0 | 1.93× faster |
| arcsin | 3 elements | 388.5 | 201.7 | 1.93× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 3,820.0 | 1,982.6 | 1.93× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 10,323.9 | 5,358.1 | 1.93× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 2,707.6 | 1,405.0 | 1.93× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 374,053.8 | 194,031.8 | 1.93× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 6,174.6 | 3,201.0 | 1.93× faster |
| arctan | 3 elements | 389.1 | 201.6 | 1.93× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 25,141.5 | 13,021.5 | 1.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,824.4 | 1,462.4 | 1.93× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 512 × 3 × 9 | 20,647.7 | 10,689.7 | 1.93× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 4,097 × 9 | 52,856.7 | 27,340.3 | 1.93× faster |
| trunc | 1,024 elements | 699.4 | 361.7 | 1.93× faster |
| multiply | 3 elements | 400.3 | 207.0 | 1.93× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 576 × 3 | 3,251.9 | 1,681.2 | 1.93× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 6,011.9 | 3,107.4 | 1.93× faster |
| signbit | 1,024 elements | 563.4 | 291.2 | 1.93× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 4,097 × 9 | 52,757.7 | 27,253.6 | 1.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,574.4 | 812.9 | 1.94× faster |
| greater equal | 1,024 elements | 559.8 | 289.0 | 1.94× faster |
| exp | 3 elements | 389.5 | 200.9 | 1.94× faster |
| Arguments: interp boundaries | 512 elements | 3,063.6 | 1,579.9 | 1.94× faster |
| cumprod | 1,024 elements | 5,124.7 | 2,639.1 | 1.94× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 512 × 3 × 9 | 19,896.7 | 10,240.9 | 1.94× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 576 × 3 | 3,302.5 | 1,699.4 | 1.94× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 13,784.3 | 7,087.9 | 1.94× faster |
| log | 3 elements | 389.1 | 199.9 | 1.95× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 768,460.4 | 394,654.0 | 1.95× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 6,004.3 | 3,080.7 | 1.95× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 4,097 × 3 × 9 | 155,305.3 | 79,627.3 | 1.95× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 4,053.8 | 2,077.1 | 1.95× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 4,097 × 3 × 9 | 154,936.7 | 79,382.3 | 1.95× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 6,610.0 | 3,386.5 | 1.95× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 31,687.1 | 16,230.6 | 1.95× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,382,903.8 | 708,335.0 | 1.95× faster |
| frombuffer.writable | 1,024 elements | 259.0 | 132.6 | 1.95× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,223.3 | 626.6 | 1.95× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 637.1 | 326.3 | 1.95× faster |
| subtract | 3 elements | 398.4 | 204.0 | 1.95× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 523.5 | 267.7 | 1.96× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,466.5 | 749.8 | 1.96× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 3,766.3 | 1,922.6 | 1.96× faster |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,033.8 | 5,121.2 | 1.96× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,124.6 | 573.9 | 1.96× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 9 | 52,744.0 | 26,899.4 | 1.96× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 4,685.9 | 2,389.7 | 1.96× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 6,168.8 | 3,142.0 | 1.96× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 786,941.0 | 400,746.2 | 1.96× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,125.5 | 573.1 | 1.96× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 13,615.7 | 6,933.4 | 1.96× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 21,515.9 | 10,953.6 | 1.96× faster |
| negative | 1,024 elements | 610.8 | 310.9 | 1.96× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 932.0 | 474.3 | 1.97× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 9 | 52,817.0 | 26,855.3 | 1.97× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 9,205.3 | 4,678.0 | 1.97× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,280.5 | 1,158.4 | 1.97× faster |
| Arguments: full like array fill | 8 × 3, float64 | 783.7 | 398.0 | 1.97× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 9,446.1 | 4,794.3 | 1.97× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 572.9 | 290.7 | 1.97× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 512 × 3 × 9 | 20,149.4 | 10,225.7 | 1.97× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 23,350.4 | 11,846.6 | 1.97× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 5,326.4 | 2,700.9 | 1.97× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 2,106.5 | 1,067.4 | 1.97× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 154,988.3 | 78,532.0 | 1.97× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 512.9 | 259.8 | 1.97× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,037.0 | 1,538.6 | 1.97× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 154,775.3 | 78,390.0 | 1.97× faster |
| log2 | 3 elements | 395.7 | 200.3 | 1.98× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,213.3 | 5,170.3 | 1.98× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,293.0 | 654.5 | 1.98× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,125.5 | 569.1 | 1.98× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,123.6 | 568.0 | 1.98× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 9,456.7 | 4,776.7 | 1.98× faster |
| 2D add with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 930.0 | 469.5 | 1.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,246.6 | 629.2 | 1.98× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 4,097 × 9 | 50,094.7 | 25,280.3 | 1.98× faster |
| greater | 1,024 elements | 572.4 | 288.7 | 1.98× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 7,605.8 | 3,833.8 | 1.98× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 9,273.8 | 4,674.5 | 1.98× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 3,757.2 | 1,893.7 | 1.98× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 23,470.5 | 11,817.6 | 1.99× faster |
| concatenate | 1,024 elements | 1,103.6 | 555.6 | 1.99× faster |
| 2D subtract with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 952.6 | 479.4 | 1.99× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 6,037.3 | 3,037.2 | 1.99× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 7,404.0 | 3,724.2 | 1.99× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 3,782.8 | 1,901.4 | 1.99× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 598.7 | 300.9 | 1.99× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 14,094.0 | 7,078.4 | 1.99× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 335,037.0 | 168,252.6 | 1.99× faster |
| squeeze | 1 × 16 × 64 | 299.3 | 150.3 | 1.99× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,564.2 | 785.1 | 1.99× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 9,297.6 | 4,656.2 | 2.00× faster |
| sin out **Below 2.0×** | 8 elements | 458.2 | 229.5 | 2.00× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,307.8 | 654.3 | 2.00× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 19,834.4 | 9,911.8 | 2.00× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 4,097 × 9 | 50,316.7 | 25,141.4 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,985.1 | 1,489.3 | 2.00× faster |
| integer multiply | 1,024 elements, int64 | 752.9 | 375.5 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,255.5 | 626.2 | 2.00× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 9,278.4 | 4,625.0 | 2.01× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 599.3 | 298.5 | 2.01× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 31,910.1 | 15,888.6 | 2.01× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,161.2 | 577.4 | 2.01× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 10,329.8 | 5,136.0 | 2.01× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 4,097 × 9 | 24,507.6 | 12,172.0 | 2.01× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 4,107.1 | 2,039.0 | 2.01× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 446.1 | 221.2 | 2.02× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 4,008.4 | 1,987.4 | 2.02× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,028.5 | 1,500.4 | 2.02× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 5,114.4 | 2,532.5 | 2.02× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 617.0 | 305.1 | 2.02× faster |
| not equal | 1,024 elements | 591.8 | 292.4 | 2.02× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,067.5 | 527.3 | 2.02× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 4,128.1 | 2,038.8 | 2.02× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,227.8 | 606.4 | 2.02× faster |
| Column-major output: square | 128 × 256, float64, transposed | 10,316.1 | 5,091.7 | 2.03× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 207,087.0 | 102,206.1 | 2.03× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,772.6 | 1,861.8 | 2.03× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 6,159.0 | 3,039.1 | 2.03× faster |
| Arguments: empty like shape | 512 × 3, float64 | 439.6 | 216.8 | 2.03× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 424,719.6 | 209,386.0 | 2.03× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,187.2 | 1,077.9 | 2.03× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 207,007.7 | 101,894.0 | 2.03× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 9,328.0 | 4,589.4 | 2.03× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 7,587.7 | 3,732.5 | 2.03× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 11,780.7 | 5,793.3 | 2.03× faster |
| arctan2 | 3 elements | 435.4 | 214.1 | 2.03× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,326.9 | 652.5 | 2.03× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 953.6 | 468.8 | 2.03× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 638.7 | 313.9 | 2.03× faster |
| less | 1,024 elements | 588.4 | 289.2 | 2.03× faster |
| empty like | 3 elements | 284.5 | 139.8 | 2.03× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,796.6 | 882.5 | 2.04× faster |
| isclose | 128 × 128, strided int64, broadcast column | 70,705.9 | 34,726.6 | 2.04× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,275.7 | 626.5 | 2.04× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 4,097 × 3 × 9 | 145,814.7 | 71,581.0 | 2.04× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 5,025.9 | 2,464.9 | 2.04× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,071.8 | 1,505.4 | 2.04× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,289.2 | 631.6 | 2.04× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 4,097 × 3 | 9,159.4 | 4,487.1 | 2.04× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 23,656.2 | 11,584.9 | 2.04× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 4,350.2 | 2,130.2 | 2.04× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 453.3 | 221.9 | 2.04× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,047.2 | 1,490.4 | 2.04× faster |
| integer operator.subtract | 1,024 elements, int64 | 737.8 | 360.7 | 2.05× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 17,206.8 | 8,402.1 | 2.05× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 4,097 × 3 × 9 | 145,891.3 | 71,237.0 | 2.05× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,311.1 | 639.9 | 2.05× faster |
| arange: integer step | 576 elements | 679.6 | 331.6 | 2.05× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 390.8 | 190.7 | 2.05× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 4,350.0 | 2,122.6 | 2.05× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 20,141.9 | 9,828.0 | 2.05× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 2,676.6 | 1,305.6 | 2.05× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,243.1 | 606.2 | 2.05× faster |
| Column-major output: less | 16 × 8, float64, transposed | 571.8 | 278.8 | 2.05× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 17,225.2 | 8,398.2 | 2.05× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,312.7 | 639.8 | 2.05× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 50,382.0 | 24,524.0 | 2.05× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,017.5 | 982.0 | 2.05× faster |
| ndim | 3 elements | 179.1 | 87.2 | 2.05× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 9,096.8 | 4,426.0 | 2.06× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 14,018.5 | 6,816.1 | 2.06× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,354.3 | 2,601.4 | 2.06× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 21,880.6 | 10,627.9 | 2.06× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64, strided output | 10,473.4 | 5,084.2 | 2.06× faster |
| column stack | 1,024 elements | 2,739.6 | 1,329.6 | 2.06× faster |
| ndim | 1,024 elements | 179.5 | 87.1 | 2.06× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 546.5 | 265.0 | 2.06× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 513.5 | 249.0 | 2.06× faster |
| Arguments: interp period | 512 elements | 16,458.3 | 7,973.9 | 2.06× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,507.4 | 1,698.3 | 2.07× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 5,168.3 | 2,502.3 | 2.07× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,807.7 | 1,843.1 | 2.07× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 891,809.0 | 431,608.2 | 2.07× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 50,171.7 | 24,275.0 | 2.07× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 4,649.7 | 2,247.8 | 2.07× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 565.4 | 273.1 | 2.07× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 925.2 | 446.8 | 2.07× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 20,187.7 | 9,748.8 | 2.07× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 136,452.6 | 65,850.7 | 2.07× faster |
| integer subtract | 1,024 elements, int64 | 652.5 | 314.3 | 2.08× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 538.8 | 259.4 | 2.08× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 10,381.4 | 4,998.9 | 2.08× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 16,900.5 | 8,133.9 | 2.08× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 929.5 | 447.2 | 2.08× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,223.4 | 588.3 | 2.08× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,262.4 | 606.5 | 2.08× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,466.3 | 1,664.9 | 2.08× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 30,886.6 | 14,827.0 | 2.08× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 613.1 | 294.3 | 2.08× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 4,055.5 | 1,945.0 | 2.09× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 5,175.4 | 2,480.7 | 2.09× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 559.1 | 267.4 | 2.09× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 12,729.4 | 6,085.0 | 2.09× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,337.4 | 639.3 | 2.09× faster |
| integer add | 1,024 elements, int64 | 657.8 | 314.4 | 2.09× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,136.5 | 1,976.5 | 2.09× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 84,822.7 | 40,518.7 | 2.09× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,206.2 | 2,007.0 | 2.10× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 497.7 | 237.2 | 2.10× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 146,059.7 | 69,619.0 | 2.10× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,456.8 | 694.0 | 2.10× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 145,933.7 | 69,495.0 | 2.10× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 4,042.7 | 1,922.3 | 2.10× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 136,712.3 | 64,988.0 | 2.10× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 136,512.7 | 64,883.0 | 2.10× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 428.0 | 203.4 | 2.10× faster |
| 3D vector addition | pre-existing rows | 428.1 | 203.4 | 2.10× faster |
| Arguments: bincount minlength | 8 elements | 444.5 | 211.2 | 2.10× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,281.6 | 2,034.0 | 2.10× faster |
| Output reuse: greater equal | 512 × 3, float64 | 741.7 | 352.3 | 2.11× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 90,446.0 | 42,965.4 | 2.11× faster |
| Array method: flatten | 3 elements | 247.8 | 117.7 | 2.11× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,188.3 | 564.2 | 2.11× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 136,541.7 | 64,811.0 | 2.11× faster |
| arange: descending float | 576 elements | 827.9 | 392.8 | 2.11× faster |
| arange: fractional step | 576 elements | 828.5 | 393.0 | 2.11× faster |
| 2D vector addition | pre-existing rows | 427.1 | 202.6 | 2.11× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 306,579.2 | 145,347.8 | 2.11× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 31,506.8 | 14,930.9 | 2.11× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 306,121.8 | 145,035.0 | 2.11× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 5,085.5 | 2,408.3 | 2.11× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 21,828.7 | 10,337.1 | 2.11× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 472.7 | 223.8 | 2.11× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,151.8 | 1,492.1 | 2.11× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 90,950.0 | 43,053.7 | 2.11× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 590.2 | 279.2 | 2.11× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,339.0 | 1,106.5 | 2.11× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 39,258.7 | 18,565.5 | 2.11× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 12,728.2 | 6,010.1 | 2.12× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 31,606.9 | 14,916.5 | 2.12× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 176,585.8 | 83,326.9 | 2.12× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 31,942.5 | 15,069.8 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,050.5 | 495.5 | 2.12× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 31,420.4 | 14,818.4 | 2.12× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,454.2 | 685.3 | 2.12× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 5,344.4 | 2,515.7 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,308.6 | 1,556.6 | 2.13× faster |
| Array method: copy | 3 elements | 242.8 | 114.2 | 2.13× faster |
| Output reuse: greater | 512 × 3, float64 | 742.6 | 349.1 | 2.13× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,027.1 | 482.8 | 2.13× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 4,640.2 | 2,180.3 | 2.13× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 40,447.1 | 18,997.2 | 2.13× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 646.8 | 303.7 | 2.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,316.7 | 617.9 | 2.13× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 176,429.6 | 82,754.5 | 2.13× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 21,749.0 | 10,199.9 | 2.13× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 573.5 | 268.7 | 2.13× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 4,097 × 9 | 25,754.3 | 12,057.3 | 2.14× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,464.7 | 685.6 | 2.14× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 4,783.7 | 2,238.7 | 2.14× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,374.8 | 643.2 | 2.14× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 31,501.4 | 14,734.3 | 2.14× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 10,314.5 | 4,823.1 | 2.14× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,340.7 | 626.8 | 2.14× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 628.4 | 293.7 | 2.14× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 4,036.6 | 1,885.2 | 2.14× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 40,400.4 | 18,853.8 | 2.14× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 4,068.5 | 1,897.2 | 2.14× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,417.0 | 660.4 | 2.15× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,562.7 | 42,198.7 | 2.15× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 697.6 | 325.0 | 2.15× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,844.0 | 42,285.7 | 2.15× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,588.7 | 42,159.0 | 2.15× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 4,684.3 | 2,180.0 | 2.15× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 31,872.9 | 14,832.5 | 2.15× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 513.8 | 239.0 | 2.15× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,994.1 | 1,392.3 | 2.15× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,018.4 | 473.4 | 2.15× faster |
| Column-major output: square | 16 × 8, float64, transposed | 502.3 | 233.5 | 2.15× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 2,724.0 | 1,266.2 | 2.15× faster |
| integer remainder | 3 elements, int64 | 405.0 | 188.2 | 2.15× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 31,819.9 | 14,785.7 | 2.15× faster |
| random.uniform | 1,024 elements | 7,937.1 | 3,687.6 | 2.15× faster |
| reshape | 1,024 elements | 640.6 | 297.3 | 2.15× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 1,654.5 | 767.5 | 2.16× faster |
| frombuffer | 1,024 elements | 259.4 | 120.3 | 2.16× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 12,727.4 | 5,901.4 | 2.16× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 21,688.4 | 10,054.0 | 2.16× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 12,969.9 | 6,010.6 | 2.16× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 12,814.8 | 5,933.4 | 2.16× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 4,101.5 | 1,898.5 | 2.16× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 90,637.0 | 41,945.0 | 2.16× faster |
| Arguments: transpose axes | 512 × 3, float64 | 469.6 | 217.3 | 2.16× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 3,939.4 | 1,822.4 | 2.16× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 7,105.4 | 3,286.6 | 2.16× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 1,017.5 | 470.5 | 2.16× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,092.1 | 504.8 | 2.16× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 5,272.2 | 2,436.0 | 2.16× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,098.0 | 506.2 | 2.17× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,048.3 | 482.7 | 2.17× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,907.4 | 41,851.7 | 2.17× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 91,059.0 | 41,908.7 | 2.17× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,848.0 | 2,230.8 | 2.17× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 5,381.7 | 2,475.9 | 2.17× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 493.6 | 227.0 | 2.17× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 12,699.7 | 5,832.0 | 2.18× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,189.4 | 546.2 | 2.18× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,021.0 | 468.8 | 2.18× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,258.2 | 1,953.0 | 2.18× faster |
| squared distance | 1,024 elements | 1,594.0 | 730.8 | 2.18× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 21,203.6 | 9,721.7 | 2.18× faster |
| integer mod | 3 elements, int64 | 411.1 | 188.2 | 2.18× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 31,800.0 | 14,557.6 | 2.18× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,285.7 | 588.2 | 2.19× faster |
| Array method: astype | 3 elements | 308.8 | 141.2 | 2.19× faster |
| frombuffer | 3 elements | 261.9 | 119.7 | 2.19× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 12,469.7 | 5,698.1 | 2.19× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 314,482.8 | 143,697.6 | 2.19× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,072.6 | 1,402.8 | 2.19× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 5,347.8 | 2,441.2 | 2.19× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 12,944.5 | 5,906.8 | 2.19× faster |
| tan | 3 elements | 362.2 | 165.1 | 2.19× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,113.6 | 506.8 | 2.20× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 32,247.4 | 14,669.9 | 2.20× faster |
| Output reuse: divide | 8 × 3, float64 | 568.0 | 258.3 | 2.20× faster |
| floor divide | 1,024 elements | 9,052.3 | 4,115.1 | 2.20× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 12,989.1 | 5,904.8 | 2.20× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 1,715.5 | 779.5 | 2.20× faster |
| 3D vector component-wise multiplication | pre-existing rows | 429.5 | 195.1 | 2.20× faster |
| Arguments: transpose axes | 8 × 3, float64 | 459.0 | 208.5 | 2.20× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 4,067.2 | 1,847.2 | 2.20× faster |
| Output reuse: add | 1,024 elements, packed float64 | 718.3 | 326.2 | 2.20× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 939.0 | 426.3 | 2.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,948.1 | 1,337.3 | 2.20× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 630.7 | 286.1 | 2.20× faster |
| 3D vector subtraction | pre-existing rows | 426.3 | 193.2 | 2.21× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 1,607.0 | 728.2 | 2.21× faster |
| Arguments: interp boundaries | 8 elements | 1,344.5 | 609.2 | 2.21× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 12,990.3 | 5,882.6 | 2.21× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 | 9,704.7 | 4,394.6 | 2.21× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 13,050.0 | 5,907.4 | 2.21× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 129,228.7 | 58,494.3 | 2.21× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 15,397.7 | 6,969.4 | 2.21× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 129,411.3 | 58,574.3 | 2.21× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 542.9 | 245.6 | 2.21× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 23,196.1 | 10,486.3 | 2.21× faster |
| 2D vector subtraction | pre-existing rows | 425.4 | 192.1 | 2.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,320.5 | 1,950.1 | 2.22× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 5,261.9 | 2,374.5 | 2.22× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,809.4 | 1,718.9 | 2.22× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 23,119.5 | 10,425.7 | 2.22× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 90,386.0 | 40,747.3 | 2.22× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 128,564.7 | 57,947.7 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 774.4 | 348.9 | 2.22× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 18,723.0 | 8,433.2 | 2.22× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 17,192.8 | 7,743.1 | 2.22× faster |
| searchsorted | 1,024 elements | 13,640.8 | 6,140.8 | 2.22× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 580.7 | 261.3 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 775.2 | 348.8 | 2.22× faster |
| where(condition): 1d | 8 elements | 369.3 | 166.1 | 2.22× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,858.3 | 835.9 | 2.22× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 938.5 | 422.0 | 2.22× faster |
| 2D vector component-wise multiplication | pre-existing rows | 428.9 | 192.8 | 2.22× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 716.1 | 321.8 | 2.23× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 22,181.9 | 9,967.5 | 2.23× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 129,957.3 | 58,326.0 | 2.23× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,118.9 | 501.9 | 2.23× faster |
| integer greater | 1,024 elements, int64 | 676.9 | 303.4 | 2.23× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 90,861.7 | 40,719.7 | 2.23× faster |
| operator.divmod | 3 elements | 985.1 | 441.4 | 2.23× faster |
| integer minimum | 1,024 elements, int64 | 766.7 | 343.5 | 2.23× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,121.1 | 501.7 | 2.23× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,322.2 | 1,486.2 | 2.24× faster |
| fmax | 1,024 elements | 798.0 | 356.8 | 2.24× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 4,097 elements | 3,989.2 | 1,783.4 | 2.24× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,573.1 | 2,042.9 | 2.24× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 7,728.0 | 3,451.1 | 2.24× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,141.1 | 1,401.3 | 2.24× faster |
| interp.periodic | 1,024 elements | 38,758.3 | 17,282.1 | 2.24× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,083.7 | 483.2 | 2.24× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 931.7 | 415.2 | 2.24× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 9,119.8 | 4,064.0 | 2.24× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 3,685.3 | 1,641.2 | 2.25× faster |
| integer less | 1,024 elements, int64 | 678.1 | 301.6 | 2.25× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,812,215.4 | 1,249,934.8 | 2.25× faster |
| Output reuse: degrees | 8 × 3, float64 | 340.5 | 151.3 | 2.25× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 11,676.2 | 5,186.6 | 2.25× faster |
| argmax | 1,024 elements | 1,139.9 | 505.9 | 2.25× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,085.4 | 481.7 | 2.25× faster |
| 2D tile | 48 × 64, reps (2, 3) | 9,046.1 | 4,012.2 | 2.25× faster |
| integer less equal | 1,024 elements, int64 | 679.7 | 301.1 | 2.26× faster |
| rint | 1,024 elements | 687.8 | 304.6 | 2.26× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 7,714.9 | 3,416.1 | 2.26× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 2,608.3 | 1,154.7 | 2.26× faster |
| Arguments: sort axis | 8 × 3, float64 | 1,035.6 | 458.4 | 2.26× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,806.0 | 1,684.0 | 2.26× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,120.5 | 495.7 | 2.26× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,051.9 | 465.3 | 2.26× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 4,097 elements | 4,050.2 | 1,791.1 | 2.26× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,805.8 | 5,216.9 | 2.26× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 2,636.1 | 1,164.8 | 2.26× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 16,889.8 | 7,461.7 | 2.26× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,820,531.2 | 1,245,945.6 | 2.26× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,105,479.5 | 488,320.2 | 2.26× faster |
| all | 1,024 elements | 1,917.0 | 846.6 | 2.26× faster |
| fmin | 1,024 elements | 804.6 | 355.2 | 2.26× faster |
| Array method: flatten | 1,024 elements | 417.9 | 184.5 | 2.27× faster |
| cos | 3 elements | 370.2 | 163.4 | 2.27× faster |
| integer floor divide | 3 elements, int64 | 411.3 | 181.5 | 2.27× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 3,869.3 | 1,707.2 | 2.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,959.3 | 1,303.4 | 2.27× faster |
| pow | 3 elements | 439.0 | 193.3 | 2.27× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,066.2 | 469.4 | 2.27× faster |
| power | 3 elements | 439.3 | 193.3 | 2.27× faster |
| integer greater equal | 1,024 elements, int64 | 685.3 | 301.5 | 2.27× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 3,883.6 | 1,707.3 | 2.27× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 564.6 | 247.9 | 2.28× faster |
| fromiter | 3 elements | 553.8 | 243.0 | 2.28× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 90,295.3 | 39,600.8 | 2.28× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 90,223.1 | 39,555.9 | 2.28× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 11,917.4 | 5,223.6 | 2.28× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 628,748.8 | 275,518.0 | 2.28× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 537.9 | 235.6 | 2.28× faster |
| sin | 3 elements | 368.9 | 161.6 | 2.28× faster |
| integer operator.multiply | 1,024 elements, int64 | 834.4 | 364.6 | 2.29× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 20,666.3 | 9,029.5 | 2.29× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 5,111.4 | 2,232.7 | 2.29× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,095.9 | 478.6 | 2.29× faster |
| integer divmod | 3 elements, int64 | 954.0 | 416.4 | 2.29× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 20,647.7 | 9,007.9 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,104.7 | 481.8 | 2.29× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 20,533.5 | 8,950.7 | 2.29× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 9,810.1 | 4,272.1 | 2.30× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,541.4 | 1,541.9 | 2.30× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 20,576.6 | 8,958.8 | 2.30× faster |
| Arguments: unravel index order | 8 coordinates, F order | 1,148.5 | 499.9 | 2.30× faster |
| Arguments: astype dtype | 8 × 3, float64 | 353.8 | 154.0 | 2.30× faster |
| Arguments: array dtype | 8 × 3, int64 | 2,304.4 | 1,001.4 | 2.30× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 16,802.3 | 7,300.2 | 2.30× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,571.5 | 1,978.9 | 2.31× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 10,504.0 | 4,545.9 | 2.31× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 477.2 | 206.5 | 2.31× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 703.8 | 304.1 | 2.31× faster |
| multiply | 1,024 elements | 726.4 | 313.7 | 2.32× faster |
| arccos | 3 elements | 364.3 | 157.3 | 2.32× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 11,658.3 | 5,027.1 | 2.32× faster |
| integer operator.power | 3 elements, int64 | 415.1 | 178.9 | 2.32× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,651.0 | 2,000.8 | 2.32× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 495.6 | 213.0 | 2.33× faster |
| Arguments: bincount weights | 8 elements | 491.3 | 211.2 | 2.33× faster |
| signbit | 3 elements | 377.3 | 162.1 | 2.33× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 746,183.2 | 320,437.6 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,019.2 | 437.6 | 2.33× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 406.4 | 174.4 | 2.33× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,932.0 | 1,687.4 | 2.33× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,919,584.4 | 2,539,328.4 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 707.8 | 303.6 | 2.33× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 11,822.3 | 5,066.6 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 708.4 | 303.6 | 2.33× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64, strided output | 10,338.5 | 4,430.2 | 2.33× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 3,423.6 | 1,466.9 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,848.0 | 1,647.5 | 2.34× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 940.0 | 402.0 | 2.34× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 46,782.4 | 19,987.5 | 2.34× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 40,746.6 | 17,398.0 | 2.34× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 40,777.0 | 17,410.2 | 2.34× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,119.6 | 477.9 | 2.34× faster |
| unravel index | 3 elements | 811.1 | 346.2 | 2.34× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 10,520.3 | 4,489.8 | 2.34× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 46,851.8 | 19,977.7 | 2.35× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 33,432.4 | 14,254.5 | 2.35× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,694.1 | 1,998.9 | 2.35× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 11,312.1 | 4,814.9 | 2.35× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 1,341.5 | 571.0 | 2.35× faster |
| atleast 1d | 1,024 elements | 243.3 | 103.5 | 2.35× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 35,194.1 | 14,973.9 | 2.35× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 12,675.3 | 5,389.0 | 2.35× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,123.3 | 477.1 | 2.35× faster |
| Output reuse: add | 8 × 3, float64 | 577.4 | 245.1 | 2.36× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 617.6 | 262.1 | 2.36× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,205.3 | 511.5 | 2.36× faster |
| Array method: copy | 1,024 elements | 422.5 | 179.2 | 2.36× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,952,722.6 | 2,524,698.2 | 2.36× faster |
| atleast 1d | 3 elements | 243.8 | 103.3 | 2.36× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 965.8 | 409.2 | 2.36× faster |
| empty like | 1,024 elements | 344.7 | 146.0 | 2.36× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 982.7 | 416.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,314.9 | 1,401.6 | 2.37× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,885.5 | 1,642.5 | 2.37× faster |
| Arguments: fromiter count | 8 Python integers | 702.6 | 297.0 | 2.37× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,672.2 | 1,974.1 | 2.37× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 29,622.6 | 12,513.6 | 2.37× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 3,860.0 | 1,630.5 | 2.37× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 3,808.0 | 1,608.1 | 2.37× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 84,387.0 | 35,626.7 | 2.37× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 1,373.9 | 580.0 | 2.37× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 2,464.0 | 1,040.1 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,087.5 | 458.2 | 2.37× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 2,467.8 | 1,039.3 | 2.37× faster |
| concatenate | 3 elements | 611.0 | 257.3 | 2.37× faster |
| isclose | 128 × 128, strided float64, broadcast column | 67,502.1 | 28,393.2 | 2.38× faster |
| integer abs | 1,024 elements, int64 | 625.0 | 262.9 | 2.38× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 3,835.0 | 1,611.4 | 2.38× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,349.0 | 566.6 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,107.6 | 464.9 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 705.2 | 295.8 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,080.3 | 452.3 | 2.39× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 39,602.2 | 16,577.1 | 2.39× faster |
| integer operator.greater | 1,024 elements, int64 | 704.8 | 295.0 | 2.39× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 39,781.8 | 16,636.5 | 2.39× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 885.8 | 370.4 | 2.39× faster |
| isinf | 3 elements | 391.1 | 163.5 | 2.39× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 2,491.2 | 1,040.8 | 2.39× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 2,495.0 | 1,041.1 | 2.40× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 3,851.6 | 1,607.1 | 2.40× faster |
| integer operator.greater equal | 1,024 elements, int64 | 708.5 | 295.5 | 2.40× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 85,166.0 | 35,507.6 | 2.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,977.2 | 1,240.8 | 2.40× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 6,725.6 | 2,800.1 | 2.40× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 26,755.2 | 11,135.4 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,784.5 | 7,815.0 | 2.40× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,148.5 | 477.6 | 2.40× faster |
| Array protocol: unpickle | 3 int64 elements | 2,733.8 | 1,136.2 | 2.41× faster |
| integer operator.less | 1,024 elements, int64 | 763.1 | 317.1 | 2.41× faster |
| integer operator.less equal | 1,024 elements, int64 | 713.7 | 296.5 | 2.41× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 4,093.1 | 1,699.1 | 2.41× faster |
| Output reuse: multiply | 8 × 3, float64 | 575.8 | 239.0 | 2.41× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 30,104.4 | 12,495.5 | 2.41× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,367.4 | 567.5 | 2.41× faster |
| isfinite | 3 elements | 391.2 | 162.2 | 2.41× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,134.6 | 2,129.3 | 2.41× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,153.4 | 478.2 | 2.41× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,055.5 | 437.5 | 2.41× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,088.7 | 451.3 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 778.1 | 322.5 | 2.41× faster |
| isnan | 3 elements | 391.2 | 162.0 | 2.42× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,547.6 | 1,054.8 | 2.42× faster |
| Arguments: tile reps | 512 × 3, float64 | 11,656.3 | 4,823.1 | 2.42× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 12,966.4 | 5,364.5 | 2.42× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 32,655.0 | 13,494.4 | 2.42× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 1,340.6 | 553.7 | 2.42× faster |
| Output reuse: less equal | 512 × 3, float64 | 742.4 | 306.2 | 2.42× faster |
| transpose | 16 × 64 | 380.7 | 157.0 | 2.43× faster |
| Output reuse: clip | 512 × 3, float64 | 2,431.0 | 1,002.3 | 2.43× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 6,754.6 | 2,782.8 | 2.43× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,971.0 | 2,047.5 | 2.43× faster |
| allclose | 128 × 128, strided float64, broadcast column | 69,478.5 | 28,616.2 | 2.43× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 774.1 | 318.8 | 2.43× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 1,396.5 | 575.0 | 2.43× faster |
| rint | 3 elements | 373.4 | 153.7 | 2.43× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 563.2 | 231.8 | 2.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 784.0 | 322.6 | 2.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 772.3 | 317.7 | 2.43× faster |
| Output reuse: subtract | 8 × 3, float64 | 575.3 | 236.6 | 2.43× faster |
| floor | 3 elements | 365.5 | 150.3 | 2.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 773.4 | 317.8 | 2.43× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 29,725.6 | 12,210.6 | 2.43× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 29,682.9 | 12,190.5 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,097.1 | 450.4 | 2.44× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,116.7 | 458.4 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,776.5 | 7,703.0 | 2.44× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 2,383.6 | 977.0 | 2.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,175.3 | 481.6 | 2.44× faster |
| isnan | 1,024 elements | 593.0 | 243.0 | 2.44× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 84,418.3 | 34,584.7 | 2.44× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 584,141.0 | 239,252.6 | 2.44× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,114.6 | 456.5 | 2.44× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 8,186.8 | 3,350.1 | 2.44× faster |
| integer absolute | 1,024 elements, int64 | 644.0 | 263.5 | 2.44× faster |
| result type | 1,024 elements | 184.0 | 75.3 | 2.44× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 2,352.8 | 962.0 | 2.45× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 2,839.6 | 1,160.9 | 2.45× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 43,165.9 | 17,645.9 | 2.45× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,808.5 | 1,965.5 | 2.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 710.4 | 290.3 | 2.45× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 4,990.1 | 2,039.0 | 2.45× faster |
| result type | 3 elements | 183.9 | 75.1 | 2.45× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,795.6 | 1,547.1 | 2.45× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 8,204.0 | 3,342.3 | 2.45× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,920.5 | 2,003.9 | 2.46× faster |
| shape | 1,024 elements | 203.1 | 82.7 | 2.46× faster |
| deg2rad | 3 elements | 350.0 | 142.4 | 2.46× faster |
| integer operator.add | 1,024 elements, int64 | 756.4 | 307.4 | 2.46× faster |
| shape | 3 elements | 203.5 | 82.7 | 2.46× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 8,092.0 | 3,287.8 | 2.46× faster |
| Output reuse: less | 512 × 3, float64 | 760.8 | 309.0 | 2.46× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,121.0 | 455.2 | 2.46× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 409.0 | 166.1 | 2.46× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 714.4 | 290.0 | 2.46× faster |
| in-place right shift | 1,024 elements | 1,293.5 | 524.5 | 2.47× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 643.7 | 261.0 | 2.47× faster |
| radians | 3 elements | 349.6 | 141.7 | 2.47× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 90,449.3 | 36,650.6 | 2.47× faster |
| right shift | 1,024 elements | 766.2 | 310.5 | 2.47× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 85,350.0 | 34,547.3 | 2.47× faster |
| integer equal | 1,024 elements, int64 | 603.3 | 244.1 | 2.47× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,859.7 | 1,965.9 | 2.47× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,860.4 | 1,560.8 | 2.47× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 550.8 | 222.5 | 2.48× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 9,793.0 | 3,954.1 | 2.48× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 5,368.1 | 2,167.2 | 2.48× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,957,566.4 | 2,000,190.2 | 2.48× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 43,204.3 | 17,418.2 | 2.48× faster |
| arange: float stop | 576 elements | 813.2 | 327.8 | 2.48× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,722.1 | 1,499.8 | 2.48× faster |
| Output reuse: Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 19,513.9 | 7,862.2 | 2.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,707.1 | 1,090.3 | 2.48× faster |
| Output reuse: Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 60,240.8 | 24,252.0 | 2.48× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,649.7 | 1,468.5 | 2.49× faster |
| copysign | 3 elements | 414.4 | 166.6 | 2.49× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 8,155.4 | 3,277.5 | 2.49× faster |
| isscalar | 3 elements | 680.4 | 273.4 | 2.49× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 706,219.0 | 283,603.0 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,536.1 | 7,443.5 | 2.49× faster |
| integer operator.remainder | 3 elements, int64 | 434.1 | 174.3 | 2.49× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,931.4 | 2,380.8 | 2.49× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 8,235.5 | 3,305.2 | 2.49× faster |
| logical and | 1,024 elements | 1,624.3 | 651.8 | 2.49× faster |
| hypot | 3 elements | 404.9 | 162.4 | 2.49× faster |
| trunc | 3 elements | 386.7 | 155.0 | 2.49× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,496.6 | 1,401.7 | 2.49× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 43,432.8 | 17,408.9 | 2.49× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 2,114,547.6 | 847,399.2 | 2.50× faster |
| ceil | 3 elements | 366.0 | 146.6 | 2.50× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,756.4 | 6,714.2 | 2.50× faster |
| interp.unordered | 3 elements | 803.7 | 321.7 | 2.50× faster |
| Output reuse: equal | 512 × 3, float64 | 765.1 | 306.1 | 2.50× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,323,782.8 | 929,831.2 | 2.50× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 18,632.3 | 7,454.1 | 2.50× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 40,122.8 | 16,051.1 | 2.50× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 43,284.6 | 17,312.6 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,711.0 | 7,473.5 | 2.50× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,682.7 | 2,269.2 | 2.50× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 565,548.4 | 225,743.4 | 2.51× faster |
| add | 1,024 elements | 796.7 | 318.0 | 2.51× faster |
| transpose | 1 × 3 | 393.5 | 157.0 | 2.51× faster |
| integer operator.absolute | 1,024 elements, int64 | 647.5 | 258.3 | 2.51× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 894.1 | 356.7 | 2.51× faster |
| fmin.different | 1,024 elements | 761.2 | 303.6 | 2.51× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 34,029.7 | 13,561.5 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,155.5 | 7,233.0 | 2.51× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 34,039.1 | 13,560.9 | 2.51× faster |
| Arguments: eye dtype | 512 × 3, int64 | 1,260.3 | 501.9 | 2.51× faster |
| isscalar | 1,024 elements | 680.7 | 271.0 | 2.51× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 8,375.1 | 3,333.5 | 2.51× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,137.4 | 452.6 | 2.51× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 388,898.3 | 154,733.3 | 2.51× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,123.7 | 2,038.4 | 2.51× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,053.9 | 1,612.5 | 2.51× faster |
| rad2deg | 3 elements | 355.2 | 141.2 | 2.51× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 425,932.2 | 169,352.8 | 2.52× faster |
| Output reuse: not equal | 512 × 3, float64 | 765.8 | 304.4 | 2.52× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,835.2 | 6,689.6 | 2.52× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,373.5 | 3,719.5 | 2.52× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,324.6 | 1,715.8 | 2.52× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 2,817.7 | 1,116.9 | 2.52× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,147.0 | 3,625.5 | 2.52× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 930.6 | 368.7 | 2.52× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,413.9 | 955.9 | 2.53× faster |
| Output reuse: isnan | 512 × 3, float64 | 578.6 | 229.0 | 2.53× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 557,353.5 | 220,562.8 | 2.53× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,428.7 | 565.3 | 2.53× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,059.8 | 418.7 | 2.53× faster |
| Arguments: diag offset | 512 × 3, float64 | 861.8 | 340.5 | 2.53× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 558,430.2 | 220,495.6 | 2.53× faster |
| sqrt out | 8 elements | 406.5 | 160.5 | 2.53× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,060.3 | 418.6 | 2.53× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,053.5 | 415.6 | 2.53× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 40,153.8 | 15,824.5 | 2.54× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 2,051.8 | 808.6 | 2.54× faster |
| frombuffer.offset | 3 elements | 482.9 | 190.3 | 2.54× faster |
| atleast 2d | 3 elements | 484.5 | 190.9 | 2.54× faster |
| atleast 2d | 1,024 elements | 485.1 | 191.1 | 2.54× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,133.5 | 446.5 | 2.54× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,517.5 | 1,385.0 | 2.54× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,143.6 | 450.2 | 2.54× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 31,576.0 | 12,428.4 | 2.54× faster |
| interp | 3 elements | 804.5 | 316.6 | 2.54× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,943.0 | 1,551.5 | 2.54× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 857.0 | 337.1 | 2.54× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 3,621.9 | 1,424.5 | 2.54× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,103.6 | 2,006.8 | 2.54× faster |
| array | 3 elements | 342.3 | 134.6 | 2.54× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 40,116.3 | 15,770.6 | 2.54× faster |
| Arguments: full dtype | 512 × 3, int64 | 1,369.2 | 538.2 | 2.54× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 22,546.3 | 8,859.8 | 2.54× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 23,274.0 | 9,138.5 | 2.55× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 584.8 | 229.4 | 2.55× faster |
| Arguments: diag offset | 8 × 3, float64 | 838.2 | 328.8 | 2.55× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 585.9 | 229.7 | 2.55× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,209.8 | 474.2 | 2.55× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 40,173.0 | 15,745.4 | 2.55× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 2,064.3 | 808.9 | 2.55× faster |
| where(condition): 1d | 512 elements | 1,461.5 | 572.4 | 2.55× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 40,116.4 | 15,706.8 | 2.55× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 369,298.9 | 144,515.3 | 2.56× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 564,659.6 | 220,806.4 | 2.56× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,590.0 | 1,403.8 | 2.56× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 8,520.2 | 3,331.4 | 2.56× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 4,254.1 | 1,663.0 | 2.56× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,070.1 | 418.1 | 2.56× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,197.3 | 858.4 | 2.56× faster |
| bincount | 3 elements | 375.1 | 146.5 | 2.56× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,850.5 | 1,504.0 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,058.0 | 1,194.3 | 2.56× faster |
| nanmax | 1,024 elements, finite/NaN | 2,996.3 | 1,169.2 | 2.56× faster |
| in-place true divide | 1,024 elements | 1,606.1 | 626.5 | 2.56× faster |
| clip | 64 × 64, int64, broadcast array bounds | 11,477.5 | 4,474.4 | 2.57× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 3,866.8 | 1,506.9 | 2.57× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 3,751.6 | 1,461.9 | 2.57× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,661.5 | 647.0 | 2.57× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,055.4 | 410.8 | 2.57× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 627,398.6 | 244,189.2 | 2.57× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 1,282.6 | 499.2 | 2.57× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 40,198.5 | 15,636.4 | 2.57× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,190,157.8 | 2,018,567.4 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,477.0 | 7,184.0 | 2.57× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 22,691.4 | 8,820.2 | 2.57× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 8,395.5 | 3,262.6 | 2.57× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,055.9 | 410.3 | 2.57× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 16,523.4 | 6,419.1 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,069.0 | 1,192.0 | 2.57× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 626.4 | 243.2 | 2.58× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,229.1 | 2,029.4 | 2.58× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 3,741.5 | 1,451.6 | 2.58× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,282.5 | 2,049.0 | 2.58× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,146.6 | 444.7 | 2.58× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,213.4 | 2,021.8 | 2.58× faster |
| logical and | 3 elements | 401.6 | 155.7 | 2.58× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 16,564.9 | 6,416.0 | 2.58× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 3,918.4 | 1,517.1 | 2.58× faster |
| count nonzero | 16,384 values, packed bool | 1,035.2 | 400.8 | 2.58× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 9,023.2 | 3,492.5 | 2.58× faster |
| frombuffer.offset | 1,024 elements | 492.4 | 190.2 | 2.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,580.4 | 1,382.3 | 2.59× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 176,443.7 | 68,117.5 | 2.59× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,084.1 | 418.1 | 2.59× faster |
| fabs | 3 elements | 373.8 | 144.1 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,739.1 | 669.2 | 2.60× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 176,110.2 | 67,711.4 | 2.60× faster |
| degrees | 3 elements | 363.7 | 139.8 | 2.60× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 2,454.3 | 943.2 | 2.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,132.7 | 435.2 | 2.60× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,642.5 | 7,545.0 | 2.60× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,564.0 | 1,368.9 | 2.60× faster |
| reshape | 3 elements | 677.7 | 260.2 | 2.60× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 45,274.5 | 17,384.5 | 2.60× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 946.5 | 363.4 | 2.60× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,339.9 | 2,050.0 | 2.60× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 10,699.6 | 4,107.3 | 2.60× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,218.1 | 2,001.4 | 2.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,160.0 | 6,964.5 | 2.61× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 90,949.0 | 34,864.3 | 2.61× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 640.1 | 245.2 | 2.61× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,179.9 | 451.9 | 2.61× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,119.4 | 428.5 | 2.61× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,153.0 | 1,206.5 | 2.61× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 885.3 | 338.7 | 2.61× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 4,187.2 | 1,601.6 | 2.61× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 641.0 | 245.1 | 2.61× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 55,844.1 | 21,350.6 | 2.62× faster |
| arange | 3 elements | 355.6 | 135.9 | 2.62× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 707.9 | 270.3 | 2.62× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,733.6 | 2,188.0 | 2.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,201.7 | 458.5 | 2.62× faster |
| integer not equal | 1,024 elements, int64 | 635.9 | 242.6 | 2.62× faster |
| 3D vector component-wise division | pre-existing rows | 413.6 | 157.7 | 2.62× faster |
| bitwise xor | 1,024 elements | 671.6 | 256.1 | 2.62× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 5,209.6 | 1,985.2 | 2.62× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,423.0 | 2,066.0 | 2.62× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 45,474.0 | 17,321.8 | 2.63× faster |
| arange | 1,024 elements | 656.4 | 250.0 | 2.63× faster |
| squared length | 16,384 values, packed bool | 1,035.8 | 394.5 | 2.63× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 1,340.1 | 510.3 | 2.63× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 7,716.0 | 2,938.1 | 2.63× faster |
| where(condition): 2d | 8 × 2 | 677.1 | 257.7 | 2.63× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 2,477.1 | 941.9 | 2.63× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 949.7 | 361.0 | 2.63× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 7,704.8 | 2,926.8 | 2.63× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,608.5 | 7,447.0 | 2.63× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,059,151.0 | 401,778.6 | 2.64× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 9,063.6 | 3,437.4 | 2.64× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,155.0 | 1,196.5 | 2.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,152.6 | 437.1 | 2.64× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 2,421.2 | 918.1 | 2.64× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,806,141.6 | 684,638.8 | 2.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,357.5 | 1,651.7 | 2.64× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,093.5 | 1,172.5 | 2.64× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,161.0 | 6,883.5 | 2.64× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 28,796.3 | 10,894.1 | 2.64× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 921.2 | 348.0 | 2.65× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,135.3 | 428.7 | 2.65× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 918.3 | 346.7 | 2.65× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 2,430.8 | 917.5 | 2.65× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 584,644.6 | 220,633.4 | 2.65× faster |
| Output reuse: radians | 8 × 3, float64 | 340.8 | 128.6 | 2.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,736.4 | 654.9 | 2.65× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 28,860.5 | 10,870.8 | 2.65× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 391,610.0 | 147,476.4 | 2.66× faster |
| bitwise and | 1,024 elements | 672.9 | 253.2 | 2.66× faster |
| bitwise not | 3 elements | 355.3 | 133.7 | 2.66× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 5,505.4 | 2,070.7 | 2.66× faster |
| operator.floordiv | 3 elements | 444.6 | 167.2 | 2.66× faster |
| square | 1,024 elements | 704.9 | 265.0 | 2.66× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 56,776.2 | 21,340.4 | 2.66× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 389,283.5 | 146,261.7 | 2.66× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,492.5 | 2,063.0 | 2.66× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 739.0 | 277.4 | 2.66× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,360.1 | 1,636.1 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 937.5 | 351.7 | 2.67× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 17,999.9 | 6,750.6 | 2.67× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 7,904.2 | 2,963.6 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,135.4 | 425.7 | 2.67× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,814,662.0 | 679,962.6 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 953.1 | 357.1 | 2.67× faster |
| Arguments: tobytes order | 8 × 3, float64 | 386.0 | 144.4 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 928.5 | 347.3 | 2.67× faster |
| integer negative | 3 elements, int64 | 361.1 | 135.0 | 2.67× faster |
| count nonzero | 3 elements | 267.7 | 100.1 | 2.67× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,384.1 | 1,264.9 | 2.68× faster |
| Output reuse: square | 512 × 3, float64 | 711.9 | 265.9 | 2.68× faster |
| bitwise or | 1,024 elements | 678.9 | 253.5 | 2.68× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,851.5 | 9,644.5 | 2.68× faster |
| matmul | 1,024 elements | 878.3 | 327.5 | 2.68× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 934.3 | 348.3 | 2.68× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,076.5 | 6,737.5 | 2.68× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,035.5 | 6,720.0 | 2.68× faster |
| flip | 1,024 elements | 418.0 | 155.7 | 2.68× faster |
| 2D vector component-wise division | pre-existing rows | 413.8 | 154.1 | 2.69× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 1,549.0 | 576.5 | 2.69× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,033.5 | 1,500.5 | 2.69× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 915.9 | 340.6 | 2.69× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,106.5 | 3,386.5 | 2.69× faster |
| Arguments: eye dtype | 8 × 3, int64 | 1,045.2 | 388.7 | 2.69× faster |
| bitwise invert | 3 elements | 360.0 | 133.8 | 2.69× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,146.3 | 425.9 | 2.69× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,095.3 | 3,003.0 | 2.70× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,925.0 | 1,455.9 | 2.70× faster |
| squeeze | 1 × 3 | 293.8 | 109.0 | 2.70× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,203.1 | 445.9 | 2.70× faster |
| invert | 3 elements | 360.2 | 133.4 | 2.70× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,355.5 | 502.0 | 2.70× faster |
| Output reuse: invert | 512 × 3, int64 | 666.7 | 246.9 | 2.70× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 942.0 | 348.6 | 2.70× faster |
| dot | 1,024 elements | 625.9 | 231.6 | 2.70× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 641.6 | 237.4 | 2.70× faster |
| integer operator.equal | 1,024 elements, int64 | 644.1 | 238.3 | 2.70× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,113.5 | 411.9 | 2.70× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 7,210.7 | 2,666.8 | 2.70× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 937.9 | 346.1 | 2.71× faster |
| nonzero | 3 elements | 532.9 | 196.6 | 2.71× faster |
| flip | 3 elements | 423.2 | 156.1 | 2.71× faster |
| Output reuse: concatenate | 8 × 3, float64 | 725.3 | 267.5 | 2.71× faster |
| operator.right shift | 1,024 elements | 822.3 | 303.1 | 2.71× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 5,567.7 | 2,051.6 | 2.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,167.0 | 429.7 | 2.72× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,886.0 | 6,954.0 | 2.72× faster |
| round.decimals | 3 elements | 2,279.0 | 838.9 | 2.72× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 945.2 | 347.9 | 2.72× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,284.5 | 1,576.6 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,910.5 | 9,533.5 | 2.72× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 965.2 | 355.1 | 2.72× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,071.2 | 394.0 | 2.72× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,210.0 | 1,180.5 | 2.72× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,240.8 | 456.2 | 2.72× faster |
| in-place power | 3 elements | 461.1 | 169.5 | 2.72× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,661.9 | 1,346.2 | 2.72× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 942.6 | 346.0 | 2.72× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,123.1 | 412.1 | 2.73× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,322.4 | 1,585.5 | 2.73× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 3,847.2 | 1,410.7 | 2.73× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 209,054.3 | 76,641.0 | 2.73× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 14,957.0 | 5,480.0 | 2.73× faster |
| diagonal | 32 × 32 | 646.5 | 236.9 | 2.73× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 70,822.1 | 25,938.6 | 2.73× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 389,530.5 | 142,657.2 | 2.73× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,102.1 | 1,502.1 | 2.73× faster |
| maximum | 1,024 elements | 715.6 | 261.8 | 2.73× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,757.9 | 642.5 | 2.74× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 404.7 | 147.9 | 2.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,949.6 | 6,922.5 | 2.74× faster |
| Output reuse: logical not | 8 × 3, float64 | 341.6 | 124.7 | 2.74× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,984.7 | 3,279.5 | 2.74× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,303.6 | 2,665.0 | 2.74× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 12,553.7 | 4,578.5 | 2.74× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 8,023.7 | 2,925.9 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,642.4 | 8,616.5 | 2.74× faster |
| logical and: int64 / float scalar first | 576 elements | 1,785.8 | 650.4 | 2.75× faster |
| minimum | 1,024 elements | 720.1 | 262.2 | 2.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,146.1 | 417.0 | 2.75× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,928.2 | 701.5 | 2.75× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,662.2 | 2,059.1 | 2.75× faster |
| fliplr | 1,024 elements | 360.8 | 131.2 | 2.75× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,552.3 | 564.3 | 2.75× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 535,261.0 | 194,518.1 | 2.75× faster |
| copysign | 1,024 elements | 1,350.3 | 490.5 | 2.75× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 388,680.2 | 141,019.9 | 2.76× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,023.4 | 371.2 | 2.76× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 921.5 | 334.2 | 2.76× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,151.4 | 417.5 | 2.76× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,276.5 | 2,275.0 | 2.76× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 208,682.7 | 75,633.7 | 2.76× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,144.4 | 1,502.0 | 2.76× faster |
| Arguments: reshape copy | 8 × 3, float64 | 967.8 | 350.6 | 2.76× faster |
| Array protocol: pickle | 3 int64 elements | 4,098.1 | 1,484.0 | 2.76× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 535,503.6 | 193,907.6 | 2.76× faster |
| operator.matmul | 1,024 elements | 814.2 | 294.5 | 2.76× faster |
| fmax | 3 elements | 441.6 | 159.5 | 2.77× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 3,894,105.8 | 1,404,862.2 | 2.77× faster |
| diagonal | 1 × 3 | 656.7 | 236.8 | 2.77× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,394.3 | 1,584.0 | 2.77× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,151.6 | 1,496.3 | 2.77× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,298.0 | 1,188.5 | 2.77× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 1,084.5 | 390.1 | 2.78× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 370,878.2 | 133,299.2 | 2.78× faster |
| integer divide | 3 elements, int64 | 831.1 | 298.6 | 2.78× faster |
| around.decimals | 3 elements | 2,288.8 | 821.5 | 2.79× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,090.5 | 1,467.5 | 2.79× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,344.5 | 2,275.5 | 2.79× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,165.4 | 2,925.9 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,092.0 | 8,632.0 | 2.79× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 5,483.8 | 1,964.1 | 2.79× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 5,763.9 | 2,063.4 | 2.79× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,361.9 | 1,560.8 | 2.79× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 17,956.1 | 6,422.9 | 2.80× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,199.5 | 1,502.1 | 2.80× faster |
| integer true divide | 3 elements, int64 | 834.3 | 298.4 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 985.3 | 352.2 | 2.80× faster |
| Output reuse: add | 32,768 elements, packed float64 | 17,086.6 | 6,100.6 | 2.80× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,209.4 | 1,502.2 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 970.3 | 346.2 | 2.80× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 37,362.2 | 13,327.4 | 2.80× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,439.9 | 513.5 | 2.80× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,185.0 | 1,491.6 | 2.81× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 45,990.3 | 16,387.7 | 2.81× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 37,482.0 | 13,354.0 | 2.81× faster |
| integer absolute | 3 elements, int64 | 357.5 | 127.3 | 2.81× faster |
| integer operator.not equal | 1,024 elements, int64 | 667.3 | 237.6 | 2.81× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 3,055.6 | 1,087.2 | 2.81× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 8,711.3 | 3,099.1 | 2.81× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 5,708.0 | 2,030.3 | 2.81× faster |
| integer abs | 3 elements, int64 | 357.7 | 127.2 | 2.81× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 688.0 | 244.4 | 2.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,724.2 | 967.6 | 2.82× faster |
| logical and: int64 / float scalar | 576 elements | 1,823.8 | 647.6 | 2.82× faster |
| sign | 3 elements | 367.4 | 130.5 | 2.82× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,980.5 | 1,413.0 | 2.82× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,335,248.6 | 828,730.6 | 2.82× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 971.5 | 344.7 | 2.82× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 7,929.3 | 2,811.1 | 2.82× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 704.7 | 249.8 | 2.82× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,901.5 | 1,028.6 | 2.82× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,106.6 | 392.1 | 2.82× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,060.1 | 3,209.9 | 2.82× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 7,995.2 | 2,832.2 | 2.82× faster |
| fmin | 3 elements | 454.9 | 161.1 | 2.82× faster |
| sort | 3 elements, non-monotonic | 835.7 | 295.8 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,287.5 | 8,950.9 | 2.83× faster |
| ones | 1,024 elements | 1,061.1 | 375.4 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,218.5 | 431.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,132.7 | 400.6 | 2.83× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 706.9 | 250.0 | 2.83× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 389,198.8 | 137,627.8 | 2.83× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 959.0 | 338.9 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 932.2 | 329.3 | 2.83× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 4,099.0 | 1,448.1 | 2.83× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,473.0 | 2,285.5 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,245.7 | 1,498.7 | 2.83× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 12,787.0 | 4,512.5 | 2.83× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 5,860.7 | 2,067.3 | 2.84× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,403.0 | 1,197.9 | 2.84× faster |
| Output reuse: sign | 512 × 3, float64 | 1,667.5 | 586.8 | 2.84× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 4,041.4 | 1,421.2 | 2.84× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 3,979,160.8 | 1,399,066.2 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,610.5 | 9,004.0 | 2.84× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,565.5 | 2,307.0 | 2.85× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,466.0 | 1,217.5 | 2.85× faster |
| fliplr | 3 elements | 361.0 | 126.8 | 2.85× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,137.8 | 3,205.9 | 2.85× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,052.7 | 1,070.7 | 2.85× faster |
| Output reuse: vecdot | 8 × 3, float64 | 816.9 | 286.4 | 2.85× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,384.8 | 485.3 | 2.85× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 972.6 | 340.7 | 2.85× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 20,007.3 | 7,007.2 | 2.86× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 5,512.0 | 1,930.4 | 2.86× faster |
| Output reuse: floor | 8 × 3, float64 | 329.3 | 115.3 | 2.86× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 7,890.7 | 2,762.5 | 2.86× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,311,296.2 | 808,903.8 | 2.86× faster |
| Output reuse: sign | 8 × 3, float64 | 347.4 | 121.6 | 2.86× faster |
| sort | 64 × 64, bool, strided axis 0 | 20,496.3 | 7,171.1 | 2.86× faster |
| minimum | 3 elements | 409.5 | 143.1 | 2.86× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 72,770.7 | 25,429.4 | 2.86× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,040.4 | 363.1 | 2.87× faster |
| maximum | 3 elements | 409.2 | 142.8 | 2.87× faster |
| Output reuse: sqrt | 8 × 3, float64 | 315.7 | 110.1 | 2.87× faster |
| Arguments: unique equal nan | 512 elements | 10,898.4 | 3,799.7 | 2.87× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,167.6 | 406.8 | 2.87× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,135.7 | 395.5 | 2.87× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,977.5 | 1,036.4 | 2.87× faster |
| round.decimals | 1,024 elements | 3,608.4 | 1,255.9 | 2.87× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 389,714.9 | 135,612.3 | 2.87× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,876.6 | 1,000.7 | 2.87× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 802.5 | 279.0 | 2.88× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,293.3 | 1,492.0 | 2.88× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 213,687.9 | 74,244.2 | 2.88× faster |
| Output reuse: rint | 8 × 3, float64 | 317.0 | 110.1 | 2.88× faster |
| bitwise invert | 1,024 elements | 565.3 | 196.1 | 2.88× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 929.3 | 322.1 | 2.89× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,177.3 | 407.9 | 2.89× faster |
| bitwise not | 1,024 elements | 565.4 | 195.9 | 2.89× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,959.0 | 6,216.5 | 2.89× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,865.8 | 645.4 | 2.89× faster |
| in-place multiply | 1,024 elements | 1,329.0 | 459.0 | 2.90× faster |
| Arguments: argsort axis | 8 × 3, float64 | 1,327.7 | 458.2 | 2.90× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 999.2 | 344.7 | 2.90× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 215,930.0 | 74,490.1 | 2.90× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,055.6 | 364.0 | 2.90× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,879.1 | 647.9 | 2.90× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,759.1 | 1,984.7 | 2.90× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 951.8 | 328.0 | 2.90× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 7,818.3 | 2,692.8 | 2.90× faster |
| Arguments: bincount minlength | 512 elements | 929.1 | 319.7 | 2.91× faster |
| operator.xor | 1,024 elements | 732.1 | 251.7 | 2.91× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,279.5 | 4,562.5 | 2.91× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 1,832.5 | 629.4 | 2.91× faster |
| around.decimals | 1,024 elements | 3,606.2 | 1,238.3 | 2.91× faster |
| Column-major output: add | 128 × 256, float64, transposed | 20,673.1 | 7,097.8 | 2.91× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,160.1 | 398.3 | 2.91× faster |
| logical xor | 1,024 elements | 1,623.8 | 557.4 | 2.91× faster |
| hypot | 1,024 elements | 9,131.1 | 3,134.1 | 2.91× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 4,167.7 | 1,429.5 | 2.92× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 4,765.7 | 1,633.5 | 2.92× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 7,888.1 | 2,702.7 | 2.92× faster |
| integer positive | 3 elements, int64 | 354.6 | 121.4 | 2.92× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,097.1 | 2,771.8 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,383.5 | 8,688.5 | 2.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,823.7 | 966.5 | 2.92× faster |
| Arguments: array dtype | 512 × 3, int64 | 122,018.7 | 41,757.5 | 2.92× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 191,645.1 | 65,507.6 | 2.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,377.0 | 1,496.0 | 2.93× faster |
| true divide | 3 elements | 385.1 | 131.5 | 2.93× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 7,914.5 | 2,701.6 | 2.93× faster |
| in-place power | 1,024 elements | 781.0 | 266.5 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,601.0 | 8,050.0 | 2.93× faster |
| divide | 3 elements | 384.9 | 131.2 | 2.93× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 5,820.7 | 1,983.3 | 2.93× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 296,365.8 | 100,929.4 | 2.94× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,239.5 | 8,591.5 | 2.94× faster |
| Arguments: take clip | 512 × 3, float64 | 2,491.3 | 848.0 | 2.94× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,129.0 | 1,405.2 | 2.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,744.4 | 933.9 | 2.94× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 6,191.1 | 2,105.1 | 2.94× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 15,257.3 | 5,185.2 | 2.94× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 977,160.6 | 332,016.2 | 2.94× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 759.5 | 258.0 | 2.94× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 295,162.4 | 100,274.8 | 2.94× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 206,950.9 | 70,274.3 | 2.94× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 964.6 | 327.5 | 2.94× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 216,006.2 | 73,328.6 | 2.95× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 2,489.8 | 844.6 | 2.95× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,727.5 | 8,047.4 | 2.95× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 191,263.9 | 64,857.8 | 2.95× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 7,826.6 | 2,653.8 | 2.95× faster |
| invert | 1,024 elements | 579.6 | 196.5 | 2.95× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 2,491.2 | 844.4 | 2.95× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 216,656.2 | 73,433.0 | 2.95× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,161.2 | 393.5 | 2.95× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,709.7 | 6,000.8 | 2.95× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,140.4 | 1,402.9 | 2.95× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 956.3 | 323.8 | 2.95× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 207,166.5 | 70,078.1 | 2.96× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,074.9 | 363.5 | 2.96× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,692.2 | 5,981.4 | 2.96× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,198.3 | 404.9 | 2.96× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,072.8 | 362.5 | 2.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,194.0 | 1,416.2 | 2.96× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 15,659.7 | 5,285.4 | 2.96× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 959.1 | 323.6 | 2.96× faster |
| Arguments: bincount weights | 512 elements | 1,047.0 | 353.0 | 2.97× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,177.0 | 6,122.0 | 2.97× faster |
| column stack | 3 elements | 1,702.5 | 573.3 | 2.97× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 738.9 | 248.5 | 2.97× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 7,889.3 | 2,653.6 | 2.97× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,450.8 | 1,160.4 | 2.97× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 252,635,248.5 | 84,949,880.5 | 2.97× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,912.0 | 1,315.0 | 2.97× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,160.5 | 390.0 | 2.98× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 901.1 | 302.8 | 2.98× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 701.5 | 235.7 | 2.98× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 2,511.0 | 843.8 | 2.98× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 959.5 | 322.3 | 2.98× faster |
| integer operator.invert | 1,024 elements, int64 | 591.1 | 198.4 | 2.98× faster |
| positive | 3 elements | 360.6 | 120.9 | 2.98× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 7,813.6 | 2,619.7 | 2.98× faster |
| diff | 1,024 elements | 2,389.5 | 800.9 | 2.98× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,603.0 | 1,542.5 | 2.98× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 703.4 | 235.6 | 2.99× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 3,016.2 | 1,009.0 | 2.99× faster |
| in-place floor divide | 3 elements | 867.5 | 290.0 | 2.99× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,091.1 | 364.7 | 2.99× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,012.3 | 1,005.9 | 2.99× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 20,183.7 | 6,739.4 | 2.99× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,081.8 | 361.1 | 3.00× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 13,719.5 | 4,579.9 | 3.00× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,111.1 | 2,705.1 | 3.00× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 299,721.6 | 99,915.2 | 3.00× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 165,837.2 | 55,262.6 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,168.8 | 389.2 | 3.00× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,681.1 | 1,225.3 | 3.00× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,692.2 | 1,893.4 | 3.01× faster |
| Array protocol: contains | 1,024 int64 elements | 1,726.9 | 574.2 | 3.01× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 3,296.0 | 1,095.5 | 3.01× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,483.0 | 1,157.0 | 3.01× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,473.7 | 489.3 | 3.01× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 90,756.0 | 30,120.0 | 3.01× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,048.8 | 348.0 | 3.01× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 479,282.3 | 158,991.9 | 3.01× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,194.3 | 1,391.2 | 3.02× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 479,201.7 | 158,934.1 | 3.02× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 90,370.3 | 29,966.4 | 3.02× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,045.0 | 1,340.5 | 3.02× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,498.5 | 1,821.6 | 3.02× faster |
| integer maximum | 3 elements, int64 | 398.7 | 132.1 | 3.02× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 538,910.5 | 178,408.8 | 3.02× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 2,554.5 | 845.5 | 3.02× faster |
| vecdot | 1,024 elements | 839.6 | 277.8 | 3.02× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 782.6 | 258.9 | 3.02× faster |
| integer minimum | 3 elements, int64 | 398.2 | 131.7 | 3.02× faster |
| Output reuse: ceil | 8 × 3, float64 | 329.3 | 108.9 | 3.03× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,143.5 | 378.0 | 3.03× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 956.8 | 316.2 | 3.03× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 539,074.2 | 178,156.6 | 3.03× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 960.9 | 317.3 | 3.03× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,618.5 | 7,799.5 | 3.03× faster |
| sqrt | 3 elements | 354.2 | 116.9 | 3.03× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 4,849.6 | 1,600.8 | 3.03× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 39,031.1 | 12,864.6 | 3.03× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,065.3 | 351.1 | 3.03× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,229.0 | 2,381.4 | 3.04× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,415.0 | 2,772.0 | 3.04× faster |
| Output reuse: isfinite | 8 × 3, float64 | 336.9 | 110.9 | 3.04× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 4,404.8 | 1,450.2 | 3.04× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,439.9 | 7,713.5 | 3.04× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,158.2 | 381.1 | 3.04× faster |
| Output reuse: signbit | 8 × 3, float64 | 321.9 | 105.9 | 3.04× faster |
| sign | 1,024 elements | 1,218.2 | 400.7 | 3.04× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 34,045.1 | 11,188.2 | 3.04× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 2,625.9 | 862.7 | 3.04× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 764.0 | 251.0 | 3.04× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 956.0 | 314.0 | 3.04× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,537.7 | 1,161.8 | 3.04× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 62,516,946.2 | 20,526,925.3 | 3.05× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 4,769.9 | 1,565.5 | 3.05× faster |
| integer operator.negative | 3 elements, int64 | 381.6 | 125.2 | 3.05× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,109.5 | 1,675.0 | 3.05× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,801.0 | 1,245.0 | 3.05× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,065.7 | 349.0 | 3.05× faster |
| logical not | 1,024 elements | 1,093.9 | 358.1 | 3.05× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,213.0 | 4,324.5 | 3.06× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 962.1 | 314.8 | 3.06× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,530.6 | 1,154.6 | 3.06× faster |
| Output reuse: hypot | 8 × 3, float64 | 768.5 | 251.1 | 3.06× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 295,568.4 | 96,556.2 | 3.06× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 20,547.7 | 6,711.3 | 3.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,046.0 | 993.9 | 3.06× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,768.7 | 1,229.6 | 3.06× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 763.5 | 248.5 | 3.07× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,582.9 | 1,166.1 | 3.07× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,999.0 | 8,135.0 | 3.07× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,917.0 | 8,096.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,641.0 | 2,155.0 | 3.08× faster |
| abs | 3 elements | 370.8 | 120.2 | 3.08× faster |
| inner | 1,024 elements | 874.3 | 283.3 | 3.09× faster |
| integer operator.invert | 3 elements, int64 | 381.7 | 123.7 | 3.09× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,032.2 | 2,601.9 | 3.09× faster |
| floor divide | 3 elements | 419.2 | 135.8 | 3.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,014.5 | 975.5 | 3.09× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,254.2 | 8,495.5 | 3.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,717.0 | 1,202.5 | 3.09× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,061.9 | 343.5 | 3.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,657.0 | 1,506.5 | 3.09× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,321.4 | 1,397.6 | 3.09× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,609.3 | 1,166.2 | 3.09× faster |
| negative | 3 elements | 371.9 | 120.2 | 3.10× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,762.5 | 1,215.6 | 3.10× faster |
| copy | 3 elements | 440.3 | 142.1 | 3.10× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,293.8 | 2,354.1 | 3.10× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,767.1 | 4,765.8 | 3.10× faster |
| integer positive | 1,024 elements, int64 | 603.9 | 194.9 | 3.10× faster |
| Output reuse: isnan | 8 × 3, float64 | 335.2 | 108.1 | 3.10× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 4,888.1 | 1,576.9 | 3.10× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,127.4 | 363.7 | 3.10× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,155.9 | 372.7 | 3.10× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,359.0 | 1,082.3 | 3.10× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 788.5 | 254.0 | 3.10× faster |
| squared length | 1,024 elements | 707.5 | 227.9 | 3.10× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,345.8 | 1,399.3 | 3.11× faster |
| ix | 1,024 elements | 1,896.0 | 610.0 | 3.11× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,613.8 | 1,162.7 | 3.11× faster |
| Output reuse: negative | 8 × 3, float64 | 332.5 | 106.9 | 3.11× faster |
| logical not | 3 elements | 362.9 | 116.7 | 3.11× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,273.3 | 409.3 | 3.11× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,648.1 | 4,386.3 | 3.11× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,499.7 | 3,053.0 | 3.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,280.4 | 1,374.5 | 3.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,144.2 | 367.2 | 3.12× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,481.8 | 796.2 | 3.12× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,464.5 | 1,111.2 | 3.12× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,615.1 | 1,158.9 | 3.12× faster |
| outer | 1,024 elements | 11,446.6 | 3,668.2 | 3.12× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,163.2 | 2,936.4 | 3.12× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,082.4 | 346.7 | 3.12× faster |
| Arguments: ones dtype | 512 × 3, int64 | 1,308.3 | 418.6 | 3.13× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,616.6 | 1,157.2 | 3.13× faster |
| vstack | 1,024 elements | 2,451.0 | 782.8 | 3.13× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,042.1 | 332.7 | 3.13× faster |
| absolute | 3 elements | 370.3 | 118.1 | 3.13× faster |
| random.rand | 3 elements | 553.5 | 176.5 | 3.14× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,991.5 | 1,272.9 | 3.14× faster |
| Output reuse: abs | 8 × 3, float64 | 335.6 | 107.0 | 3.14× faster |
| bool | scalar 1,024 | 261.5 | 83.3 | 3.14× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,115.5 | 1,628.5 | 3.14× faster |
| Output reuse: positive | 8 × 3, float64 | 329.3 | 104.8 | 3.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,254.0 | 1,353.2 | 3.14× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,158.5 | 368.4 | 3.14× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,385.9 | 1,076.4 | 3.15× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,199.1 | 381.1 | 3.15× faster |
| 3D vector absolute value | pre-existing rows | 372.2 | 118.2 | 3.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,798.0 | 1,523.0 | 3.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,567.1 | 1,448.5 | 3.15× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,290.0 | 2,629.0 | 3.15× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 6,261.9 | 1,985.4 | 3.15× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,962.5 | 1,255.0 | 3.16× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,883.0 | 1,546.0 | 3.16× faster |
| bool | scalar 3 | 261.4 | 82.7 | 3.16× faster |
| 2D vector absolute value | pre-existing rows | 370.0 | 117.1 | 3.16× faster |
| ix | 3 elements | 1,863.3 | 589.3 | 3.16× faster |
| logical xor | 3 elements | 400.5 | 126.6 | 3.16× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,077.5 | 340.6 | 3.16× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,738.5 | 1,181.0 | 3.17× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,023.0 | 638.2 | 3.17× faster |
| array equal | 1,024 elements | 1,689.0 | 532.5 | 3.17× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 12,104.8 | 3,815.2 | 3.17× faster |
| ptp | 1,024 elements | 2,502.8 | 788.6 | 3.17× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 39,806.4 | 12,535.4 | 3.18× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,148.9 | 361.8 | 3.18× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,406.7 | 1,072.3 | 3.18× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,102.5 | 976.5 | 3.18× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,554.9 | 2,061.0 | 3.18× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,443.1 | 453.5 | 3.18× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,107.2 | 5,690.4 | 3.18× faster |
| integer operator.true divide | 3 elements, int64 | 855.0 | 268.7 | 3.18× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,070.0 | 650.0 | 3.18× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 556,943.8 | 174,884.9 | 3.18× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,075.4 | 651.1 | 3.19× faster |
| integer operator.absolute | 3 elements, int64 | 379.7 | 119.1 | 3.19× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 28,436.1 | 8,917.3 | 3.19× faster |
| diag | 3 elements | 1,095.4 | 343.5 | 3.19× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 380.1 | 119.2 | 3.19× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 6,156.9 | 1,928.8 | 3.19× faster |
| isneginf | 1,024 elements | 1,792.6 | 561.3 | 3.19× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 3,429.4 | 1,073.8 | 3.19× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,056.1 | 330.5 | 3.20× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,560.9 | 1,427.1 | 3.20× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,113.8 | 5,665.5 | 3.20× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 24,308.3 | 7,598.8 | 3.20× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 191,309.3 | 59,753.4 | 3.20× faster |
| where(condition): 2d | 512 × 2 | 5,454.2 | 1,703.1 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,141.4 | 356.3 | 3.20× faster |
| argmin | 1,024 elements | 1,148.3 | 358.4 | 3.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,056.9 | 954.1 | 3.20× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,758.0 | 1,172.5 | 3.21× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,136.7 | 354.5 | 3.21× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,136.7 | 354.4 | 3.21× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 556,966.2 | 173,642.9 | 3.21× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 304.1 | 94.7 | 3.21× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 3,492.2 | 1,087.1 | 3.21× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,233.9 | 7,852.2 | 3.21× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 6,182.1 | 1,921.9 | 3.22× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,487.3 | 462.2 | 3.22× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 39,127.9 | 12,145.5 | 3.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,455.9 | 1,693.5 | 3.22× faster |
| logical or | 3 elements | 402.6 | 124.8 | 3.23× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,024.0 | 8,065.8 | 3.23× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,268.9 | 7,830.7 | 3.23× faster |
| Arguments: searchsorted right | 512 elements | 947.4 | 293.5 | 3.23× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,210.9 | 7,192.0 | 3.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,452.8 | 1,689.0 | 3.23× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 1,658.0 | 513.5 | 3.23× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 39,328.8 | 12,175.9 | 3.23× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,883.2 | 1,200.4 | 3.24× faster |
| in-place left shift | 1,024 elements | 1,177.0 | 363.6 | 3.24× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 191,346.8 | 59,097.7 | 3.24× faster |
| flatnonzero | 3 elements | 904.1 | 278.9 | 3.24× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,531.1 | 1,089.0 | 3.24× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,489.4 | 1,075.9 | 3.24× faster |
| Output reuse: invert | 8 × 3, int64 | 319.4 | 98.4 | 3.25× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,154.4 | 355.0 | 3.25× faster |
| integer pow | 3 elements, int64 | 390.8 | 120.1 | 3.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 306.6 | 94.1 | 3.26× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 2,788.6 | 856.2 | 3.26× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,349.0 | 7,158.0 | 3.26× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,402.4 | 1,042.5 | 3.26× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 382,684.4 | 117,241.4 | 3.26× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 975.2 | 298.6 | 3.27× faster |
| cumsum | 1,024 elements | 3,883.3 | 1,188.6 | 3.27× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,622.5 | 1,414.7 | 3.27× faster |
| Output reuse: isinf | 8 × 3, float64 | 336.9 | 103.1 | 3.27× faster |
| squared length | 128 values, packed bool | 254.9 | 78.0 | 3.27× faster |
| integer power | 3 elements, int64 | 391.6 | 119.8 | 3.27× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,927.0 | 1,200.2 | 3.27× faster |
| Output reuse: fabs | 8 × 3, float64 | 340.9 | 104.1 | 3.27× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,265.0 | 996.9 | 3.28× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,775.1 | 847.3 | 3.28× faster |
| array equiv | 1,024 elements | 1,995.4 | 608.6 | 3.28× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,488.7 | 453.7 | 3.28× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 3,594.5 | 1,094.6 | 3.28× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,590.2 | 1,394.6 | 3.29× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 5,606.8 | 1,702.7 | 3.29× faster |
| broadcast arrays | 3 elements | 1,162.3 | 352.9 | 3.29× faster |
| Array method: prod | 1,024 elements | 1,752.3 | 531.4 | 3.30× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 982.3 | 297.7 | 3.30× faster |
| integer operator.positive | 3 elements, int64 | 377.0 | 114.0 | 3.31× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,827.0 | 1,156.0 | 3.31× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,617.1 | 1,092.2 | 3.31× faster |
| broadcast arrays | 1,024 elements | 1,170.4 | 353.3 | 3.31× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,090.8 | 2,742.3 | 3.32× faster |
| Arguments: randint dtype | 512 Boolean elements | 5,373.3 | 1,620.8 | 3.32× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,274.5 | 5,508.8 | 3.32× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 181,430.9 | 54,688.1 | 3.32× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 2,653.5 | 799.8 | 3.32× faster |
| Array method: sum | 1,024 elements | 769.4 | 231.7 | 3.32× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,878.8 | 565.4 | 3.32× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,357.5 | 408.5 | 3.32× faster |
| integer not equal | 3 elements, int64 | 387.5 | 116.6 | 3.32× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 3,455.5 | 1,039.2 | 3.33× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 1,069.5 | 321.6 | 3.33× faster |
| integer greater equal | 3 elements, int64 | 391.6 | 117.7 | 3.33× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,155.3 | 347.0 | 3.33× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,661.9 | 4,700.5 | 3.33× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,166.9 | 1,250.3 | 3.33× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 651.6 | 195.4 | 3.34× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,780.0 | 1,133.0 | 3.34× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,971.9 | 4,486.9 | 3.34× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 39,961.0 | 11,961.1 | 3.34× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 39,938.9 | 11,952.6 | 3.34× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,527.5 | 3,446.0 | 3.35× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,541.0 | 3,448.5 | 3.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,528.6 | 456.6 | 3.35× faster |
| integer less equal | 3 elements, int64 | 393.4 | 117.5 | 3.35× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 3,534.4 | 1,054.7 | 3.35× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,933.5 | 875.2 | 3.35× faster |
| 2D vector unary plus | pre-existing rows | 383.0 | 114.3 | 3.35× faster |
| diag | 32 elements | 1,464.5 | 436.8 | 3.35× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 2,675.0 | 797.7 | 3.35× faster |
| greater equal | 3 elements | 406.4 | 121.1 | 3.35× faster |
| integer greater | 3 elements, int64 | 393.5 | 117.1 | 3.36× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 2,667.9 | 793.9 | 3.36× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 478,729.0 | 142,459.2 | 3.36× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,998.6 | 1,189.0 | 3.36× faster |
| not equal | 3 elements | 404.9 | 120.2 | 3.37× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 6,273.6 | 1,863.0 | 3.37× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 1,060.2 | 314.8 | 3.37× faster |
| integer equal | 3 elements, int64 | 393.8 | 116.9 | 3.37× faster |
| less equal | 3 elements | 400.8 | 118.9 | 3.37× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 3,980.1 | 1,180.6 | 3.37× faster |
| nanmin | 1,024 elements, finite/NaN | 2,965.8 | 879.7 | 3.37× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,136.9 | 337.2 | 3.37× faster |
| integer operator.positive | 1,024 elements, int64 | 624.8 | 185.3 | 3.37× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 481,956.6 | 142,913.0 | 3.37× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 321,642.8 | 95,357.2 | 3.37× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,606.7 | 1,068.4 | 3.38× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,209.4 | 1,246.7 | 3.38× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,667.3 | 789.3 | 3.38× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,129.0 | 1,221.4 | 3.38× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 662.6 | 195.8 | 3.38× faster |
| integer less | 3 elements, int64 | 392.9 | 116.1 | 3.39× faster |
| left shift | 1,024 elements | 750.5 | 221.7 | 3.39× faster |
| bitwise xor | 3 elements | 395.9 | 116.9 | 3.39× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 298.4 | 88.1 | 3.39× faster |
| hstack | 1,024 elements | 1,842.6 | 543.5 | 3.39× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,464.5 | 3,676.0 | 3.39× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.8 | 339.4 | 3.39× faster |
| fmin.different | 3 elements | 423.3 | 124.8 | 3.39× faster |
| 3D vector unary plus | pre-existing rows | 386.3 | 113.9 | 3.39× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 2,455.1 | 723.7 | 3.39× faster |
| arange: float dtype | 576 elements | 804.9 | 237.3 | 3.39× faster |
| Array method: prod | 3 elements | 647.4 | 190.8 | 3.39× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 18,254.5 | 5,379.8 | 3.39× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,523.1 | 1,626.2 | 3.40× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,540.5 | 3,691.0 | 3.40× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 2,687.2 | 790.6 | 3.40× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 15,199.2 | 4,468.2 | 3.40× faster |
| bitwise and | 3 elements | 394.8 | 116.0 | 3.40× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 311,946.8 | 91,631.4 | 3.40× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 3,584.2 | 1,052.6 | 3.41× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,719.1 | 798.5 | 3.41× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 13,900.0 | 4,079.8 | 3.41× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 1,228.2 | 360.4 | 3.41× faster |
| Arguments: take wrap | 8 × 3, float64 | 974.4 | 285.9 | 3.41× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,394.4 | 409.0 | 3.41× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 720.8 | 211.4 | 3.41× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 476,652.6 | 139,765.1 | 3.41× faster |
| stack | 1,024 elements | 2,581.5 | 756.9 | 3.41× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,144.4 | 335.4 | 3.41× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,208.6 | 940.3 | 3.41× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 3,629.7 | 1,063.5 | 3.41× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,771.0 | 1,104.0 | 3.42× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 2,724.8 | 796.8 | 3.42× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,058.0 | 309.4 | 3.42× faster |
| equal | 3 elements | 409.5 | 119.7 | 3.42× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 475,956.3 | 139,126.6 | 3.42× faster |
| diff | 3 elements | 1,761.6 | 514.8 | 3.42× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,555.5 | 1,038.6 | 3.42× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,418.5 | 3,627.5 | 3.42× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 39,238.6 | 11,460.5 | 3.42× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,839.1 | 1,121.0 | 3.42× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,056.0 | 308.3 | 3.43× faster |
| less | 3 elements | 407.5 | 118.9 | 3.43× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,882.8 | 1,132.0 | 3.43× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,310.1 | 3,297.0 | 3.43× faster |
| bitwise or | 3 elements | 400.1 | 116.6 | 3.43× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 6,361.2 | 1,852.5 | 3.43× faster |
| logical and: int64 / int scalar first | 10,000 elements | 14,001.0 | 4,076.5 | 3.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,580.5 | 1,042.0 | 3.44× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,681.0 | 4,558.5 | 3.44× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 128,041.0 | 37,214.0 | 3.44× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,479.0 | 3,626.0 | 3.44× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 2,492.6 | 724.1 | 3.44× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,822.9 | 1,110.5 | 3.44× faster |
| eye | 2 × 2 | 1,113.7 | 322.9 | 3.45× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 301.9 | 87.5 | 3.45× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,690.9 | 1,069.7 | 3.45× faster |
| operator.left shift | 1,024 elements | 774.7 | 224.4 | 3.45× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,790.8 | 1,966.4 | 3.45× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 307.8 | 89.1 | 3.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,430.6 | 1,282.5 | 3.45× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 3,489.3 | 1,010.0 | 3.45× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 425,969.7 | 123,136.7 | 3.46× faster |
| Output reuse: round | 512 × 3, float64 | 1,315.9 | 380.3 | 3.46× faster |
| cross | 1,024 × 3 | 23,076.2 | 6,669.0 | 3.46× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 14,046.1 | 4,056.8 | 3.46× faster |
| copy | 1,024 elements | 758.4 | 219.0 | 3.46× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 13,530.3 | 3,905.9 | 3.46× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,988.0 | 2,304.7 | 3.47× faster |
| greater | 3 elements | 416.9 | 120.3 | 3.47× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,005.5 | 4,328.5 | 3.47× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,432.0 | 3,295.5 | 3.47× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 309.5 | 89.2 | 3.47× faster |
| Array protocol: iter | 1,024 int64 elements | 29,079.1 | 8,375.7 | 3.47× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,692.0 | 3,367.0 | 3.47× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,898.4 | 546.7 | 3.47× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 2,446.5 | 704.5 | 3.47× faster |
| logical and: int64 / int scalar | 10,000 elements | 14,024.4 | 4,037.7 | 3.47× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 421,752.5 | 121,402.1 | 3.47× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,897.2 | 1,120.8 | 3.48× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 3,624.0 | 1,041.6 | 3.48× faster |
| distance | 1,024 elements | 2,429.4 | 698.2 | 3.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,450.0 | 3,574.0 | 3.48× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,388.0 | 397.6 | 3.49× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,898.1 | 2,548.1 | 3.49× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,823.7 | 522.2 | 3.49× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,527.5 | 1,295.0 | 3.50× faster |
| integer subtract | 3 elements, int64 | 389.9 | 111.5 | 3.50× faster |
| full like | 1,024 elements | 1,226.0 | 350.3 | 3.50× faster |
| trace | 32 × 32 | 1,025.5 | 292.9 | 3.50× faster |
| remainder | 3 elements | 417.3 | 119.1 | 3.51× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 3,224.8 | 919.7 | 3.51× faster |
| Arguments: take clip | 8 × 3, float64 | 977.2 | 278.5 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,456.4 | 3,264.5 | 3.51× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 3,140.2 | 894.5 | 3.51× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 75,899.8 | 21,611.4 | 3.51× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 962.6 | 274.0 | 3.51× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,853.7 | 1,096.6 | 3.51× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,150.3 | 2,603.5 | 3.51× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 3,739.4 | 1,063.9 | 3.51× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,649.8 | 1,890.4 | 3.52× faster |
| mod | 3 elements | 417.1 | 118.4 | 3.52× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,497.3 | 708.9 | 3.52× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,768.9 | 785.7 | 3.52× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,630.5 | 1,314.0 | 3.52× faster |
| integer add | 3 elements, int64 | 391.5 | 111.1 | 3.52× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,531.5 | 1,001.1 | 3.53× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,623.0 | 1,309.5 | 3.53× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 992.1 | 280.9 | 3.53× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,081.5 | 2,284.4 | 3.54× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 2,480.2 | 700.5 | 3.54× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,821.4 | 1,079.3 | 3.54× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 13,802.1 | 3,895.7 | 3.54× faster |
| Array method: min | 3 elements | 537.9 | 151.6 | 3.55× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 1,253.4 | 353.3 | 3.55× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,209.9 | 2,031.9 | 3.55× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 59,392.8 | 16,733.6 | 3.55× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,040.7 | 293.2 | 3.55× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,337.4 | 376.7 | 3.55× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 76,685.1 | 21,582.8 | 3.55× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,435.0 | 5,469.3 | 3.55× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 13,919.5 | 3,916.7 | 3.55× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,456.0 | 409.5 | 3.56× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,909.3 | 536.6 | 3.56× faster |
| full | 1,024 elements | 1,080.7 | 303.6 | 3.56× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,898.5 | 1,092.6 | 3.57× faster |
| Arguments: full dtype | 8 × 3, int64 | 911.4 | 255.4 | 3.57× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 2,706.2 | 758.3 | 3.57× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 5,634.9 | 1,578.7 | 3.57× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,715.0 | 760.6 | 3.57× faster |
| integer multiply | 3 elements, int64 | 406.1 | 113.7 | 3.57× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,341.1 | 375.2 | 3.57× faster |
| in-place add | 1,024 elements | 1,148.0 | 321.0 | 3.58× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 5,645.6 | 1,574.4 | 3.59× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 30,030.5 | 8,368.6 | 3.59× faster |
| isposinf | 1,024 elements | 2,261.4 | 628.6 | 3.60× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,896.7 | 1,080.7 | 3.61× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,159.1 | 1,985.1 | 3.61× faster |
| 3D vector negation | pre-existing rows | 393.6 | 109.1 | 3.61× faster |
| 2D vector negation | pre-existing rows | 392.8 | 108.8 | 3.61× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 733,868.0 | 203,136.4 | 3.61× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 556,589.0 | 154,052.1 | 3.61× faster |
| Array method: max | 3 elements | 551.9 | 152.7 | 3.61× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 44,597.2 | 12,342.8 | 3.61× faster |
| in-place subtract | 1,024 elements | 1,155.5 | 319.5 | 3.62× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 31,519.0 | 8,713.7 | 3.62× faster |
| rollaxis | 1 × 3 | 641.1 | 177.2 | 3.62× faster |
| rollaxis | 16 × 64 | 641.5 | 177.1 | 3.62× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,818.7 | 1,606.0 | 3.62× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,763.5 | 1,314.5 | 3.62× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,055.3 | 2,222.3 | 3.62× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 557,610.7 | 153,814.4 | 3.63× faster |
| right shift | 3 elements | 395.0 | 109.0 | 3.63× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,536.5 | 1,250.5 | 3.63× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,851.6 | 1,337.0 | 3.63× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,456.8 | 1,503.8 | 3.63× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,437.2 | 1,496.9 | 3.63× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 7,758.5 | 2,132.9 | 3.64× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,938,301.4 | 532,728.8 | 3.64× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,204.3 | 1,428.9 | 3.64× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,789.5 | 1,314.0 | 3.65× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,235.6 | 1,710.5 | 3.65× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,336.5 | 366.6 | 3.65× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,340.9 | 367.7 | 3.65× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,496.7 | 1,506.9 | 3.65× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,132.7 | 857.5 | 3.65× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 8,896.9 | 2,430.8 | 3.66× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,466.1 | 1,492.8 | 3.66× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,205.0 | 329.0 | 3.66× faster |
| ones like | 1,024 elements | 1,529.0 | 417.4 | 3.66× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,367.9 | 373.3 | 3.66× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 199,400.9 | 54,398.2 | 3.67× faster |
| trace | 1 × 3 | 998.2 | 272.2 | 3.67× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,575.1 | 973.4 | 3.67× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 7,752.9 | 2,108.8 | 3.68× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,662.6 | 1,268.0 | 3.68× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,956,626.0 | 531,795.4 | 3.68× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 14,297.9 | 3,885.8 | 3.68× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,452.0 | 394.5 | 3.68× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,361.1 | 369.8 | 3.68× faster |
| vstack | 3 elements | 1,828.4 | 496.5 | 3.68× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,410.9 | 3,629.0 | 3.70× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 7,756.5 | 2,098.3 | 3.70× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 975.6 | 263.9 | 3.70× faster |
| eye | 32 × 32 | 1,549.5 | 419.0 | 3.70× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,935.3 | 1,063.7 | 3.70× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,861.5 | 2,392.1 | 3.70× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,642.0 | 3,673.5 | 3.71× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,929.5 | 2,404.5 | 3.71× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,946.6 | 1,062.3 | 3.72× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,307.9 | 1,966.9 | 3.72× faster |
| int64 | scalar 3 | 303.4 | 81.6 | 3.72× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,795.5 | 2,903.0 | 3.72× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,182.7 | 317.8 | 3.72× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 199,632.4 | 53,578.4 | 3.73× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,609.1 | 968.5 | 3.73× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 967.2 | 259.5 | 3.73× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,609.0 | 1,236.0 | 3.73× faster |
| intp | scalar 1,024 | 303.5 | 81.4 | 3.73× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,244.0 | 333.5 | 3.73× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 620,807.4 | 166,370.2 | 3.73× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,182.6 | 1,388.0 | 3.73× faster |
| left shift | 3 elements | 400.8 | 107.3 | 3.73× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 371,015.6 | 99,357.8 | 3.73× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,066.7 | 2,159.6 | 3.74× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,345.4 | 1,161.8 | 3.74× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,022.0 | 1,342.5 | 3.74× faster |
| argwhere | 1,024 elements | 5,154.1 | 1,376.5 | 3.74× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,815.2 | 751.3 | 3.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,024.9 | 3,208.1 | 3.75× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,376.5 | 1,700.5 | 3.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,148.5 | 1,373.0 | 3.75× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 851.3 | 226.9 | 3.75× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 3,740.2 | 996.8 | 3.75× faster |
| int64 | scalar 1,024 | 304.4 | 81.1 | 3.75× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 39,950.9 | 10,641.6 | 3.75× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,003.5 | 2,130.1 | 3.76× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.7 | 1,164.1 | 3.76× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,857.0 | 493.9 | 3.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,538.0 | 1,206.5 | 3.76× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 270,979.9 | 72,022.8 | 3.76× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 62,624.0 | 16,632.5 | 3.77× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 62,719.6 | 16,649.5 | 3.77× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,857.7 | 758.3 | 3.77× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,384.6 | 1,163.1 | 3.77× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 59,477.7 | 15,766.0 | 3.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,384.9 | 1,162.2 | 3.77× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,167.4 | 308.9 | 3.78× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 968.3 | 256.1 | 3.78× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,058.5 | 71,656.1 | 3.78× faster |
| Arguments: full like dtype | 8 × 3, int64 | 1,103.8 | 291.6 | 3.79× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,116.2 | 2,407.9 | 3.79× faster |
| Array method: any | 3 elements | 1,159.9 | 306.2 | 3.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,406.2 | 1,163.1 | 3.79× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,410.9 | 1,164.3 | 3.79× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 31,217.7 | 8,233.3 | 3.79× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 7,624.0 | 2,009.4 | 3.79× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,507.2 | 396.9 | 3.80× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,649.5 | 3,593.4 | 3.80× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,654.1 | 1,223.5 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,799.5 | 1,261.5 | 3.80× faster |
| integer operator.less | 3 elements, int64 | 417.9 | 109.6 | 3.81× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,602.2 | 5,136.3 | 3.82× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,333.0 | 3,227.5 | 3.82× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,223.7 | 1,627.0 | 3.83× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,996.5 | 1,305.5 | 3.83× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 805.5 | 210.4 | 3.83× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,991.4 | 1,564.5 | 3.83× faster |
| integer operator.not equal | 3 elements, int64 | 420.1 | 109.6 | 3.83× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 3,848.2 | 1,003.3 | 3.84× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 19,913.0 | 5,189.8 | 3.84× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,380.7 | 1,402.3 | 3.84× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,564.1 | 407.6 | 3.84× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,470.7 | 643.4 | 3.84× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,746.5 | 1,235.5 | 3.84× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,015.5 | 3,125.0 | 3.84× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 1,180.3 | 306.9 | 3.85× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,576.5 | 1,190.0 | 3.85× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,732.0 | 1,749.5 | 3.85× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,183.6 | 1,347.0 | 3.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,411.4 | 1,404.4 | 3.85× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,738.3 | 2,267.1 | 3.85× faster |
| integer operator.equal | 3 elements, int64 | 422.5 | 109.6 | 3.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,733.0 | 3,561.5 | 3.86× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,276.0 | 2,924.0 | 3.86× faster |
| integer operator.greater equal | 3 elements, int64 | 422.3 | 109.5 | 3.86× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 8,767.1 | 2,273.0 | 3.86× faster |
| array equal | 3 elements | 1,276.2 | 330.7 | 3.86× faster |
| linalg.norm | 1,024 elements | 1,209.3 | 313.3 | 3.86× faster |
| integer operator.less equal | 3 elements, int64 | 424.8 | 110.0 | 3.86× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,166.7 | 819.2 | 3.87× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,466.0 | 1,413.4 | 3.87× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,957.6 | 1,021.3 | 3.88× faster |
| Output reuse: fmax | 8 × 3, float64 | 593.5 | 153.0 | 3.88× faster |
| count nonzero | 128 values, packed bool | 254.8 | 65.6 | 3.88× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,323.8 | 1,113.8 | 3.88× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 34,457.8 | 8,875.4 | 3.88× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,728.0 | 2,761.5 | 3.88× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,871.9 | 481.4 | 3.89× faster |
| integer operator.greater | 3 elements, int64 | 423.7 | 108.9 | 3.89× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 3,607.1 | 926.8 | 3.89× faster |
| intp | scalar 3 | 316.2 | 81.2 | 3.89× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,525.0 | 905.5 | 3.89× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,709.8 | 1,722.8 | 3.89× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 476.1 | 122.2 | 3.90× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 5,789.4 | 1,482.2 | 3.91× faster |
| clip | 16 × 16, int64, broadcast array bounds | 3,243.4 | 829.5 | 3.91× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 61,545.8 | 15,736.9 | 3.91× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 477.3 | 122.0 | 3.91× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,040.9 | 265.8 | 3.92× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,460.1 | 1,393.5 | 3.92× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,088.0 | 2,826.0 | 3.92× faster |
| Output reuse: argmax | 8 × 3, float64 | 846.0 | 215.5 | 3.93× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,180.9 | 3,102.5 | 3.93× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,592.9 | 914.6 | 3.93× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 50,088.2 | 12,726.0 | 3.94× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,341.5 | 1,102.9 | 3.94× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 972.8 | 247.0 | 3.94× faster |
| array equiv | 3 elements | 1,593.0 | 404.4 | 3.94× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,523.0 | 2,412.6 | 3.95× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,597.5 | 1,164.1 | 3.95× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 926.5 | 234.4 | 3.95× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,511.4 | 888.1 | 3.95× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 31,647.5 | 7,997.8 | 3.96× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 31,698.9 | 8,009.4 | 3.96× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 929.2 | 234.4 | 3.96× faster |
| Arguments: index range | 512 × 3, float64 | 26,819.5 | 6,757.2 | 3.97× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,299.2 | 1,083.1 | 3.97× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 496.2 | 125.0 | 3.97× faster |
| around | 1,024 elements | 1,391.2 | 350.3 | 3.97× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 6,812.3 | 1,714.9 | 3.97× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 48,145.9 | 12,080.2 | 3.99× faster |
| ravel multi index | 3 elements | 1,031.7 | 258.6 | 3.99× faster |
| in-place bitwise xor | 1,024 elements | 1,183.0 | 296.5 | 3.99× faster |
| Array protocol: iter | 3 int64 elements | 573.4 | 143.7 | 3.99× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,148.0 | 2,793.0 | 3.99× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,091.4 | 273.2 | 3.99× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 319,954.0 | 80,002.6 | 4.00× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 3,886.8 | 971.5 | 4.00× faster |
| in-place bitwise and | 1,024 elements | 1,182.0 | 295.0 | 4.01× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,182.3 | 544.6 | 4.01× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,496.5 | 372.9 | 4.01× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,631.2 | 406.1 | 4.02× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,019.9 | 1,996.1 | 4.02× faster |
| Output reuse: fmin | 8 × 3, float64 | 614.6 | 152.9 | 4.02× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,610.2 | 1,146.0 | 4.02× faster |
| integer operator.multiply | 3 elements, int64 | 420.3 | 104.5 | 4.02× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 850.4 | 211.3 | 4.02× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,091.5 | 1,265.1 | 4.02× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,652.4 | 907.1 | 4.03× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,964.7 | 1,976.8 | 4.03× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,186.0 | 1,527.5 | 4.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,999.6 | 1,233.5 | 4.05× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,916.8 | 965.4 | 4.06× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 6,631.5 | 1,632.7 | 4.06× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 167,419.2 | 41,190.2 | 4.06× faster |
| operator.right shift | 3 elements | 423.1 | 104.1 | 4.07× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,914.3 | 961.8 | 4.07× faster |
| logical or | 1,024 elements | 1,623.7 | 398.2 | 4.08× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 615,468.6 | 150,928.4 | 4.08× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,976.3 | 729.2 | 4.08× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,930.4 | 472.9 | 4.08× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,824.2 | 1,670.9 | 4.08× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 860.4 | 210.6 | 4.09× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,025.5 | 2,698.0 | 4.09× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,397.4 | 1,319.5 | 4.09× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 861.5 | 210.5 | 4.09× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,118.6 | 273.3 | 4.09× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,179.5 | 1,021.0 | 4.09× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 855.2 | 208.8 | 4.10× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,712.4 | 2,126.1 | 4.10× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,586.3 | 387.1 | 4.10× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,222.5 | 1,516.5 | 4.10× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,047.9 | 1,961.2 | 4.10× faster |
| Arguments: searchsorted right | 8 elements | 914.6 | 222.9 | 4.10× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 190,421.5 | 46,389.5 | 4.10× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,993.2 | 1,216.1 | 4.11× faster |
| Output reuse: argmin | 8 × 3, float64 | 840.9 | 204.8 | 4.11× faster |
| integer operator.add | 3 elements, int64 | 422.8 | 102.8 | 4.11× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,133.1 | 275.1 | 4.12× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,240.5 | 301.2 | 4.12× faster |
| 2D vector addition | indexed row, tuple as right operand | 884.7 | 214.5 | 4.12× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,485.1 | 602.4 | 4.12× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,929.5 | 2,407.1 | 4.13× faster |
| operator.xor | 3 elements | 428.6 | 103.9 | 4.13× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 861.0 | 208.7 | 4.13× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,035.9 | 493.4 | 4.13× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 168,666.2 | 40,874.7 | 4.13× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,819.7 | 1,410.1 | 4.13× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 522.1 | 126.5 | 4.13× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,350.5 | 811.5 | 4.13× faster |
| Arguments: full array fill | 512 × 3, float64 | 3,057.5 | 739.1 | 4.14× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 186,021.6 | 44,914.7 | 4.14× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,652.6 | 881.4 | 4.14× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,156.5 | 279.0 | 4.15× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,151.5 | 1,242.5 | 4.15× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,872.7 | 2,136.6 | 4.15× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 6,414.9 | 1,544.3 | 4.15× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 3,296.9 | 793.5 | 4.15× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,583.8 | 621.0 | 4.16× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,150.0 | 997.0 | 4.16× faster |
| amax | 1,024 elements | 1,388.4 | 333.3 | 4.17× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,034.0 | 3,127.4 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,162.7 | 278.7 | 4.17× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 32,461.4 | 7,778.7 | 4.17× faster |
| amin | 1,024 elements | 1,389.0 | 332.8 | 4.17× faster |
| squared length | 128 values, stepped bool | 289.2 | 69.3 | 4.17× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,478.6 | 5,381.5 | 4.18× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,840.6 | 3,072.5 | 4.18× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,907.6 | 1,413.6 | 4.18× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,928.0 | 3,092.0 | 4.18× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,469.5 | 590.5 | 4.18× faster |
| integer operator.bitwise and | 3 elements, int64 | 430.7 | 103.0 | 4.18× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 630,731.9 | 150,790.0 | 4.18× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,924.5 | 5,241.5 | 4.18× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,725.0 | 890.5 | 4.18× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 6,426.0 | 1,536.1 | 4.18× faster |
| rad2deg | 1,024 elements | 1,762.8 | 421.3 | 4.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,637.6 | 869.3 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,520.9 | 1,558.1 | 4.19× faster |
| Arguments: fromiter count | 512 Python integers | 10,386.1 | 2,481.1 | 4.19× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,041.0 | 1,204.0 | 4.19× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 6,865.5 | 1,637.5 | 4.19× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,014.6 | 1,196.0 | 4.19× faster |
| identity | 2 × 2 | 1,482.4 | 353.5 | 4.19× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 891.6 | 212.6 | 4.19× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 6,873.0 | 1,638.1 | 4.20× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,507.1 | 1,073.3 | 4.20× faster |
| degrees | 1,024 elements | 1,771.8 | 421.2 | 4.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,115.9 | 1,216.0 | 4.21× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 6,824.1 | 1,620.5 | 4.21× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 2,778.8 | 659.8 | 4.21× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 17,231.5 | 4,091.4 | 4.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,091.5 | 5,236.9 | 4.22× faster |
| integer operator.subtract | 3 elements, int64 | 419.5 | 99.4 | 4.22× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,153.8 | 273.4 | 4.22× faster |
| integer operator.bitwise or | 3 elements, int64 | 431.2 | 102.1 | 4.22× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 895.7 | 212.1 | 4.22× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,246.6 | 295.1 | 4.22× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,510.5 | 1,067.1 | 4.23× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,384.8 | 564.0 | 4.23× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,606.5 | 5,346.0 | 4.23× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 203,903.0 | 48,184.6 | 4.23× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 982,740.8 | 232,205.2 | 4.23× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,490.0 | 588.0 | 4.23× faster |
| Output reuse: copysign | 8 × 3, float64 | 568.7 | 134.2 | 4.24× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,382.0 | 562.1 | 4.24× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,415.4 | 569.6 | 4.24× faster |
| positive | 1,024 elements | 837.3 | 197.4 | 4.24× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 943.9 | 222.4 | 4.24× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 206,753.8 | 48,676.5 | 4.25× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 891.2 | 209.7 | 4.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 942.9 | 221.8 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,157.1 | 272.1 | 4.25× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 206,718.6 | 48,593.5 | 4.25× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 3,064.2 | 719.8 | 4.26× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 3,324.0 | 780.4 | 4.26× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 6,666.7 | 1,565.1 | 4.26× faster |
| Arguments: ones dtype | 8 × 3, int64 | 867.8 | 203.7 | 4.26× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 206,680.5 | 48,471.1 | 4.26× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,083.1 | 488.1 | 4.27× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,962.4 | 1,160.4 | 4.28× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 377,660.0 | 88,281.4 | 4.28× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,868.9 | 436.8 | 4.28× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,235.6 | 288.8 | 4.28× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,822.0 | 893.0 | 4.28× faster |
| 2D vector addition | indexed row, tuple as left operand | 905.8 | 211.5 | 4.28× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,698.0 | 1,563.5 | 4.28× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,179.0 | 1,675.8 | 4.28× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,132.3 | 263.9 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,384.0 | 555.5 | 4.29× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,198.9 | 1,444.0 | 4.29× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,935.6 | 1,382.4 | 4.29× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,133.7 | 264.0 | 4.29× faster |
| 3D vector addition | indexed row, tuple as right operand | 929.0 | 216.3 | 4.29× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 377,685.0 | 87,899.4 | 4.30× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 887.2 | 206.4 | 4.30× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,824.0 | 656.5 | 4.30× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,179.0 | 1,203.4 | 4.30× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,423.5 | 563.0 | 4.30× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,171.9 | 504.4 | 4.31× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,243.3 | 288.5 | 4.31× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 919.2 | 213.2 | 4.31× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 881.6 | 204.4 | 4.31× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,225.5 | 283.9 | 4.32× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 34,937.0 | 8,091.6 | 4.32× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,762.6 | 1,334.3 | 4.32× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 6,957.7 | 1,610.2 | 4.32× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 872.1 | 201.8 | 4.32× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,302.1 | 532.1 | 4.33× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,823.4 | 421.0 | 4.33× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 5,676.4 | 1,310.4 | 4.33× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 917.8 | 211.8 | 4.33× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 6,005.5 | 1,385.7 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,235.0 | 284.9 | 4.34× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 957.8 | 220.8 | 4.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,386.1 | 5,159.0 | 4.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,519.5 | 5,188.5 | 4.34× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 3,051.6 | 702.8 | 4.34× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,459.6 | 1,487.3 | 4.34× faster |
| identity | 32 × 32 | 1,969.1 | 453.4 | 4.34× faster |
| 3D vector addition | indexed row, tuple as left operand | 926.0 | 213.1 | 4.35× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 425,335.7 | 97,846.2 | 4.35× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,360.0 | 542.5 | 4.35× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,539.4 | 1,733.1 | 4.35× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 76,156.8 | 17,496.5 | 4.35× faster |
| fromiter | 1,024 elements | 20,093.9 | 4,610.3 | 4.36× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 5,226.1 | 1,198.6 | 4.36× faster |
| integer operator.power | 1,024 elements, int64 | 2,415.6 | 553.9 | 4.36× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,238.9 | 513.0 | 4.36× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,492.5 | 571.0 | 4.37× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,505.5 | 573.5 | 4.37× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,736.5 | 4,974.0 | 4.37× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,488.4 | 569.0 | 4.37× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 15,765.5 | 3,603.1 | 4.38× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 76,718.5 | 17,533.3 | 4.38× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 6,741.0 | 1,540.3 | 4.38× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,571.1 | 1,501.5 | 4.38× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,317.4 | 3,041.5 | 4.38× faster |
| Output reuse: maximum | 8 × 3, float64 | 590.7 | 134.9 | 4.38× faster |
| operator.left shift | 3 elements | 437.4 | 99.8 | 4.38× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,224.9 | 1,648.5 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,489.9 | 568.0 | 4.38× faster |
| Output reuse: positive | 512 × 3, float64 | 951.2 | 216.9 | 4.39× faster |
| full like | 3 elements | 915.9 | 208.8 | 4.39× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,632.0 | 1,740.0 | 4.39× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 4,950.7 | 1,128.7 | 4.39× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 931.8 | 212.3 | 4.39× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,397.0 | 546.0 | 4.39× faster |
| interp | 1,024 elements | 7,406.5 | 1,685.3 | 4.39× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,329.6 | 530.0 | 4.40× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,022.2 | 232.1 | 4.40× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,080.0 | 5,012.6 | 4.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,229.7 | 279.1 | 4.41× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,396.5 | 544.0 | 4.41× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 537.8 | 122.0 | 4.41× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,263.3 | 286.5 | 4.41× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,889.4 | 1,332.4 | 4.42× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 3,578.5 | 809.5 | 4.42× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,041.3 | 1,139.3 | 4.42× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 2,659.2 | 600.9 | 4.43× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,834,059.4 | 1,091,608.6 | 4.43× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,251.9 | 282.7 | 4.43× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,832.7 | 2,895.7 | 4.43× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 424,651.4 | 95,768.1 | 4.43× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,980.2 | 1,797.1 | 4.44× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 2,462.8 | 554.6 | 4.44× faster |
| divmod | 3 elements | 973.9 | 219.3 | 4.44× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,246.5 | 280.3 | 4.45× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,369.5 | 532.5 | 4.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,962.3 | 889.7 | 4.45× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,841,784.0 | 1,086,178.6 | 4.46× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,019.1 | 228.5 | 4.46× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 526.0 | 117.9 | 4.46× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,459.3 | 774.9 | 4.46× faster |
| Array protocol: repr | 1,024 int64 elements | 29,594.1 | 6,628.3 | 4.46× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 526.2 | 117.7 | 4.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,686.0 | 824.0 | 4.47× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 2,592.2 | 579.4 | 4.47× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 2,661.5 | 594.5 | 4.48× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,378.3 | 1,199.9 | 4.48× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 2,674.9 | 596.7 | 4.48× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,387.3 | 1,201.6 | 4.48× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,023.4 | 228.2 | 4.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,485.5 | 1,223.2 | 4.48× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,566.0 | 572.0 | 4.49× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,040.6 | 232.0 | 4.49× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 2,495.6 | 555.3 | 4.49× faster |
| Arguments: full like array fill | 512 × 3, float64 | 3,187.7 | 709.3 | 4.49× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,538.6 | 1,676.0 | 4.50× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 476,849.5 | 105,976.3 | 4.50× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 2,420.8 | 537.9 | 4.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,697.0 | 1,265.6 | 4.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,613.4 | 1,246.5 | 4.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 963.2 | 213.8 | 4.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,569.3 | 1,234.4 | 4.51× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,901.5 | 864.5 | 4.51× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,028.7 | 227.9 | 4.51× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,250.5 | 498.0 | 4.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,523.9 | 337.2 | 4.52× faster |
| repeat | 3 elements | 874.9 | 193.5 | 4.52× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,248.8 | 1,380.9 | 4.53× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,675.3 | 591.0 | 4.53× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 2,469.7 | 545.5 | 4.53× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,666.0 | 1,471.1 | 4.53× faster |
| Output reuse: minimum | 8 × 3, float64 | 615.9 | 135.9 | 4.53× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 2,687.7 | 592.6 | 4.54× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 2,596.7 | 572.2 | 4.54× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 2,900.0 | 637.6 | 4.55× faster |
| take | 1,024 elements | 2,368.2 | 520.3 | 4.55× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 2,477.0 | 544.0 | 4.55× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,627.6 | 1,455.0 | 4.56× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 476,972.2 | 104,677.3 | 4.56× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,240.0 | 271.9 | 4.56× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,039.4 | 227.9 | 4.56× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,367.9 | 957.3 | 4.56× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,382.0 | 522.0 | 4.56× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,227.6 | 268.9 | 4.57× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 2,394.0 | 523.9 | 4.57× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,033.0 | 881.4 | 4.58× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 2,211.0 | 482.9 | 4.58× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 2,713.1 | 592.6 | 4.58× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 970.2 | 211.7 | 4.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,934.0 | 857.5 | 4.59× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,028.6 | 224.1 | 4.59× faster |
| vecdot | 3 elements | 727.4 | 158.4 | 4.59× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,309.0 | 502.4 | 4.60× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 2,712.5 | 590.0 | 4.60× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 2,225.4 | 483.7 | 4.60× faster |
| stack | 3 elements | 1,813.7 | 394.1 | 4.60× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,861.8 | 1,056.4 | 4.60× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 8,692.8 | 1,888.5 | 4.60× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 2,444.9 | 531.1 | 4.60× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 3,349.3 | 727.2 | 4.61× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,723.4 | 1,459.1 | 4.61× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,148.9 | 900.4 | 4.61× faster |
| coplanar: integer points | 10,000 elements | 125,145.9 | 27,145.8 | 4.61× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 928.1 | 201.3 | 4.61× faster |
| full | 3 elements | 764.0 | 165.5 | 4.62× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,734.2 | 1,458.7 | 4.62× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 2,115.9 | 458.1 | 4.62× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 198,066.4 | 42,856.5 | 4.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,978.4 | 860.4 | 4.62× faster |
| determinant | 32 × 32 | 9,584.2 | 2,068.4 | 4.63× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,055.5 | 227.7 | 4.64× faster |
| Array method: any | 1,024 elements | 1,433.6 | 309.2 | 4.64× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 26,935.2 | 5,805.9 | 4.64× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 197,917.1 | 42,637.0 | 4.64× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,010.9 | 433.2 | 4.64× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 863.4 | 185.8 | 4.65× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,000.8 | 1,720.4 | 4.65× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 196,136.6 | 42,148.4 | 4.65× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 5,669.8 | 1,217.1 | 4.66× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,876.6 | 1,046.2 | 4.66× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,476.0 | 531.0 | 4.66× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 2,454.6 | 526.3 | 4.66× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,073.4 | 873.3 | 4.66× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 578,045.0 | 123,825.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,646.1 | 566.5 | 4.67× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,229.3 | 5,828.4 | 4.67× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,064.4 | 2,581.5 | 4.67× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 5,134.9 | 1,097.8 | 4.68× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 8,488.3 | 1,814.7 | 4.68× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,744.0 | 799.5 | 4.68× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 522,997.4 | 111,622.9 | 4.69× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 2,677.7 | 571.1 | 4.69× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 196,868.5 | 41,985.1 | 4.69× faster |
| round | 1,024 elements | 1,295.4 | 276.2 | 4.69× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,752.5 | 586.6 | 4.69× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 3,418.9 | 728.3 | 4.69× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 7,128.5 | 1,517.9 | 4.70× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 25,711.3 | 5,466.4 | 4.70× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 3,345.2 | 710.7 | 4.71× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 3,324.5 | 706.1 | 4.71× faster |
| linalg.det | 32 × 32 | 9,586.5 | 2,035.8 | 4.71× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 13,951.4 | 2,962.4 | 4.71× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,155.5 | 4,491.5 | 4.71× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 196,796.0 | 41,765.5 | 4.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,110.3 | 235.6 | 4.71× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 25,862.0 | 5,485.9 | 4.71× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,702.9 | 1,209.0 | 4.72× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,976.5 | 843.0 | 4.72× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,057.0 | 223.9 | 4.72× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 18,702.4 | 3,961.4 | 4.72× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 1,012.3 | 214.4 | 4.72× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 523,182.4 | 110,742.7 | 4.72× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,065.2 | 437.0 | 4.73× faster |
| Output reuse: equal | 8 × 3, float64 | 567.4 | 120.1 | 4.73× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 2,165.8 | 458.3 | 4.73× faster |
| Arguments: isclose atol | 512 × 3, float64 | 18,715.0 | 3,954.3 | 4.73× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,577.0 | 543.5 | 4.74× faster |
| Output reuse: less | 8 × 3, float64 | 565.1 | 119.0 | 4.75× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 38,989.5 | 8,212.8 | 4.75× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 520,029.4 | 109,443.5 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,562.0 | 539.0 | 4.75× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,395,471.4 | 293,551.8 | 4.75× faster |
| Output reuse: sum | 512 × 3, float64 | 9,081.5 | 1,910.1 | 4.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,671.5 | 4,558.0 | 4.75× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 522,579.5 | 109,826.2 | 4.76× faster |
| count nonzero | 1,024 elements | 781.2 | 164.1 | 4.76× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 13,621.7 | 2,858.4 | 4.77× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,124.2 | 235.7 | 4.77× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,998.5 | 1,047.5 | 4.77× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 206,479.8 | 43,229.5 | 4.78× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 523,230.6 | 109,527.9 | 4.78× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,589.5 | 542.0 | 4.78× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 154,109.9 | 32,252.0 | 4.78× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 75,384.4 | 15,770.2 | 4.78× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 75,350.7 | 15,751.8 | 4.78× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,428.0 | 507.5 | 4.78× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,906.9 | 4,579.0 | 4.78× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,928.5 | 4,583.4 | 4.78× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 206,823.3 | 43,225.0 | 4.78× faster |
| Output reuse: greater | 8 × 3, float64 | 565.5 | 118.2 | 4.79× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,800,171.2 | 376,031.4 | 4.79× faster |
| matmul | 3 elements | 769.3 | 160.7 | 4.79× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,072.0 | 4,400.5 | 4.79× faster |
| random.randint | 1,024 elements | 11,460.9 | 2,391.7 | 4.79× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 520,364.6 | 108,490.9 | 4.80× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,013.7 | 419.7 | 4.80× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,808.5 | 1,210.4 | 4.80× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 206,597.6 | 43,035.6 | 4.80× faster |
| bincount | 1,024 elements | 1,306.7 | 272.1 | 4.80× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 206,413.4 | 42,965.3 | 4.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,157.5 | 4,611.0 | 4.81× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 4,897,663.6 | 1,018,598.2 | 4.81× faster |
| where | 3 elements | 791.8 | 164.7 | 4.81× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,517.5 | 523.5 | 4.81× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 523,222.7 | 108,780.6 | 4.81× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 39,197.1 | 8,147.0 | 4.81× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 523,535.3 | 108,805.6 | 4.81× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,802,819.2 | 374,238.4 | 4.82× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,546.5 | 4,472.1 | 4.82× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 370,609.4 | 76,913.8 | 4.82× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 78,836.8 | 16,353.5 | 4.82× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,114.1 | 231.0 | 4.82× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,325.5 | 4,417.5 | 4.83× faster |
| moveaxis | 1 × 3 | 2,166.2 | 448.5 | 4.83× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,455.0 | 508.0 | 4.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,867.7 | 1,212.8 | 4.84× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 330,683.3 | 68,300.0 | 4.84× faster |
| in-place bitwise or | 1,024 elements | 1,207.9 | 249.5 | 4.84× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,599.5 | 949.9 | 4.84× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 329,918.3 | 68,001.1 | 4.85× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 38,717.6 | 7,971.4 | 4.86× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 59,795.8 | 12,300.1 | 4.86× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 330,409.2 | 67,939.2 | 4.86× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 38,890.9 | 7,996.6 | 4.86× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 59,852.0 | 12,302.2 | 4.87× faster |
| 2D vector addition | existing row, tuple as right operand | 700.1 | 143.9 | 4.87× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,328.0 | 478.0 | 4.87× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 39,161.5 | 8,037.6 | 4.87× faster |
| moveaxis | 16 × 64 | 2,181.9 | 447.4 | 4.88× faster |
| interp.unordered | 1,024 elements | 61,476.2 | 12,603.1 | 4.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,416.0 | 1,725.0 | 4.88× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 38,854.2 | 7,960.7 | 4.88× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 7,177.8 | 1,470.6 | 4.88× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,894.0 | 797.8 | 4.88× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 332,935.1 | 68,201.4 | 4.88× faster |
| broadcast shapes | 3 elements | 1,209.0 | 246.7 | 4.90× faster |
| broadcast shapes | 1,024 elements | 1,209.9 | 246.9 | 4.90× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,561.5 | 1,337.6 | 4.91× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,291.2 | 55,270.0 | 4.91× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,495.0 | 508.0 | 4.91× faster |
| Output reuse: not equal | 8 × 3, float64 | 577.7 | 117.6 | 4.91× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,354.0 | 479.0 | 4.91× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 5,219.1 | 1,061.3 | 4.92× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,491.5 | 505.9 | 4.92× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 30,974.5 | 6,289.7 | 4.92× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,518.0 | 511.0 | 4.93× faster |
| Output reuse: less equal | 8 × 3, float64 | 565.0 | 114.6 | 4.93× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,404.5 | 487.5 | 4.93× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 65,321.9 | 13,239.3 | 4.93× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 31,019.3 | 6,284.3 | 4.94× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,215.9 | 54,922.8 | 4.94× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,131,605.6 | 2,047,415.0 | 4.95× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,450.0 | 495.0 | 4.95× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,593.5 | 524.0 | 4.95× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 682.8 | 137.9 | 4.95× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,531.5 | 511.0 | 4.95× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,631.0 | 531.0 | 4.96× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 180,293.3 | 36,359.1 | 4.96× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 349,647.1 | 70,354.7 | 4.97× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,164.1 | 234.2 | 4.97× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,890.5 | 2,391.6 | 4.97× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 466,178.7 | 93,762.0 | 4.97× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 48,103.9 | 9,666.1 | 4.98× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,537.5 | 1,112.5 | 4.98× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,493.6 | 500.5 | 4.98× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,456.4 | 493.0 | 4.98× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 42,363.9 | 8,497.3 | 4.99× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 349,755.0 | 70,128.5 | 4.99× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,507.0 | 502.6 | 4.99× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,992.1 | 1,000.0 | 4.99× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,348.0 | 1,671.4 | 4.99× faster |
| indices | 32 × 32 | 3,387.4 | 677.9 | 5.00× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 4,467.9 | 893.2 | 5.00× faster |
| Output reuse: stack | 8 × 3, float64 | 2,190.8 | 437.7 | 5.01× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,659.0 | 1,130.6 | 5.01× faster |
| Output reuse: greater equal | 8 × 3, float64 | 569.7 | 113.8 | 5.01× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,173.9 | 234.4 | 5.01× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,065.0 | 1,211.0 | 5.01× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 1,357.5 | 271.0 | 5.01× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,591.9 | 916.5 | 5.01× faster |
| Arguments: index range | 8 × 3, float64 | 2,158.3 | 429.7 | 5.02× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,316.7 | 859.3 | 5.02× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,463.0 | 490.1 | 5.03× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,521.0 | 501.5 | 5.03× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,570.5 | 909.0 | 5.03× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 180,362.2 | 35,871.5 | 5.03× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,267,014.8 | 450,779.8 | 5.03× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,168.3 | 232.3 | 5.03× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 2,713.5 | 539.0 | 5.03× faster |
| 2D vector addition | existing row, tuple as left operand | 704.8 | 140.0 | 5.03× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,485.5 | 492.5 | 5.05× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,941.5 | 1,176.4 | 5.05× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,520.4 | 499.0 | 5.05× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 25,303.8 | 5,009.7 | 5.05× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,820.2 | 954.1 | 5.05× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,456.5 | 486.0 | 5.05× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,965.7 | 2,367.2 | 5.05× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,494.1 | 1,085.6 | 5.06× faster |
| meshgrid | two 32-element vectors | 12,048.0 | 2,380.3 | 5.06× faster |
| 3D vector addition | existing row, tuple as right operand | 737.5 | 145.6 | 5.07× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,357.5 | 465.1 | 5.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,831.0 | 953.0 | 5.07× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 512.5 | 5.07× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,531.0 | 498.5 | 5.08× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 707.9 | 139.4 | 5.08× faster |
| linspace: dtype=bool | 512 samples | 6,270.6 | 1,234.4 | 5.08× faster |
| repeat | 1,024 elements | 2,892.1 | 569.3 | 5.08× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 2,737.8 | 538.8 | 5.08× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,475.5 | 487.0 | 5.08× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 481,032.6 | 94,633.0 | 5.08× faster |
| fabs | 1,024 elements | 1,841.7 | 362.1 | 5.09× faster |
| 2D vector subtraction | existing row, tuple as right operand | 695.2 | 136.6 | 5.09× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,344.0 | 460.5 | 5.09× faster |
| prod | 1,024 elements | 2,423.6 | 475.6 | 5.10× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,416.0 | 474.0 | 5.10× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,364.5 | 463.4 | 5.10× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,003.5 | 1,175.6 | 5.11× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,465.5 | 482.5 | 5.11× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 480,941.0 | 94,106.3 | 5.11× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,401.0 | 469.0 | 5.12× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 73,595.7 | 14,367.8 | 5.12× faster |
| 3D vector subtraction | existing row, tuple as right operand | 724.6 | 141.4 | 5.12× faster |
| integer pow | 1,024 elements, int64 | 2,407.0 | 469.8 | 5.12× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 718.1 | 140.1 | 5.13× faster |
| integer power | 1,024 elements, int64 | 2,406.6 | 468.9 | 5.13× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,322,837.8 | 452,452.0 | 5.13× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,001.2 | 1,167.8 | 5.14× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 21,826.5 | 4,247.0 | 5.14× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,592.4 | 1,088.0 | 5.14× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 7,812.7 | 1,519.9 | 5.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,642.5 | 1,097.5 | 5.14× faster |
| Output reuse: argmin | 512 × 3, float64 | 3,978.3 | 773.8 | 5.14× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 1,383.5 | 269.0 | 5.14× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 41,543.0 | 8,073.4 | 5.15× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,197.9 | 232.7 | 5.15× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,852.5 | 1,330.6 | 5.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,386.0 | 656.1 | 5.16× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 465,209.2 | 90,115.3 | 5.16× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,992.5 | 1,157.0 | 5.18× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 6,743.6 | 1,301.8 | 5.18× faster |
| clip | 1,024 elements | 2,266.5 | 437.3 | 5.18× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,988.7 | 1,541.1 | 5.18× faster |
| Output reuse: mean | 512 × 3, float64 | 11,399.0 | 2,193.7 | 5.20× faster |
| Array method: mean | 1,024 elements | 2,266.8 | 436.2 | 5.20× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 468,878.6 | 90,170.2 | 5.20× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 63,909.3 | 12,285.5 | 5.20× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 7,384.0 | 1,419.3 | 5.20× faster |
| 2D vector subtraction | existing row, tuple as left operand | 725.5 | 139.4 | 5.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,321.3 | 1,213.8 | 5.21× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,384.5 | 52,107.2 | 5.21× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 11,624.7 | 2,231.7 | 5.21× faster |
| Arguments: unravel index order | 512 coordinates, F order | 13,100.6 | 2,514.5 | 5.21× faster |
| 3D vector addition | existing row, tuple as left operand | 740.5 | 141.8 | 5.22× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 27,697.5 | 5,303.8 | 5.22× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 377,021.6 | 72,195.7 | 5.22× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 469,590.0 | 89,899.8 | 5.22× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,395.0 | 267.0 | 5.22× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 8,225.5 | 1,572.9 | 5.23× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 181,156.8 | 34,601.0 | 5.24× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,057.7 | 51,732.9 | 5.24× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 741.6 | 141.5 | 5.24× faster |
| logical and: int64 / int scalar first | 576 elements | 1,881.3 | 358.9 | 5.24× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,541.0 | 484.5 | 5.24× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 392,233.0 | 74,779.0 | 5.25× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,735.0 | 521.3 | 5.25× faster |
| 3D vector subtraction | existing row, tuple as left operand | 758.3 | 144.5 | 5.25× faster |
| zeros like: dtype=bool | 512 elements | 1,052.5 | 200.6 | 5.25× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,801.6 | 1,104.5 | 5.25× faster |
| integer operator.matmul | 3 elements, int64 | 734.1 | 139.6 | 5.26× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,066.7 | 1,153.9 | 5.26× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,412.5 | 1,027.0 | 5.27× faster |
| broadcast to | 3 elements | 2,125.5 | 403.2 | 5.27× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 723.2 | 137.1 | 5.28× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 3,459.0 | 655.6 | 5.28× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 6,890.0 | 1,303.5 | 5.29× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,326,600.4 | 1,952,372.2 | 5.29× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 380,257.2 | 71,866.3 | 5.29× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 259,878.0 | 49,106.8 | 5.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,546.0 | 1,047.4 | 5.29× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,095,362.6 | 584,416.0 | 5.30× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,892.9 | 545.8 | 5.30× faster |
| zeros like: dtype=bool | 8 elements | 1,032.4 | 194.6 | 5.31× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 3,043.1 | 573.5 | 5.31× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,006,204.0 | 2,073,479.6 | 5.31× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 739.6 | 139.1 | 5.32× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,571.5 | 859.5 | 5.32× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,012.6 | 1,129.8 | 5.32× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,272.0 | 990.5 | 5.32× faster |
| linspace: dtype=int64 | 512 samples | 7,070.5 | 1,328.0 | 5.32× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,377,256.4 | 1,009,298.4 | 5.33× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 7,342.5 | 1,377.4 | 5.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,653.5 | 1,059.6 | 5.34× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 8,245.1 | 1,544.4 | 5.34× faster |
| flatnonzero | 1,024 elements | 3,438.3 | 643.8 | 5.34× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 4,667.5 | 873.5 | 5.34× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,719.0 | 1,070.0 | 5.34× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 171,308.5 | 32,049.6 | 5.35× faster |
| mean: empty rows | 10,000 elements | 13,807.4 | 2,581.2 | 5.35× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 182,017.0 | 34,020.5 | 5.35× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,472.5 | 649.0 | 5.35× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,911.0 | 1,103.0 | 5.36× faster |
| zeros like: dtype=int | 8 elements | 1,001.7 | 186.8 | 5.36× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 718.9 | 133.9 | 5.37× faster |
| broadcast to | 1,024 elements | 2,164.8 | 403.0 | 5.37× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,992.0 | 1,115.0 | 5.37× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,498.0 | 464.6 | 5.38× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,220.9 | 227.0 | 5.38× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,683.4 | 1,800.4 | 5.38× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,495,093.8 | 462,658.2 | 5.39× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,778.5 | 1,071.5 | 5.39× faster |
| zeros like: dtype=float | 8 elements | 1,012.0 | 187.6 | 5.39× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 87,630.4 | 16,242.9 | 5.39× faster |
| expand dims | 3 elements | 1,260.6 | 233.5 | 5.40× faster |
| searchsorted | 3 elements | 909.8 | 168.4 | 5.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,475.5 | 1,013.0 | 5.41× faster |
| around | 3 elements | 929.8 | 172.0 | 5.41× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 540.8 | 100.0 | 5.41× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 709.8 | 131.2 | 5.41× faster |
| nonzero | 1,024 elements | 2,985.7 | 552.0 | 5.41× faster |
| logical and: int64 / int scalar | 576 elements | 1,929.3 | 356.7 | 5.41× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,893.0 | 719.0 | 5.41× faster |
| array | 1,024 elements | 30,614.7 | 5,653.5 | 5.42× faster |
| outer | 3 elements | 1,858.5 | 343.1 | 5.42× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,178.3 | 955.8 | 5.42× faster |
| take | 3 elements | 941.4 | 173.4 | 5.43× faster |
| expand dims | 1,024 elements | 1,269.7 | 233.8 | 5.43× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,388.5 | 992.0 | 5.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,461.4 | 1,741.5 | 5.43× faster |
| in-place bitwise xor | 3 elements | 856.0 | 157.5 | 5.43× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 6,153.2 | 1,130.7 | 5.44× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,207.4 | 1,323.6 | 5.45× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,278.6 | 968.6 | 5.45× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,869.5 | 709.0 | 5.46× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 754.5 | 138.1 | 5.46× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 651.8 | 119.1 | 5.47× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,917.3 | 1,080.8 | 5.47× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,484.0 | 2,279.9 | 5.48× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,380.7 | 433.9 | 5.49× faster |
| in-place right shift | 3 elements | 856.0 | 156.0 | 5.49× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,876.3 | 341.9 | 5.49× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 4,903.7 | 891.3 | 5.50× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,361.7 | 428.9 | 5.51× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,808.6 | 1,054.7 | 5.51× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,916.2 | 347.9 | 5.51× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,449.0 | 988.9 | 5.51× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,768.5 | 863.5 | 5.52× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,265.3 | 1,134.1 | 5.52× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,354.5 | 426.0 | 5.53× faster |
| zeros like: dtype=int | 512 elements | 1,240.7 | 224.4 | 5.53× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,318.0 | 1,684.5 | 5.53× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 641.9 | 116.0 | 5.53× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,647.9 | 840.1 | 5.53× faster |
| Arguments: interp period | 8 elements | 8,801.4 | 1,589.0 | 5.54× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,964.1 | 354.5 | 5.54× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,528.5 | 997.8 | 5.54× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 7,686.6 | 1,385.9 | 5.55× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 642.0 | 115.8 | 5.55× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 2,510.3 | 452.5 | 5.55× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,848.1 | 1,054.1 | 5.55× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 667.6 | 120.3 | 5.55× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 1,087.1 | 195.5 | 5.56× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,373.0 | 426.5 | 5.56× faster |
| zeros like: dtype=float | 512 elements | 1,230.3 | 220.8 | 5.57× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 669.7 | 120.0 | 5.58× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 7,717.8 | 1,382.6 | 5.58× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,880.1 | 2,127.3 | 5.58× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,693.5 | 1,019.4 | 5.58× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 7,511.1 | 1,344.8 | 5.59× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,519.5 | 988.0 | 5.59× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,027,323.2 | 899,623.0 | 5.59× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,795.5 | 1,037.0 | 5.59× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,344.5 | 419.5 | 5.59× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,543.8 | 1,170.5 | 5.59× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,044,047.0 | 901,993.6 | 5.59× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,389.6 | 1,142.1 | 5.59× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,353.0 | 420.5 | 5.60× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 308,870.8 | 55,116.6 | 5.60× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,564.0 | 457.5 | 5.60× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,888.0 | 871.5 | 5.61× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,325.1 | 1,125.9 | 5.62× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,463.9 | 1,150.1 | 5.62× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,385.0 | 424.0 | 5.63× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,260.0 | 401.0 | 5.64× faster |
| radians | 1,024 elements | 1,761.0 | 312.3 | 5.64× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,212.7 | 1,278.5 | 5.64× faster |
| deg2rad | 1,024 elements | 1,770.2 | 313.5 | 5.65× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,720.1 | 835.0 | 5.65× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,518.0 | 444.9 | 5.66× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,650.3 | 997.9 | 5.66× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,253.5 | 927.0 | 5.67× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 159,248.3 | 28,081.8 | 5.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,556.5 | 979.0 | 5.68× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,994.6 | 351.3 | 5.68× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,810.2 | 1,022.9 | 5.68× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,893.2 | 2,091.1 | 5.69× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,378.7 | 417.8 | 5.69× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 7,686.3 | 1,346.8 | 5.71× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 57,319.4 | 10,037.0 | 5.71× faster |
| Arguments: split axis | 512 × 3, float64 | 5,816.8 | 1,015.7 | 5.73× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,503.5 | 436.6 | 5.73× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,957.0 | 862.6 | 5.75× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 310,448.2 | 53,933.4 | 5.76× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,513.5 | 436.5 | 5.76× faster |
| Output reuse: radians | 512 × 3, float64 | 2,379.2 | 412.6 | 5.77× faster |
| Arguments: allclose atol | 512 × 3, float64 | 20,797.7 | 3,603.8 | 5.77× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,337,318.2 | 1,964,197.6 | 5.77× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,529.0 | 438.0 | 5.77× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 13,220.0 | 2,287.9 | 5.78× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,701.0 | 2,024.6 | 5.78× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,323.5 | 402.0 | 5.78× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 20,856.3 | 3,605.7 | 5.78× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,322.5 | 401.5 | 5.79× faster |
| argsort | 3 elements, non-monotonic | 1,167.4 | 201.7 | 5.79× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,380.0 | 411.0 | 5.79× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 158,946.5 | 27,430.6 | 5.79× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,166.6 | 201.2 | 5.80× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,441.5 | 421.1 | 5.80× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 12,537.8 | 2,161.1 | 5.80× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,667.1 | 459.4 | 5.81× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 6,224.8 | 1,068.6 | 5.83× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 792.4 | 136.0 | 5.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,314.0 | 397.0 | 5.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,373.0 | 407.0 | 5.83× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,772.5 | 989.8 | 5.83× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,305.4 | 1,593.4 | 5.84× faster |
| Arguments: flip axis | 512 × 3, float64 | 1,284.4 | 219.9 | 5.84× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,786.9 | 989.9 | 5.85× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,199.2 | 1,058.6 | 5.86× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,165.3 | 1,223.2 | 5.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,689.3 | 800.2 | 5.86× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 729,821.7 | 124,502.2 | 5.86× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 730,118.0 | 124,358.1 | 5.87× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 314,422.4 | 53,553.0 | 5.87× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,348.3 | 910.2 | 5.88× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 6,231.9 | 1,059.6 | 5.88× faster |
| in-place bitwise and | 3 elements | 836.1 | 142.0 | 5.89× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,263.6 | 1,573.4 | 5.89× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 5,988.8 | 1,016.8 | 5.89× faster |
| Arguments: flip axis | 8 × 3, float64 | 1,248.0 | 211.8 | 5.89× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 5,973.1 | 1,013.2 | 5.89× faster |
| Output reuse: right shift | 8 × 3, int64 | 670.2 | 113.6 | 5.90× faster |
| operator.matmul | 3 elements | 762.7 | 129.2 | 5.90× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,181.5 | 200.1 | 5.90× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,502.9 | 1,607.9 | 5.91× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 314,513.3 | 53,162.0 | 5.92× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,174.1 | 1,043.3 | 5.92× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,951.6 | 1,005.3 | 5.92× faster |
| Arguments: split axis | 8 × 3, float64 | 5,701.1 | 962.3 | 5.92× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 895,011.2 | 150,797.6 | 5.94× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 316,109.3 | 53,235.0 | 5.94× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 318,586.8 | 53,608.6 | 5.94× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 7,726.9 | 1,299.6 | 5.95× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,301.5 | 387.0 | 5.95× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,587.0 | 434.9 | 5.95× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 785.5 | 132.0 | 5.95× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,276.4 | 718.1 | 5.96× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 12,753.0 | 2,140.5 | 5.96× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 316,235.1 | 53,049.0 | 5.96× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,551.0 | 427.5 | 5.97× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,064.0 | 848.6 | 5.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,607.1 | 769.4 | 5.99× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,215.9 | 1,037.8 | 5.99× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,312.4 | 718.9 | 6.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,328.0 | 388.0 | 6.00× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 897,918.2 | 149,654.4 | 6.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,209.5 | 1,032.5 | 6.01× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,779.1 | 627.1 | 6.03× faster |
| in-place bitwise or | 3 elements | 862.5 | 143.0 | 6.03× faster |
| in-place left shift | 3 elements | 857.0 | 142.0 | 6.03× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,323.0 | 385.0 | 6.03× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,386.0 | 394.5 | 6.05× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,277.5 | 376.5 | 6.05× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,332.6 | 385.5 | 6.05× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,609.8 | 1,090.1 | 6.06× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,496.0 | 411.6 | 6.06× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,586.5 | 425.4 | 6.08× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,482.5 | 408.0 | 6.08× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,533,065.2 | 744,546.6 | 6.09× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,577.5 | 2,062.7 | 6.10× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,279.1 | 373.5 | 6.10× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,650.6 | 761.4 | 6.11× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,412.1 | 394.5 | 6.11× faster |
| Array method: sum | 3 elements | 549.0 | 89.7 | 6.12× faster |
| sum | 1,024 elements | 1,483.7 | 242.4 | 6.12× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,560,220.8 | 745,033.4 | 6.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,699.6 | 604.3 | 6.12× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 911,788.0 | 148,688.6 | 6.13× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,365.5 | 385.5 | 6.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,444.0 | 398.1 | 6.14× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 159,126.0 | 25,887.7 | 6.15× faster |
| split | 1,024 elements | 6,341.9 | 1,030.8 | 6.15× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 6,980.0 | 1,133.7 | 6.16× faster |
| Output reuse: left shift | 8 × 3, int64 | 662.6 | 107.6 | 6.16× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,515.5 | 407.9 | 6.17× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 161,936.5 | 26,256.9 | 6.17× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,106.4 | 503.4 | 6.17× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,295.5 | 857.3 | 6.18× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,498.4 | 404.1 | 6.18× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,762.5 | 607.5 | 6.19× faster |
| Output reuse: stack | 512 × 3, float64 | 7,226.4 | 1,165.8 | 6.20× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,414.0 | 389.4 | 6.20× faster |
| hstack | 3 elements | 1,145.7 | 184.8 | 6.20× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,472.0 | 398.5 | 6.20× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 81,701.5 | 13,171.9 | 6.20× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,291.7 | 2,946.1 | 6.21× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 7,014.3 | 1,129.1 | 6.21× faster |
| in-place mod | 3 elements | 864.0 | 139.0 | 6.22× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,425.5 | 1,033.5 | 6.22× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,305.0 | 370.5 | 6.22× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,409.1 | 1,350.1 | 6.23× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,456.0 | 394.0 | 6.23× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,213.0 | 835.2 | 6.24× faster |
| argmax | 3 elements | 915.9 | 146.6 | 6.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,477.4 | 396.5 | 6.25× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 924,694.0 | 147,968.4 | 6.25× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 2,033.0 | 325.2 | 6.25× faster |
| array split | 1,024 elements | 5,826.2 | 930.5 | 6.26× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,476.5 | 395.5 | 6.26× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,840.1 | 772.8 | 6.26× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,628.4 | 419.5 | 6.27× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,544.0 | 405.5 | 6.27× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,606.5 | 415.5 | 6.27× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 330,108.7 | 52,599.8 | 6.28× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,292.5 | 365.0 | 6.28× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,092.2 | 3,195.0 | 6.29× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,656.4 | 1,376.5 | 6.29× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,619.5 | 892.5 | 6.30× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 330,231.7 | 52,422.1 | 6.30× faster |
| interp.periodic | 3 elements | 9,146.1 | 1,451.4 | 6.30× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,896.7 | 1,251.6 | 6.31× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,266.5 | 359.0 | 6.31× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,459.0 | 388.9 | 6.32× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,627.1 | 889.7 | 6.32× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,592.6 | 1,199.1 | 6.33× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 483,570.0 | 76,327.1 | 6.34× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,693.4 | 267.0 | 6.34× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,830.5 | 760.5 | 6.35× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,153,602.2 | 809,588.0 | 6.37× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,361.7 | 213.9 | 6.37× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,908.1 | 1,241.9 | 6.37× faster |
| mod | 1,024 elements | 8,071.7 | 1,265.4 | 6.38× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,531.0 | 394.5 | 6.42× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,027.2 | 1,250.1 | 6.42× faster |
| argmin | 3 elements | 905.0 | 140.9 | 6.42× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,005.5 | 779.1 | 6.43× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,715.4 | 1,354.0 | 6.44× faster |
| Array method: mean | 3 elements | 1,909.3 | 296.2 | 6.44× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,194.3 | 340.2 | 6.45× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 351,052.5 | 54,431.8 | 6.45× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,800.0 | 434.1 | 6.45× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,481.0 | 1,312.0 | 6.46× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 469,078.9 | 72,545.0 | 6.47× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,937.1 | 299.5 | 6.47× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 350,833.1 | 54,220.9 | 6.47× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,692.7 | 261.4 | 6.48× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,687.6 | 1,340.5 | 6.48× faster |
| array split | 3 elements | 5,033.5 | 775.6 | 6.49× faster |
| in-place add | 3 elements | 826.5 | 127.0 | 6.51× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 728,742.8 | 111,950.9 | 6.51× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,994.8 | 920.9 | 6.51× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 168,664.1 | 25,908.7 | 6.51× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 728,533.0 | 111,869.0 | 6.51× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 90,405.0 | 13,881.4 | 6.51× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,031.5 | 772.5 | 6.51× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,549.5 | 1,311.0 | 6.52× faster |
| in-place subtract | 3 elements | 835.0 | 128.0 | 6.52× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,002.5 | 919.9 | 6.53× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,518.0 | 385.5 | 6.53× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,893.0 | 1,054.5 | 6.54× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 9,626.1 | 1,472.6 | 6.54× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,904.6 | 1,208.8 | 6.54× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,336.4 | 662.7 | 6.54× faster |
| split | 3 elements | 5,695.6 | 869.9 | 6.55× faster |
| zeros like | 1,024 elements | 1,169.2 | 178.2 | 6.56× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 90,654.0 | 13,813.3 | 6.56× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,800.5 | 1,340.5 | 6.57× faster |
| 2D vector cross product | pre-existing rows | 444.4 | 67.7 | 6.57× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 13,024.3 | 1,982.8 | 6.57× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 2,137.9 | 325.5 | 6.57× faster |
| inner | 3 elements | 768.2 | 116.9 | 6.57× faster |
| unique: return index | 512 elements | 15,061.3 | 2,291.7 | 6.57× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 170,385.1 | 25,921.5 | 6.57× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,979.8 | 909.1 | 6.58× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 863,021.8 | 130,780.0 | 6.60× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,784.0 | 873.9 | 6.62× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,762.6 | 719.5 | 6.62× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,386,691.4 | 813,661.6 | 6.62× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,894.6 | 1,190.6 | 6.63× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,858.0 | 1,335.5 | 6.63× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,484.6 | 10,167.9 | 6.64× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 87,492.6 | 13,182.1 | 6.64× faster |
| in-place true divide | 3 elements | 930.5 | 140.0 | 6.64× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 4,897.0 | 735.1 | 6.66× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,954.5 | 593.4 | 6.66× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 867,505.4 | 130,130.6 | 6.67× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,117.8 | 616.1 | 6.68× faster |
| meshgrid | two 3-element vectors | 10,976.8 | 1,639.8 | 6.69× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,866.0 | 1,025.0 | 6.70× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,776.0 | 1,309.5 | 6.70× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 120,863.2 | 18,018.6 | 6.71× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,722.0 | 405.5 | 6.71× faster |
| in-place multiply | 3 elements | 866.5 | 129.0 | 6.72× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,806.2 | 1,606.1 | 6.73× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,794.9 | 1,604.3 | 6.73× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,875.2 | 1,759.1 | 6.75× faster |
| ptp | 3 elements | 2,081.0 | 307.6 | 6.76× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,201.9 | 325.0 | 6.77× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,782.2 | 1,586.3 | 6.80× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 2,638.7 | 386.4 | 6.83× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,748.0 | 1,573.6 | 6.83× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,274.5 | 332.9 | 6.83× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 3,689.9 | 539.9 | 6.83× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,364.0 | 345.1 | 6.85× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,397.5 | 349.5 | 6.86× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,084.6 | 741.0 | 6.86× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,576.9 | 958.0 | 6.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,263.0 | 329.0 | 6.88× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 33,638.9 | 4,883.9 | 6.89× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,500.5 | 9,943.8 | 6.89× faster |
| remainder | 1,024 elements | 8,100.6 | 1,175.8 | 6.89× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 372,077.2 | 53,984.4 | 6.89× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 33,995.6 | 4,929.2 | 6.90× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,228.0 | 322.9 | 6.90× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 359,318.6 | 51,973.0 | 6.91× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,802.4 | 835.7 | 6.94× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 372,327.8 | 53,578.2 | 6.95× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,922.4 | 1,139.6 | 6.95× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,440.1 | 494.4 | 6.96× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,164.9 | 1,029.4 | 6.96× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,725.7 | 391.6 | 6.96× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,633.0 | 521.0 | 6.97× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,384.4 | 341.5 | 6.98× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 20,501.0 | 2,933.9 | 6.99× faster |
| linspace | 1,024 elements | 5,250.5 | 749.9 | 7.00× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 720.6 | 102.8 | 7.01× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 168,932.8 | 24,059.5 | 7.02× faster |
| linspace: endpoint=False | 512 samples | 4,498.4 | 640.3 | 7.03× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,185.0 | 311.0 | 7.03× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,397.1 | 1,194.1 | 7.03× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,800.0 | 2,528.1 | 7.04× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,366.7 | 476.4 | 7.07× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,983.6 | 1,695.5 | 7.07× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,016.5 | 567.9 | 7.07× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,222.4 | 314.0 | 7.08× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,797.7 | 394.5 | 7.09× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,138.0 | 301.1 | 7.10× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,563.5 | 923.6 | 7.11× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,022.5 | 706.0 | 7.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,926.5 | 551.5 | 7.12× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,163.0 | 865.1 | 7.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,283.0 | 1,579.0 | 7.15× faster |
| tile | 1,024 elements | 3,044.6 | 426.0 | 7.15× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 935,615.4 | 130,890.4 | 7.15× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,233.0 | 312.0 | 7.16× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,150.1 | 299.5 | 7.18× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 923,575.4 | 128,450.4 | 7.19× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,836.0 | 810.6 | 7.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,444.5 | 337.0 | 7.25× faster |
| ravel multi index | 1,024 elements | 5,981.0 | 824.2 | 7.26× faster |
| ones like | 3 elements | 1,155.3 | 159.1 | 7.26× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,503.3 | 207.0 | 7.26× faster |
| Output reuse: take | 512 × 3, float64 | 3,614.6 | 496.8 | 7.28× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,386.8 | 1,839.6 | 7.28× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 37,489.3 | 5,150.7 | 7.28× faster |
| Output reuse: amin | 512 × 3, float64 | 18,887.7 | 2,591.4 | 7.29× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 185,036.9 | 25,381.3 | 7.29× faster |
| Output reuse: round | 8 × 3, float64 | 863.7 | 118.5 | 7.29× faster |
| round | 3 elements | 919.4 | 125.9 | 7.30× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,895.5 | 396.0 | 7.31× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,794.5 | 382.0 | 7.32× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 37,352.3 | 5,102.0 | 7.32× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,954.4 | 403.5 | 7.32× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,565.9 | 350.1 | 7.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 690.3 | 94.0 | 7.35× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,598.0 | 353.5 | 7.35× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,699.5 | 910.8 | 7.36× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,593.2 | 894.1 | 7.37× faster |
| cumsum | 3 elements | 1,351.7 | 183.2 | 7.38× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,837.1 | 789.9 | 7.39× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,635.5 | 356.5 | 7.39× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 182,506.4 | 24,659.0 | 7.40× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,942.5 | 8,365.4 | 7.40× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 293,185.4 | 39,573.3 | 7.41× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 184,188.5 | 24,848.9 | 7.41× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,202.4 | 971.3 | 7.42× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 181,371.3 | 24,442.1 | 7.42× faster |
| indices | 2 × 2 | 2,342.1 | 315.6 | 7.42× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,742.4 | 1,446.1 | 7.43× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,957.0 | 531.0 | 7.45× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,322.1 | 445.6 | 7.45× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,548.5 | 475.1 | 7.47× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,677.3 | 1,025.2 | 7.49× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 43,091.0 | 5,745.6 | 7.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,706.7 | 1,025.2 | 7.52× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,237.5 | 297.5 | 7.52× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,590.7 | 8,321.7 | 7.52× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,232.5 | 562.4 | 7.53× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,258.4 | 563.1 | 7.56× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 710.7 | 93.6 | 7.59× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 413,227.6 | 54,318.3 | 7.61× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 412,820.3 | 54,248.5 | 7.61× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 709.9 | 93.2 | 7.62× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,780.1 | 233.4 | 7.63× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,128.0 | 672.0 | 7.63× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 725.8 | 94.3 | 7.70× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,325.5 | 302.0 | 7.70× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,404.0 | 312.0 | 7.71× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,752.0 | 2,823.0 | 7.71× faster |
| ones | 3 elements | 763.1 | 98.9 | 7.72× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 404,919.0 | 52,413.8 | 7.73× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,485.5 | 321.5 | 7.73× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 3,616.7 | 467.3 | 7.74× faster |
| isneginf | 3 elements | 1,237.5 | 159.8 | 7.75× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 728.5 | 94.1 | 7.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,603.0 | 594.0 | 7.75× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 4,065.1 | 524.0 | 7.76× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,951.6 | 251.3 | 7.77× faster |
| squared length | 16,384 values, stepped bool | 5,886.2 | 757.2 | 7.77× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 729.8 | 93.7 | 7.79× faster |
| linspace: retstep=True | 512 samples | 5,178.5 | 664.9 | 7.79× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,855.0 | 365.5 | 7.81× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,234.5 | 286.0 | 7.81× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,852.5 | 1,386.0 | 7.83× faster |
| dot | 3 elements | 538.5 | 68.7 | 7.84× faster |
| var | 1,024 elements | 10,544.2 | 1,344.0 | 7.85× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,248.4 | 286.0 | 7.86× faster |
| 2D vector dot product | pre-existing rows | 536.9 | 68.2 | 7.87× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,447.9 | 183.5 | 7.89× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 412,757.9 | 52,249.1 | 7.90× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,355.5 | 297.5 | 7.92× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,256.9 | 285.0 | 7.92× faster |
| mean: empty rows | 576 elements | 6,815.3 | 859.9 | 7.93× faster |
| 3D vector dot product | pre-existing rows | 543.4 | 68.5 | 7.93× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,820.0 | 355.5 | 7.93× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,118.0 | 392.6 | 7.94× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,302.2 | 3,437.1 | 7.94× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 306,674.8 | 38,595.5 | 7.95× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,086.9 | 640.0 | 7.95× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,472.8 | 436.8 | 7.95× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,584.1 | 1,078.2 | 7.96× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,743.2 | 218.9 | 7.96× faster |
| clip | 3 elements | 1,750.1 | 219.7 | 7.97× faster |
| std | 1,024 elements | 11,020.8 | 1,382.8 | 7.97× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 306,592.7 | 38,461.5 | 7.97× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 308,260.7 | 38,620.8 | 7.98× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,062.1 | 383.0 | 7.99× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 308,294.9 | 38,501.1 | 8.01× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,431.0 | 303.6 | 8.01× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 25,726.4 | 3,203.9 | 8.03× faster |
| Output reuse: std | 512 × 3, float64 | 29,441.1 | 3,663.5 | 8.04× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,921.5 | 363.0 | 8.05× faster |
| random.uniform | 3 elements | 1,790.0 | 221.8 | 8.07× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,235.1 | 276.5 | 8.08× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,455.4 | 179.4 | 8.11× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,263.0 | 278.5 | 8.12× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 2,625.3 | 322.4 | 8.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,526.0 | 310.0 | 8.15× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,440.0 | 298.5 | 8.17× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,848.2 | 2,423.2 | 8.19× faster |
| zeros like | 3 elements | 898.3 | 109.3 | 8.22× faster |
| Output reuse: amax | 512 × 3, float64 | 18,864.5 | 2,293.4 | 8.23× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,172.9 | 507.0 | 8.23× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,431.0 | 295.0 | 8.24× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 372,434.3 | 45,158.6 | 8.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,135.0 | 380.0 | 8.25× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,784.2 | 700.9 | 8.25× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,981.4 | 240.1 | 8.25× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,429.5 | 294.0 | 8.26× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,084.0 | 3,276.5 | 8.27× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,797.6 | 701.3 | 8.27× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 854.5 | 103.3 | 8.27× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 372,347.7 | 45,014.2 | 8.27× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 3,122.8 | 377.4 | 8.27× faster |
| mean | 1,024 elements | 2,570.4 | 310.5 | 8.28× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,687.7 | 3,577.7 | 8.30× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,696.5 | 565.5 | 8.31× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,001.0 | 360.0 | 8.34× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 2,017.1 | 242.0 | 8.34× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 20,405.6 | 2,439.4 | 8.37× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,585.9 | 547.0 | 8.38× faster |
| operator.divmod | 1,024 elements | 10,175.7 | 1,212.9 | 8.39× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,180.1 | 259.5 | 8.40× faster |
| diagflat | 32 elements | 4,421.5 | 525.9 | 8.41× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 12,210.7 | 1,452.0 | 8.41× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,182.0 | 258.7 | 8.43× faster |
| Arguments: std correction | 512 × 3, float64 | 29,932.6 | 3,546.8 | 8.44× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,142.7 | 3,565.8 | 8.45× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,194.5 | 259.5 | 8.46× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,756.0 | 560.0 | 8.49× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,200.1 | 258.7 | 8.50× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 12,355.2 | 1,452.5 | 8.51× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 655,450.9 | 76,848.6 | 8.53× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 352,341.8 | 41,249.0 | 8.54× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 655,416.7 | 76,618.7 | 8.55× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 352,694.4 | 41,189.7 | 8.56× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,305.2 | 736.2 | 8.56× faster |
| Output reuse: sum | 8 × 3, float64 | 1,857.5 | 216.8 | 8.57× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 2,839.2 | 331.0 | 8.58× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,894.0 | 220.6 | 8.59× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 349,306.4 | 40,664.8 | 8.59× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,300.6 | 732.8 | 8.60× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 5,744.9 | 667.5 | 8.61× faster |
| integer divmod | 1,024 elements, int64 | 10,218.3 | 1,187.2 | 8.61× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 12,531.9 | 1,455.4 | 8.61× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 3,297.8 | 382.4 | 8.62× faster |
| linspace: dtype=int64 | 8 samples | 5,526.5 | 640.8 | 8.62× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 351,879.1 | 40,739.6 | 8.64× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,433.3 | 165.6 | 8.65× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 12,591.1 | 1,454.0 | 8.66× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,285.5 | 263.6 | 8.67× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,794.1 | 2,281.8 | 8.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,040.5 | 350.0 | 8.69× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,598.5 | 529.0 | 8.69× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 467,019.1 | 53,666.5 | 8.70× faster |
| isclose | 1,024 elements | 17,307.2 | 1,983.9 | 8.72× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,833.3 | 554.0 | 8.72× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,341.1 | 267.5 | 8.75× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 2,002.4 | 228.7 | 8.76× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 2,826.3 | 322.7 | 8.76× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 468,503.3 | 53,477.2 | 8.76× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,926.4 | 334.0 | 8.76× faster |
| linalg.det | 3 × 3 | 2,313.0 | 263.9 | 8.76× faster |
| determinant | 3 × 3 | 2,341.1 | 265.9 | 8.81× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,345.7 | 265.2 | 8.84× faster |
| linspace: dtype=float64 | 512 samples | 5,703.4 | 641.9 | 8.89× faster |
| cumprod | 3 elements | 1,228.8 | 137.8 | 8.92× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,752.0 | 532.5 | 8.92× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,215.5 | 247.5 | 8.95× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,396.0 | 266.5 | 8.99× faster |
| 2D vector squared length | pre-existing rows | 586.0 | 65.1 | 9.00× faster |
| squared length | 3 elements | 589.0 | 65.1 | 9.04× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 727,738.2 | 80,475.6 | 9.04× faster |
| 3D vector squared length | pre-existing rows | 587.2 | 64.9 | 9.04× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 728,258.0 | 80,354.6 | 9.06× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,472.1 | 162.1 | 9.08× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 331,536.1 | 36,495.0 | 9.08× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,358.1 | 259.5 | 9.09× faster |
| Output reuse: var | 512 × 3, float64 | 28,448.3 | 3,130.0 | 9.09× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,577.0 | 173.5 | 9.09× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,157.3 | 2,872.7 | 9.11× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 412,754.0 | 45,283.3 | 9.11× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 331,820.6 | 36,374.8 | 9.12× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 329,519.3 | 36,111.9 | 9.12× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 329,196.6 | 35,985.0 | 9.15× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,182.5 | 3,078.5 | 9.15× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 656,407.4 | 71,696.7 | 9.16× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 656,360.2 | 71,675.4 | 9.16× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 329,864.4 | 35,892.6 | 9.19× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 469,312.7 | 51,021.8 | 9.20× faster |
| Output reuse: prod | 8 × 3, float64 | 1,751.6 | 190.3 | 9.20× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 469,653.8 | 50,953.1 | 9.22× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 329,576.1 | 35,664.5 | 9.24× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,603.4 | 605.8 | 9.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,983.5 | 322.5 | 9.25× faster |
| diagflat | 3 elements | 3,960.3 | 426.3 | 9.29× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,627.4 | 605.6 | 9.29× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,726.2 | 185.7 | 9.30× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 2,524.2 | 269.7 | 9.36× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,383.7 | 1,642.9 | 9.36× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,582.7 | 275.7 | 9.37× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,589.0 | 275.6 | 9.40× faster |
| Output reuse: amin | 8 × 3, float64 | 2,019.2 | 214.6 | 9.41× faster |
| unique: return index | 8 elements | 4,821.5 | 512.0 | 9.42× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,858.0 | 3,060.5 | 9.43× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,747.9 | 185.2 | 9.44× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,881.7 | 3,058.6 | 9.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,932.0 | 309.5 | 9.47× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,952.1 | 310.5 | 9.51× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,331.0 | 245.1 | 9.51× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,451.0 | 571.5 | 9.54× faster |
| Arguments: var correction | 512 × 3, float64 | 28,842.3 | 3,010.2 | 9.58× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,979.7 | 519.0 | 9.60× faster |
| Output reuse: amax | 8 × 3, float64 | 2,041.3 | 212.3 | 9.61× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,229.8 | 231.1 | 9.65× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 466,225.4 | 48,212.2 | 9.67× faster |
| Output reuse: prod | 512 × 3, float64 | 8,526.3 | 876.7 | 9.73× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 467,474.4 | 48,061.0 | 9.73× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,026.3 | 2,974.4 | 9.76× faster |
| linspace: dtype=bool | 8 samples | 5,227.0 | 534.4 | 9.78× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,444.2 | 555.7 | 9.80× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 654.4 | 66.2 | 9.88× faster |
| prod | 3 elements | 1,343.4 | 135.9 | 9.89× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 379,709.7 | 38,334.4 | 9.91× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 3,221.6 | 324.8 | 9.92× faster |
| isposinf | 3 elements | 1,577.0 | 158.3 | 9.96× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 380,561.3 | 38,169.6 | 9.97× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 377,517.1 | 37,821.8 | 9.98× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,886.1 | 488.7 | 10.00× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,772.5 | 177.2 | 10.00× faster |
| Output reuse: all | 8 × 3, float64 | 1,858.7 | 185.4 | 10.03× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 382,402.5 | 38,116.8 | 10.03× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 384,153.7 | 38,227.8 | 10.05× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,390.5 | 535.5 | 10.07× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 3,289.9 | 326.7 | 10.07× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,240.1 | 915.0 | 10.10× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 383,177.6 | 37,874.3 | 10.12× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 665.3 | 65.7 | 10.13× faster |
| linspace: endpoint=False | 8 samples | 3,842.6 | 378.3 | 10.16× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 382,440.6 | 37,649.8 | 10.16× faster |
| Output reuse: all | 512 × 3, float64 | 8,440.3 | 826.4 | 10.21× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,756.5 | 463.9 | 10.25× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,460.3 | 142.2 | 10.27× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,262.0 | 219.2 | 10.32× faster |
| Array method: all | 3 elements | 984.6 | 95.1 | 10.35× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 389,416.4 | 37,570.6 | 10.36× faster |
| any | 3 elements | 1,917.3 | 184.9 | 10.37× faster |
| Output reuse: clip | 8 × 3, float64 | 1,763.3 | 168.7 | 10.45× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 655,687.4 | 62,704.1 | 10.46× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 656,482.3 | 62,746.1 | 10.46× faster |
| linspace: subnormal scalar endpoints | 8 samples | 5,525.1 | 526.7 | 10.49× faster |
| Arguments: tile reps | 8 × 3, float64 | 2,867.0 | 272.2 | 10.53× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 3,516.6 | 332.0 | 10.59× faster |
| Output reuse: any | 8 × 3, float64 | 1,918.5 | 181.1 | 10.60× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,131.5 | 200.8 | 10.61× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 413,385.2 | 38,888.4 | 10.63× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 413,272.7 | 38,804.7 | 10.65× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 12,063.3 | 1,130.6 | 10.67× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,641.0 | 1,176.5 | 10.74× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,297.5 | 1,138.9 | 10.80× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,710.5 | 341.2 | 10.87× faster |
| linspace: retstep=True | 8 samples | 4,366.1 | 401.0 | 10.89× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,776.7 | 254.2 | 10.92× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 12,453.6 | 1,136.9 | 10.95× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,158.4 | 105.7 | 10.96× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,819.5 | 347.2 | 11.00× faster |
| Arguments: size axis | 512 × 3, float64 | 1,738.8 | 158.0 | 11.01× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,340.6 | 1,118.0 | 11.04× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,792.7 | 5,503.4 | 11.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,003.3 | 1,356.0 | 11.06× faster |
| Output reuse: take | 8 × 3, float64 | 1,616.0 | 145.4 | 11.11× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,412.6 | 1,114.0 | 11.14× faster |
| allclose | 1,024 elements | 19,475.4 | 1,746.2 | 11.15× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,903.8 | 5,451.2 | 11.17× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 12,615.1 | 1,125.2 | 11.21× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 371,848.8 | 32,909.2 | 11.30× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 12,877.2 | 1,137.3 | 11.32× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,500.2 | 220.0 | 11.36× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,766.5 | 5,432.9 | 11.37× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,787.3 | 5,431.3 | 11.38× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,105.5 | 1,327.2 | 11.38× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 372,836.7 | 32,714.2 | 11.40× faster |
| Arguments: unique options | 512 elements | 31,280.4 | 2,732.8 | 11.45× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,441.0 | 5,534.0 | 11.46× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,112.0 | 1,311.8 | 11.52× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,550.1 | 5,514.5 | 11.52× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,181.5 | 1,138.0 | 11.58× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 317,641.3 | 27,321.8 | 11.63× faster |
| Arguments: size axis | 8 × 3, float64 | 1,677.4 | 144.1 | 11.64× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 317,763.9 | 27,243.8 | 11.66× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,119.8 | 5,473.8 | 11.71× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 344,622.8 | 29,348.3 | 11.74× faster |
| any | 1,024 elements | 2,253.7 | 191.7 | 11.76× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 7,686.5 | 652.8 | 11.78× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 317,160.1 | 26,790.1 | 11.84× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,255.9 | 5,423.3 | 11.85× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 317,104.7 | 26,758.4 | 11.85× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,087.1 | 2,791.3 | 11.85× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,760.1 | 1,147.5 | 11.99× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,566.5 | 1,707.9 | 12.04× faster |
| amax | 3 elements | 1,200.9 | 99.7 | 12.05× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 346,860.7 | 28,633.2 | 12.11× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,002.1 | 1,485.2 | 12.12× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,260.3 | 514.6 | 12.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,396.0 | 1,099.5 | 12.18× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 344,376.1 | 28,249.4 | 12.19× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,823.5 | 231.4 | 12.20× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,719.0 | 1,615.8 | 12.20× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 158,205.2 | 12,952.3 | 12.21× faster |
| amin | 3 elements | 1,204.7 | 98.6 | 12.22× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 19,793.9 | 1,617.7 | 12.24× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,470.5 | 365.0 | 12.25× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,527.5 | 1,104.0 | 12.25× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 81,944.5 | 6,686.7 | 12.25× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 344,913.0 | 28,096.8 | 12.28× faster |
| sum | 3 elements | 1,234.1 | 100.5 | 12.28× faster |
| random.seed | seed value | 1,382.3 | 112.5 | 12.29× faster |
| linspace: dtype=float64 | 8 samples | 4,718.3 | 383.6 | 12.30× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 344,983.6 | 28,020.7 | 12.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,667.0 | 379.0 | 12.31× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 343,514.1 | 27,788.9 | 12.36× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 344,900.8 | 27,649.6 | 12.47× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 344,627.8 | 27,581.9 | 12.49× faster |
| integer remainder | 1,024 elements, int64 | 8,399.9 | 666.9 | 12.60× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 272,551.2 | 21,567.8 | 12.64× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,777.4 | 219.7 | 12.64× faster |
| integer mod | 1,024 elements, int64 | 8,397.0 | 664.0 | 12.65× faster |
| argwhere | 3 elements | 1,922.6 | 151.8 | 12.66× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 21,388.2 | 1,679.3 | 12.74× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 373,258.9 | 29,149.7 | 12.80× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,517.0 | 662.4 | 12.86× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 373,504.5 | 29,020.1 | 12.87× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,836.1 | 220.2 | 12.88× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,048,351.4 | 391,175.2 | 12.91× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 8,126.7 | 629.3 | 12.91× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,787.6 | 214.2 | 13.01× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,762.6 | 135.0 | 13.05× faster |
| tile | 3 elements | 2,415.8 | 184.3 | 13.11× faster |
| mean | 3 elements | 2,202.0 | 167.8 | 13.12× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,535.5 | 343.0 | 13.22× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,865.0 | 1,194.3 | 13.28× faster |
| unique: axis=0, return counts | 512 × 2 | 195,398.2 | 14,699.3 | 13.29× faster |
| Arguments: randint dtype | 8 Boolean elements | 4,780.2 | 359.2 | 13.31× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,432.0 | 2,285.5 | 13.32× faster |
| integer floor divide | 1,024 elements, int64 | 8,367.8 | 627.8 | 13.33× faster |
| linalg.norm | 3 elements | 1,070.1 | 80.1 | 13.36× faster |
| 3D vector length (norm) | pre-existing rows | 1,075.8 | 80.3 | 13.40× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 89,827.3 | 6,697.2 | 13.41× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 173,926.9 | 12,947.5 | 13.43× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 37,784.3 | 2,790.8 | 13.54× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 176,766.1 | 12,964.2 | 13.63× faster |
| 3D vector squared distance | pre-existing rows | 1,016.5 | 74.5 | 13.64× faster |
| 2D vector length (norm) | pre-existing rows | 1,082.1 | 79.1 | 13.67× faster |
| operator.floordiv | 1,024 elements | 8,381.2 | 612.0 | 13.69× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,798,734.4 | 785,658.2 | 13.74× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 28,437.0 | 2,065.0 | 13.77× faster |
| unravel index | 1,024 elements | 15,494.4 | 1,124.0 | 13.79× faster |
| roll | 1,024 elements | 6,678.0 | 484.2 | 13.79× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,536.5 | 328.0 | 13.83× faster |
| 3D vector distance | pre-existing rows | 1,619.5 | 117.0 | 13.84× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,414,055.6 | 390,461.2 | 13.87× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,995.9 | 2,661.1 | 13.90× faster |
| unique: axis=0, return index | 512 × 2 | 204,925.6 | 14,685.9 | 13.95× faster |
| squared distance | 3 elements | 1,011.1 | 72.1 | 14.03× faster |
| all | 3 elements | 1,596.2 | 113.8 | 14.03× faster |
| distance | 3 elements | 1,620.7 | 115.2 | 14.07× faster |
| 2D vector distance | pre-existing rows | 1,615.0 | 113.9 | 14.19× faster |
| 2D vector squared distance | pre-existing rows | 1,011.0 | 71.2 | 14.20× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,516.0 | 105.3 | 14.39× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,529.8 | 870.0 | 14.40× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,364,640.8 | 786,203.0 | 14.46× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,213.7 | 221.2 | 14.53× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 62,951.6 | 4,327.3 | 14.55× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,713.5 | 803.5 | 14.58× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,235.0 | 838.5 | 14.59× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,986.5 | 1,570.9 | 14.63× faster |
| random.randint | 3 elements | 3,995.3 | 269.5 | 14.83× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 63,890.6 | 4,283.9 | 14.91× faster |
| Output reuse: any | 512 × 3, float64 | 7,603.9 | 508.6 | 14.95× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,541.5 | 169.8 | 14.97× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,968.0 | 330.0 | 15.05× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 4,774.8 | 317.0 | 15.06× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,760.5 | 771.5 | 15.24× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,780.5 | 312.5 | 15.30× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 228,340.6 | 14,860.5 | 15.37× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 23,583.9 | 1,533.1 | 15.38× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,259.5 | 786.0 | 15.60× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 330,486.9 | 21,151.1 | 15.63× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 315,527.6 | 20,171.3 | 15.64× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,563.8 | 4,372.1 | 15.68× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 317,222.8 | 20,140.9 | 15.75× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 317,204.4 | 20,094.9 | 15.79× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,797.9 | 804.0 | 15.92× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,882.0 | 805.5 | 15.99× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,762.4 | 918.0 | 16.08× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 29,069.0 | 1,803.4 | 16.12× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,325.3 | 4,297.3 | 16.13× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 331,559.4 | 20,502.4 | 16.17× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 29,048.0 | 1,796.1 | 16.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,864.0 | 362.5 | 16.18× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 334,461.8 | 20,640.7 | 16.20× faster |
| normalize | 3 elements | 1,821.8 | 112.2 | 16.24× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 333,011.8 | 20,493.6 | 16.25× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 333,225.1 | 20,475.6 | 16.27× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,106.6 | 189.4 | 16.40× faster |
| sum | 128 values, packed bool | 2,019.0 | 123.0 | 16.41× faster |
| 2D vector normalization | pre-existing rows | 1,832.9 | 111.5 | 16.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,625.0 | 338.5 | 16.62× faster |
| 3D vector normalization | pre-existing rows | 1,857.0 | 111.4 | 16.66× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,852.5 | 769.5 | 16.70× faster |
| linspace | 3 elements | 4,077.2 | 243.7 | 16.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,323.2 | 914.3 | 16.76× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,897.5 | 767.5 | 16.80× faster |
| Output reuse: mean | 8 × 3, float64 | 3,730.6 | 220.1 | 16.95× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 5,098.2 | 298.2 | 17.10× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 5,115.6 | 295.5 | 17.31× faster |
| nansum | 1,024 elements, finite/NaN | 7,374.0 | 424.1 | 17.39× faster |
| roll | 3 elements | 6,021.2 | 343.8 | 17.51× faster |
| nanmax | 3 elements, finite/NaN | 2,480.3 | 140.3 | 17.68× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,630.0 | 318.0 | 17.70× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,498.6 | 197.4 | 17.72× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,768.0 | 317.5 | 18.17× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,435.2 | 790.4 | 18.26× faster |
| unique | 1,024 elements | 10,413.7 | 558.8 | 18.64× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 197.2 | 18.76× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,263.5 | 596.0 | 18.90× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,871.5 | 572.5 | 18.99× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 5,055.3 | 266.2 | 18.99× faster |
| nanmin | 3 elements, finite/NaN | 2,553.7 | 134.0 | 19.06× faster |
| unique: return counts | 8 elements | 8,938.7 | 463.2 | 19.30× faster |
| Output reuse: var | 8 × 3, float64 | 9,441.6 | 486.9 | 19.39× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,872.3 | 147.1 | 19.52× faster |
| allclose | 16 × 16, strided float64, broadcast column | 21,387.1 | 1,095.3 | 19.53× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,925.3 | 196.8 | 19.94× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,761.0 | 531.0 | 20.27× faster |
| coplanar: integer points | 576 elements | 33,145.9 | 1,622.3 | 20.43× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,384.1 | 556.5 | 20.46× faster |
| Arguments: unique equal nan | 8 elements | 8,282.0 | 401.5 | 20.63× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,346.1 | 1,163.0 | 20.93× faster |
| Arguments: var ddof | 8 × 3, float64 | 9,721.3 | 464.2 | 20.94× faster |
| isclose | 16 × 16, strided float64, broadcast column | 19,470.8 | 911.9 | 21.35× faster |
| Output reuse: std | 8 × 3, float64 | 9,981.4 | 466.7 | 21.39× faster |
| sum | 16,384 values, packed bool | 9,667.2 | 451.9 | 21.39× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,675.3 | 2,855.6 | 21.60× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,593.0 | 211.2 | 21.74× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,800.0 | 2,831.3 | 21.83× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,991.0 | 1,142.5 | 21.87× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 4,872.4 | 221.8 | 21.97× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,388.8 | 472.8 | 21.97× faster |
| isclose | 16 × 16, strided int64, broadcast column | 20,555.2 | 920.4 | 22.33× faster |
| Arguments: var correction | 8 × 3, float64 | 9,502.1 | 425.2 | 22.35× faster |
| Array protocol: contains | 3 int64 elements | 1,507.3 | 67.4 | 22.36× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,692.0 | 2,797.5 | 22.41× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,285.7 | 2,765.8 | 22.52× faster |
| Arguments: std correction | 8 × 3, float64 | 10,042.8 | 439.0 | 22.88× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,351.5 | 758.7 | 24.19× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,294.6 | 419.7 | 24.53× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,757.5 | 385.1 | 25.34× faster |
| Arguments: unique options | 8 elements | 17,184.8 | 677.6 | 25.36× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 13,802.1 | 534.5 | 25.82× faster |
| Arguments: isclose atol | 8 × 3, float64 | 13,903.5 | 533.3 | 26.07× faster |
| nansum | 3 elements, finite/NaN | 3,635.0 | 138.5 | 26.24× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,988.1 | 2,244.1 | 26.29× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 33,094.6 | 1,250.1 | 26.47× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,998.3 | 2,150.6 | 26.97× faster |
| in-place mod | 1,024 elements | 9,053.0 | 334.0 | 27.11× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,665.1 | 464.0 | 27.29× faster |
| isclose | 3 elements | 13,465.1 | 470.6 | 28.61× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,804.0 | 445.0 | 28.77× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,313.4 | 2,017.3 | 28.91× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,240.5 | 1,936.0 | 30.60× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,372.0 | 469.4 | 30.61× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,614.5 | 475.0 | 30.77× faster |
| unique: return counts | 512 elements | 12,424.7 | 395.3 | 31.43× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 15,391.2 | 487.6 | 31.56× faster |
| unique | 3 elements | 7,220.0 | 227.3 | 31.76× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 15,576.9 | 381.0 | 40.88× faster |
| Arguments: allclose atol | 8 × 3, float64 | 15,690.2 | 379.9 | 41.30× faster |
| allclose | 3 elements | 15,453.8 | 346.4 | 44.61× faster |
| std | 3 elements | 9,324.1 | 198.7 | 46.93× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 119,789.6 | 2,441.5 | 49.06× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 17,310.8 | 336.8 | 51.41× faster |
| unique: axis=0, return index | 8 × 2 | 32,443.1 | 627.2 | 51.72× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,202.9 | 762.6 | 55.34× faster |
| var | 3 elements | 8,856.4 | 157.2 | 56.35× faster |
| unique: axis=0, return counts | 8 × 2 | 38,716.4 | 668.9 | 57.88× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,587.9 | 871.4 | 59.20× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 30,332.1 | 262.0 | 115.76× faster |
| 3D vector cross product | pre-existing rows | 14,846.4 | 119.6 | 124.18× faster |
| cross | 3 elements | 14,733.5 | 117.2 | 125.70× faster |
| Array protocol: repr | 3 int64 elements | 19,272.3 | 101.3 | 190.29× faster |
| coplanar | 4 points | 20,766.9 | 69.9 | 297.31× faster |
| coplanar | 1,024 points | 1,197,592.3 | 2,330.6 | 513.85× faster |
| get vector math | Python setting | — | 57.7 | — |
| set vector math | Python setting | — | 55.1 | — |
| vector math | Python setting | — | 1,066.6 | — |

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
